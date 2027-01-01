#include "global.h"
#include "constants/bg_music.h"
#include "constants/fields.h"
#include "main.h"
#include "m4a.h"
#include "titlescreen.h"
#include "constants/mem_layout/field_select.h"

static void RenderFieldSelectSprites(void);
static void InitFieldSelectData(void);

enum FieldSelectStates
{
    FIELD_SELECT_STATE_CHOOSE_FIELD,
    FIELD_SELECT_STATE_1,
    FIELD_SELECT_STATE_BALL_SPEED,
    FIELD_SELECT_STATE_3,
};

struct FieldSelectData
{
    u16 rubyFieldSpriteGroup;
    u16 sapphireFieldSpriteGroup;
    u16 rubyHighlightVisible;
    u16 sapphireHighlightVisible;
    u16 selectedField;
    u16 state;
    s16 transitionFrame;
    s16 speedBlinkTimer;
    u8 ballSpeed;
    s16 speedBlinkToggle;
    s8 ballSpeedVisible;
    u16 nextMainState;
};

EWRAM_DATA struct FieldSelectData gFieldSelectData;
EWRAM_DATA s8 gFieldSelectSoftReset;

// Rom_1 data
extern const void (*gFieldSelectStateFuncs[])(void);
extern const u8 gFieldSelectBG0Tilemap[];
extern const u8 gFieldSelectWindow_Gfx[];
extern const u8 gFieldSelectFrameShadowTilemap[];
extern const u8 gFieldSelectMiniFields_Gfx[];
extern const u8 gFieldSelectWindowTilemap[];
extern const Palette gFieldSelectBGPals[];
extern const Palette gFieldSelectSpritePals[];
extern const u8 gFieldSelectSpriteGfx[];

// Rom_2 data
extern const struct SpriteSet *const gFieldSelectSpriteSets[];
extern const struct {u16 rubyTransitionFrames[5]; u16 sapphireTransitionFrames[5];} gFieldTransitionAnimData;
extern const struct VectorU16 gFieldSelectBallSpeedPositions[];

void FieldSelectMain(void)
{
    gFieldSelectStateFuncs[gMain.subState]();
}

void LoadFieldSelectGraphics(void)
{
    ResetDisplayState();

    REG_DISPCNT = DISPCNT_MODE_0 | DISPCNT_FORCED_BLANK | DISPCNT_OBJ_ON;

    REG_BG0CNT = BGCNT_CHARBASE(1) | BGCNT_SCREENBASE(0) | BGCNT_PRIORITY(0) | BGCNT_TXT256x256;
    REG_DISPCNT |= DISPCNT_BG0_ON;

    REG_BG1CNT = BGCNT_CHARBASE(1) | BGCNT_SCREENBASE(1) | BGCNT_PRIORITY(1) | BGCNT_TXT256x256;
    REG_DISPCNT |= DISPCNT_BG1_ON;

    REG_BG2CNT = BGCNT_CHARBASE(2) | BGCNT_SCREENBASE(2) | BGCNT_PRIORITY(2) | BGCNT_TXT256x256;
    REG_DISPCNT |= DISPCNT_BG2_ON;

    gMain.dispcntBackup = REG_DISPCNT;

    DmaCopy16(3, gFieldSelectBGPals,             BG_PLTT,           BG_PLTT_SIZE);
    DmaCopy16(3, gFieldSelectWindow_Gfx,         BG_VRAM_ADDR_FIELD_SELECT_LAYOUT_TILES, SIZE_OF_VRAM_FIELD_SELECT_LAYOUT_TILES);
    DmaCopy16(3, gFieldSelectMiniFields_Gfx,     BG_VRAM_ADDR_FIELD_SELECT_BOARD_TILES, SIZE_OF_VRAM_FIELD_SELECT_BOARD_TILES);
    DmaCopy16(3, gFieldSelectBG0Tilemap,         BG_VRAM_ADDR_FIELD_SELECT_BG0_TILEMAP, MEM_SIZE_OF_TILEMAP_256_BY_256);
    DmaCopy16(3, gFieldSelectFrameShadowTilemap, BG_VRAM_ADDR_FIELD_SELECT_BG1_TILEMAP, MEM_SIZE_OF_TILEMAP_256_BY_256);
    DmaCopy16(3, gFieldSelectWindowTilemap,      BG_VRAM_ADDR_FIELD_SELECT_BG2_TILEMAP, MEM_SIZE_OF_TILEMAP_256_BY_256);
    DmaCopy16(3, gFieldSelectSpritePals,         OBJ_PLTT,          OBJ_PLTT_SIZE);
    DmaCopy16(3, gFieldSelectSpriteGfx,          OBJ_VRAM_ADDR_FIELD_SELECT_SPRITE_TILES,         SIZE_OF_VRAM_FIELD_SELECT_SPRITE_TILES);

    EnableVBlankInterrupts();
    InitFieldSelectData();
    FadeInFromWhite(RenderFieldSelectSprites);
    gMain.subState++;
    m4aSongNumStart(MUS_TABLE_SELECT);
}

static void InitFieldSelectData(void)
{
    gFieldSelectData.rubyFieldSpriteGroup = SG_FIELD_SELECT_RUBY_FULL_HIGHLIGHT;
    gFieldSelectData.sapphireFieldSpriteGroup = SG_FIELD_SELECT_SAPPHIRE_FULL_SHADOW;
    gFieldSelectData.rubyHighlightVisible = FALSE;
    gFieldSelectData.sapphireHighlightVisible = TRUE;
    gFieldSelectData.selectedField = FIELD_RUBY;
    gFieldSelectData.state = FIELD_SELECT_STATE_CHOOSE_FIELD;
    gFieldSelectData.transitionFrame = 0;
    gFieldSelectData.speedBlinkTimer = 0;
    gFieldSelectData.nextMainState = STATE_INTRO;
    gFieldSelectData.speedBlinkToggle = 0;
    gFieldSelectData.ballSpeedVisible = FALSE;

    gFieldSelectData.ballSpeed = gMain_saveData.ballSpeed;
    gMain.selectedField = FIELD_RUBY;
    gFieldSelectSoftReset = FALSE;
}

void FieldSelect_State1_8C7C(void)
{
    RenderFieldSelectSprites();
    if (JOY_HELD(RESTART_GAME_BUTTONS) == RESTART_GAME_BUTTONS)
    {
        gFieldSelectSoftReset = TRUE;
        gFieldSelectData.nextMainState = STATE_INTRO;
        gMain.subState++;
    }

    if (!gFieldSelectSoftReset)
    {
        switch (gFieldSelectData.state)
        {
        case FIELD_SELECT_STATE_CHOOSE_FIELD:
            if (JOY_NEW(DPAD_LEFT))
            {
                if (gFieldSelectData.selectedField == FIELD_SAPPHIRE)
                {
                    m4aSongNumStart(SE_DEX_INFO_FIELD_SELECT_MOVE);
                    gFieldSelectData.selectedField = FIELD_RUBY;
                    gFieldSelectData.rubyHighlightVisible = FALSE;
                    gFieldSelectData.sapphireHighlightVisible = TRUE;
                    gFieldSelectData.state = FIELD_SELECT_STATE_1;
                }
            }
            else if (JOY_NEW(DPAD_RIGHT))
            {
                if (gFieldSelectData.selectedField == FIELD_RUBY)
                {
                    m4aSongNumStart(SE_DEX_INFO_FIELD_SELECT_MOVE);
                    gFieldSelectData.selectedField = FIELD_SAPPHIRE;
                    gFieldSelectData.rubyHighlightVisible = TRUE;
                    gFieldSelectData.sapphireHighlightVisible = FALSE;
                    gFieldSelectData.state = FIELD_SELECT_STATE_1;
                }
            }
            if (JOY_NEW(A_BUTTON))
            {
                m4aSongNumStart(SE_MENU_SELECT);
                gFieldSelectData.state = FIELD_SELECT_STATE_BALL_SPEED;
                gFieldSelectData.ballSpeedVisible = TRUE;
                gFieldSelectData.speedBlinkTimer = 0;
                if (gFieldSelectData.selectedField == FIELD_RUBY)
                {
                    gFieldSelectData.rubyHighlightVisible = FALSE;
                    gFieldSelectData.sapphireHighlightVisible = TRUE;
                    gFieldSelectData.rubyFieldSpriteGroup = SG_FIELD_SELECT_RUBY_FULL_HIGHLIGHT;
                    gFieldSelectData.sapphireFieldSpriteGroup = SG_FIELD_SELECT_SAPPHIRE_FULL_SHADOW;
                    gFieldSelectData.transitionFrame = 0;
                }
                else
                {
                    gFieldSelectData.rubyHighlightVisible = TRUE;
                    gFieldSelectData.sapphireHighlightVisible = FALSE;
                    gFieldSelectData.rubyFieldSpriteGroup = SG_FIELD_SELECT_RUBY_FULL_SHADOW;
                    gFieldSelectData.sapphireFieldSpriteGroup = SG_FIELD_SELECT_SAPPHIRE_FULL_HIGHLIGHT;
                    gFieldSelectData.transitionFrame = 0;
                }
            }
            if (JOY_NEW(B_BUTTON))
            {
                m4aSongNumStart(SE_MENU_CANCEL);
                gMain.subState++;
                gFieldSelectData.nextMainState = STATE_TITLE;
                if (gFieldSelectData.selectedField == FIELD_RUBY)
                {
                    gFieldSelectData.rubyHighlightVisible = FALSE;
                    gFieldSelectData.sapphireHighlightVisible = TRUE;
                    gFieldSelectData.rubyFieldSpriteGroup = SG_FIELD_SELECT_RUBY_FULL_HIGHLIGHT;
                    gFieldSelectData.sapphireFieldSpriteGroup = SG_FIELD_SELECT_SAPPHIRE_FULL_SHADOW;
                    gFieldSelectData.transitionFrame = 0;
                }
                else
                {
                    gFieldSelectData.rubyHighlightVisible = TRUE;
                    gFieldSelectData.sapphireHighlightVisible = FALSE;
                    gFieldSelectData.rubyFieldSpriteGroup = SG_FIELD_SELECT_RUBY_FULL_SHADOW;
                    gFieldSelectData.sapphireFieldSpriteGroup = SG_FIELD_SELECT_SAPPHIRE_FULL_HIGHLIGHT;
                    gFieldSelectData.transitionFrame = 0;
                }
            }
            if (gMain.selectedField < MAIN_FIELD_COUNT)
                gMain.isBonusField = FALSE;
            else
                gMain.isBonusField = TRUE;
            break;
        case FIELD_SELECT_STATE_BALL_SPEED:
            if (JOY_NEW(DPAD_LEFT | DPAD_RIGHT))
            {
                m4aSongNumStart(SE_MENU_MOVE);
                gFieldSelectData.ballSpeed = 1 - gFieldSelectData.ballSpeed;
            }
            if (JOY_NEW(A_BUTTON))
            {
                m4aSongNumStart(SE_MENU_SELECT);
                gFieldSelectData.speedBlinkTimer = 0;
                gFieldSelectData.transitionFrame = 0;
                gMain_saveData.ballSpeed = gFieldSelectData.ballSpeed;
                SaveFile_WriteToSram();
                gFieldSelectData.state = FIELD_SELECT_STATE_3;
            }
            if (JOY_NEW(B_BUTTON))
            {
                m4aSongNumStart(SE_MENU_CANCEL);
                gFieldSelectData.ballSpeedVisible = FALSE;
                gFieldSelectData.state = FIELD_SELECT_STATE_CHOOSE_FIELD;
            }
            gFieldSelectData.speedBlinkTimer++;
            if (gFieldSelectData.speedBlinkTimer > 4)
            {
                gFieldSelectData.speedBlinkTimer = 0;
                gFieldSelectData.speedBlinkToggle = 1 - gFieldSelectData.speedBlinkToggle;
            }
            break;
        case FIELD_SELECT_STATE_1:
            if (gFieldSelectData.selectedField == FIELD_RUBY)
            {
                gFieldSelectData.rubyFieldSpriteGroup = gFieldTransitionAnimData.rubyTransitionFrames[4 - gFieldSelectData.transitionFrame];
                gFieldSelectData.sapphireFieldSpriteGroup = gFieldTransitionAnimData.sapphireTransitionFrames[4 - gFieldSelectData.transitionFrame];
            }
            else
            {
                gFieldSelectData.rubyFieldSpriteGroup = gFieldTransitionAnimData.rubyTransitionFrames[gFieldSelectData.transitionFrame];
                gFieldSelectData.sapphireFieldSpriteGroup = gFieldTransitionAnimData.sapphireTransitionFrames[gFieldSelectData.transitionFrame];
            }
            if (!(gMain.systemFrameCount & 1))
            {
                if (gFieldSelectData.transitionFrame < 4)
                {
                    gFieldSelectData.transitionFrame++;
                }
                else
                {
                    gFieldSelectData.transitionFrame = 0;
                    gFieldSelectData.state = FIELD_SELECT_STATE_CHOOSE_FIELD;
                }
            }
            if (JOY_NEW(DPAD_LEFT))
            {
                if (gFieldSelectData.selectedField == FIELD_SAPPHIRE)
                {
                    m4aSongNumStart(SE_DEX_INFO_FIELD_SELECT_MOVE);
                    gFieldSelectData.selectedField = FIELD_RUBY;
                    gFieldSelectData.rubyHighlightVisible = FALSE;
                    gFieldSelectData.sapphireHighlightVisible = TRUE;
                    gFieldSelectData.rubyFieldSpriteGroup = SG_FIELD_SELECT_RUBY_FULL_HIGHLIGHT;
                    gFieldSelectData.sapphireFieldSpriteGroup = SG_FIELD_SELECT_SAPPHIRE_FULL_SHADOW;
                    gFieldSelectData.transitionFrame = 0;
                    gFieldSelectData.state = FIELD_SELECT_STATE_CHOOSE_FIELD;
                }
            }
            else if (JOY_NEW(DPAD_RIGHT))
            {
                if (gFieldSelectData.selectedField == FIELD_RUBY)
                {
                    m4aSongNumStart(SE_DEX_INFO_FIELD_SELECT_MOVE);
                    gFieldSelectData.selectedField = FIELD_SAPPHIRE;
                    gFieldSelectData.rubyHighlightVisible = TRUE;
                    gFieldSelectData.sapphireHighlightVisible = FALSE;
                    gFieldSelectData.rubyFieldSpriteGroup = SG_FIELD_SELECT_RUBY_FULL_SHADOW;
                    gFieldSelectData.sapphireFieldSpriteGroup = SG_FIELD_SELECT_SAPPHIRE_FULL_HIGHLIGHT;
                    gFieldSelectData.transitionFrame = 0;
                    gFieldSelectData.state = FIELD_SELECT_STATE_CHOOSE_FIELD;
                }
            }
            break;
        case FIELD_SELECT_STATE_3:
            gFieldSelectData.speedBlinkTimer++;
            if (gFieldSelectData.speedBlinkTimer > 3)
            {
                gFieldSelectData.speedBlinkTimer = 0;
                if (gFieldSelectData.selectedField == FIELD_RUBY)
                    gFieldSelectData.rubyHighlightVisible = 1 - gFieldSelectData.rubyHighlightVisible;
                else
                    gFieldSelectData.sapphireHighlightVisible = 1 - gFieldSelectData.sapphireHighlightVisible;
                gFieldSelectData.transitionFrame++;
                if (gFieldSelectData.transitionFrame > 5)
                {
                    gFieldSelectData.nextMainState = STATE_GAME_MAIN;
                    gMain.subState++;
                }
            }
            break;
        }
        gMain.selectedField = gFieldSelectData.selectedField;
        gMain.tempField = gFieldSelectData.selectedField;
    }
}

void FieldSelect_State2_8F64(void)
{
    FadeOutToWhite(RenderFieldSelectSprites);
    m4aMPlayAllStop();
    DisableVBlankInterrupts();
    gAutoDisplayTitlescreenMenu = TRUE;
    SetMainGameState(gFieldSelectData.nextMainState);
}

static void RenderFieldSelectSprites(void)
{
    struct SpriteGroup *rubyBoardNameSG;
    struct SpriteGroup *sapphireBoardNameSG;
    struct SpriteGroup *rubyBoardSG;
    struct SpriteGroup *sapphireBoardSG;
    struct SpriteGroup *ballSpeedSG;
    const struct SpriteSet *spriteSet;
    int i;

    gMain.blendControl = BLDCNT_EFFECT_BLEND | BLDCNT_TGT1_BG1 | BLDCNT_TGT2_BG1 | BLDCNT_TGT2_BG2;
    gMain.blendAlpha = BLDALPHA_BLEND(8, 8);
    REG_BLDCNT = gMain.blendControl;
    REG_BLDALPHA = gMain.blendAlpha;

    rubyBoardNameSG = &gMain.spriteGroups[SG_FIELD_SELECT_RUBY_BOARD_NAME_HIGHLIGHT];
    sapphireBoardNameSG = &gMain.spriteGroups[SG_FIELD_SELECT_SAPPHIRE_BOARD_NAME_HIGHLIGHT];
    rubyBoardSG = &gMain.spriteGroups[gFieldSelectData.rubyFieldSpriteGroup];
    sapphireBoardSG = &gMain.spriteGroups[gFieldSelectData.sapphireFieldSpriteGroup];
    ballSpeedSG = &gMain.spriteGroups[SG_FIELD_SELECT_BALL_SPEED_SELECT_BASE + gFieldSelectData.ballSpeed * 2 + gFieldSelectData.speedBlinkToggle];

    rubyBoardNameSG->active = gFieldSelectData.rubyHighlightVisible;
    sapphireBoardNameSG->active = gFieldSelectData.sapphireHighlightVisible;
    rubyBoardSG->active = TRUE;
    sapphireBoardSG->active = TRUE;
    ballSpeedSG->active = gFieldSelectData.ballSpeedVisible;

    LoadSpriteSets(gFieldSelectSpriteSets, 16, rubyBoardNameSG);

    if (gFieldSelectData.rubyHighlightVisible == TRUE)
    {
        rubyBoardNameSG->baseX = 0x25;
        rubyBoardNameSG->baseY = 0x18;
        for (i = 0; i < 2; i++)
        {
            gOamBuffer[rubyBoardNameSG->oam[i].oamId].x = rubyBoardNameSG->oam[i].xOffset + rubyBoardNameSG->baseX;
            gOamBuffer[rubyBoardNameSG->oam[i].oamId].y = rubyBoardNameSG->oam[i].yOffset + rubyBoardNameSG->baseY;
        }
    }

    if (gFieldSelectData.sapphireHighlightVisible == TRUE)
    {
        sapphireBoardNameSG->baseX = 0x8D;
        sapphireBoardNameSG->baseY = 0x18;
        for (i = 0; i < 2; i++)
        {
            gOamBuffer[sapphireBoardNameSG->oam[i].oamId].x = sapphireBoardNameSG->oam[i].xOffset + sapphireBoardNameSG->baseX;
            gOamBuffer[sapphireBoardNameSG->oam[i].oamId].y = sapphireBoardNameSG->oam[i].yOffset + sapphireBoardNameSG->baseY;
        }
    }

    rubyBoardSG->baseX = 32;
    rubyBoardSG->baseY = 32;
    spriteSet = gFieldSelectSpriteSets[gFieldSelectData.rubyFieldSpriteGroup];
    for (i = 0; i < spriteSet->count; i++)
    {
        gOamBuffer[rubyBoardSG->oam[i].oamId].objMode = ST_OAM_OBJ_BLEND;
        gOamBuffer[rubyBoardSG->oam[i].oamId].x = rubyBoardSG->oam[i].xOffset + rubyBoardSG->baseX;
        gOamBuffer[rubyBoardSG->oam[i].oamId].y = rubyBoardSG->oam[i].yOffset + rubyBoardSG->baseY;
    }

    sapphireBoardSG->baseX = 0x88;
    sapphireBoardSG->baseY = 32;
    spriteSet = gFieldSelectSpriteSets[gFieldSelectData.sapphireFieldSpriteGroup];
    for (i = 0; i < spriteSet->count; i++)
    {
        gOamBuffer[sapphireBoardSG->oam[i].oamId].objMode = ST_OAM_OBJ_BLEND;
        gOamBuffer[sapphireBoardSG->oam[i].oamId].x = sapphireBoardSG->oam[i].xOffset + sapphireBoardSG->baseX;
        gOamBuffer[sapphireBoardSG->oam[i].oamId].y = sapphireBoardSG->oam[i].yOffset + sapphireBoardSG->baseY;
    }

    if (ballSpeedSG->active == TRUE)
    {
        ballSpeedSG->baseX = gFieldSelectBallSpeedPositions[gFieldSelectData.selectedField].x;
        ballSpeedSG->baseY = gFieldSelectBallSpeedPositions[gFieldSelectData.selectedField].y;
        for (i = 0; i < 5; i++)
        {
            gOamBuffer[ballSpeedSG->oam[i].oamId].objMode = ST_OAM_OBJ_NORMAL;
            gOamBuffer[ballSpeedSG->oam[i].oamId].x = ballSpeedSG->oam[i].xOffset + ballSpeedSG->baseX;
            gOamBuffer[ballSpeedSG->oam[i].oamId].y = ballSpeedSG->oam[i].yOffset + ballSpeedSG->baseY;
        }
    }

    rubyBoardSG->active = FALSE;
    sapphireBoardSG->active = FALSE;
    ballSpeedSG->active = FALSE;
}
