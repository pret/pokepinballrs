#include "global.h"
#include "m4a.h"
#include "main.h"
#include "constants/bg_music.h"
#include "constants/score.h"
#include "constants/board/main_board.h"

#define TIMER_TEXT_YELLOW_UNDER_TIME TICKS_FOR_TIME(0,30)
#define TIMER_TEXT_RED_UNDER_TIME TICKS_FOR_TIME(0,15)
#define TIMER_CHAR_COUNT 4

#define HUD_BASE_TILE 864

// Rom_1 data
extern const Palette gTimer_Default_Pal;

// Rom_2 data
extern const Palette gTimer_Warning_Pal;
extern const Palette gTimer_Slow_Pal;

void InitFrameProcess8_HudUpdate_AllBoards(void)
{
    UpdateFrameProcess8_HudUpdate_AllBoards();
}

#define DIGIT_TILE_BASE_IX 5
#define DIGIT_TILE_WITH_COMMA_OFFSET (14 + DIGIT_TILE_BASE_IX)

#define HUD_BASE_TILE 864
#define TILEMAP_BUFFER_DIGIT_TILE(tileIx) TILEMAP_BUFFER_VALUE(PAL_IX_HUD, HUD_BASE_TILE + (tileIx + DIGIT_TILE_BASE_IX) * 2)

void UpdateFrameProcess8_HudUpdate_AllBoards(void)
{
    s16 i, j;
    s16 displayDigit[12];
    u32 value;

    #define TILEMAP_BUFFER_DIGIT_TILE(tileIx) TILEMAP_BUFFER_VALUE(PAL_IX_HUD, HUD_BASE_TILE + (tileIx + DIGIT_TILE_BASE_IX) * 2)

    ProcessEventTimer();
    gCurrentPinballGame->scoreAdditionAccumulator += (gCurrentPinballGame->ballUpgradeType + 1) * gCurrentPinballGame->scoreAddedInFrame;
    if (gCurrentPinballGame->scoreCounterAnimationEnabled)
    {
        if (gCurrentPinballGame->newButtonActions[PINBALL_INPUT_RIGHT_FLIPPER]
            || JOY_NEW(A_BUTTON))
        {
            gCurrentPinballGame->scoreLo += gCurrentPinballGame->scoreAdditionAccumulator;
            gCurrentPinballGame->scoreAdditionAccumulator = 0;
            gCurrentPinballGame->scoreCounterAnimationEnabled = FALSE;
            gCurrentPinballGame->scoreAddStepSize = SCORE_STEP_DEFAULT;
        }

        if (TriggerEvery(2,gMain.systemFrameCount))
        {
            if (gCurrentPinballGame->scoreAdditionAccumulator)
            {
                if (gCurrentPinballGame->scoreAdditionAccumulator <= gCurrentPinballGame->scoreAddStepSize)
                {
                    gCurrentPinballGame->scoreLo += gCurrentPinballGame->scoreAdditionAccumulator;
                    gCurrentPinballGame->scoreAdditionAccumulator = 0;
                    gCurrentPinballGame->scoreCounterAnimationEnabled = FALSE;
                    gCurrentPinballGame->scoreAddStepSize = SCORE_STEP_DEFAULT;
                }
                else
                {
                    gCurrentPinballGame->scoreLo += gCurrentPinballGame->scoreAddStepSize;
                    gCurrentPinballGame->scoreAdditionAccumulator -= gCurrentPinballGame->scoreAddStepSize;
                    m4aSongNumStart(SE_BONUS_SCORE_TALLIED);
                }
            }
        }
    }
    else
    {
        gCurrentPinballGame->scoreLo += gCurrentPinballGame->scoreAdditionAccumulator;
        gCurrentPinballGame->scoreAdditionAccumulator = 0;
    }

    if (gCurrentPinballGame->scoreLo / SCORE_HI_STEP != 0)
    {
        if (gCurrentPinballGame->scoreHi < SCORE_HIGH_MAX)
        {
            gCurrentPinballGame->scoreHi++;
            gCurrentPinballGame->scoreLo -= SCORE_HI_STEP;
        }
        else
        {
            gCurrentPinballGame->scoreHi = SCORE_HIGH_MAX;
            gCurrentPinballGame->scoreLo = SCORE_LO_MAX;
        }
    }

    gCurrentPinballGame->scoreAddedInFrame = 0;

    value = gCurrentPinballGame->scoreHi;
    displayDigit[0] = DIGIT_1K(value) + DIGIT_TILE_BASE_IX;
    displayDigit[1] = DIGIT_100S(value) + DIGIT_TILE_BASE_IX;
    displayDigit[2] = DIGIT_10S(value) + DIGIT_TILE_WITH_COMMA_OFFSET;
    displayDigit[3] = DIGIT_1S(value) + DIGIT_TILE_BASE_IX;

    value = gCurrentPinballGame->scoreLo;
    displayDigit[4] = LEAD_DIGIT_10M(value) + DIGIT_TILE_BASE_IX;
    displayDigit[5] = DIGIT_1M(value) + DIGIT_TILE_WITH_COMMA_OFFSET;
    displayDigit[6] = DIGIT_100K(value) + DIGIT_TILE_BASE_IX;
    displayDigit[7] = DIGIT_10K(value) + DIGIT_TILE_BASE_IX;
    displayDigit[8] = DIGIT_1K(value) + DIGIT_TILE_WITH_COMMA_OFFSET;
    displayDigit[9] = DIGIT_100S(value) + DIGIT_TILE_BASE_IX;
    displayDigit[10] = DIGIT_10S(value) + DIGIT_TILE_BASE_IX;
    displayDigit[11] = DIGIT_1S(value) + DIGIT_TILE_BASE_IX;

    // leading space
    for (i = 0; i < 5; i++)
    {
        if (displayDigit[i] == DIGIT_TILE_BASE_IX || displayDigit[i] == DIGIT_TILE_WITH_COMMA_OFFSET)
            displayDigit[i] = 30; // blank tile
        else
            break;
    }
    for (j = i; j < 12; j++)
    {
        gBG0TilemapBuffer[TILEMAP_U16_OUTPUT_ADDR_IX(62,1) + (j - i)] = TILEMAP_BUFFER_VALUE(PAL_IX_HUD, HUD_BASE_TILE + displayDigit[j] * 2);
        gBG0TilemapBuffer[TILEMAP_U16_OUTPUT_ADDR_IX(63,1) + (j - i)] = TILEMAP_BUFFER_VALUE(PAL_IX_HUD, HUD_BASE_TILE + displayDigit[j] * 2 + 1);
    }

    if (gCurrentPinballGame->caughtMonCount > MAX_CAUGHT_MON_TRACKED)
        gCurrentPinballGame->caughtMonCount = MAX_CAUGHT_MON_TRACKED;

    displayDigit[2] = LEAD_DIGIT_100S(gCurrentPinballGame->caughtMonCount);
    displayDigit[1] = DIGIT_10S(gCurrentPinballGame->caughtMonCount);
    displayDigit[0] = DIGIT_1S(gCurrentPinballGame->caughtMonCount);
    gBG0TilemapBuffer[TILEMAP_U16_OUTPUT_ADDR_IX(62,17)] = TILEMAP_BUFFER_VALUE(PAL_IX_HUD, 894);
    gBG0TilemapBuffer[TILEMAP_U16_OUTPUT_ADDR_IX(63,17)] = TILEMAP_BUFFER_VALUE(PAL_IX_HUD, 895);
    gBG0TilemapBuffer[TILEMAP_U16_OUTPUT_ADDR_IX(62,18)] = TILEMAP_BUFFER_DIGIT_TILE(displayDigit[2]);
    gBG0TilemapBuffer[TILEMAP_U16_OUTPUT_ADDR_IX(63,18)] = TILEMAP_BUFFER_DIGIT_TILE(displayDigit[2]) +1;
    gBG0TilemapBuffer[TILEMAP_U16_OUTPUT_ADDR_IX(62,19)] = TILEMAP_BUFFER_DIGIT_TILE(displayDigit[1]);
    gBG0TilemapBuffer[TILEMAP_U16_OUTPUT_ADDR_IX(63,19)] = TILEMAP_BUFFER_DIGIT_TILE(displayDigit[1]) +1;
    gBG0TilemapBuffer[TILEMAP_U16_OUTPUT_ADDR_IX(62,20)] = TILEMAP_BUFFER_DIGIT_TILE(displayDigit[0]);
    gBG0TilemapBuffer[TILEMAP_U16_OUTPUT_ADDR_IX(63,20)] = TILEMAP_BUFFER_DIGIT_TILE(displayDigit[0]) +1;

    if (gCurrentPinballGame->coins > MAX_COINS)
        gCurrentPinballGame->coins = MAX_COINS;
    displayDigit[1] = LEAD_DIGIT_10S(gCurrentPinballGame->coins);
    displayDigit[0] = DIGIT_1S(gCurrentPinballGame->coins);
    gBG0TilemapBuffer[TILEMAP_U16_OUTPUT_ADDR_IX(62,22)] = TILEMAP_BUFFER_VALUE(PAL_IX_HUD, 924);
    gBG0TilemapBuffer[TILEMAP_U16_OUTPUT_ADDR_IX(63,22)] = TILEMAP_BUFFER_VALUE(PAL_IX_HUD, 925);
    gBG0TilemapBuffer[TILEMAP_U16_OUTPUT_ADDR_IX(62,23)] = TILEMAP_BUFFER_DIGIT_TILE(displayDigit[1]);
    gBG0TilemapBuffer[TILEMAP_U16_OUTPUT_ADDR_IX(63,23)] = TILEMAP_BUFFER_DIGIT_TILE(displayDigit[1]) +1;
    gBG0TilemapBuffer[TILEMAP_U16_OUTPUT_ADDR_IX(62,24)] = TILEMAP_BUFFER_DIGIT_TILE(displayDigit[0]);
    gBG0TilemapBuffer[TILEMAP_U16_OUTPUT_ADDR_IX(63,24)] = TILEMAP_BUFFER_DIGIT_TILE(displayDigit[0]) +1;

    if (gCurrentPinballGame->numLives > MAX_LIVES)
        gCurrentPinballGame->numLives = MAX_LIVES;
    gBG0TilemapBuffer[TILEMAP_U16_OUTPUT_ADDR_IX(62,26)] = TILEMAP_BUFFER_VALUE(PAL_IX_HUD, 896);
    gBG0TilemapBuffer[TILEMAP_U16_OUTPUT_ADDR_IX(63,26)] = TILEMAP_BUFFER_VALUE(PAL_IX_HUD, 897);
    gBG0TilemapBuffer[TILEMAP_U16_OUTPUT_ADDR_IX(62,27)] = TILEMAP_BUFFER_DIGIT_TILE(gCurrentPinballGame->numLives);gBG0TilemapBuffer[TILEMAP_U16_OUTPUT_ADDR_IX(63,27)] = TILEMAP_BUFFER_DIGIT_TILE(gCurrentPinballGame->numLives) +1;

    if (gCurrentPinballGame->chargeFillStage == PIKA_CHARGE_STAGE_FULL_REPORTED)
    {
        if (gCurrentPinballGame->fullChargeIndicatorBlinkTimer & 0x8)
        {
            gBG0TilemapBuffer[TILEMAP_U16_OUTPUT_ADDR_IX(62,29)] = TILEMAP_BUFFER_VALUE(PAL_IX_HUD, 922);
            gBG0TilemapBuffer[TILEMAP_U16_OUTPUT_ADDR_IX(63,29)] = TILEMAP_BUFFER_VALUE(PAL_IX_HUD, 923);
        }
        else
        {
            gBG0TilemapBuffer[TILEMAP_U16_OUTPUT_ADDR_IX(62,29)] = TILEMAP_BUFFER_VALUE(PAL_IX_HUD, 898);
            gBG0TilemapBuffer[TILEMAP_U16_OUTPUT_ADDR_IX(63,29)] = TILEMAP_BUFFER_VALUE(PAL_IX_HUD, 899);
        }

        if (gCurrentPinballGame->fullChargeIndicatorBlinkTimer)
            gCurrentPinballGame->fullChargeIndicatorBlinkTimer--;
    }
    else
    {
        gBG0TilemapBuffer[TILEMAP_U16_OUTPUT_ADDR_IX(62,29)] = TILEMAP_BUFFER_VALUE(PAL_IX_HUD, 926);
        gBG0TilemapBuffer[TILEMAP_U16_OUTPUT_ADDR_IX(63,29)] = TILEMAP_BUFFER_VALUE(PAL_IX_HUD, 927);
    }

    DmaCopy16(3, &gBG0TilemapBuffer[TILEMAP_U16_OUTPUT_ADDR_IX(62,0)], BG_VRAM_ADDR_HUD_TILEMAP_DATA, SIZE_OF_VRAM_HUD_TILEMAP_DATA);
}

void ProcessEventTimer(void)
{
    s16 i;
    s16 timerDisplayChar[TIMER_CHAR_COUNT];
    s16 var2;

    if (gCurrentPinballGame->eventTimerType == EVENT_TIMER_MODE_NONE)
        return;

    if (gCurrentPinballGame->eventTimer == 0)
        return;

    if (gCurrentPinballGame->eventTimerType == EVENT_TIMER_MODE_RUNNING
        && gMain.modeChangeFlags == MODE_CHANGE_NONE)
        gCurrentPinballGame->eventTimer--;

    //Timer minutes
    timerDisplayChar[0] = gCurrentPinballGame->eventTimer / TICKS_FOR_TIME(1,0);
    var2 = gCurrentPinballGame->eventTimer % TICKS_FOR_TIME(1,0);
    //Timer colon
    timerDisplayChar[1] = 10;
    //Timer Secs
    timerDisplayChar[2] = var2 / TICKS_FOR_TIME(0,10);
    var2 %= TICKS_FOR_TIME(0,10);
    timerDisplayChar[3] = var2 / TICKS_FOR_TIME(0,1);
    if (gCurrentPinballGame->eventTimerType == EVENT_TIMER_MODE_COMPLETED)
    {
        for (i = 0; i < TIMER_CHAR_COUNT; i++)
        {
            gBG0TilemapBuffer[TILEMAP_U16_OUTPUT_ADDR_IX(11,25) + i] = TILEMAP_BLANK_TILE;
            gBG0TilemapBuffer[TILEMAP_U16_OUTPUT_ADDR_IX(12,25) + i] = TILEMAP_BLANK_TILE;
        }

        DmaCopy16(3, &gBG0TilemapBuffer[TILEMAP_U16_OUTPUT_ADDR_IX(11,0)], BG_VRAM_ADDR_TIMER_TILEMAP_DATA, SIZE_OF_VRAM_TIMER_TILEMAP_DATA);
        gCurrentPinballGame->eventTimerType = EVENT_TIMER_MODE_NONE;
        gCurrentPinballGame->eventTimer = 0;
    }
    else
    {
        if (gCurrentPinballGame->eventTimer == 0)
        {
            ResetEventState();
        }
        else
        {
            //Record timer tile data into the tilemap buffer
            for (i = 0; i < TIMER_CHAR_COUNT; i++)
            {
                gBG0TilemapBuffer[TILEMAP_U16_OUTPUT_ADDR_IX(11,25) + i] = TILEMAP_BUFFER_VALUE(PAL_IX_HUD, 832 + timerDisplayChar[i] * 2);
                gBG0TilemapBuffer[TILEMAP_U16_OUTPUT_ADDR_IX(12,25) + i] = TILEMAP_BUFFER_VALUE(PAL_IX_HUD, 832 + timerDisplayChar[i] * 2 + 1);
            }
        }
        DmaCopy16(3, &gBG0TilemapBuffer[TILEMAP_U16_OUTPUT_ADDR_IX(11,0)],BG_VRAM_ADDR_TIMER_TILEMAP_DATA, SIZE_OF_VRAM_TIMER_TILEMAP_DATA);
    }

    if (gCurrentPinballGame->eventTimer <= TIMER_TEXT_RED_UNDER_TIME)
    {
        if (gCurrentPinballGame->eventTimer & 0x8)
        {
            DmaCopy16(3, gTimer_Warning_Pal, BG_PLTT_SLOT(PAL_IX_HUD), PLTT_SLOT_SIZE);
        }
        else
        {
            DmaCopy16(3, gTimer_Default_Pal, BG_PLTT_SLOT(PAL_IX_HUD), PLTT_SLOT_SIZE);
        }

        if (gCurrentPinballGame->eventTimer == TIMER_TEXT_RED_UNDER_TIME)
            m4aSongNumStart(MUS_HURRY_UP);
    }
    else if (gCurrentPinballGame->eventTimer <= TIMER_TEXT_YELLOW_UNDER_TIME)
    {
        if (CyclePhase(2, 11, gCurrentPinballGame->eventTimer))
        {
            DmaCopy16(3, gTimer_Slow_Pal, BG_PLTT_SLOT(PAL_IX_HUD), PLTT_SLOT_SIZE);
        }
        else
        {
            DmaCopy16(3, gTimer_Default_Pal, BG_PLTT_SLOT(PAL_IX_HUD), PLTT_SLOT_SIZE);
        }
    }
}

void ResetEventState(void)
{
    s16 i;

    gCurrentPinballGame->eventTimerType = EVENT_TIMER_MODE_NONE;
    gCurrentPinballGame->eventTimer = 0;
    for (i = 0; i < TIMER_CHAR_COUNT; i++)
    {
        gBG0TilemapBuffer[TILEMAP_U16_OUTPUT_ADDR_IX(11,25) + i] = TILEMAP_BLANK_TILE;
        gBG0TilemapBuffer[TILEMAP_U16_OUTPUT_ADDR_IX(12,25) + i] = TILEMAP_BLANK_TILE;
    }

    DmaCopy16(3, &gBG0TilemapBuffer[TILEMAP_U16_OUTPUT_ADDR_IX(11,0)], BG_VRAM_ADDR_TIMER_TILEMAP_DATA, SIZE_OF_VRAM_TIMER_TILEMAP_DATA);
}
