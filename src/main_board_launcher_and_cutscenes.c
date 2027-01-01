#include "global.h"
#include "m4a.h"
#include "main.h"
#include "constants/bg_music.h"
#include "constants/board/main_board.h"

EWRAM_DATA u8 gPaletteFadeRGBCache[16][3];

// Rom_1 data
extern const s16 gAreaRouletteTable[][AREA_TABLE_SLOT_COUNT];
extern const s16 gAreaPortraitIndexes[];
extern const Palette gFieldVariant_Pals[][6];
extern const u8 gEvolutionCutsceneTilesGfx[SIZE_OF_VRAM_EVO_CUTSCENE_TILES];
extern const Palette gBoardActionObj_Pals[];
extern const u8 gRubyTravelPaint_Gfx[SIZE_OF_VRAM_FX_TRAVEL_CUTSCENE];
extern const Palette gRubyPainter_Pals;
extern const u8 gSapphireTravelPaint_Gfx[SIZE_OF_VRAM_FX_TRAVEL_CUTSCENE];
extern const Palette gSapphirePainter_Pals;
extern const u8 gCatchTile_BurstStage4_Gfx[SIZE_OF_VRAM_FX_CATCH_BURST_TILE_ELECTRIC];
extern const Palette gCatchTile_BurstStage4_Pal;
extern const u8 gSpoinkEntity_Gfx[][SIZE_OF_VRAM_SPOINK_LAUNCHER_TILES];
extern const u8 gOneUpTreeckoSprite_Gfx[][SIZE_OF_VRAM_FX_ONE_UP_TREECKO_DELIVERY_TILES];
extern const u8 gLifeCountDigit_Gfx[][SIZE_OF_VRAM_FX_ONE_UP_LIFE_DITIT_TILES];
extern const u8 gRubyTravelVolbeat_Gfx[][SIZE_OF_VRAM_FX_TRAVEL_PAINTER];
extern const u8 gSapphireTravelIllumise_Gfx[][SIZE_OF_VRAM_FX_TRAVEL_PAINTER];

extern const struct SongHeader se_pika_full_charge_1_up;
extern const struct SongHeader se_kecleon_side_look;

// Rom_2 data
extern const s16 gCatchTile_RevealFinalTimings[];
extern const Palette gOneUpSprite_Pal;
extern const s16 gSpoinkAnimFrameset[][2];
extern const s16 gTravelEventAnimData[][3];
extern const u16 gTravelEventSpritesheetOam[][18];
extern const u16 gEvolutionSparkleSpritesheetOam[20][12];
extern const u16 gCatchTile_BurstRevealOamFramesets1[22][12];

void AnimateOneUpSprite(void)
{
    s16 i;
    struct SpriteGroup *group;
    struct OamDataSimple *oamSimple;
    s16 yOffset;
    s16 segmentTimer;
    s16 index;
    s16 scale;

    yOffset = 0;
    group = gMain.fieldSpriteGroups[FIELD_SG_TREECKO_1UP_DELIVERY];
    if (group->active)
    {
        group->baseX = 202;
        if (gCurrentPinballGame->oneUpAnimTimer > 48)
        {
            segmentTimer = gCurrentPinballGame->oneUpAnimTimer - 48;
            if (segmentTimer >= 34)
            {
                group->baseY = 146 - (42 - segmentTimer) * 2;
                index = 0;
            }
            else if (segmentTimer >= 24)
            {
                group->baseY = 130;
                index = 1;
                yOffset = -9;
            }
            else if (segmentTimer > 7)
            {
                group->baseY = 130;
                index = 2;
                yOffset = -4;
            }
            else
            {
                group->baseY = 146 - segmentTimer * 2;
                index = 0;
            }

            DmaCopy16(3, gOneUpTreeckoSprite_Gfx[index], OBJ_VRAM_ADDR_FX_ONE_UP_TREECKO_DELIVERY_TILES, SIZE_OF_VRAM_FX_ONE_UP_TREECKO_DELIVERY_TILES);
        }
        else
        {
            group->baseY = 180;
        }

        oamSimple = &group->oam[0];
        gOamBuffer[oamSimple->oamId].x = oamSimple->xOffset + group->baseX;
        gOamBuffer[oamSimple->oamId].y = oamSimple->yOffset + group->baseY;

        if (gCurrentPinballGame->oneUpAnimTimer > 56)
        {
            scale = 0x100;
        }
        else
        {
            segmentTimer = gCurrentPinballGame->oneUpAnimTimer - 36;
            if (segmentTimer >= 0)
            {
                scale = (segmentTimer * 0x80) / 20 + 0x80;
                group->baseY = 130;
                yOffset = -2;
            }
            else
            {
                scale = 0x80;
                group->baseY = 180;
                yOffset = 0;
            }
        }

        oamSimple = &group->oam[1];
        gOamBuffer[oamSimple->oamId].x = oamSimple->xOffset + group->baseX;
        gOamBuffer[oamSimple->oamId].y = oamSimple->yOffset + group->baseY + yOffset;
        gOamBuffer[oamSimple->oamId].affineMode = ST_OAM_AFFINE_NORMAL;
        gOamBuffer[oamSimple->oamId].matrixNum = 6;
        SetMatrixScale(scale, scale, 6);

        if (gCurrentPinballGame->oneUpAnimTimer < 58)
        {
            index = gCurrentPinballGame->numLives - 1 + (ToggleEvery(8,gCurrentPinballGame->oneUpAnimTimer) * 9);
            DmaCopy16(3, gLifeCountDigit_Gfx[index], OBJ_VRAM_ADDR_FX_ONE_UP_LIFE_DIGIT_TILES, SIZE_OF_VRAM_FX_ONE_UP_LIFE_DITIT_TILES);
            oamSimple = &group->oam[2];
            gOamBuffer[oamSimple->oamId].x = oamSimple->xOffset + 216;
            gOamBuffer[oamSimple->oamId].y = oamSimple->yOffset - 112;
        }
        else
        {
            oamSimple = &group->oam[2];
            gOamBuffer[oamSimple->oamId].x = oamSimple->xOffset + 216;
            gOamBuffer[oamSimple->oamId].y = oamSimple->yOffset - 76;
        }
    }

    if (gCurrentPinballGame->oneUpAnimTimer)
    {
        if (gCurrentPinballGame->oneUpAnimTimer == 90)
        {
            group->active = TRUE;
            DmaCopy16(3, gOneUpSprite_Pal, OBJ_PLTT_SLOT(PAL_IX_TREECKO_1_UP), PLTT_SLOT_SIZE);
        }

        if (gCurrentPinballGame->oneUpAnimTimer == 85)
            MPlayStart(&gMPlayInfo_SE1, &se_kecleon_side_look);

        if (gCurrentPinballGame->oneUpAnimTimer == 58)
        {
            MPlayStart(&gMPlayInfo_SE1, &se_pika_full_charge_1_up);
            if (gCurrentPinballGame->numLives < MAX_LIVES)
                gCurrentPinballGame->numLives++;
        }

        gCurrentPinballGame->oneUpAnimTimer--;
        if (gCurrentPinballGame->oneUpAnimTimer == 0)
            group->active = FALSE;
    }
}

void AnimateBannerSlide(void)
{
    s16 i;
    struct SpriteGroup *group;
    struct OamDataSimple *oamSimple;

    group = gMain.fieldSpriteGroups[FIELD_SG_MAIN_TRAVEL_BANNER_SIGNPOST];
    if (group->active)
    {
        group->baseX = gCurrentPinballGame->bannerSlideX;
        group->baseY = 44;
        for (i = 0; i < 7; i++)
        {
            oamSimple = &group->oam[i];
            gOamBuffer[oamSimple->oamId].x = oamSimple->xOffset + group->baseX;
            gOamBuffer[oamSimple->oamId].y = oamSimple->yOffset + group->baseY;
        }
    }

    if (gCurrentPinballGame->bannerDisplayDuration > 0)
    {
        if (gCurrentPinballGame->bannerDisplayDuration == 120)
            gMain.fieldSpriteGroups[FIELD_SG_MAIN_TRAVEL_BANNER_SIGNPOST]->active = TRUE;

        gCurrentPinballGame->bannerSlideX = 270 - ((120 - gCurrentPinballGame->bannerDisplayDuration) * 3);
        if (gCurrentPinballGame->bannerDisplayDuration == 1)
            gMain.fieldSpriteGroups[FIELD_SG_MAIN_TRAVEL_BANNER_SIGNPOST]->active = FALSE;
    }
}

void UpdateSpoinkAnimation(void)
{
    if (gCurrentPinballGame->cameraYViewport < 170)
    {
        DmaCopy16(3, gFieldVariant_Pals[gMain.selectedField][gCurrentPinballGame->paletteDimmingIx * 2], OBJ_PLTT_SLOT(PAL_IX_HATCH_EGG), PLTT_SLOT_SIZE);
    }
    else
    {
        DmaCopy16(3, gFieldVariant_Pals[gMain.selectedField][gCurrentPinballGame->paletteDimmingIx * 2 + 1], OBJ_PLTT_SLOT(PAL_IX_SPOINK), PLTT_SLOT_SIZE);
    }

    switch (gCurrentPinballGame->spoinkEntityState)
    {
    case SPOINK_STATE_NORMAL:
        gCurrentPinballGame->spoinkAnimFrameIx = 0;
        gCurrentPinballGame->spoinkAnimFrameTimer = 0;
        if (gCurrentPinballGame->ballTouchingSpoink)
            gCurrentPinballGame->spoinkPullbackYDistance = ToggleEvery(15,gCurrentPinballGame->globalAnimFrameCounter);
        else
            gCurrentPinballGame->spoinkPullbackYDistance = 0;

        gCurrentPinballGame->ballTouchingSpoink = FALSE;
        break;
    case SPOINK_STATE_COMPRESSING:
        if (gCurrentPinballGame->spoinkAnimFrameTimer < 5)
        {
            if (gCurrentPinballGame->spoinkAnimFrameTimer < 2)
            {
                gCurrentPinballGame->spoinkAnimFrameIx = 2;
                gCurrentPinballGame->spoinkPullbackYDistance = 3;
            }
            else
            {
                gCurrentPinballGame->spoinkAnimFrameIx = 3;
                gCurrentPinballGame->spoinkPullbackYDistance = 5;
            }

            if (gCurrentPinballGame->spoinkAnimFrameTimer == 0)
                m4aSongNumStart(SE_SPOINK_LAUNCHER_CHARGED);

            gCurrentPinballGame->spoinkAnimFrameTimer++;
        }
        else
        {
            gCurrentPinballGame->spoinkEntityState = SPOINK_STATE_COMPRESSED;
            gCurrentPinballGame->spoinkAnimFrameIx = 4;
            gCurrentPinballGame->spoinkAnimFrameTimer = 0;
        }
        break;
    case SPOINK_STATE_COMPRESSED:
        if (gSpoinkAnimFrameset[gCurrentPinballGame->spoinkAnimFrameIx][1] <= gCurrentPinballGame->spoinkAnimFrameTimer)
        {
            gCurrentPinballGame->spoinkAnimFrameTimer = 0;
            gCurrentPinballGame->spoinkAnimFrameIx++;
            if (gCurrentPinballGame->spoinkAnimFrameIx > 7)
                gCurrentPinballGame->spoinkAnimFrameIx = 4;
        }
        else
        {
            gCurrentPinballGame->spoinkAnimFrameTimer++;
        }
        break;
    case SPOINK_STATE_RELEASING:
        gCurrentPinballGame->spoinkAnimFrameIx = 8;
        gCurrentPinballGame->spoinkAnimFrameTimer = 0;
        gCurrentPinballGame->spoinkEntityState = SPOINK_STATE_REBOUND;
        gCurrentPinballGame->spoinkPullbackYDistance = 0;
        break;
    case SPOINK_STATE_REBOUND:
        if (gSpoinkAnimFrameset[gCurrentPinballGame->spoinkAnimFrameIx][1] > gCurrentPinballGame->spoinkAnimFrameTimer)
        {
            gCurrentPinballGame->spoinkAnimFrameTimer++;
        }
        else
        {
            gCurrentPinballGame->spoinkAnimFrameTimer = 0;
            gCurrentPinballGame->spoinkAnimFrameIx++;
            if (gCurrentPinballGame->spoinkAnimFrameIx > 0x13)
            {
                gCurrentPinballGame->spoinkAnimFrameIx = 0;
                gCurrentPinballGame->spoinkEntityState = SPOINK_STATE_NORMAL;
            }
        }
        break;
    }
}

void DrawSpoinkSprite(void)
{
    s16 i;
    struct SpriteGroup *group;
    struct OamDataSimple *oamSimple;
    s16 index;

    group = gMain.fieldSpriteGroups[FIELD_SG_SPOINK_LAUNCHER];
    if (group->active)
    {
        if (gCurrentPinballGame->spoinkAnimFrameIx == 0)
            index = ToggleEvery(15,gCurrentPinballGame->globalAnimFrameCounter);
        else
            index = gSpoinkAnimFrameset[gCurrentPinballGame->spoinkAnimFrameIx][0];

        DmaCopy16(3, gSpoinkEntity_Gfx[index], OBJ_VRAM_ADDR_SPOINK_LAUNCHER_TILES, SIZE_OF_VRAM_SPOINK_LAUNCHER_TILES);
        group->baseX = 231 - gCurrentPinballGame->cameraXOffset;
        group->baseY = 376 - gCurrentPinballGame->cameraYOffset;
        for (i = 0; i < 3; i++)
        {
            oamSimple = &group->oam[i];
            gOamBuffer[oamSimple->oamId].x = oamSimple->xOffset + group->baseX;
            gOamBuffer[oamSimple->oamId].y = oamSimple->yOffset + group->baseY;
        }
    }
}

void RunEvolutionCutscene(void)
{
    s16 i, j;
    struct SpriteGroup *group;
    struct OamDataSimple *oamSimple;
    u16 *dst;
    s16 segmentTimer;
    s16 index;
    s16 xOffsets[0xD8];
    s16 sp1B0[0x30];
    u8 sp210[3];

    if (gCurrentPinballGame->stageTimer <= 360)
    {
        if (gCurrentPinballGame->stageTimer == 0)
        {
            m4aMPlayAllStop();
            DmaCopy16(3, OBJ_PLTT, gCurrentPinballGame->pauseObjPalette, OBJ_PLTT_SIZE);
            gCurrentPinballGame->creatureOamPriority = 0;
            gCurrentPinballGame->cameraLocked = FALSE;
        }

        if (gCurrentPinballGame->stageTimer == 10)
        {
            gCurrentPinballGame->activeFxType = FX_EVOLUTION_CUTSCENE;
            DmaCopy16(3, gEvolutionCutsceneTilesGfx, OBJ_VRAM_ADDR_FX_BASE, SIZE_OF_VRAM_EVO_CUTSCENE_TILES);
            DmaCopy16(3, gBoardActionObj_Pals, OBJ_PLTT_SLOT(PAL_IX_BANNER), PLTT_SLOT_SIZE);
            gMain.fieldSpriteGroups[FIELD_SG_EVOLUTION_TEXT_LARGE_BOTTOM]->active = TRUE;
            gMain.fieldSpriteGroups[FIELD_SG_EVOLUTION_TEXT_LARGE_TOP]->active = TRUE;
            gMain.fieldSpriteGroups[FIELD_SG_EVOLUTION_TEXT_MEDIUM_LOWER]->active = TRUE;
            gMain.fieldSpriteGroups[FIELD_SG_EVOLUTION_TEXT_MEDIUM_UPPER]->active = TRUE;
            gMain.fieldSpriteGroups[FIELD_SG_EVOLUTION_TEXT_SMALL_MIDDLE]->active = TRUE;
            gMain.fieldSpriteGroups[FIELD_SG_EVOLUTION_LIGHTNING]->active = TRUE;
        }

        if (gCurrentPinballGame->scrollEffectYpx < 236)
            gCurrentPinballGame->cameraYAdjust = gCurrentPinballGame->stageTimer / 2;;

        if (gCurrentPinballGame->stageTimer > 35)
        {
            if (gCurrentPinballGame->stageTimer < 68)
            {
                segmentTimer = gCurrentPinballGame->stageTimer - 36;
                for (j = 0; j <= segmentTimer; j++)
                {
                    for (i = 1; i < 11; i++)
                        gBG0TilemapBuffer[TILEMAP_U16_OUTPUT_ADDR_IX((i + 15),j)] = TILEMAP_BUFFER_VALUE(PAL_IX_HUD, 768);
                }

                DmaCopy16(3, gBG0TilemapBuffer, BG_VRAM_ADDR_WAS_CAUGHT_BACKDROP_TILEMAP, SIZE_OF_VRAM_WAS_CAUGHT_BACKDROP_TILEMAP);
                if (segmentTimer == 30)
                    m4aSongNumStart(MUS_EVOLUTION);

                if (gMain.selectedField == FIELD_SAPPHIRE && gCurrentPinballGame->stageTimer == 67)
                    gCurrentPinballGame->sapphireBumperTimer = 120;
            }
            else if (gCurrentPinballGame->stageTimer <= 344)
            {
                for (j = 0; j <= 30; j++)
                {
                    for (i = 1; i < 11; i++)
                        gBG0TilemapBuffer[TILEMAP_U16_OUTPUT_ADDR_IX((i + 15),j)] = TILEMAP_BUFFER_VALUE(PAL_IX_HUD, 768);
                }

                DmaCopy16(3, gBG0TilemapBuffer, BG_VRAM_ADDR_WAS_CAUGHT_BACKDROP_TILEMAP, SIZE_OF_VRAM_WAS_CAUGHT_BACKDROP_TILEMAP);
            }
        }

        if (gCurrentPinballGame->stageTimer - 270 >= 0 && gCurrentPinballGame->stageTimer - 270 <= 30)
        {
            segmentTimer = gCurrentPinballGame->stageTimer - 270;
            if (segmentTimer == 0)
            {
                for (i = 0; i < COLORS_PER_PALETTE; i++)
                {
                    gPaletteFadeRGBCache[i][0] = RGB5_GET_R(gCurrentPinballGame->pauseObjPalette[13][i]);
                    gPaletteFadeRGBCache[i][1] = RGB5_GET_G(gCurrentPinballGame->pauseObjPalette[13][i]);
                    gPaletteFadeRGBCache[i][2] = RGB5_GET_B(gCurrentPinballGame->pauseObjPalette[13][i]);
                }
            }
            else
            {
                u16 *destColor;
                for (i = 0; i < COLORS_PER_PALETTE; i++)
                {
                    destColor = sp1B0;
                    sp210[0] = gPaletteFadeRGBCache[i][0] + ((31 - gPaletteFadeRGBCache[i][0]) * segmentTimer) / 30;
                    sp210[1] = gPaletteFadeRGBCache[i][1] + ((31 - gPaletteFadeRGBCache[i][1]) * segmentTimer) / 30;
                    sp210[2] = gPaletteFadeRGBCache[i][2] + ((31 - gPaletteFadeRGBCache[i][2]) * segmentTimer) / 30;
                    destColor[i] = RGB5(sp210[0], sp210[1], sp210[2]);
                }

                DmaCopy16(3, destColor, OBJ_PLTT_SLOT(PAL_IX_CATCH_MON), PLTT_SLOT_SIZE);
            }

            if (segmentTimer == 10)
                m4aSongNumStart(SE_EVO_CUTSCENE_MON_PORTRAIT_CHANGE);
        }

        segmentTimer = gCurrentPinballGame->stageTimer - 300;
        if (segmentTimer >= 0 && segmentTimer <= 16)
        {
            gCurrentPinballGame->startButtonDisabled = TRUE;
            segmentTimer = gCurrentPinballGame->stageTimer - 300;
            gMain.blendControl = 0x9F;
            gMain.blendBrightness = segmentTimer;
        }

        if (gCurrentPinballGame->stageTimer > 10)
        {
            group = gMain.fieldSpriteGroups[FIELD_SG_EVOLUTION_TEXT_LARGE_BOTTOM];
            segmentTimer = -120 + gCurrentPinballGame->stageTimer;
            if (segmentTimer >= 22)
                xOffsets[0] = ((segmentTimer - 22) % 102) * 3 - 160;
            else
                xOffsets[0] = -162;

            if (segmentTimer >= 0)
                xOffsets[1] = (segmentTimer % 102) * 3 - 162;
            else
                xOffsets[1] = -162;

            if (segmentTimer >= 72)
                xOffsets[2] = ((segmentTimer - 72) % 102) * 3 - 162;
            else
                xOffsets[2] = -162;

            if (segmentTimer >= 51)
                xOffsets[3] = ((segmentTimer - 51) % 102) * 3 - 161;
            else
                xOffsets[3] = -161;

            group->baseX = 96 - gCurrentPinballGame->cameraXOffset;
            group->baseY = 308 - gCurrentPinballGame->cameraYOffset;
            for (i = 0; i < 4; i++)
            {
                oamSimple = &group->oam[i];
                gOamBuffer[oamSimple->oamId].x = group->baseX + xOffsets[i];
                gOamBuffer[oamSimple->oamId].y = oamSimple->yOffset + group->baseY;
            }

            segmentTimer = -60 + gCurrentPinballGame->stageTimer;
            if (segmentTimer >= 22)
                xOffsets[0] = ((segmentTimer - 22) % 102) * 3 - 160;
            else
                xOffsets[0] = -162;

            if (segmentTimer >= 0)
                xOffsets[1] = (segmentTimer % 102) * 3 - 162;
            else
                xOffsets[1] = -162;

            if (segmentTimer >= 72)
                xOffsets[2] = ((segmentTimer - 72) % 102) * 3 - 162;
            else
                xOffsets[2] = -162;

            if (segmentTimer >= 51)
                xOffsets[3] = ((segmentTimer - 51) % 102) * 3 - 161;
            else
                xOffsets[3] = -161;

            group = gMain.fieldSpriteGroups[FIELD_SG_EVOLUTION_TEXT_LARGE_TOP];
            group->baseX = 96 - gCurrentPinballGame->cameraXOffset;
            group->baseY = 308 - gCurrentPinballGame->cameraYOffset;
            for (i = 0; i < 4; i++)
            {
                oamSimple = &group->oam[i];
                gOamBuffer[oamSimple->oamId].x = group->baseX + xOffsets[i];
                gOamBuffer[oamSimple->oamId].y = oamSimple->yOffset + group->baseY;
            }

            group = gMain.fieldSpriteGroups[FIELD_SG_EVOLUTION_TEXT_MEDIUM_LOWER];
            segmentTimer = -100 + gCurrentPinballGame->stageTimer;
            if (segmentTimer >= 0)
                xOffsets[0] = (segmentTimer % 152) * 2 - 160;
            else
                xOffsets[0] = -160;

            if (segmentTimer >= 38)
                xOffsets[1] = ((segmentTimer - 38) % 152) * 2 - 160;
            else
                xOffsets[1] = -160;

            if (segmentTimer >= 76)
                xOffsets[2] = ((segmentTimer - 76) % 152) * 2 - 160;
            else
                xOffsets[2] = -160;

            if (segmentTimer >= 114)
                xOffsets[3] = ((segmentTimer - 114) % 152) * 2 - 160;
            else
                xOffsets[3] = -160;

            group->baseX = 96 - gCurrentPinballGame->cameraXOffset;
            group->baseY = 308 - gCurrentPinballGame->cameraYOffset;
            for (i = 0; i < 4; i++)
            {
                oamSimple = &group->oam[i];
                gOamBuffer[oamSimple->oamId].x = group->baseX + xOffsets[i];
                gOamBuffer[oamSimple->oamId].y = oamSimple->yOffset + group->baseY;
            }

            group = gMain.fieldSpriteGroups[FIELD_SG_EVOLUTION_TEXT_MEDIUM_UPPER];
            segmentTimer = -80 + gCurrentPinballGame->stageTimer;
            if (segmentTimer >= 0)
                xOffsets[0] = (segmentTimer % 152) * 2 - 160;
            else
                xOffsets[0] = -160;

            if (segmentTimer >= 38)
                xOffsets[1] = ((segmentTimer - 38) % 152) * 2 - 160;
            else
                xOffsets[1] = -160;

            if (segmentTimer >= 76)
                xOffsets[2] = ((segmentTimer - 76) % 152) * 2 - 160;
            else
                xOffsets[2] = -160;

            if (segmentTimer >= 114)
                xOffsets[3] = ((segmentTimer - 114) % 152) * 2 - 160;
            else
                xOffsets[3] = -160;

            group->baseX = 96 - gCurrentPinballGame->cameraXOffset;
            group->baseY = 308 - gCurrentPinballGame->cameraYOffset;
            for (i = 0; i < 4; i++)
            {
                oamSimple = &group->oam[i];
                gOamBuffer[oamSimple->oamId].x = group->baseX + xOffsets[i];
                gOamBuffer[oamSimple->oamId].y = oamSimple->yOffset + group->baseY;
            }

            segmentTimer = -90 + gCurrentPinballGame->stageTimer;
            if (segmentTimer >= 236)
                xOffsets[0] = (segmentTimer - 236) % 272 - 128;
            else
                xOffsets[0] = -128;

            if (segmentTimer >= 204)
                xOffsets[1] = (segmentTimer - 204) % 272 - 128;
            else
                xOffsets[1] = -128;

            if (segmentTimer >= 168)
                xOffsets[2] = (segmentTimer - 168) % 272 - 128;
            else
                xOffsets[2] = -128;

            if (segmentTimer >= 136)
                xOffsets[3] = (segmentTimer - 136) % 272 - 128;
            else
                xOffsets[3] = -128;

            if (segmentTimer >= 100)
                xOffsets[4] = (segmentTimer - 100) % 272 - 128;
            else
                xOffsets[4] = -128;

            if (segmentTimer >= 68)
                xOffsets[5] = (segmentTimer - 68) % 272 - 128;
            else
                xOffsets[5] = -128;

            if (segmentTimer >= 32)
                xOffsets[6] = (segmentTimer - 32) % 272 - 128;
            else
                xOffsets[6] = -128;

            if (segmentTimer >= 0)
                xOffsets[7] = (segmentTimer % 272) - 128;
            else
                xOffsets[7] = -128;

            group = gMain.fieldSpriteGroups[FIELD_SG_EVOLUTION_TEXT_SMALL_MIDDLE];
            group->baseX = 96 - gCurrentPinballGame->cameraXOffset;
            group->baseY = 308 - gCurrentPinballGame->cameraYOffset;
            for (i = 0; i < 8; i++)
            {
                oamSimple = &group->oam[i];
                gOamBuffer[oamSimple->oamId].x = group->baseX + xOffsets[i];
                gOamBuffer[oamSimple->oamId].y = oamSimple->yOffset + group->baseY;
            }

            group = gMain.fieldSpriteGroups[FIELD_SG_EVOLUTION_LIGHTNING];
            group->baseX = 96 - gCurrentPinballGame->cameraXOffset;
            group->baseY = 308 - gCurrentPinballGame->cameraYOffset;
            segmentTimer = -120 + gCurrentPinballGame->stageTimer;
            if (segmentTimer > 0)
            {
                xOffsets[0] = 0;
                index = CyclePhase(10,7,segmentTimer);
            }
            else
            {
                xOffsets[0] = -160;
                index = 0;
            }

            for (i = 0; i < 4; i++)
            {
                oamSimple = &group->oam[i];
                dst = (u16*)&gOamBuffer[oamSimple->oamId];
                *dst++ = gEvolutionSparkleSpritesheetOam[index][i * 3 + 0];
                *dst++ = gEvolutionSparkleSpritesheetOam[index][i * 3 + 1];
                *dst++ = gEvolutionSparkleSpritesheetOam[index][i * 3 + 2];
                gOamBuffer[oamSimple->oamId].x += group->baseX + xOffsets[0];
                gOamBuffer[oamSimple->oamId].y += group->baseY;
            }
        }

        if (gCurrentPinballGame->stageTimer == 350)
        {
            for (i = TILEMAP_U16_OUTPUT_ADDR_IX(15,0); i < TILEMAP_U16_OUTPUT_ADDR_IX(26,0); i++)
                gBG0TilemapBuffer[i] = TILEMAP_BLANK_TILE;

            DmaCopy16(3, gBG0TilemapBuffer, BG_VRAM_ADDR_WAS_CAUGHT_BACKDROP_TILEMAP, SIZE_OF_VRAM_WAS_CAUGHT_BACKDROP_TILEMAP);
            if (gMain.selectedField == FIELD_SAPPHIRE)
                gCurrentPinballGame->sapphireBumperTimer = 0;
        }

        if (gCurrentPinballGame->stageTimer == 360)
        {
            gMain.fieldSpriteGroups[FIELD_SG_EVOLUTION_TEXT_LARGE_BOTTOM]->active = FALSE;
            gMain.fieldSpriteGroups[FIELD_SG_EVOLUTION_TEXT_LARGE_TOP]->active = FALSE;
            gMain.fieldSpriteGroups[FIELD_SG_EVOLUTION_TEXT_MEDIUM_LOWER]->active = FALSE;
            gMain.fieldSpriteGroups[FIELD_SG_EVOLUTION_TEXT_MEDIUM_UPPER]->active = FALSE;
            gMain.fieldSpriteGroups[FIELD_SG_EVOLUTION_TEXT_SMALL_MIDDLE]->active = FALSE;
            gMain.fieldSpriteGroups[FIELD_SG_EVOLUTION_LIGHTNING]->active = FALSE;
            gCurrentPinballGame->currentSpecies = gCurrentPinballGame->postEvoSpecies;
            LoadPortraitGraphics(PORTRAIT_STATE_POKEMON_DISPLAY, PORTRAIT_MAIN_SLOT);
            gCurrentPinballGame->activeFxType = FX_END_OF_EVO_LIGHTNING;
            DmaCopy16(3, gCatchTile_BurstStage4_Gfx, OBJ_VRAM_ADDR_FX_BASE, SIZE_OF_VRAM_FX_CATCH_BURST_TILE_ELECTRIC);
            DmaCopy16(3, gCatchTile_BurstStage4_Pal, OBJ_PLTT_SLOT(PAL_IX_CATCH_TILE_FX), PLTT_SLOT_SIZE);
            gCurrentPinballGame->creatureOamPriority = 3;
        }
    }
    else
    {
        segmentTimer = gCurrentPinballGame->stageTimer - 360;
        if (segmentTimer <= 64)
        {
            if (segmentTimer == 1)
                m4aMPlayStop(&gMPlayInfo_BGM);

            gMain.blendControl = 0x9F;
            gMain.blendBrightness = 16 - (segmentTimer  / 4);
            if (segmentTimer == 32)
            {
                gCurrentPinballGame->bgmFadeTimer = 140;
                PlayCry_Normal(gSpeciesInfo[gCurrentPinballGame->currentSpecies].speciesIdRS, 0);
            }

            if (segmentTimer == 64)
            {
                gCurrentPinballGame->revealAnimFrameCounter = 0;
                gCurrentPinballGame->revealFramesetIndex = 0;
                gMain.fieldSpriteGroups[FIELD_SG_CATCH_BURST_PANEL_ELECTRIFY_FX]->active = TRUE;
            }
        }
        else
        {
            gCurrentPinballGame->startButtonDisabled = FALSE;
            if (gCatchTile_RevealFinalTimings[gCurrentPinballGame->revealFramesetIndex] > gCurrentPinballGame->revealAnimFrameCounter)
            {
                gCurrentPinballGame->revealAnimFrameCounter++;
            }
            else
            {
                gCurrentPinballGame->revealAnimFrameCounter = 0;
                gCurrentPinballGame->revealFramesetIndex++;
                if (gCurrentPinballGame->revealFramesetIndex > 10)
                {
                    gMain.fieldSpriteGroups[FIELD_SG_CATCH_BURST_PANEL_ELECTRIFY_FX]->active = FALSE;
                    gCurrentPinballGame->revealFramesetIndex = 10;
                    gCurrentPinballGame->stageTimer = 0;
                    gCurrentPinballGame->boardSubState++;
                    DmaCopy16(3, gCurrentPinballGame->pauseObjPalette, OBJ_PLTT_SLOT(PAL_IX_0), 12*PLTT_SLOT_SIZE);
                    gCurrentPinballGame->activeFxType = FX_NONE;
                }
            }

            index = gCurrentPinballGame->revealFramesetIndex;
            group = gMain.fieldSpriteGroups[FIELD_SG_CATCH_BURST_PANEL_ELECTRIFY_FX];
            group->baseX = 96 - gCurrentPinballGame->cameraXOffset;
            group->baseY = 300 - gCurrentPinballGame->cameraYOffset;
            if (group->baseY >= 200)
                group->baseY = 200;

            for (i = 0; i < 4; i++)
            {
                oamSimple = &group->oam[i];
                dst = (u16*)&gOamBuffer[oamSimple->oamId];
                *dst++ = gCatchTile_BurstRevealOamFramesets1[index][i * 3 + 0];
                *dst++ = gCatchTile_BurstRevealOamFramesets1[index][i * 3 + 1];
                *dst++ = gCatchTile_BurstRevealOamFramesets1[index][i * 3 + 2];
                gOamBuffer[oamSimple->oamId].x += group->baseX;
                gOamBuffer[oamSimple->oamId].y += group->baseY;
            }
        }
    }
}

void RunTravelPaintEventCutscene(void)
{
    s16 i;
    struct SpriteGroup *group;
    struct OamDataSimple *oamSimple;
    u16 *dst;
    s16 index;
    s16 segmentTimer;

    index = 0;
    if (gCurrentPinballGame->stageTimer == 0)
    {
        gMain.fieldSpriteGroups[FIELD_SG_TRAVEL_PAINTER]->active = TRUE;
        gCurrentPinballGame->travelPainterPosX = 1400;
        gCurrentPinballGame->travelPainterPosY = -600;
        gCurrentPinballGame->activeFxType = FX_TRAVEL_PAINTER_CUTSCENE;
        if (gMain.selectedField == FIELD_RUBY)
        {
            DmaCopy16(3, gRubyTravelPaint_Gfx, OBJ_VRAM_ADDR_FX_BASE, SIZE_OF_VRAM_FX_TRAVEL_CUTSCENE);
            DmaCopy16(3, gRubyPainter_Pals, OBJ_PLTT_SLOT(PAL_IX_TRAVEL_PAINTER), PLTT_SLOT_SIZE);
            DmaCopy16(3, gRubyTravelVolbeat_Gfx, OBJ_VRAM_ADDR_FX_BASE, SIZE_OF_VRAM_FX_TRAVEL_PAINTER);
        }
        else
        {
            DmaCopy16(3, gSapphireTravelPaint_Gfx, OBJ_VRAM_ADDR_FX_BASE, SIZE_OF_VRAM_FX_TRAVEL_CUTSCENE);
            DmaCopy16(3, gSapphirePainter_Pals, OBJ_PLTT_SLOT(PAL_IX_TRAVEL_PAINTER), PLTT_SLOT_SIZE);
            DmaCopy16(3, gSapphireTravelIllumise_Gfx, OBJ_VRAM_ADDR_FX_BASE, SIZE_OF_VRAM_FX_TRAVEL_PAINTER);
        }
    }
    else
    {
        if (gCurrentPinballGame->stageTimer < 60)
        {
            u16 angle = (gCurrentPinballGame->stageTimer * 0x4000) / 60;
            gCurrentPinballGame->travelPainterPosX = MulCos(900, angle) + 487;
            gCurrentPinballGame->travelPainterPosY = MulSin(600, angle) - 629;
            gCurrentPinballGame->travelPainterVelX = -17;
            gCurrentPinballGame->travelPainterVelY = -30;
            index = ToggleEvery(2,gCurrentPinballGame->stageTimer);
            if (TriggerEvery(10,gCurrentPinballGame->stageTimer))
                m4aSongNumStart(SE_TRAVEL_PAINTER_FLIGHT);
        }
        else if (gCurrentPinballGame->stageTimer < 90)
        {
            segmentTimer = gCurrentPinballGame->stageTimer - 60;
            if (segmentTimer < 12)
            {
                index = CyclePhase(6,2,segmentTimer) + 2;
            }
            else
            {
                segmentTimer -= 12;
                index = CyclePhase(6,3,segmentTimer) + 2;
            }

            gCurrentPinballGame->travelPainterVelY += 2;
            gCurrentPinballGame->travelPainterPosX += gCurrentPinballGame->travelPainterVelX;
            gCurrentPinballGame->travelPainterPosY += gCurrentPinballGame->travelPainterVelY;
            gCurrentPinballGame->travelAnimKeyframeIndex = 0;
            gCurrentPinballGame->travelAnimSubTimer = 0;
        }
        else if (gCurrentPinballGame->stageTimer < 190)
        {
            if (gTravelEventAnimData[gCurrentPinballGame->travelAnimKeyframeIndex][2] > gCurrentPinballGame->travelAnimSubTimer)
            {
                gCurrentPinballGame->travelAnimSubTimer++;
            }
            else
            {
                gCurrentPinballGame->travelAnimSubTimer = 0;
                gCurrentPinballGame->travelAnimKeyframeIndex++;
                if (gCurrentPinballGame->travelAnimKeyframeIndex == 7)
                {
                    gCurrentPinballGame->area =  gAreaRouletteTable[gMain.selectedField][gCurrentPinballGame->areaRouletteSlotIndex];
                    gCurrentPinballGame->areaRoulettePortraitIndex[0] = gAreaPortraitIndexes[gCurrentPinballGame->area];
                    LoadPortraitGraphics(PORTRAIT_STATE_CURRENT_LOCATION, PORTRAIT_MAIN_SLOT);
                }

                if (gCurrentPinballGame->travelAnimKeyframeIndex == 11)
                    gCurrentPinballGame->stageTimer = 189;
            }

            index = gTravelEventAnimData[gCurrentPinballGame->travelAnimKeyframeIndex][1];
            if (gTravelEventAnimData[gCurrentPinballGame->travelAnimKeyframeIndex][2] == 5 && gCurrentPinballGame->travelAnimSubTimer == 1)
                m4aSongNumStart(SE_TRAVEL_PAINTER_PAINTS);

            if (index == 16)
                gCurrentPinballGame->travelPainterPosX = -80;
            else
                gCurrentPinballGame->travelPainterPosX = 0;

            gCurrentPinballGame->travelPainterVelX = -24;
            gCurrentPinballGame->travelPainterVelY = 14;
        }
        else if (gCurrentPinballGame->stageTimer < 430)
        {
            segmentTimer = gCurrentPinballGame->stageTimer - 190;
            if (segmentTimer < 24)
            {
                gCurrentPinballGame->travelPainterPosX = segmentTimer * -14;
                index = CyclePhase(6,4,segmentTimer) + 2;
            }
            else if (segmentTimer < 30)
            {
                index = 12;
                if (segmentTimer == 24)
                    m4aSongNumStart(MUS_SUCCESS);
            }
            else if (segmentTimer < 42)
            {
                segmentTimer -= 30;
                index = ToggleEvery(6,segmentTimer) + 13;
            }
            else
            {
                index = 15;
            }
        }
        else if (gCurrentPinballGame->stageTimer < 490)
        {
                index = ToggleEvery(2,gCurrentPinballGame->stageTimer);
                gCurrentPinballGame->travelPainterVelY--;
                gCurrentPinballGame->travelPainterPosX += gCurrentPinballGame->travelPainterVelX;
                gCurrentPinballGame->travelPainterPosY += gCurrentPinballGame->travelPainterVelY;
                if (TriggerEvery(10,gCurrentPinballGame->stageTimer))
                    m4aSongNumStart(SE_TRAVEL_PAINTER_FLIGHT);
        }

        if (gMain.selectedField == FIELD_RUBY)
        {
            DmaCopy16(3, gRubyTravelVolbeat_Gfx[index], OBJ_VRAM_ADDR_FX_BASE, SIZE_OF_VRAM_FX_TRAVEL_PAINTER);
        }
        else
        {
            DmaCopy16(3, gSapphireTravelIllumise_Gfx[index], OBJ_VRAM_ADDR_FX_BASE, SIZE_OF_VRAM_FX_TRAVEL_PAINTER);
        }

        index = gTravelEventAnimData[gCurrentPinballGame->travelAnimKeyframeIndex][0];
        group = gMain.fieldSpriteGroups[FIELD_SG_TRAVEL_PAINTER];
        group->baseX = gCurrentPinballGame->travelPainterPosX / 10 + 96u - gCurrentPinballGame->cameraXOffset;
        group->baseY = gCurrentPinballGame->travelPainterPosY / 10 + 300u - gCurrentPinballGame->cameraYOffset;

        for( i = 0; i < 6; i++)
        {
            oamSimple = &group->oam[i];
            dst =(u16*) &gOamBuffer[oamSimple->oamId];
            *dst++ = gTravelEventSpritesheetOam[index][i * 3 + 0];
            *dst++ = gTravelEventSpritesheetOam[index][i * 3 + 1];
            *dst++ = gTravelEventSpritesheetOam[index][i * 3 + 2];
            gOamBuffer[oamSimple->oamId].x +=  group->baseX;
            gOamBuffer[oamSimple->oamId].y +=  group->baseY;
        }
    }

    if (gCurrentPinballGame->stageTimer == 489)
    {
        gMain.fieldSpriteGroups[FIELD_SG_TRAVEL_PAINTER]->active = FALSE;
        gCurrentPinballGame->activeFxType = FX_NONE;
    }
}

