#include "global.h"
#include "main.h"
#include "m4a.h"
#include "constants/bg_music.h"
#include "constants/board/sapphire_states.h"
#include "constants/collision.h"

// Rom_1 data
extern const u16 gSharedBumperCollisionMap[];

// Rom_2 data
extern const u16 gSapphireTargetBumperIndexMap[];

s16 CollisionCheck_Sapphire(struct Vector16 *ballPosition, u16* collisionAngle) {
    struct Vector16 vec1;
    struct Vector16 vec2;
    u16 boardCollisionAngle;
    u8 boardCollisionType;
    u16 hasCollisionImpact;
    s16 collisionTileIndex;
    s32 tileMapPage;
    s32 boardLayer;

    u32 boardTriggerType;
    u8 boardLogicCollisionType;

    hasCollisionImpact = FALSE;
    gCurrentPinballGame->ball->spinAcceleration = SPIN_BOOST_NONE;

    vec1.x = ballPosition->x / 8;
    vec1.y = ballPosition->y / 8;
    vec2.x = ballPosition->x % 8;
    vec2.y = ballPosition->y % 8;
    tileMapPage = vec1.y / 64;
    boardLayer = gCurrentPinballGame->boardLayerDepth;
    vec1.y %= 64;

    collisionTileIndex = gBoardConfig.fieldLayout.collision.tileData[boardLayer + tileMapPage][vec1.y * 64 + vec1.x];
    boardCollisionAngle = gBoardConfig.fieldLayout.collision.angleData[boardLayer + tileMapPage][collisionTileIndex * 64 + vec2.y * 8 + vec2.x];
    boardCollisionType = gBoardConfig.fieldLayout.collision.typeData[boardLayer + tileMapPage][collisionTileIndex * 64 + vec2.y * 8 + vec2.x];

    CheckSapphireBumperCollision(ballPosition, &boardCollisionAngle, &boardCollisionType);

    boardLogicCollisionType = boardCollisionType & COLLISION_TYPE_MASK;
    boardTriggerType = boardCollisionType >> 4;

    switch (boardLogicCollisionType)
    {
    case BOARD_COLLISION_TYPE_NORMAL:
    case BOARD_COLLISION_TYPE_OUTER_WALL:
        gCurrentPinballGame->collisionBounceBehaviorType = boardLogicCollisionType - 1;
        gCurrentPinballGame->collisionResolutionState = COLLISION_RESOLUTION_STATE_PIXEL_WALK_CONTINUING;
        *collisionAngle = boardCollisionAngle;
        if (*collisionAngle >= ANGLE_UP_RANGE_MIN && *collisionAngle <= ANGLE_UP_RANGE_MAX)
        {
            if (gCurrentPinballGame->ball->positionQ0.x < gBoardConfig.fieldLayout.ballSpawnX - 8 ||
                gCurrentPinballGame->ball->positionQ0.y < gBoardConfig.fieldLayout.ballSpawnY - 8)
            {

                if (gCurrentPinballGame->ball->spinSpeed > 0)
                {
                    *collisionAngle = ANGLE_UP_RIGHT_BOUNCE;
                }
                else if (gCurrentPinballGame->ball->spinSpeed != 0)
                {
                    *collisionAngle = ANGLE_UP_LEFT_BOUNCE;
                }
                else
                {
                    if (gMain.systemFrameCount & 1)
                    {
                        gCurrentPinballGame->ball->spinAcceleration = ANGLE_UP_RIGHT_SPIN_BOOST;
                        gCurrentPinballGame->ball->spinSpeed = 1;
                        *collisionAngle = ANGLE_UP_RIGHT_BOUNCE;
                    }
                    else
                    {
                        gCurrentPinballGame->ball->spinAcceleration = ANGLE_UP_LEFT_SPIN_BOOST;
                        gCurrentPinballGame->ball->spinSpeed = -1;
                        *collisionAngle = ANGLE_UP_LEFT_BOUNCE;
                    }
                }

            }
        }
        hasCollisionImpact = TRUE;
        break;
    case BOARD_COLLISION_TYPE_SLINGSHOT:
    case BOARD_COLLISION_TYPE_BUMPERS:
        gCurrentPinballGame->collisionBounceBehaviorType = boardLogicCollisionType - 1;
        gCurrentPinballGame->collisionResolutionState = COLLISION_RESOLUTION_STATE_PIXEL_WALK_ONE_STEP;
        *collisionAngle = boardCollisionAngle & COLLISION_ANGLE_MASK;
        hasCollisionImpact = TRUE;
        break;
    }

    ProcessSapphireCollisionEvent(boardTriggerType, &hasCollisionImpact, collisionAngle);
    return hasCollisionImpact;
}

void CheckSapphireBumperCollision(struct Vector16 *ballPosition, s16 *collisionAngle, u8 *boardLogicCollisionType) {

    s16 deltaX;
    s16 deltaY;
    u16 maskedResult = 0;
    u8 lowerNibble = 0;
    s32 ix = 0;

    if ( !gCurrentPinballGame->ballInLowerHalf )
    {
        if (gCurrentPinballGame->boardLayerDepth != 0)
            return;

        deltaX = ballPosition->x + gCurrentPinballGame->rubyBumperCollisionPosition[0].x;
        deltaY = ballPosition->y + gCurrentPinballGame->rubyBumperCollisionPosition[0].y;

        if (deltaX <= 63U && deltaY <= 63U)
        {
            maskedResult = COLLISION_ANGLE_MASK & gSharedBumperCollisionMap[(deltaY * 64) + deltaX];
            lowerNibble = COLLISION_TYPE_MASK & gSharedBumperCollisionMap[(deltaY * 64) + deltaX];
            ix = 0;
        }
        if (lowerNibble == 0)
        {
            deltaX = gCurrentPinballGame->rubyBumperCollisionPosition[1].x + ballPosition->x;
            deltaY = gCurrentPinballGame->rubyBumperCollisionPosition[1].y + ballPosition->y;

            if (deltaX <= 63U && deltaY <= 63U)
            {
                maskedResult = COLLISION_ANGLE_MASK & gSharedBumperCollisionMap[(deltaY * 64) + deltaX];
                lowerNibble = COLLISION_TYPE_MASK & gSharedBumperCollisionMap[(deltaY * 64) + deltaX];
                ix = 1;
            }

            if (lowerNibble == 0)
            {
                deltaX = gCurrentPinballGame->rubyBumperCollisionPosition[2].x + ballPosition->x;
                deltaY = gCurrentPinballGame->rubyBumperCollisionPosition[2].y + ballPosition->y;

                if (deltaX <= 63U && deltaY <= 63U)
                {
                    maskedResult = COLLISION_ANGLE_MASK & gSharedBumperCollisionMap[(deltaY * 64) + deltaX];
                    lowerNibble = COLLISION_TYPE_MASK & gSharedBumperCollisionMap[(deltaY * 64) + deltaX];
                    ix = 2;
                }

                if (lowerNibble == 0)
                    return;
            }
        }
        gCurrentPinballGame->pondBumperStates[ix] = 6;

        *collisionAngle = maskedResult;
        *boardLogicCollisionType = lowerNibble;

        if (gCurrentPinballGame->bumperHitCountdown <= 0)
            gCurrentPinballGame->bumperHitCountdown = 2;
    }
}


void ProcessSapphireCollisionEvent(u8 triggerType, u16* hasCollisionImpact, u16* collisionAngle)
{
    s16 absVelY;
    s16 x0Position;
    s16 modRes;
    s16 index;
    u16 angle;
    int squaredSpeed;

    switch (triggerType)
    {
        case SAPPHIRE_TRIGGER_MODE_START_BALL_LOCK:
            if (gCurrentPinballGame->collisionCooldownTimer == 0)
            {
                if (gCurrentPinballGame->ball->positionQ1.x >= 200)
                    gCurrentPinballGame->ballCatchState = TRAP_CATCH_HOLE;
                else
                    gCurrentPinballGame->ballCatchState = TRAP_EVO_SHOP_HOLE;

                DispatchSapphireCatchModeInit();
                gCurrentPinballGame->collisionResolutionState = COLLISION_RESOLUTION_STATE_STOP_BALL;
                *hasCollisionImpact = TRUE;
            }
            break;
        case SAPPHIRE_TRIGGER_CHANGE_LAYER_UP:
            if (gCurrentPinballGame->boardLayerDepth == 0)
            {
                gCurrentPinballGame->ball->oamPriority = 2;
                gCurrentPinballGame->boardLayerDepth = 2;
            }
            else if (gCurrentPinballGame->boardLayerDepth == 2)
            {
                gCurrentPinballGame->ball->oamPriority = 2;
                gCurrentPinballGame->boardLayerDepth = 3;
            }
            else if (gCurrentPinballGame->boardLayerDepth == 3)
            {
                gCurrentPinballGame->ball->oamPriority = 1;
            }
            break;
        case SAPPHIRE_TRIGGER_CHANGE_LAYER_DOWN:
            if (gCurrentPinballGame->boardLayerDepth == 2)
            {
                gCurrentPinballGame->ball->oamPriority = 3;
                gCurrentPinballGame->boardLayerDepth = 0;
            }
            else if (gCurrentPinballGame->boardLayerDepth == 3)
            {
                gCurrentPinballGame->ball->oamPriority = 2;
                gCurrentPinballGame->boardLayerDepth = 2;
            }
            break;
        case SAPPHIRE_TRIGGER_TARGET_SWITCH:
            if (gCurrentPinballGame->mainBoardCountdownTimer == 0)
            {
                if (gCurrentPinballGame->ball->positionQ0.y < 260)
                {
                    if (gCurrentPinballGame->ball->positionQ0.x < 74)
                    {
                        // Plusle's button
                        if (BoardNotInActivityMode
                            && gCurrentPinballGame->shopGuardianState[PLUSLE_TARGET_BUTTON_IX] < SHOP_GAURDIAN_STATE_LOWER_WALL_FOR_EVO_MODE)
                        {
                            if (gCurrentPinballGame->shopGuardianState[PLUSLE_TARGET_BUTTON_IX] == SHOP_GAURDIAN_STATE_KNOCKED_DOWN)
                                gCurrentPinballGame->shopGuardianAnimFrames[PLUSLE_TARGET_BUTTON_IX] = 6;
                            else
                                gCurrentPinballGame->shopGuardianAnimFrames[PLUSLE_TARGET_BUTTON_IX] = 4;

                            gCurrentPinballGame->shopGuardianAnimFrameTimer[PLUSLE_TARGET_BUTTON_IX] = 0;
                            gCurrentPinballGame->shopGuardianState[PLUSLE_TARGET_BUTTON_IX] = SHOP_GAURDIAN_STATE_KNOCKED_DOWN;
                            PlayRumble(7);

                            gCurrentPinballGame->ball->velocity.x /= 2;
                            gCurrentPinballGame->ball->velocity.y /= 2;

                            memcpy(&gCurrentPinballGame->ballStates[1], &gCurrentPinballGame->ballStates[0], sizeof(*gCurrentPinballGame->ballStates));

                            gCurrentPinballGame->cameraBall = &gCurrentPinballGame->ballStates[1];
                            gCurrentPinballGame->altBallCameraTimer = 25;
                        }
                    }
                    else if (gCurrentPinballGame->ball->positionQ0.x < 116)
                    {
                        // Minun's button
                        if (BoardNotInActivityMode
                            && gCurrentPinballGame->shopGuardianState[MINUN_TARGET_BUTTON_IX] < SHOP_GAURDIAN_STATE_LOWER_WALL_FOR_EVO_MODE)
                        {
                            if (gCurrentPinballGame->shopGuardianState[MINUN_TARGET_BUTTON_IX] == SHOP_GAURDIAN_STATE_KNOCKED_DOWN)
                                gCurrentPinballGame->shopGuardianAnimFrames[MINUN_TARGET_BUTTON_IX] = 6;
                            else
                                gCurrentPinballGame->shopGuardianAnimFrames[MINUN_TARGET_BUTTON_IX] = 4;

                            gCurrentPinballGame->shopGuardianAnimFrameTimer[MINUN_TARGET_BUTTON_IX] = 0;
                            gCurrentPinballGame->shopGuardianState[MINUN_TARGET_BUTTON_IX] = SHOP_GAURDIAN_STATE_KNOCKED_DOWN;

                            PlayRumble(7);

                            gCurrentPinballGame->ball->velocity.x /= 2;
                            gCurrentPinballGame->ball->velocity.y /= 2;

                            memcpy(&gCurrentPinballGame->ballStates[1], &gCurrentPinballGame->ballStates[0], sizeof(*gCurrentPinballGame->ballStates));

                            gCurrentPinballGame->cameraBall = &gCurrentPinballGame->ballStates[1];
                            gCurrentPinballGame->altBallCameraTimer = 25;
                        }
                    }
                    else
                    {
                        // Bonus Multiplier Addition button
                        gCurrentPinballGame->pelipperFrameTimer = 1800;
                        gCurrentPinballGame->pelipperState = PELIPPER_STATE_WATCHING_RAMP;

                        if (gCurrentPinballGame->bonusMultTracker < 99)
                            gCurrentPinballGame->bonusMultTracker++;

                        gCurrentPinballGame->scoreAddedInFrame = SCORE_SAPPHIRE_BONUS_MULTIPLIER_BUTTON;
                    }
                }
                else
                {
                    if (gCurrentPinballGame->ball->positionQ0.x < 110)
                    {
                        // Seedot button
                        gCurrentPinballGame->seedotCollisionTrigger = TRUE;
                        gCurrentPinballGame->ball->velocity.y /= 2;
                    }
                    else
                    {
                        // Zigzagoon button
                        if (gCurrentPinballGame->zigzagoonState == ZIGZAGOON_STATE_SITTING)
                            gCurrentPinballGame->zigzagoonState = ZIGZAGOON_STATE_PRIMED;
                        else
                            gCurrentPinballGame->zigzagoonState = ZIGZAGOON_STATE_SITTING;

                        gCurrentPinballGame->ball->velocity.y /=2;
                        gCurrentPinballGame->scoreAddedInFrame = SCORE_ZIGZAGOON_READY_BUTTON;
                    }
                }

                gCurrentPinballGame->mainBoardCountdownTimer = 45;
                m4aSongNumStart(SE_TRIGGER_BUTTON_HIT);
            }
            break;
        case SAPPHIRE_TRIGGER_BALL_LAUNCH_POSITION:
            gCurrentPinballGame->ballTouchingSpoink = TRUE;
            gCurrentPinballGame->ballInLaunchChute = TRUE;
            gCurrentPinballGame->ballCollisionZone = SAPPHIRE_ZONE_LAUNCH_CHUTE;
            gCurrentPinballGame->hatchMachineActive = FALSE;
            break;
        case SAPPHIRE_TRIGGER_6:
            if (gCurrentPinballGame->ball->positionQ0.x < 120)
            {
                if (gCurrentPinballGame->ball->velocity.y > 0)
                {
                    // Intended to adjust the angle for the left ramp, but may also (Possible bug)
                    // affect this trigger type when used in the lower board, when firing out of
                    // the left pika kickback, or trying to hop out from the lower outlane.
					angle = BAM_256THS(218);
                	squaredSpeed =
                    	gCurrentPinballGame->ball->velocity.x * gCurrentPinballGame->ball->velocity.x +
                    	gCurrentPinballGame->ball->velocity.y * gCurrentPinballGame->ball->velocity.y;

                	squaredSpeed = Sqrt(squaredSpeed * 4) / 2;
                	gCurrentPinballGame->ball->velocity.x = MulCos(squaredSpeed, angle);
                	gCurrentPinballGame->ball->velocity.y = MulSin(-squaredSpeed, angle);
                }
            }
            else
            {
                // Intended for use of the hatch machine ramp, to activate it. (turned off during ball launches)
                gCurrentPinballGame->hatchMachineActive = TRUE;
            }
            break;
        case SAPPHIRE_TRIGGER_SHOCK_WALL:
            if (gCurrentPinballGame->shopShockWallAnimState != SHOCK_WALL_ANIM_STATE_NONE)
            {
                gCurrentPinballGame->shockWallHitTimer = 17;
                gCurrentPinballGame->collisionBounceBehaviorType = COLLISION_BOUNCE_BEHAVIOR_TYPE_NORMAL;
                gCurrentPinballGame->collisionResolutionState = COLLISION_RESOLUTION_STATE_PIXEL_WALK_ONE_STEP;
                *collisionAngle = BAM_256THS(216);
                *hasCollisionImpact = TRUE;
            }
            break;
        case SAPPHIRE_TRIGGER_UPPER_LANE_ROLLOVER:
            x0Position = gCurrentPinballGame->ball->positionQ0.x;
            if (gCurrentPinballGame->boardLayerDepth > 0)
            {
                // Upper Coin ramp rollover
                if (gCurrentPinballGame->ballCollisionZone == SAPPHIRE_ZONE_COIN_LANE_BOTTOM)
                {
                    gCurrentPinballGame->coinRewardAmount = 10;
                    if (gCurrentPinballGame->coinRewardLevel < 3)
                    {
                        if (gCurrentPinballGame->coinRewardLevel == 0)
                        {
                            gCurrentPinballGame->scoreAddedInFrame = SCORE_COIN_ARROW_1_LIT;
                            gCurrentPinballGame->coinRewardAmount = 1;
                        }
                        else if (gCurrentPinballGame->coinRewardLevel == 1)
                        {
                            gCurrentPinballGame->scoreAddedInFrame = SCORE_COIN_ARROW_2_LIT;
                            gCurrentPinballGame->coinRewardAmount = 5;
                        }
                        else
                        {
                            gCurrentPinballGame->scoreAddedInFrame = SCORE_COIN_ARROW_3_LIT;
                            gCurrentPinballGame->coinRewardAmount = 10;
                        }

                        gCurrentPinballGame->coinRewardLevel++;
                    }

                    gCurrentPinballGame->coinRewardTimer = 0;
                    gCurrentPinballGame->coinRewardLevelTimer = 0;
                }

                gCurrentPinballGame->ballCollisionZone = SAPPHIRE_ZONE_COIN_LANE_TOP;
            }
            else
            {
                if (x0Position <= 72)
                {
                    // Upper Evo lane rollover
                    if (gCurrentPinballGame->ballCollisionZone == SAPPHIRE_ZONE_EVO_LANE_BOTTOM)
                    {
                        if (BoardNotInActivityMode
                            && gCurrentPinballGame->evoArrowProgress < 3)
                        {
                            if (gCurrentPinballGame->evoArrowProgress == 0)
                                gCurrentPinballGame->scoreAddedInFrame = SCORE_EVO_ARROW_1_LIT;
                            else if (gCurrentPinballGame->evoArrowProgress == 1)
                                gCurrentPinballGame->scoreAddedInFrame = SCORE_EVO_ARROW_2_LIT;
                            else
                                gCurrentPinballGame->scoreAddedInFrame = SCORE_EVO_ARROW_3_LIT;

                            gCurrentPinballGame->evoArrowProgress++;
                            m4aSongNumStart(SE_EVO_GET_ARROW_EARNED);
                        }

                        gCurrentPinballGame->travelRolloverTriggerHitZone = TRAVEL_ROLLOVER_TRIGGER_HIT_ZONE_LEFT;
                    }

                    gCurrentPinballGame->ballCollisionZone = SAPPHIRE_ZONE_EVO_LANE_TOP;
                }
                else if (x0Position <= 98)
                {
                    // Left Ball Upgrade rollover
                    if (!gCurrentPinballGame->ballPowerUpLight[0])
                        gCurrentPinballGame->scoreAddedInFrame = SCORE_BALL_UPGRADE_LIGHT_ACTIVATED;

                    gCurrentPinballGame->ballPowerUpLight[0] = TRUE;
                    gCurrentPinballGame->ballCollisionZone = SAPPHIRE_ZONE_LEFT_BALL_UPGRADE_LANE;

                    if (!gCurrentPinballGame->ballPowerUpAnimActive && (gCurrentPinballGame->ballPowerUpLight[1] & gCurrentPinballGame->ballPowerUpLight[2]))
                    {
                        gCurrentPinballGame->ballPowerUpAnimActive = TRUE;
                        gCurrentPinballGame->gBallUpgradeFxTimer = 60;
                        gCurrentPinballGame->scoreAddedInFrame = SCORE_BALL_UPGRADE_ALL_LIT;
                    }
                }
                else if (x0Position <= 118)
                {
                    // Middle Ball Upgrade rollover
                    if (!gCurrentPinballGame->ballPowerUpLight[1])
                        gCurrentPinballGame->scoreAddedInFrame = SCORE_BALL_UPGRADE_LIGHT_ACTIVATED;

                    gCurrentPinballGame->ballPowerUpLight[1] = TRUE;
                    gCurrentPinballGame->ballCollisionZone = SAPPHIRE_ZONE_CENTER_BALL_UPGRADE_LANE;

                    if (!gCurrentPinballGame->ballPowerUpAnimActive && (gCurrentPinballGame->ballPowerUpLight[0] & gCurrentPinballGame->ballPowerUpLight[2]))
                    {
                        gCurrentPinballGame->ballPowerUpAnimActive = TRUE;
                        gCurrentPinballGame->gBallUpgradeFxTimer = 60;
                        gCurrentPinballGame->scoreAddedInFrame = SCORE_BALL_UPGRADE_ALL_LIT;
                    }
                }
                else if (x0Position <= 146)
                {
                    // Right Ball Upgrade rollover
                    if (!gCurrentPinballGame->ballPowerUpLight[2])
                        gCurrentPinballGame->scoreAddedInFrame = SCORE_BALL_UPGRADE_LIGHT_ACTIVATED;

                    gCurrentPinballGame->ballPowerUpLight[2] = TRUE;
                    gCurrentPinballGame->ballCollisionZone = SAPPHIRE_ZONE_RIGHT_BALL_UPGRADE_LANE;

                    if (!gCurrentPinballGame->ballPowerUpAnimActive && (gCurrentPinballGame->ballPowerUpLight[0] & gCurrentPinballGame->ballPowerUpLight[1]))
                    {
                        gCurrentPinballGame->ballPowerUpAnimActive = TRUE;
                        gCurrentPinballGame->gBallUpgradeFxTimer = 60;
                        gCurrentPinballGame->scoreAddedInFrame = SCORE_BALL_UPGRADE_ALL_LIT;
                    }
                }
                else
                {
                    // Get lane upper rollover
                    if (gCurrentPinballGame->ballCollisionZone == SAPPHIRE_ZONE_GET_LANE_BOTTOM)
                    {
                        if (BoardNotInActivityMode
                            && gCurrentPinballGame->catchArrowProgress < 3)
                        {
                            if (gCurrentPinballGame->catchArrowProgress == 0)
                                gCurrentPinballGame->scoreAddedInFrame = SCORE_GET_ARROW_1_LIT;
                            else if (gCurrentPinballGame->catchArrowProgress == 1)
                                gCurrentPinballGame->scoreAddedInFrame = SCORE_GET_ARROW_2_LIT;
                            else
                                gCurrentPinballGame->scoreAddedInFrame = SCORE_GET_ARROW_3_LIT;

                            gCurrentPinballGame->catchArrowProgress++;

                            if (gCurrentPinballGame->chargeFillStage == PIKA_CHARGE_STAGE_FULL_REPORTED)
                                m4aSongNumStart(SE_EVO_GET_ARROW_EARNED);

                            if (gCurrentPinballGame->catchArrowProgress > 1)
                                gCurrentPinballGame->catchProgressFlashing = TRUE;
                        }

                        gCurrentPinballGame->travelRolloverTriggerHitZone = TRAVEL_ROLLOVER_TRIGGER_HIT_ZONE_RIGHT;
                    }

                    gCurrentPinballGame->ballCollisionZone = SAPPHIRE_ZONE_GET_LANE_TOP;
                }
            }
            break;
        case SAPPHIRE_TRIGGER_LOWER_LANE_ROLLOVER:
            x0Position = gCurrentPinballGame->ball->positionQ0.x;
            if (gCurrentPinballGame->boardLayerDepth > 0)
            {
                // Coin ramp lower rollover
                gCurrentPinballGame->ballCollisionZone = SAPPHIRE_ZONE_COIN_LANE_BOTTOM;
            }
            else if (x0Position <= 50)
            {
                // Evo lane lower rollover
                gCurrentPinballGame->ballCollisionZone = SAPPHIRE_ZONE_EVO_LANE_BOTTOM;
            }
            else
            {
                // Get lane lower rollover
                gCurrentPinballGame->ballCollisionZone = SAPPHIRE_ZONE_GET_LANE_BOTTOM;
            }
            break;
        case SAPPHIRE_TRIGGER_HOLE_ROLLOVER:
            if (gCurrentPinballGame->ball->positionQ0.x <= 46)
            {
                // H rollover trigger
                gCurrentPinballGame->ballCollisionZone = SAPPHIRE_ZONE_H_OUTLANE;
                if (!gCurrentPinballGame->holeIndicators[0])
                {
                    gCurrentPinballGame->scoreAddedInFrame = SCORE_HOLE_LIGHT_ACTIVATED;
                    gCurrentPinballGame->holeIndicators[0] = TRUE;
                    if (!gCurrentPinballGame->allHolesLit && (
                        gCurrentPinballGame->holeIndicators[1] &
                        gCurrentPinballGame->holeIndicators[2] &
                        gCurrentPinballGame->holeIndicators[3]))
                    {
                        gCurrentPinballGame->allHolesLit = TRUE;
                        gCurrentPinballGame->allHolesLitBlinkTimer = 126;
                        gCurrentPinballGame->scoreAddedInFrame = SCORE_ALL_HOLE_LIGHTS_LIT;
                    }
                }
            }
            else if (gCurrentPinballGame->ball->positionQ0.x <= 120)
            {
                // O rollover trigger
                gCurrentPinballGame->ballCollisionZone = SAPPHIRE_ZONE_O_INLANE;

                if (!gCurrentPinballGame->holeIndicators[1])
                {
                    gCurrentPinballGame->scoreAddedInFrame = SCORE_HOLE_LIGHT_ACTIVATED;
                    gCurrentPinballGame->holeIndicators[1] = TRUE;
                    if (!gCurrentPinballGame->allHolesLit && (
                        gCurrentPinballGame->holeIndicators[0] &
                        gCurrentPinballGame->holeIndicators[2] &
                        gCurrentPinballGame->holeIndicators[3]))
                    {
                        gCurrentPinballGame->allHolesLit = TRUE;
                        gCurrentPinballGame->allHolesLitBlinkTimer = 126;
                        gCurrentPinballGame->scoreAddedInFrame = SCORE_ALL_HOLE_LIGHTS_LIT;
                    }
                }
            }
            else if (gCurrentPinballGame->ball->positionQ0.x <= 193)
            {
                // L rollover trigger
                gCurrentPinballGame->ballCollisionZone = SAPPHIRE_ZONE_L_INLANE;
                if (!gCurrentPinballGame->holeIndicators[2])
                {
                    gCurrentPinballGame->scoreAddedInFrame = SCORE_HOLE_LIGHT_ACTIVATED;
                    gCurrentPinballGame->holeIndicators[2] = TRUE;

                    if (!gCurrentPinballGame->allHolesLit && (
                        gCurrentPinballGame->holeIndicators[0] &
                        gCurrentPinballGame->holeIndicators[1] &
                        gCurrentPinballGame->holeIndicators[3]))
                    {
                        gCurrentPinballGame->allHolesLit = TRUE;
                        gCurrentPinballGame->allHolesLitBlinkTimer = 126;
                        gCurrentPinballGame->scoreAddedInFrame = SCORE_ALL_HOLE_LIGHTS_LIT;
                    }
                }
            }
            else
            {
                // E rollover trigger
                gCurrentPinballGame->ballCollisionZone = SAPPHIRE_ZONE_E_OUTLANE;
                if (!gCurrentPinballGame->holeIndicators[3])
                {
                    gCurrentPinballGame->scoreAddedInFrame = SCORE_HOLE_LIGHT_ACTIVATED;
                    gCurrentPinballGame->holeIndicators[3] = TRUE;
                    if (!gCurrentPinballGame->allHolesLit && (
                        gCurrentPinballGame->holeIndicators[0] &
                        gCurrentPinballGame->holeIndicators[1] &
                        gCurrentPinballGame->holeIndicators[2]))
                    {
                        gCurrentPinballGame->allHolesLit = TRUE;
                        gCurrentPinballGame->allHolesLitBlinkTimer = 126;
                        gCurrentPinballGame->scoreAddedInFrame = SCORE_ALL_HOLE_LIGHTS_LIT;
                    }
                }
            }
            break;
        case SAPPHIRE_TRIGGER_PIKA_KICKBACK_ROLLOVER_TRIGGER:
            if (gCurrentPinballGame->pikaKickbackTimer == 0)
            {
                if (gCurrentPinballGame->ball->positionQ0.x <= 120)
                    gCurrentPinballGame->outLaneSide = OUTLANE_LEFT;
                else
                    gCurrentPinballGame->outLaneSide = OUTLANE_RIGHT;

                if (gCurrentPinballGame->outLanePikaPosition < PIKA_BOTH_SIDES)
                {
                    if (gCurrentPinballGame->outLanePikaPosition == gCurrentPinballGame->outLaneSide - 1)
                        gCurrentPinballGame->pikaKickbackTimer = 120;
                }
                else
                {
                    gCurrentPinballGame->pikaKickbackTimer = 120;
                }
            }
            break;
        case SAPPHIRE_TRIGGER_PIKA_CHARGE_SPINNER:
            if (gCurrentPinballGame->pikaSpinCooldownTimer == 0)
            {
                absVelY = gCurrentPinballGame->ball->velocity.y;
                gCurrentPinballGame->pikaSpinMomentum = absVelY;
                if (absVelY < 0)
                    absVelY = -absVelY;

                gCurrentPinballGame->pikaChargeTarget = gCurrentPinballGame->pikaChargeTarget + (absVelY / 3);
                if (gCurrentPinballGame->pikaChargeTarget > PIKA_CHARGE_MAX)
                    gCurrentPinballGame->pikaChargeTarget = PIKA_CHARGE_MAX;

                gCurrentPinballGame->pikaSpinCooldownTimer = 20;
            }
            break;
        case SAPPHIRE_TRIGGER_HATCH_MACHINE_ALTERNATING_TRIGGER_TYPE_A:
            if (gCurrentPinballGame->ballCollisionZone != SAPPHIRE_ZONE_HATCH_ALTERNATER_A)
            {
                gCurrentPinballGame->ballCollisionZone = SAPPHIRE_ZONE_HATCH_ALTERNATER_A;
                index = gSapphireTargetBumperIndexMap[gCurrentPinballGame->hatchMachineTriggerCounter];
                gCurrentPinballGame->targetBumperAnimTimers[index] = 10;
                gCurrentPinballGame->hatchMachineTriggerCounter++;

                // Lock camera in place while in hatch machine loop
                if (gCurrentPinballGame->hatchMachineTriggerCounter == 3)
                {
                    memcpy(&gCurrentPinballGame->ballStates[1], &gCurrentPinballGame->ballStates[0], sizeof(*gCurrentPinballGame->ballStates));
                    gCurrentPinballGame->cameraBall = &gCurrentPinballGame->ballStates[1];
                    if (gCurrentPinballGame->hatchMachineActive)
                        gCurrentPinballGame->hatchMachineProgressTickSignaled = TRUE;
                }

                // Release camera when leaving hatch ramp.
                if (gCurrentPinballGame->hatchMachineTriggerCounter == 11)
                    gCurrentPinballGame->cameraBall = gCurrentPinballGame->ballStates;

                modRes = (gCurrentPinballGame->hatchMachineTriggerCounter - 1) % 4;
                gMain.spriteGroups[SG_SAPPHIRE_HATCH_MACHINE_LIGHT_SPARK_FX_BASE + modRes].active = TRUE;
                gCurrentPinballGame->splashEffectFrameIndex[modRes] = 0;
                gCurrentPinballGame->splashEffectFrameTimer[modRes] = 0;
                gCurrentPinballGame->splashEffectPositionIndex[modRes] = gCurrentPinballGame->hatchMachineTriggerCounter - 1;

                if (gCurrentPinballGame->hatchMachineTriggerCounter > 12)
                    gCurrentPinballGame->hatchMachineTriggerCounter = 0;

                // Ensure sufficient speed to make it through the loop.
                if (index == 0 && gCurrentPinballGame->ball->velocity.y > -120)
                    gCurrentPinballGame->ball->velocity.y = -120;

                if (index == 2 && gCurrentPinballGame->ball->velocity.y > -180)
                    gCurrentPinballGame->ball->velocity.y = -180;
            }
            break;
        case SAPPHIRE_TRIGGER_HATCH_MACHINE_ALTERNATING_TRIGGER_TYPE_B:
            if (gCurrentPinballGame->ballCollisionZone != SAPPHIRE_ZONE_HATCH_ALTERNATER_B)
            {
                gCurrentPinballGame->ballCollisionZone = SAPPHIRE_ZONE_HATCH_ALTERNATER_B;
                index = gSapphireTargetBumperIndexMap[gCurrentPinballGame->hatchMachineTriggerCounter];
                gCurrentPinballGame->targetBumperAnimTimers[index] = 10;
                gCurrentPinballGame->hatchMachineTriggerCounter++;

                modRes = (gCurrentPinballGame->hatchMachineTriggerCounter -1) % 4;
                gMain.spriteGroups[SG_SAPPHIRE_HATCH_MACHINE_LIGHT_SPARK_FX_BASE + modRes].active = TRUE;
                gCurrentPinballGame->splashEffectFrameIndex[modRes] = 0;
                gCurrentPinballGame->splashEffectFrameTimer[modRes] = 0;
                gCurrentPinballGame->splashEffectPositionIndex[modRes] = gCurrentPinballGame->hatchMachineTriggerCounter - 1;
                if (index == 1 && gCurrentPinballGame->ball->velocity.y > -150)
                    gCurrentPinballGame->ball->velocity.y = -150;
            }
            break;
        case SAPPHIRE_TRIGGER_PELIPPER_ENTITY_TRIGGER:
            if (gCurrentPinballGame->ball->positionQ0.y < 80)
            {
                if (gCurrentPinballGame->pelipperState == PELIPPER_STATE_WATCHING_RAMP)
                    gCurrentPinballGame->pelipperState = PELIPPER_STATE_OPENED_MOUTH;
            }
            else
            {
                if (gCurrentPinballGame->pelipperState == PELIPPER_STATE_OPENED_MOUTH)
                {
                    gCurrentPinballGame->pelipperState = PELIPPER_STATE_CLOSING_MOUTH;
                    gCurrentPinballGame->pelipperFrameTimer = 0;
                }
            }

            break;
    }
}
