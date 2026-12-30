#include "global.h"
#include "m4a.h"
#include "main.h"
#include "constants/bg_music.h"
#include "constants/board/main_board.h"

// Rom_1 data
extern const u8 gMainBoardPikaSpinner_Gfx[][SIZE_OF_VRAM_PIKA_CHARGE_SPINNER_TILES];

extern const struct SongHeader se_pika_spinner_clack;
extern const struct SongHeader se_pika_full_charge_1_up;


void UpdatePikachuChargeCounter(void)
{
    if (gCurrentPinballGame->pikaChargeTarget != gCurrentPinballGame->pikaChargeProgress)
    {
        gCurrentPinballGame->pikaChargeProgress += 2;
        gCurrentPinballGame->chargeFillStage = gCurrentPinballGame->pikaChargeProgress / PIKA_CHARGE_PER_STAGE;
        gCurrentPinballGame->fullChargeSlideAnimTimer = 80;
        gCurrentPinballGame->chargeIndicatorScaleX = 256;
        gCurrentPinballGame->chargeIndicatorScaleY = 256;
        if (gCurrentPinballGame->chargeFillStage == PIKA_CHARGE_STAGES -1)
            gCurrentPinballGame->chargeFillAnimTimer = 120;

        if (gCurrentPinballGame->chargeFillStage >= PIKA_CHARGE_STAGES)
        {
            gCurrentPinballGame->chargeFillStage = PIKA_CHARGE_STAGES;
            gCurrentPinballGame->fullChargeSlideAnimTimer = 120;
            gCurrentPinballGame->chargeIndicatorScaleX = 256;
            gCurrentPinballGame->chargeIndicatorScaleY = 256;
        }

        if (gCurrentPinballGame->pikaChargeProgress < PIKA_CHARGE_MAX
            && TriggerEvery(8,gCurrentPinballGame->pikaChargeProgress))
        {
            s8 offset = gCurrentPinballGame->pikaChargeProgress / 21;
            m4aSongNumStart(SE_PIKA_CHARGE_DO + offset);
        }

        if (gCurrentPinballGame->pikaChargeTarget <= gCurrentPinballGame->pikaChargeProgress)
        {
            gCurrentPinballGame->pikaChargeProgress = gCurrentPinballGame->pikaChargeTarget;
            if (gCurrentPinballGame->pikaChargeProgress >= PIKA_CHARGE_MAX)
            {
                MPlayStart(&gMPlayInfo_SE1, &se_pika_full_charge_1_up);
                gCurrentPinballGame->scoreAddedInFrame = SCORE_PIKA_FULL_CHARGE;
            }
        }
    }

    if (gCurrentPinballGame->pikaSpinCooldownTimer)
        gCurrentPinballGame->pikaSpinCooldownTimer--;

    if (gCurrentPinballGame->pikaSpinMomentum > 0)
    {
        gCurrentPinballGame->pikaSpinMomentum -= 3;
        if (gCurrentPinballGame->pikaSpinMomentum < 0)
            gCurrentPinballGame->pikaSpinMomentum = 0;

        if (gCurrentPinballGame->pikaSpinFrameCounter < gCurrentPinballGame->pikaSpinPeriod - 1)
        {
            gCurrentPinballGame->pikaSpinFrameCounter++;
        }
        else
        {
            gCurrentPinballGame->pikaSpinFrameCounter = 0;
            MPlayStart(&gMPlayInfo_SE3, &se_pika_spinner_clack);
            gCurrentPinballGame->scoreAddedInFrame = SCORE_PIKA_CHARGE_TICK;
            if (gCurrentPinballGame->chargeFillStage < PIKA_CHARGE_STAGES
                && !gCurrentPinballGame->kickbackFiring)
            {
                gCurrentPinballGame->fullChargeSlideAnimTimer = 80;
                gCurrentPinballGame->chargeIndicatorScaleX = 256;
                gCurrentPinballGame->chargeIndicatorScaleY = 256;
            }
        }

        gCurrentPinballGame->pikaSpinPeriod = (450 - gCurrentPinballGame->pikaSpinMomentum) / 10;
        if (gCurrentPinballGame->pikaSpinPeriod < 5)
            gCurrentPinballGame->pikaSpinPeriod = 5;

        gCurrentPinballGame->pikachuSpinFrame = (gCurrentPinballGame->pikaSpinFrameCounter * 16) / gCurrentPinballGame->pikaSpinPeriod;
    }
    else
    {
        if (gCurrentPinballGame->pikaSpinMomentum < 0)
        {
            gCurrentPinballGame->pikaSpinMomentum += 3;
            if (gCurrentPinballGame->pikaSpinMomentum > 0)
                gCurrentPinballGame->pikaSpinMomentum = 0;

            if (gCurrentPinballGame->pikaSpinFrameCounter < gCurrentPinballGame->pikaSpinPeriod - 1)
            {
                gCurrentPinballGame->pikaSpinFrameCounter++;
            }
            else
            {
                gCurrentPinballGame->pikaSpinFrameCounter = 0;
                MPlayStart(&gMPlayInfo_SE3, &se_pika_spinner_clack);
                gCurrentPinballGame->scoreAddedInFrame = SCORE_PIKA_CHARGE_TICK;
                if (gCurrentPinballGame->chargeFillStage < PIKA_CHARGE_STAGES
                    && !gCurrentPinballGame->kickbackFiring)
                {
                    gCurrentPinballGame->fullChargeSlideAnimTimer = 80;
                    gCurrentPinballGame->chargeIndicatorScaleX = 256;
                    gCurrentPinballGame->chargeIndicatorScaleY = 256;
                }
            }

            gCurrentPinballGame->pikaSpinPeriod = (450 + gCurrentPinballGame->pikaSpinMomentum) / 10;
            if (gCurrentPinballGame->pikaSpinPeriod < 5)
                gCurrentPinballGame->pikaSpinPeriod = 5;

            gCurrentPinballGame->pikachuSpinFrame = (gCurrentPinballGame->pikaSpinFrameCounter * 16) / gCurrentPinballGame->pikaSpinPeriod;
        }
        else
        {
            if (gCurrentPinballGame->pikachuSpinFrame > 0)
            {
                gCurrentPinballGame->pikaSpinFrameCounter++;
                gCurrentPinballGame->pikaSpinFrameCounter %= 40;
                gCurrentPinballGame->pikachuSpinFrame = (gCurrentPinballGame->pikaSpinFrameCounter * 16) / 40;
            }
        }
    }
}

void DrawPikachuSpinner(void)
{
    s16 i;
    struct SpriteGroup *group;
    struct OamDataSimple *oamSimple;
    s16 index;

    index = gCurrentPinballGame->pikachuSpinFrame;
    group = gMain.fieldSpriteGroups[FIELD_SG_PIKA_CHARGING_SPINNER];
    group->baseX = 206 - gCurrentPinballGame->cameraXOffset;
    if (gMain.selectedField == FIELD_RUBY)
        group->baseY = 174 - gCurrentPinballGame->cameraYOffset;
    else
        group->baseY = 154 - gCurrentPinballGame->cameraYOffset;

    if (gCurrentPinballGame->pikachuSpinFrame != gCurrentPinballGame->pikachuSpinPrevFrame)
    {
        gCurrentPinballGame->pikachuSpinPrevFrame = gCurrentPinballGame->pikachuSpinFrame;
        DmaCopy16(3, gMainBoardPikaSpinner_Gfx[index], OBJ_VRAM_ADDR_PIKA_CHARGE_SPINNER_TILES, SIZE_OF_VRAM_PIKA_CHARGE_SPINNER_TILES);
    }

    for (i = 0; i < 4; i++)
    {
        oamSimple = &group->oam[i];
        gOamBuffer[oamSimple->oamId].x = oamSimple->xOffset + group->baseX;
        gOamBuffer[oamSimple->oamId].y = oamSimple->yOffset + group->baseY;
    }
}
