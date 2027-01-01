#include "global.h"
#include "m4a.h"
#include "main.h"
#include "constants/bg_music.h"
#include "constants/board/main_board.h"

// Rom_1 data
extern const u8 gPichuKickbackFx_Gfx[SIZE_OF_VRAM_PIKA_SAVER_KICKBACK_TILES];
extern const u8 gPikachuKickbackFx_Gfx[SIZE_OF_VRAM_PIKA_SAVER_KICKBACK_TILES];
extern const u8 gPikachuSaverTilesGfx[][SIZE_OF_VRAM_PIKA_MON_TILES];
extern const u8 gPichuSaverTilesGfx[SIZE_OF_VRAM_PIKA_MON_TILES];

extern const struct SongHeader se_pikachu_kickback;
extern const struct SongHeader se_pichu_kickback;
extern const struct SongHeader se_pika_no_kickback;

// Rom_2 data
extern const u16 gAngleToDirectionTable[];
extern const u16 gCatchOverlayAnimData[][2];
extern const s16 gPikaSaverAnimFrameTable[100];
extern const s16 gOutlaneCenterXPositions[3];
extern const struct Vector32 gPikaSaverWaypoints[];
extern const s16 gPikaKickbackFiringAnimOamFramesets[28][12];

// TODO: Should potentially be replacable with gMonHatchSpriteGroupGfx[5];
extern const u8 gMonHatchSpriteGroup5_Gfx[];

void UpdateKickbackLogic(void)
{
    s16 outlaneChuteIx;
    s16 j;
    s16 r5;
    s16 oamIx;
    s16 tempY;
    struct SpriteGroup *spriteGroup;
    struct OamDataSimple *oamSimple;
    u16 *dst;
    const u16 *src;

    PichuArrivalSequence();

    if (gCurrentPinballGame->pikaChargeTarget > 167)
    {
        gCurrentPinballGame->pikaSaverTileIndex[0] = gPikaSaverAnimFrameTable[CyclePhase(32,5,gMain.fieldFrameCount)];
        if (gCurrentPinballGame->outLanePikaPosition == PIKA_BOTH_SIDES)
            gCurrentPinballGame->pikaSaverTileIndex[1] = gCurrentPinballGame->pikaSaverTileIndex[0] + 6;
        else
            gCurrentPinballGame->pikaSaverTileIndex[1] = gCurrentPinballGame->pikaSaverTileIndex[0];
    }
    else
    {
        gCurrentPinballGame->pikaSaverTileIndex[0] = ToggleEvery(25, gMain.fieldFrameCount);
        if (gCurrentPinballGame->outLanePikaPosition == PIKA_BOTH_SIDES)
            gCurrentPinballGame->pikaSaverTileIndex[1] = gCurrentPinballGame->pikaSaverTileIndex[0] + 9;
        else
            gCurrentPinballGame->pikaSaverTileIndex[1] = gCurrentPinballGame->pikaSaverTileIndex[0];
    }

    if (gCurrentPinballGame->outLanePikaPosition == PIKA_BOTH_SIDES)
    {
        gCurrentPinballGame->kickbackOccupied[0] = TRUE;
        gCurrentPinballGame->kickbackOccupied[1] = TRUE;
    }
    else
    {
        gCurrentPinballGame->kickbackOccupied[0 + gCurrentPinballGame->outLanePikaPosition] = TRUE;
        gCurrentPinballGame->kickbackOccupied[1 - gCurrentPinballGame->outLanePikaPosition] = FALSE;
    }

    if (gCurrentPinballGame->pikaKickbackTimer != 0)
    {
        if (gCurrentPinballGame->pikaKickbackTimer == 120
            && gCurrentPinballGame->kickbackOccupied[gCurrentPinballGame->outLaneSide - 1])
        {
            if (gCurrentPinballGame->pikaChargeTarget > 167)
            {
                gCurrentPinballGame->ballPhysicsState = BALL_PHYSICS_MANUAL;
                gCurrentPinballGame->kickbackFiring = TRUE;
                gCurrentPinballGame->kickbackAnimProgress = 120;
                gCurrentPinballGame->kickbackAnimDuration = 120;
                gCurrentPinballGame->kickbackLaunchTimer = gCurrentPinballGame->kickbackAnimProgress;
                gCurrentPinballGame->ballUpgradeTimerPaused = TRUE;
                gCurrentPinballGame->kickbackAnimFrameTimer = 0;
                gCurrentPinballGame->kickbackFrameId = 0;

                if (gCurrentPinballGame->outLanePikaPosition != PIKA_BOTH_SIDES)
                {
                    gCurrentPinballGame->pikaChargeTarget = 0;
                    gCurrentPinballGame->pikaChargeProgress = 0;
                    gCurrentPinballGame->prevChargeFillStage = PIKA_CHARGE_STAGE_EMPTY;
                    gCurrentPinballGame->chargeFillStage = PIKA_CHARGE_STAGE_EMPTY;
                    gCurrentPinballGame->chargeIndicatorXOffset = 0;
                    gCurrentPinballGame->chargeIndicatorYOffset = -4;
                    gCurrentPinballGame->chargeIndicatorScaleX = 256;
                    gCurrentPinballGame->chargeIndicatorScaleY = 256;
                    gCurrentPinballGame->chargeFillAnimTimer = 0;
                    gCurrentPinballGame->fullChargeSlideAnimTimer = 0;
                }

                gCurrentPinballGame->kickbackBallHoverPos = gCurrentPinballGame->ball->positionQ1;
                gCurrentPinballGame->scoreAddedInFrame = SCORE_PIKA_KICKBACK_FIRED;

                if (gCurrentPinballGame->bonusPikaSaverCount <= 98)
                    gCurrentPinballGame->bonusPikaSaverCount++;
            }
            else
            {
                gCurrentPinballGame->pikaKickbackTimer = 60;
                MPlayStart(&gMPlayInfo_SE1, &se_pika_no_kickback);
            }

            outlaneChuteIx = gCurrentPinballGame->outLaneSide - 1;

            if (gCurrentPinballGame->outLanePikaPosition == PIKA_BOTH_SIDES)
                gCurrentPinballGame->pikaSaverTileIndex[outlaneChuteIx] = (outlaneChuteIx) * 7 + 2;
            else
                gCurrentPinballGame->pikaSaverTileIndex[outlaneChuteIx] = 2;

            DmaCopy16(3, gPikachuSaverTilesGfx[gCurrentPinballGame->pikaSaverTileIndex[outlaneChuteIx]], OBJ_VRAM_ADDR_PIKA_MON_AT_LEFT_SIDE_TILES + outlaneChuteIx * SIZE_OF_VRAM_PIKA_MON_TILES, SIZE_OF_VRAM_PIKA_MON_TILES);
        }

        if (gCurrentPinballGame->outLanePikaPosition == PIKA_BOTH_SIDES)
            gCurrentPinballGame->pikaSaverTileIndex[gCurrentPinballGame->outLaneSide - 1] = (gCurrentPinballGame->outLaneSide - 1) * 7 + 2;
        else
            gCurrentPinballGame->pikaSaverTileIndex[gCurrentPinballGame->outLaneSide - 1] = 2;

        gCurrentPinballGame->pikaKickbackTimer--;
    }

    if (gCurrentPinballGame->kickbackFiring)
    {
        if (gCurrentPinballGame->kickbackLaunchTimer > 1)
        {
            r5 = (gCurrentPinballGame->kickbackAnimProgress * 0x10000) / 10;
            gCurrentPinballGame->kickbackLaunchTimer--;
            if (gCurrentPinballGame->kickbackAnimProgress != 0)
            {
                gCurrentPinballGame->kickbackAnimProgress--;
                if (gCurrentPinballGame->kickbackAnimProgress == 40 && gCurrentPinballGame->kickbackLaunchTimer > 40)
                {
                    gCurrentPinballGame->kickbackAnimProgress = 60;
                }
            }
            if (gCurrentPinballGame->kickbackLaunchTimer == 116)
            {
                if (gCurrentPinballGame->activeFxType)
                    gCurrentPinballGame->kickbackLaunchTimer = 120;
                else
                {
                    gCurrentPinballGame->activeFxType = FX_PIKA_KICKBACK_FIRING;
                    if (gCurrentPinballGame->outLanePikaPosition == PIKA_BOTH_SIDES)
                    {
                        if (gCurrentPinballGame->outLaneSide == 1)
                            MPlayStart(&gMPlayInfo_SE1, &se_pikachu_kickback);
                        else
                            MPlayStart(&gMPlayInfo_SE1, &se_pichu_kickback);
                        m4aMPlayVolumeControl(&gMPlayInfo_BGM, 0xFFFF, 0x40);
                    }
                    else
                    {
                        MPlayStart(&gMPlayInfo_SE1, &se_pikachu_kickback);
                        m4aMPlayVolumeControl(&gMPlayInfo_BGM, 0xFFFF, 0x40);
                    }
                }
            }
            if (gCurrentPinballGame->kickbackLaunchTimer == 115 && gCurrentPinballGame->activeFxType == 1)
                m4aMPlayVolumeControl(&gMPlayInfo_SE1, 0xFFFF, 0x200);

            // used for the horizontal 'floaty' movement when electric builds pre-launch.
            gCurrentPinballGame->ball->positionQ1.x =
                gCurrentPinballGame->kickbackBallHoverPos.x + MulSin(6, r5) +
                ((gOutlaneCenterXPositions[gCurrentPinballGame->outLaneSide - 1] * 2 - gCurrentPinballGame->kickbackBallHoverPos.x) * (gCurrentPinballGame->kickbackAnimDuration - gCurrentPinballGame->kickbackAnimProgress)) / gCurrentPinballGame->kickbackAnimDuration;

            tempY = ((gCurrentPinballGame->kickbackAnimDuration - gCurrentPinballGame->kickbackAnimProgress) * 40) / gCurrentPinballGame->kickbackAnimDuration;
            gCurrentPinballGame->ball->positionQ1.y = gCurrentPinballGame->kickbackBallHoverPos.y - tempY;

            gCurrentPinballGame->ball->positionQ8.x = gCurrentPinballGame->ball->positionQ1.x * 128;
            gCurrentPinballGame->ball->positionQ8.y = gCurrentPinballGame->ball->positionQ1.y * 128;
        }
        else if (gCurrentPinballGame->kickbackLaunchTimer == 1)
        {
            gCurrentPinballGame->ball->positionQ1.x = gOutlaneCenterXPositions[gCurrentPinballGame->outLaneSide - 1] * 2;
            gCurrentPinballGame->ball->positionQ1.y = 702;
            gCurrentPinballGame->ball->positionQ8.x = gCurrentPinballGame->ball->positionQ1.x * 128;
            gCurrentPinballGame->ball->positionQ8.y = gCurrentPinballGame->ball->positionQ1.y * 128;
            gCurrentPinballGame->ball->velocity.x = 0;
            // fly me to the moon
            gCurrentPinballGame->ball->velocity.y = -300;
            m4aSongNumStart(SE_KICKBACK_THUNDERWAVE);
            gCurrentPinballGame->kickbackLaunchTimer = 0;
            gCurrentPinballGame->ballPhysicsState = BALL_PHYSICS_NORMAL;
            gCurrentPinballGame->ballUpgradeTimerPaused = FALSE;
            gCurrentPinballGame->holeIndicators[(gCurrentPinballGame->outLaneSide - 1) * 3] = 1;

            if (!gCurrentPinballGame->allHolesLit &&
                (gCurrentPinballGame->holeIndicators[0] &
                 gCurrentPinballGame->holeIndicators[1] &
                 gCurrentPinballGame->holeIndicators[2] &
                 gCurrentPinballGame->holeIndicators[3]))
            {
                gCurrentPinballGame->allHolesLit = TRUE;
                gCurrentPinballGame->allHolesLitBlinkTimer = 126;
                gCurrentPinballGame->scoreAddedInFrame = SCORE_ALL_HOLE_LIGHTS_LIT;
            }

            PlayRumble(11);
        }

        if (gCurrentPinballGame->kickbackLaunchTimer >= 100)
        {
            if (gCurrentPinballGame->outLanePikaPosition == PIKA_BOTH_SIDES)
                gCurrentPinballGame->pikaSaverTileIndex[gCurrentPinballGame->outLaneSide - 1] = (gCurrentPinballGame->outLaneSide - 1) * 7 + 2;
            else
                gCurrentPinballGame->pikaSaverTileIndex[gCurrentPinballGame->outLaneSide - 1] = 2;

            if (gCurrentPinballGame->kickbackLaunchTimer == 100)
            {
                gMain.fieldSpriteGroups[FIELD_SG_PIKA_KICKBACK_LAUNCH_FX]->active = TRUE;

                if (gCurrentPinballGame->outLanePikaPosition == PIKA_BOTH_SIDES
                    && gCurrentPinballGame->outLaneSide == OUTLANE_RIGHT)
                {
                    DmaCopy16(3, gPichuKickbackFx_Gfx, OBJ_VRAM_ADDR_FX_BASE, SIZE_OF_VRAM_PIKA_SAVER_KICKBACK_TILES);
                }
                else
                {
                    DmaCopy16(3, gPikachuKickbackFx_Gfx, OBJ_VRAM_ADDR_FX_BASE, SIZE_OF_VRAM_PIKA_SAVER_KICKBACK_TILES);
                }
            }
        }
        else
        {
            if (gCatchOverlayAnimData[gCurrentPinballGame->kickbackFrameId][1] > gCurrentPinballGame->kickbackAnimFrameTimer)
                gCurrentPinballGame->kickbackAnimFrameTimer++;
            else
            {
                gCurrentPinballGame->kickbackAnimFrameTimer = 0;
                gCurrentPinballGame->kickbackFrameId++;

                if (gCurrentPinballGame->kickbackFrameId == 23)
                {
                    m4aSongNumStop(SE_KICKBACK_THUNDERWAVE);
                    m4aMPlayVolumeControl(&gMPlayInfo_BGM, 0xFFFF, 0x100);
                }

                if (gCurrentPinballGame->kickbackFrameId > 25)
                {
                    gCurrentPinballGame->kickbackFrameId = 25;
                    gCurrentPinballGame->kickbackFiring = FALSE;
                    gMain.fieldSpriteGroups[FIELD_SG_PIKA_KICKBACK_LAUNCH_FX]->active = FALSE;
                    gCurrentPinballGame->activeFxType = FX_NONE;

                    outlaneChuteIx = gCurrentPinballGame->outLaneSide - 1;
                    if (gCurrentPinballGame->outLanePikaPosition == PIKA_BOTH_SIDES)
                        gCurrentPinballGame->pikaSaverTileIndex[outlaneChuteIx] = outlaneChuteIx * 9;
                    else
                        gCurrentPinballGame->pikaSaverTileIndex[outlaneChuteIx] = 0;

                    DmaCopy16(3, gPikachuSaverTilesGfx[gCurrentPinballGame->pikaSaverTileIndex[outlaneChuteIx]], OBJ_VRAM_ADDR_PIKA_MON_AT_LEFT_SIDE_TILES + outlaneChuteIx * SIZE_OF_VRAM_PIKA_MON_TILES, SIZE_OF_VRAM_PIKA_MON_TILES);
                }
            }

            if (gCurrentPinballGame->kickbackFrameId >= 17 && gCurrentPinballGame->kickbackFrameId <= 23)
            {
                if ((gMain.systemFrameCount & 3) >> 1)
                    gCurrentPinballGame->cameraBaseX = -3;
                else
                    gCurrentPinballGame->cameraBaseX = 3;
            }

            oamIx = gCatchOverlayAnimData[gCurrentPinballGame->kickbackFrameId][0];
            outlaneChuteIx = gCurrentPinballGame->outLaneSide - 1;

            spriteGroup = gMain.fieldSpriteGroups[FIELD_SG_PIKA_KICKBACK_LAUNCH_FX];
            spriteGroup->baseX = (outlaneChuteIx * 177) - (gCurrentPinballGame->cameraXOffset - 16);
            if (gCurrentPinballGame->kickbackFiring)
            {
                spriteGroup->baseY = 380 - gCurrentPinballGame->cameraYOffset;
                gCurrentPinballGame->kickbackOccupied[outlaneChuteIx] = FALSE;
            }
            else
            {
                spriteGroup->baseY = 180;
                gCurrentPinballGame->kickbackOccupied[outlaneChuteIx] = TRUE;
            }

            for (j = 0; j < 4; j++)
            {
                oamSimple = &spriteGroup->oam[j];
                dst = (u16 *)&gOamBuffer[oamSimple->oamId];
                *dst++ = gPikaKickbackFiringAnimOamFramesets[oamIx][j * 3 + 0];
                *dst++ = gPikaKickbackFiringAnimOamFramesets[oamIx][j * 3 + 1];
                *dst++ = gPikaKickbackFiringAnimOamFramesets[oamIx][j * 3 + 2];

                gOamBuffer[oamSimple->oamId].x += spriteGroup->baseX;
                gOamBuffer[oamSimple->oamId].y += spriteGroup->baseY;
            }
        }
    }
    spriteGroup = gMain.fieldSpriteGroups[FIELD_SG_PIKACHU_KICKBACK];

    if (spriteGroup->active)
    {
        for (outlaneChuteIx = 0; outlaneChuteIx <= 1; outlaneChuteIx++)
        {
            spriteGroup = gMain.fieldSpriteGroups[FIELD_SG_PIKACHU_KICKBACK + outlaneChuteIx];
            spriteGroup->baseX = (outlaneChuteIx * 177) - (gCurrentPinballGame->cameraXOffset - 16);
            if (gCurrentPinballGame->kickbackOccupied[outlaneChuteIx])
            {
                if (TriggerEvery(5,gMain.fieldFrameCount))
                {
                    DmaCopy16(3, gPikachuSaverTilesGfx[gCurrentPinballGame->pikaSaverTileIndex[outlaneChuteIx]], OBJ_VRAM_ADDR_PIKA_MON_AT_LEFT_SIDE_TILES + outlaneChuteIx * SIZE_OF_VRAM_PIKA_MON_TILES, SIZE_OF_VRAM_PIKA_MON_TILES);
                }

                tempY = 380 - gCurrentPinballGame->cameraYOffset;
                spriteGroup->baseY = tempY;
            }
            else
                spriteGroup->baseY = 200;

            for (j = 0; j <= 1; j++)
            {
                oamSimple = &spriteGroup->oam[j];

                gOamBuffer[oamSimple->oamId].x = oamSimple->xOffset + spriteGroup->baseX;
                gOamBuffer[oamSimple->oamId].y = oamSimple->yOffset + spriteGroup->baseY;
            }
        }
    }
}

void PichuArrivalSequence(void)
{
    s16 i;
    struct SpriteGroup *group;
    struct OamDataSimple *oamSimple;
    struct Vector32 tempVec;
    struct Vector32 tempVec2;
    u16 angle;
    int xx, yy;
    int squaredDistance;
    s16 monWalkDirectionFrameIx;

    group = gMain.fieldSpriteGroups[FIELD_SG_HATCH_MON_ENTITY];
    if (gCurrentPinballGame->pichuEntranceTimer == 0)
        return;

    if (gCurrentPinballGame->pichuEntranceTimer == 800)
    {
        group->active = TRUE;
        if (gCurrentPinballGame->pichuWalkMode == 1)
        {
            //Start entrance
            gCurrentPinballGame->walkMonXPos = 1090;
            gCurrentPinballGame->walkMonYPos = 4680;
            gCurrentPinballGame->creatureWaypointIndex = 0;
        }
        else
        {
            //Start exit
            gCurrentPinballGame->walkMonXPos = 2000;
            gCurrentPinballGame->walkMonYPos = 3820;
            gCurrentPinballGame->creatureWaypointIndex = 4;
        }
    }
    else
    {
        if (gCurrentPinballGame->pichuEntranceTimer == 799)
        {
            if (gCurrentPinballGame->pichuWalkMode != 1)
            {
                DmaCopy16(3, gPikachuSaverTilesGfx, OBJ_VRAM_ADDR_PIKA_MON_AT_RIGHT_SIDE_TILES, SIZE_OF_VRAM_PIKA_MON_TILES);
            }
        }
        tempVec.x = gPikaSaverWaypoints[gCurrentPinballGame->creatureWaypointIndex].x - 120 - gCurrentPinballGame->walkMonXPos;
        tempVec.y = gPikaSaverWaypoints[gCurrentPinballGame->creatureWaypointIndex].y - 160 - gCurrentPinballGame->walkMonYPos;
        xx = tempVec.x * tempVec.x;
        yy = tempVec.y * tempVec.y;
        squaredDistance = xx + yy;
        angle = ArcTan2(tempVec.x, -tempVec.y);
        tempVec2.x = MulCos(7, angle);
        tempVec2.y = MulSin(-7, angle);
        monWalkDirectionFrameIx = gAngleToDirectionTable[angle / BAM_EIGHTH_TURN] + CyclePhase(3,8,gMain.systemFrameCount);
        gCurrentPinballGame->walkMonXPos += tempVec2.x;
        gCurrentPinballGame->walkMonYPos += tempVec2.y;
        if (group->active)
        {
            group->baseX = gCurrentPinballGame->walkMonXPos / 10 - gCurrentPinballGame->cameraXOffset;
            group->baseY = gCurrentPinballGame->walkMonYPos / 10 - gCurrentPinballGame->cameraYOffset;
            if (group->baseY > 180)
                group->baseY = 180;
            else if (group->baseY < -30)
                group->baseY = -30;

            //Load Pichu's hatch wandering mon sprite, for the direction he's moving
            DmaCopy16(3, gMonHatchSpriteGroup5_Gfx + (monWalkDirectionFrameIx + 30) * 0x120 , OBJ_VRAM_ADDR_HATCH_MON_ENTITY_TILES, SIZE_OF_VRAM_HATCH_MON_ENTITY_TILES);
            for (i = 0; i < 4; i++)
            {
                oamSimple = &group->oam[i];
                gOamBuffer[oamSimple->oamId].priority = 1;
                gOamBuffer[oamSimple->oamId].paletteNum = PAL_IX_3;
                gOamBuffer[oamSimple->oamId].x = oamSimple->xOffset + group->baseX;
                gOamBuffer[oamSimple->oamId].y = oamSimple->yOffset + group->baseY;
            }
        }
        if (squaredDistance < 2500)
        {
            gCurrentPinballGame->creatureWaypointIndex++;
            if (gCurrentPinballGame->pichuWalkMode == 1)
            {
                if (gCurrentPinballGame->creatureWaypointIndex == 4)
                {
                    DmaCopy16(3, gPichuSaverTilesGfx, OBJ_VRAM_ADDR_PIKA_MON_AT_RIGHT_SIDE_TILES, SIZE_OF_VRAM_PIKA_MON_TILES);
                    gCurrentPinballGame->outLanePikaPosition = PIKA_BOTH_SIDES;
                    gMain.fieldSpriteGroups[FIELD_SG_HATCH_MON_ENTITY]->active = FALSE;
                    gCurrentPinballGame->pichuEntranceTimer = 1;
                    m4aSongNumStart(SE_PICHU_IN_POSITION_CHIRP);
                }
            }
            else if (gCurrentPinballGame->creatureWaypointIndex == 7)
            {
                gMain.fieldSpriteGroups[FIELD_SG_HATCH_MON_ENTITY]->active = FALSE;
                gCurrentPinballGame->pichuEntranceTimer = 1;
            }
        }
    }

    gCurrentPinballGame->pichuEntranceTimer--;
}
