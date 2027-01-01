#include "global.h"
#include "m4a.h"
#include "main.h"
#include "constants/bg_music.h"
#include "constants/board/main_board.h"
#include "constants/mem_layout/shared.h"


void InitFrameProcess1_PauseLogic_AllBoards(void)
{
    gCurrentPinballGame->bonusSummarySlideY = 128;
}

void ClearBG0Tilemap(void)
{
    s16 i;

    for (i = 0; i < TILEMAP_U16_OUTPUT_ADDR_IX(64,0); i++)
        gBG0TilemapBuffer[i] = TILEMAP_BLANK_TILE;

    DmaCopy16(3, gBG0TilemapBuffer, BG_VRAM_ADDR_ALL_BOARDS_LAYER_0_TILEMAP, MEM_SIZE_OF_TILEMAP_256_BY_512);
}


void UpdateFrameProcess1_PauseLogic_AllBoards(void)
{
    if (JOY_NEW(START_BUTTON) && gMain.mainState != STATE_GAME_IDLE
        && !gCurrentPinballGame->startButtonDisabled)
    {
        if (gMain.modeChangeFlags & MODE_CHANGE_PAUSE)
        {
            gMain.modeChangeFlags &= ~MODE_CHANGE_PAUSE;
            UnpauseGame();
        }
        else if (!(gMain.modeChangeFlags & MODE_CHANGE_END_OF_GAME))
        {
            gMain.modeChangeFlags |= MODE_CHANGE_PAUSE;
            PauseGame();
        }
    }

    //Game is paused
    if (gMain.modeChangeFlags & MODE_CHANGE_PAUSE)
    {
        if (JOY_NEW(DPAD_UP))
        {
            gCurrentPinballGame->pauseMenuCursorIndex ^= 1;
            m4aSongNumStart(SE_PAUSE_CURSOR_MOVE);
        }

        if (JOY_NEW(DPAD_DOWN))
        {
            gCurrentPinballGame->pauseMenuCursorIndex ^= 1;
            m4aSongNumStart(SE_PAUSE_CURSOR_MOVE);
        }

        if (JOY_NEW(A_BUTTON) && !JOY_HELD(B_BUTTON | SELECT_BUTTON | START_BUTTON))
        {
            if (gCurrentPinballGame->pauseMenuCursorIndex == 0)
            {
                gMain.gameExitState = 2;
                PositionPauseMenuSprites();
            }

            gMain.modeChangeFlags &= ~MODE_CHANGE_PAUSE;
            UnpauseGame();
            gMain.newKeys &= ~A_BUTTON;
        }

        if (JOY_NEW(B_BUTTON))
        {
            gMain.modeChangeFlags &= ~MODE_CHANGE_PAUSE;
            UnpauseGame();
            gMain.newKeys &= ~B_BUTTON;
        }

        if (gMain.modeChangeFlags & MODE_CHANGE_PAUSE)
            AnimatePauseMenuOverlay();
    }

    //Game is not paused
    if (gMain.modeChangeFlags == MODE_CHANGE_NONE)
    {
        gCurrentPinballGame->debugMenuSelection = DEBUG_MODE_NONE;
        if (gMain.modeChangeDelayTimer != 0)
        {
            gMain.modeChangeDelayTimer--;
            if (gMain.modeChangeDelayTimer == 1)
            {
                if (gCurrentPinballGame->activeFxType)
                    gMain.modeChangeDelayTimer = 10;
                else if (gMain.pendingModeChangeType == MODE_CHANGE_BALL_SAVER)
                    gCurrentPinballGame->activeFxType = FX_BALL_SAVED_CUTSCENE;
                else
                    gCurrentPinballGame->activeFxType = FX_END_OF_BALL_SUMMARY;
            }

            if (gMain.modeChangeDelayTimer == 0)
                gMain.modeChangeFlags = gMain.pendingModeChangeType;
        }
    }
}

