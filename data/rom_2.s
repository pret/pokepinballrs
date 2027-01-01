    .section .data
#include "constants/areas.h"
#include "constants/fields.h"
#include "constants/species.h"
#include "constants/bg_music.h"
#include "gba/defines.h"
#include "gba/io_reg.h"
#include "gba/oam_types.h"
#include "constants/global.h"
#include "constants/palette_mappings.h"
#include "constants/mem_layout/ruby.h"
#include "constants/mem_layout/sapphire.h"
	.include "asm/macros.inc"

.align 2

gBonusFieldSelectSpriteSets:: @ 0x086A4C80
	.4byte gBonusFieldSelectBackgroundDimSpriteSet
	.4byte gBonusFieldSelectBackgroundDimSpriteSet
	.4byte gBonusFieldSelectBackgroundDimSpriteSet
	.4byte gBonusFieldSelectBackgroundDimSpriteSet
	.4byte gBonusFieldSelectBackgroundDimSpriteSet
	.4byte gBonusFieldSelectBackgroundDimSpriteSet
	.4byte gBonusFieldSelectDusclopsNameSpriteSet
	.4byte gBonusFieldSelectKecleonNameSpriteSet
	.4byte gBonusFieldSelectSphealNameSpriteSet
	.4byte gBonusFieldSelectGroudonNameSpriteSet
	.4byte gBonusFieldSelectKyogreNameSpriteSet
	.4byte gBonusFieldSelectRayquazaNameSpriteSet
	.4byte gFieldSelectBallSpeedNormal0SpriteSet
	.4byte gFieldSelectBallSpeedNormal1SpriteSet
	.4byte gFieldSelectBallSpeedSlow0SpriteSet
	.4byte gFieldSelectBallSpeedSlow1SpriteSet

gBonusFieldStageIconPositions:: @ 0x086A4CC0
	.2byte 0x20, 0x20
	.2byte 0x60, 0x20
	.2byte 0xa0, 0x20
	.2byte 0x20, 0x58
	.2byte 0x60, 0x58
	.2byte 0xa0, 0x58

gBonusFieldSpeedIndicatorPositions:: @ 0x086A4CD8
	.2byte 0x18, 0x24
	.2byte 0x58, 0x24
	.2byte 0x98, 0x24
	.2byte 0x18, 0x5C
	.2byte 0x58, 0x5C
	.2byte 0x98, 0x5C

gBonusFieldMenuSelectionToField:: @ 0x086A4CF0
	.byte FIELD_DUSCLOPS
	.byte FIELD_KECLEON
	.byte FIELD_SPHEAL
	.byte FIELD_GROUDON
	.byte FIELD_KYOGRE
	.byte FIELD_RAYQUAZA

	.align 2, 0

.include "data/ereader/ereader_text_strings.inc"

gEReaderSpriteSets:: @ 0x086A54D8
	.4byte gPokedexStartTransmissionPopupSpriteSet
    .4byte gPokedexTransmittingPopupSpriteSet
    .4byte gPokedexTransmissionErrorPopupSpriteSet
    .4byte gPokedexTransferCompletePopupSpriteSet
    .4byte gEreaderNotConnectedSpriteSet
    .4byte gEreaderLinkConnectingAnim1SpriteSet
    .4byte gEreaderLinkConnectingAnim2SpriteSet
    .4byte gEreaderLinkConnectingAnim3SpriteSet @ Visibly Connected
    .4byte gEreaderLinkConnectingAnim4SpriteSet @ Connected Fx
    .4byte gEreaderLinkConnectingAnim5SpriteSet @ Connected Sparkle fading
    .4byte gEreaderLinkConnectingAnim6ConnectedSpriteSet
    .4byte gEreaderLinkConnectionScreenLitSpriteSet
    .4byte gEreaderLinkConnectionFailedSpriteSet

gEReaderTransitionStepDurations:: @ 0x086A550C
	.2byte 0x0002, 0x0002, 0x0002, 0x0002, 0x0004;
	.2byte 0x0004, 0x003C;

gEReaderTextLengths:: @ 0x086A551A
	.byte 0x21, 0x2A, 0x41, 0x3D, 0x18, 0x47, 0x18, 0x2F, 0x2D, 0x18;
	.byte 0x46, 0x18, 0x24, 0x43;

gEReaderTextHasNextPage:: @ 0x086A5528
	.byte 0x01, 0x00, 0x01, 0x00, 0x01, 0x00, 0x01, 0x01, 0x00, 0x01;
	.byte 0x00, 0x01, 0x00, 0x00;

gEReaderCardStartPages:: @ 0x086A5536
    .byte 0x02, 0x04, 0x06, 0x09, 0x0B, 0x00

.include "data/pokedex/pokedex_spriteset_oam.inc"

.include "data/ereader/oam/connectivity_frames.inc"

.include "data/pokedex/oam/press_start.inc"
.include "data/pokedex/oam/completion_badge.inc"
.include "data/pokedex/oam/press_select2.inc"
.include "data/pokedex/oam/page_change_arrows.inc"

.include "data/pokemon/dex_anim_tile_offsets.inc"

gPokedexSpriteSets:: @ 0x086A6148
    .4byte gPokedexCursorHandSpriteSet
    .4byte gPokedexScrollIndicatorSpriteSet
    .4byte gPokedexMonPortraitSpriteSet
    .4byte gPokedexCatchSpriteSpriteSet
    .4byte gPokedexHatchSpriteSpriteSet
    .4byte gPokedexPressSelectText0SpriteSet
    .4byte gPokedexPressSelectText1SpriteSet
    .4byte gPokedexPressSelectText2SpriteSet
    .4byte gPokedexPressSelectText3SpriteSet
    .4byte gPokedexPressSelectText4SpriteSet
    .4byte gPokedexPressSelectText5SpriteSet
    .4byte gPokedexPressSelectText6SpriteSet
    .4byte gPokedexPressSelectText7SpriteSet
    .4byte gPokedexPressSelectText8SpriteSet
    .4byte gPokedexPressSelectText9SpriteSet
    .4byte gPokedexPressSelectText10SpriteSet
    .4byte gPokedexPressSelectText11SpriteSet
    .4byte gPokedexStartTransmissionPopupSpriteSet
    .4byte gPokedexTransmittingPopupSpriteSet
    .4byte gPokedexTransmissionErrorPopupSpriteSet
    .4byte gPokedexTransferCompletePopupSpriteSet
    .4byte gPokedexDeleteConfirmationPopupSpriteSet
    .4byte gPokedexPressStart0SpriteSet
    .4byte gPokedexPressStart1SpriteSet
    .4byte gPokedexCompletionBadgeSpriteSet
    .4byte gPokedexTextPageChangeArrowDown0SpriteSet
    .4byte gPokedexTextPageChangeArrowDown1SpriteSet
    .4byte gPokedexTextPageChangeArrowUp0SpriteSet
    .4byte gPokedexTextPageChangeArrowUp1SpriteSet

.include "data/pokemon/dex_animation_ix.inc"

gPokedexListNameVramOffsets:: @ 0x086A64F0
    .2byte 0x4E20, 0x5400, 0x5500, 0x5600, 0x5700

gUnknown_086A64FA:: @ 0x086A64FA
@ 411 u16, every value 0-4, looking like level/intensity ramps.
@ The first three rows below are 30 entries each and share an identical
@ non-zero mask (111111111011100110001000000000), differing only in level:
@ 4, then 3, then 2. The remainder is further ramp runs.
@ Nothing in the ROM reaches this data: scanning every byte offset for a
@ pointer into the range finds no hits, aligned or unaligned.
	.2byte 4, 4, 4, 4, 4, 4, 4, 4, 4, 0, 4, 4, 4, 0, 0, 4, 4, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0
	.2byte 3, 3, 3, 3, 3, 3, 3, 3, 3, 0, 3, 3, 3, 0, 0, 3, 3, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0
	.2byte 2, 2, 2, 2, 2, 2, 2, 2, 2, 0, 2, 2, 2, 0, 0, 2, 2, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0

	.2byte 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 0, 0, 1
	.2byte 1, 0, 0, 0, 1, 0, 0, 0, 0, 2, 2, 2, 2, 2, 3, 3
	.2byte 3, 3, 3, 4, 4, 4, 4, 4, 0, 0, 0, 0, 0, 1, 1, 1
	.2byte 1, 1, 2, 2, 2, 2, 2, 3, 3, 3, 3, 3, 4, 4, 4, 4
	.2byte 4, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2
	.2byte 3, 3, 3, 3, 3, 4, 4, 4, 4, 4, 0, 0, 0, 0, 0, 1
	.2byte 1, 1, 1, 1, 2, 2, 2, 2, 2, 3, 3, 3, 3, 3, 4, 4
	.2byte 4, 4, 4, 0, 0, 0, 1, 0, 1, 2, 3, 3, 2, 1, 0, 0
	.2byte 1, 2, 3, 3, 2, 1, 0, 0, 1, 2, 3, 3, 2, 1, 0, 0
	.2byte 0, 1, 0, 1, 1, 2, 2, 2, 1, 2, 1, 1, 1, 2, 2, 2
	.2byte 1, 2, 1, 1, 1, 2, 2, 2, 1, 2, 1, 0, 0, 1, 1, 0
	.2byte 3, 0, 3, 3, 1, 3, 1, 0, 3, 0, 3, 3, 1, 3, 1, 0
	.2byte 3, 0, 3, 3, 1, 3, 1, 0, 1, 0, 0, 1, 1, 1, 3, 2
	.2byte 1, 1, 2, 1, 1, 1, 3, 2, 1, 1, 2, 1, 1, 1, 3, 2
	.2byte 1, 1, 2, 0, 1, 0, 1, 1, 2, 1, 2, 0, 0, 0, 3, 1
	.2byte 2, 1, 2, 0, 0, 0, 3, 1, 2, 1, 2, 0, 0, 0, 3, 0
	.2byte 1, 1, 0, 3, 2, 2, 2, 2, 1, 3, 1, 3, 2, 2, 2, 2
	.2byte 1, 3, 1, 3, 2, 2, 2, 2, 1, 3, 1, 0, 1, 1, 1, 4
	.2byte 3, 4, 3, 1, 2, 3, 4, 4, 3, 4, 3, 1, 2, 3, 4, 4
	.2byte 3, 4, 3, 1, 2, 3, 4, 1, 0, 0, 0, 1, 0, 0, 0, 0
	.2byte 0

.include "data/field_select/oam/field_select_spriteset.inc"
.include "data/field_select/oam/bonus_field_select_spriteset.inc"
.include "data/field_select/oam/field_select_ball_speed_spriteset.inc"

gFieldSelectSpriteSets:: @ 0x086A6AD4
	.4byte gFieldSelectRubyBoardNameHighlightSpriteSet
    .4byte gFieldSelectSapphireBoardNameHighlightSpriteSet
    .4byte gFieldSelectFullHighlightSpriteSet
    .4byte gFieldSelectFullShadowSpriteSet
    .4byte gFieldSelectDim1SpriteSet
    .4byte gFieldSelectDim2SpriteSet
    .4byte gFieldSelectDim3SpriteSet
    .4byte gFieldSelectFullShadowSpriteSet
    .4byte gFieldSelectDim3SpriteSet
    .4byte gFieldSelectDim2SpriteSet
    .4byte gFieldSelectDim1SpriteSet
    .4byte gFieldSelectFullHighlightSpriteSet
    .4byte gFieldSelectBallSpeedNormal0SpriteSet
    .4byte gFieldSelectBallSpeedNormal1SpriteSet
    .4byte gFieldSelectBallSpeedSlow0SpriteSet
    .4byte gFieldSelectBallSpeedSlow1SpriteSet

gFieldTransitionAnimData:: @ 0x086A6B14
    .2byte 2, 4, 5, 6, 7
    .2byte 3, 8, 9, 10, 11

gFieldSelectBallSpeedPositions:: @ 0x086A6B28
    .2byte 36, 72
    .2byte 140, 72

.include "data/intro/oam/scene1_title_text_anim.inc"
.include "data/intro/oam/scene1_torchic.inc"

.2byte 0

gIntroScene1Torchic_SpriteSets:: @ 0x086A769C
	.4byte gIntroTorchicSpeedLinesSpriteSet
    .4byte gIntroTorchicSpeedLinesHFlipSpriteSet
    .4byte gIntroTorchicSpriteSet
    .4byte gIntroTorchicShadowSpriteSet
    .4byte gIntroTitleTextAnimFrame0SpriteSet
    .4byte gIntroTitleTextAnimFrame1SpriteSet
    .4byte gIntroTitleTextAnimFrame2SpriteSet
    .4byte gIntroTitleTextAnimFrame3SpriteSet
    .4byte gIntroTitleTextAnimFrame4SpriteSet
    .4byte gIntroTitleTextAnimFrame5SpriteSet

    .4byte gIntroTitleTextAnimFrame6SpriteSet
    .4byte gIntroTitleTextAnimFrame7SpriteSet
    .4byte gIntroTitleTextAnimFrame8SpriteSet
    .4byte gIntroTitleTextAnimFrame9SpriteSet
    .4byte gIntroTitleTextAnimFrame10SpriteSet
    .4byte gIntroTitleTextAnimFrame11SpriteSet
    .4byte gIntroTitleTextAnimFrame12SpriteSet
    .4byte gIntroTitleTextAnimFrame13SpriteSet
    .4byte gIntroTitleTextAnimFrame14SpriteSet
    .4byte gIntroTitleTextAnimFrame15SpriteSet

    .4byte gIntroTitleTextAnimFrame16SpriteSet
    .4byte gIntroTitleTextAnimFrame17SpriteSet
    .4byte gIntroTitleTextAnimFrame18SpriteSet
    .4byte gIntroTitleTextAnimFrame19SpriteSet
    .4byte gIntroTitleTextAnimFrame20SpriteSet
    .4byte gIntroTitleTextAnimFrame21SpriteSet
    .4byte gIntroTitleTextAnimFrame22SpriteSet
    .4byte gIntroTitleTextAnimFrame23SpriteSet
    .4byte gIntroTitleTextAnimFrame24SpriteSet
    .4byte gIntroTitleTextAnimFrame25SpriteSet

    .4byte gIntroTitleTextAnimFrame26SpriteSet
    .4byte gIntroTitleTextAnimFrame27SpriteSet
    .4byte gIntroTitleTextAnimFrame28SpriteSet
    .4byte gIntroTitleTextAnimFrame29SpriteSet
    .4byte gIntroTitleTextAnimFrame30SpriteSet
    .4byte gIntroTitleTextAnimFrame31SpriteSet
    .4byte gIntroTitleTextAnimFrame32SpriteSet
    .4byte gIntroTitleTextAnimFrame33SpriteSet
    .4byte gIntroTitleTextAnimFrame34SpriteSet
    .4byte gIntroTitleTextAnimFrame35SpriteSet

    .4byte gIntroTitleTextAnimFrame36SpriteSet
    .4byte gIntroTitleTextAnimFrame37SpriteSet @ Black tile
    .4byte gIntroTitleTextAnimFrame38SpriteSet @ Large spark
    .4byte gIntroTitleTextAnimFrame39SpriteSet
    .4byte gIntroTitleTextAnimFrame40SpriteSet
    .4byte gIntroTitleTextAnimFrame41SpriteSet
    .4byte gIntroTitleTextAnimFrame42SpriteSet
    .4byte gIntroTitleTextAnimFrame43SpriteSet
    .4byte gIntroTorchicExplosionSpriteSet @ 48

gUnknown_086A7760:: @ 0x086A7760
    .2byte 0x506, 0x304, 0x0, 0x0

gIntroScene1Torchic_BGAnimTiming:: @ 0x086A7768
    .2byte 0x1, 0x14
    .2byte 0x2, 0x20
    .2byte 0x3, 0x28
    .2byte 0x4, 0x2F
    .2byte 0x5, 0x33
    .2byte 0x6, 0x35
    .2byte 0x7, 0x37
    .2byte 0x8, 0x39

gIntroScene1Torchic_TileOffsets:: @ 0x086A7788
    .2byte 0x80, 0x100, 0x180, 0x1000, 0x1080, 0x1100, 0x1180, 0x2000

gIntroScene1Torchic_ScaleOffsets:: @ 0x086A7798
    .2byte -64, -16
    .2byte -32, -16
    .2byte 0, -16
    .2byte 32, -16

gTitleRevealJingle:: @ 0x086A77A8
    @ Only uses set 8 in code
	.2byte SE_PIKA_CHARGE_DO, 10
    .2byte SE_PIKA_CHARGE_DO, 15
    .2byte SE_PIKA_CHARGE_DO, 25
    .2byte SE_PIKA_CHARGE_DO, 35
    .2byte SE_PIKA_CHARGE_DO, 45
    .2byte SE_PIKA_CHARGE_DO, 50
    .2byte SE_PIKA_CHARGE_DO, 55
    .2byte SE_PIKA_CHARGE_DO, 65
    .2byte SE_PIKA_CHARGE_DO, 70
    .2byte SE_PIKA_CHARGE_DO, 80

    .2byte SE_PIKA_CHARGE_RE, 10
    .2byte SE_PIKA_CHARGE_RE, 15
    .2byte SE_PIKA_CHARGE_RE, 25
    .2byte SE_PIKA_CHARGE_RE, 35
    .2byte SE_PIKA_CHARGE_RE, 45
    .2byte SE_PIKA_CHARGE_RE, 50
    .2byte SE_PIKA_CHARGE_RE, 55
    .2byte SE_PIKA_CHARGE_RE, 65
    .2byte SE_PIKA_CHARGE_RE, 70
    .2byte SE_PIKA_CHARGE_RE, 80

    .2byte SE_PIKA_CHARGE_MI, 10
    .2byte SE_PIKA_CHARGE_MI, 15
    .2byte SE_PIKA_CHARGE_MI, 25
    .2byte SE_PIKA_CHARGE_MI, 35
    .2byte SE_PIKA_CHARGE_MI, 45
    .2byte SE_PIKA_CHARGE_MI, 50
    .2byte SE_PIKA_CHARGE_MI, 55
    .2byte SE_PIKA_CHARGE_MI, 65
    .2byte SE_PIKA_CHARGE_MI, 70
    .2byte SE_PIKA_CHARGE_MI, 80

    .2byte SE_PIKA_CHARGE_FA, 10
    .2byte SE_PIKA_CHARGE_FA, 15
    .2byte SE_PIKA_CHARGE_FA, 25
    .2byte SE_PIKA_CHARGE_FA, 35
    .2byte SE_PIKA_CHARGE_FA, 45
    .2byte SE_PIKA_CHARGE_FA, 50
    .2byte SE_PIKA_CHARGE_FA, 55
    .2byte SE_PIKA_CHARGE_FA, 65
    .2byte SE_PIKA_CHARGE_FA, 70
    .2byte SE_PIKA_CHARGE_FA, 80

    .2byte SE_PIKA_CHARGE_SO, 10
    .2byte SE_PIKA_CHARGE_SO, 15
    .2byte SE_PIKA_CHARGE_SO, 25
    .2byte SE_PIKA_CHARGE_SO, 35
    .2byte SE_PIKA_CHARGE_SO, 45
    .2byte SE_PIKA_CHARGE_SO, 50
    .2byte SE_PIKA_CHARGE_SO, 55
    .2byte SE_PIKA_CHARGE_SO, 65
    .2byte SE_PIKA_CHARGE_SO, 70
    .2byte SE_PIKA_CHARGE_SO, 80

    .2byte SE_PIKA_CHARGE_LA, 10
    .2byte SE_PIKA_CHARGE_LA, 15
    .2byte SE_PIKA_CHARGE_LA, 25
    .2byte SE_PIKA_CHARGE_LA, 35
    .2byte SE_PIKA_CHARGE_LA, 45
    .2byte SE_PIKA_CHARGE_LA, 50
    .2byte SE_PIKA_CHARGE_LA, 55
    .2byte SE_PIKA_CHARGE_LA, 65
    .2byte SE_PIKA_CHARGE_LA, 70
    .2byte SE_PIKA_CHARGE_LA, 80

    .2byte SE_PIKA_CHARGE_TI, 10
    .2byte SE_PIKA_CHARGE_TI, 15
    .2byte SE_PIKA_CHARGE_TI, 25
    .2byte SE_PIKA_CHARGE_TI, 35
    .2byte SE_PIKA_CHARGE_TI, 45
    .2byte SE_PIKA_CHARGE_TI, 50
    .2byte SE_PIKA_CHARGE_TI, 55
    .2byte SE_PIKA_CHARGE_TI, 65
    .2byte SE_PIKA_CHARGE_TI, 70
    .2byte SE_PIKA_CHARGE_TI, 80

    .2byte SE_PIKA_CHARGE_HIGH_DO, 10
    .2byte SE_PIKA_CHARGE_HIGH_DO, 15
    .2byte SE_PIKA_CHARGE_HIGH_DO, 25
    .2byte SE_PIKA_CHARGE_HIGH_DO, 35
    .2byte SE_PIKA_CHARGE_HIGH_DO, 45
    .2byte SE_PIKA_CHARGE_HIGH_DO, 50
    .2byte SE_PIKA_CHARGE_HIGH_DO, 55
    .2byte SE_PIKA_CHARGE_HIGH_DO, 65
    .2byte SE_PIKA_CHARGE_HIGH_DO, 70
    .2byte SE_PIKA_CHARGE_HIGH_DO, 80

    .2byte SE_PIKA_CHARGE_DO, 10
    .2byte SE_PIKA_CHARGE_RE, 15
    .2byte SE_PIKA_CHARGE_MI, 25
    .2byte SE_PIKA_CHARGE_FA, 35
    .2byte SE_PIKA_CHARGE_SO, 45
    .2byte SE_PIKA_CHARGE_LA, 50
    .2byte SE_PIKA_CHARGE_TI, 55
    .2byte SE_PIKA_CHARGE_HIGH_DO, 65
    .2byte SE_PIKA_CHARGE_HIGH_DO, 70
    .2byte SE_PIKA_CHARGE_HIGH_DO, 80

    .2byte 0,0,0,0,0,0,0,0,0,0
    .2byte 0,0,0,0,0,0,0,0,0,0

.include "data/intro/oam/scene3_treecko.inc"
.2byte 0

gIntroScene3Treecko_SpriteSets:: @ 0x086A795C
    .4byte gIntroTreeckoShadowSpriteSet
    .space 0x4

.include "data/intro/oam/scene5_mudkip.inc"
.2byte 0

gIntroScene5Mudkip_SpriteSets:: @ 0x086A79EC
    .4byte gIntroMudkipSpriteSet
    .4byte gIntroMudkipShadowSpriteSet
    .4byte gIntroMudkipSceneExplosionSpriteSet
    .4byte 0

gIntroScene5Mudkip_BGAnimTiming:: @ 0x086A79FC
    .2byte 1, 3
    .2byte 2, 6
    .2byte 3, 9
    .2byte 4, 12
    .2byte 5, 15
    .2byte 6, 18
    .2byte 7, 20
    .2byte 0, 0

gIntroScene5Mudkip_TileOffsets:: @ 0x086A7A1C
    .2byte 0x1100, 0x1080, 0x1000, 0x0180, 0x100, 0x80, 0, 0

.include "data/intro/oam/scene6_chinchou.inc"

gIntroScene6Chinchou_SpriteSets:: @ 0x086A7A78
	.4byte gIntroChinchouStarSmallSpriteSet
    .4byte gIntroChinchouStarFlippedSmallSpriteSet
    .4byte gIntroChinchouStarSmallSpriteSet
    .4byte gIntroChinchouStarFlippedSmallSpriteSet
    .4byte gIntroChinchouStarSmallSpriteSet
    .4byte gIntroChinchouStarFlippedSmallSpriteSet

    .4byte gIntroChinchouStarMediumSpriteSet
    .4byte gIntroChinchouStarFlippedMediumSpriteSet
    .4byte gIntroChinchouStarMediumSpriteSet
    .4byte gIntroChinchouStarFlippedMediumSpriteSet
    .4byte gIntroChinchouStarMediumSpriteSet
    .4byte gIntroChinchouStarFlippedMediumSpriteSet

    .4byte gIntroChinchouStarLargeSpriteSet
    .4byte gIntroChinchouStarFlippedLargeSpriteSet
    .4byte gIntroChinchouStarLargeSpriteSet
    .4byte gIntroChinchouStarFlippedLargeSpriteSet
    .4byte gIntroChinchouStarLargeSpriteSet
    .4byte gIntroChinchouStarFlippedLargeSpriteSet

gIntroScene6Chinchou_ScrollVelocity:: @ 0x086A7AC0
	.byte -5, 10, 10, 0
	.byte -1, -11, 8, 0
	.byte -5, 11, 17, 0
	.byte -6, -9, 8, 0
	.byte 9, 5, 9, 0
	.byte 10, -5, 2, 0
	.byte -1, -8, 10, 0
	.byte 9, -5, 15, 0
	.byte 0, 0, 0, 0

gIntroScene6Chinchou_BounceFlags:: @ 0x086A7AE4
	.byte  0,  0,  0,  0,  0,  0,  0,  0,  0,  0, 16, 16, 16, 16, 16, 16
	.byte 16, 16, 16, 16, 16, 16, 16, 16, 16, 16, 16, 16, 16, 16, 17, 17
	.byte 17, 17, 17, 17, 17, 17, 17, 17, 17, 17, 17, 17, 17, 17,  1,  1
	.byte  1,  1,  1,  1,  1,  1,  1,  1,  1,  1,  1,  1, 17, 17, 17, 17
	.byte 17, 17, 16, 17, 17, 17, 17, 17, 17, 17, 17, 17, 17, 17, 17, 17

gIntroScene6Chinchou_EntityMovement:: @ 0x086A7B34
	.byte 5, 3, 9, 50
	.byte 5, -1, 28, 67
	.byte -4, 1, 29, 73
	.byte -4, -1, 49, 100
	.byte 3, 4, 62, 100
	.byte 5, -1, 70, 95
	.byte 0, 0, 0, 0

.include "data/intro/oam/scene7_parade_wailmer.inc"
.2byte 0

gIntroScene7Parade_SpriteSets:: @ 0x086A7B74
	.4byte gIntroParadeWailmerSpriteSet
    .4byte 0

gIntroScene7Parade_WailmerQuadOffsets:: @ 0x086A7B7C
    .2byte -64, -64
    .2byte   0, -64
    .2byte -64,   0
    .2byte 0, 0

.include "data/intro/oam/scene8_wailmer.inc"

gIntroScene8WailmerLaunch_SpriteSets:: @ 0x086A7C24
    .4byte gIntroWailmerBallSpriteSet
    .4byte gIntroWailmerSpriteSet

    .4byte gIntroWailmerStarSmallSpriteSet
    .4byte gIntroWailmerStarSmallFlippedSpriteSet
    .4byte gIntroWailmerStarSmallSpriteSet
    .4byte gIntroWailmerStarSmallFlippedSpriteSet
    .4byte gIntroWailmerStarSmallSpriteSet

    .4byte gIntroWailmerStarMediumSpriteSet
    .4byte gIntroWailmerStarMediumFlippedSpriteSet
    .4byte gIntroWailmerStarMediumSpriteSet
    .4byte gIntroWailmerStarMediumFlippedSpriteSet
    .4byte gIntroWailmerStarMediumSpriteSet

    .4byte gIntroWailmerStarLargeSpriteSet
    .4byte gIntroWailmerStarLargeFlippedSpriteSet
    .4byte gIntroWailmerStarLargeSpriteSet
    .4byte gIntroWailmerStarLargeFlippedSpriteSet
    .4byte gIntroWailmerStarLargeSpriteSet

gIntroScene8WailmerLaunch_DebrisMovement:: @ 0x086A7C68
	.byte 0x05, 0x02, 0x03, 0x01, 0x06, 0x01
	.align 2,0
	.byte 0x05, 0xFE, 0x03, 0xFF, 0x19, 0x02
	.align 2,0
	.byte 0xFB, 0x02, 0xFD, 0x01, 0x28, 0x01
	.align 2,0
	.byte 0xFE, 0x05, 0xFF, 0x03, 0x34, 0x02
	.align 2,0
	.byte 0xFE, 0xFB, 0xFF, 0xFD, 0x34, 0x01
	.align 2,0
	.byte 0, 0, 0, 0, 0, 0
	.align 2, 0

.include "data/intro/oam/scene9_ball_flight.inc"
.2byte 0

gIntroScene9BallFlight_SpriteSets:: @ 0x086A7D20
    .4byte gIntro9LargeBallSpriteSet
    .4byte gIntro9BallCardSpinAnim0SpriteSet
    .4byte gIntro9BallCardSpinAnim1SpriteSet
    .4byte gIntro9BallCardSpinAnim2SpriteSet
    .4byte gIntro9BallCardSpinAnim3SpriteSet
    .4byte gIntro9BallCardSpinAnim4SpriteSet
    .4byte gIntro9BallCardSpinAnim5SpriteSet
    .4byte gIntro9BallCardSpinAnim6SpriteSet
    .4byte gIntro9BallCardSpinAnim7SpriteSet
    .4byte gIntro9BallCardSpinAnim8SpriteSet
    .4byte gIntro9BallCardSpinAnim9SpriteSet

gIntroScene9BallFlight_BallXFrameAdjustTable:: @ 0x086A7D4C
	.byte 14, 13, 12, 11, 10, 10,  9,  9,  9,  8
    .byte  8,  8,  7,  7,  6,  6,  5,  4,  3,  3
    .byte  3,  3,  2,  2,  2,  2,  2,  2,  1,  1
    .byte  1,  1,  1,  1,  1,  1,  1,  1,  1,  1
    .byte -1, -1, -1, -1, -1, -2, -2, -2, -2, -3
    .byte -3, -4, -4, -5, -5, -6, -6, -6, -6, -6
    .byte -6, -6, -6, -6, -6, -6, -6, -6, -6, -6
    .byte -6, -6, -6, -6, -6, -6, -6, -6, -6, -6
    .byte -6, -6, -6, -6, -6, -6, -6, -6, -6, -6

    .space 0x2

gNameEntryCursorSpriteSets:: @ 0x086A7DA8
	.4byte gHighScoreNameEntryCursor0SpriteSet
    .4byte gHighScoreNameEntryCursor1SpriteSet

gHighScoreScreenSpriteSets:: @ 0x086A7DB0
	.4byte gHighScorePageRightArrowSpriteSet
    .4byte gHighScorePageLeftArrowSpriteSet
    .4byte gHighScoreStartTransmissionPopupSpriteSet
    .4byte gHighScoreTransmittingPopupSpriteSet
    .4byte gHighScoreTransmissionErrorPopupSpriteSet
    .4byte gHighScoreTransmissionCompletePopupSpriteSet
    .4byte gHighScoreDeleteConfirmationPopupSpriteSet
    .4byte gHighScorePressStart0SpriteSet
    .4byte gHighScorePressStart1SpriteSet

gCompletionBannerSpriteSets:: @ 0x086A7DD4
	.4byte gHighScoreDexCompletionBanner0SpriteSet
    .4byte gHighScoreDexCompletionBanner1SpriteSet
    .4byte gHighScoreDexCompletionBanner2SpriteSet
    .4byte gHighScoreDexCompletionBanner3SpriteSet
    .4byte gHighScoreDexCompletionBanner4SpriteSet

.include "data/high_scores/oam/name_entry_cursor.inc"
.include "data/high_scores/oam/page_arrows.inc"
.include "data/high_scores/oam/transmissions.inc"
.include "data/high_scores/oam/delete_confirmation.inc"
.include "data/high_scores/oam/press_start.inc"
.include "data/high_scores/oam/dex_completion_banner.inc"

gScorePaletteAnimOffsets:: @ 0x086A7FA4
	.byte 0x0B, 0x0B, 0xEA;
	.align 1, 0;

gScorePaletteResetOffsets:: @ 0x086A7FA8
	.byte 0x00, 0xF5, 0xEA;
	.align 1, 0;

gHighScoreCharToTileMap:: @ 0x086A7FAC
	.2byte   0,   1,   2,   3,   4,   5,   6,   7,   8,   9,  10,  11,  12,  13,  14,  15
	.2byte  16,  17,  18,  19,  20,  21,  22,  23,  24,  25,  26,  27,  28,  29,  30,  31
	.2byte 352, 353, 354, 355, 356, 357, 358, 359, 360, 361

.include "data/titlescreen/oam/flippers_and_start.inc"
.include "data/titlescreen/oam/menu_anim_no_save.inc"
.include "data/titlescreen/oam/menu_flipper_cursors_no_save.inc"
.include "data/titlescreen/oam/delete_confirmation.inc"
.include "data/titlescreen/oam/unused_6a8b0e.inc"
.include "data/titlescreen/oam/menu_anim_save.inc"
.include "data/titlescreen/oam/menu_flipper_cursors_save.inc"
.include "data/titlescreen/oam/delete_confirmation_dup.inc"

gTitleMenuStateTable:: @ 0x086A964C
	.2byte STATE_GAME_MAIN
	.2byte STATE_FIELD_SELECT
	.2byte STATE_POKEDEX
	.2byte STATE_OPTIONS
	.2byte STATE_SCORES_MAIN
	.2byte STATE_EREADER
	.2byte STATE_TITLE
	.2byte STATE_GAME_IDLE
	.2byte STATE_SCORES_IDLE
	.2byte STATE_INTRO
	.2byte STATE_BONUS_FIELD_SELECT

gTitlePressStartAnimDurations:: @ 0x086A9662
	.byte 0x14, 0x05, 0x14, 0x05

gTitleMenuSlideInAnimData:: @ 0x086A9666
	.byte 0x01, 0x05
	.byte 0x03, 0x05
	.byte 0x01, 0x05
	.byte 0x03, 0x05
	.byte 0x01, 0x05
	.byte 0x03, 0x05

gTitleMenuSlideOutAnimSpriteGroupData:: @ 0x086A9672
	.byte 0x00, 0x10
	.byte 0x01, 0x04
	.byte 0x02, 0x10
	.byte 0x01, 0x04
	.byte 0x00, 0x10
	.byte 0x01, 0x04
	.byte 0x02, 0x10
	.byte 0x01, 0x04
	.byte 0x00, 0x00

gTitleNoSaveArrowPositions:: @ 0x086A9684
	@Vector16 pairs
	.2byte 0x004B, 0x003C;
	.2byte 0x0052, 0x004A;
	.2byte 0x0052, 0x0058;
	.2byte 0x0052, 0x0066;

gTitleNoSaveSelectorPositions:: @ 0x086A9694
	@Vector16 pairs
	.2byte 0x0095, 0x003C;
	.2byte 0x008E, 0x004A;
	.2byte 0x008E, 0x0058;
	.2byte 0x008E, 0x0066;

gTitleNoSaveMenuActions:: @ 0x086A96A4
	.2byte MENU_ACTION_TYPE_FIELD_SELECT
	.2byte MENU_ACTION_TYPE_POKEDEX
	.2byte MENU_ACTION_TYPE_OPTIONS
	.2byte MENU_ACTION_TYPE_SCORES

gTitleSavedArrowPositions:: @ 0x086A96AC
	@Vector16 pairs
	.2byte 0x0052, 0x0038;
	.2byte 0x0052, 0x0045;
	.2byte 0x0052, 0x0052;
	.2byte 0x0052, 0x005F;
	.2byte 0x0052, 0x006B;

gTitleSavedSelectorPositions:: @ 0x086A96C0
	@Vector16 pairs
	.2byte 0x008E, 0x0038;
	.2byte 0x008E, 0x0045;
	.2byte 0x008E, 0x0052;
	.2byte 0x008E, 0x005F;
	.2byte 0x008E, 0x006B;

gTitleSavedMenuActions:: @ 0x086A96D4
	.2byte MENU_ACTION_TYPE_FIELD_SELECT
	.2byte MENU_ACTION_TYPE_CONTINUE_GAME
	.2byte MENU_ACTION_TYPE_POKEDEX
	.2byte MENU_ACTION_TYPE_OPTIONS
	.2byte MENU_ACTION_TYPE_SCORES

@ .incbin "baserom.gba", 0x6A96DE, 0x6 @ 0x6A96E4 - 0x6A96DE
@ Can't find code pointing to this... possibly part of the last array when testing?
    .2byte 0x0500, 0x0302, 0x0000

gTitlePressStartSpriteSets:: @ 0x086A96E4
	.4byte gTitleFlippersAndStartAnim0SpriteSet
	.4byte gTitleFlippersAndStartAnim1SpriteSet
	.4byte gTitleFlippersAndStartAnim2SpriteSet
	.4byte gTitleFlippersAndStartAnim3SpriteSet
	.4byte gTitleDeleteSaveConfirmationPopupSpriteSet

gTitleNoSaveDefaultSprites:: @ 0x086A96F8
	.4byte gTitleMenuNoSaveLeftCursorFlipperAnim0SpriteSet
	.4byte gTitleMenuNoSaveLeftCursorFlipperAnim1SpriteSet
	.4byte gTitleMenuNoSaveLeftCursorFlipperAnim2SpriteSet
	.4byte gTitleMenuNoSaveRightCursorFlipperAnim0SpriteSet
	.4byte gTitleMenuNoSaveRightCursorFlipperAnim1SpriteSet
	.4byte gTitleMenuNoSaveRightCursorFlipperAnim2SpriteSet
	.4byte gTitleMenuNoSavePanelAnim0SpriteSet

gTitleNoSaveAnimSprites:: @ 0x086A9714
@ Animates the window for the menu panel, from thin to full size, with options
	.4byte gTitleMenuNoSavePanelAnim0SpriteSet
	.4byte gTitleMenuNoSavePanelAnim1SpriteSet
	.4byte gTitleMenuNoSavePanelAnim2SpriteSet
	.4byte gTitleMenuNoSavePanelAnim3SpriteSet
	.4byte gTitleMenuNoSavePanelAnim4SpriteSet
	.4byte gTitleMenuNoSavePanelAnim5SpriteSet
	.4byte gTitleMenuNoSavePanelAnim6SpriteSet
	.4byte gTitleMenuNoSavePanelAnim7SpriteSet
	.4byte gTitleMenuNoSavePanelAnim8SpriteSet
	.4byte gTitleMenuNoSavePanelAnim9SpriteSet
	.4byte gTitleMenuNoSavePanelAnim10SpriteSet
	.4byte gTitleMenuNoSavePanelAnim11SpriteSet
	.4byte 0x00000000

gTitleMenuRetractDurations:: @ 0x086A9748
	.byte 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0

gTitleSavedDefaultSprites:: @ 0x086A975C
	.4byte gTitleMenuSaveLeftCursorFlipperAnim0SpriteSet
	.4byte gTitleMenuSaveLeftCursorFlipperAnim1SpriteSet
	.4byte gTitleMenuSaveLeftCursorFlipperAnim2SpriteSet
	.4byte gTitleMenuSaveRightCursorFlipperAnim0SpriteSet
	.4byte gTitleMenuSaveRightCursorFlipperAnim1SpriteSet
	.4byte gTitleMenuSaveRightCursorFlipperAnim2SpriteSet
	.4byte gTitleMenuSavePanelAnim0SpriteSet

gTitleSavedAnimSprites:: @ 0x086A9778
	.4byte gTitleMenuSavePanelAnim0SpriteSet
	.4byte gTitleMenuSavePanelAnim1SpriteSet
	.4byte gTitleMenuSavePanelAnim2SpriteSet
	.4byte gTitleMenuSavePanelAnim3SpriteSet
	.4byte gTitleMenuSavePanelAnim4SpriteSet
	.4byte gTitleMenuSavePanelAnim5SpriteSet
	.4byte gTitleMenuSavePanelAnim6SpriteSet
	.4byte gTitleMenuSavePanelAnim7SpriteSet
	.4byte gTitleMenuSavePanelAnim8SpriteSet
	.4byte gTitleMenuSavePanelAnim9SpriteSet
	.4byte gTitleMenuSavePanelAnim10SpriteSet
	.4byte gTitleMenuSavePanelAnim11SpriteSet
	.4byte 0x00000000

gEReaderAccessButtonSequence:: @ 0x086A97AC
	.2byte L_BUTTON
	.2byte R_BUTTON
	.2byte L_BUTTON
	.2byte R_BUTTON
	.2byte L_BUTTON
	.2byte R_BUTTON
	.2byte -1

	.align 2, 0


gSpriteSetRawDup_gPokedexSpriteSets:: @ 0x086A97BC
    .4byte gPackedOamDup_gPokedexCursorHandSpriteSet
    .4byte gPackedOamDup_gPokedexCursorHandSpriteSet_Plus1
    .4byte gPackedOamDup_gPokedexPressSelectText0SpriteSet
    .4byte gPackedOamDup_gPokedexPressSelectText1SpriteSet
    .4byte gPackedOamDup_gPokedexPressSelectText2SpriteSet
    .4byte gPackedOamDup_gPokedexPressSelectText3SpriteSet
    .4byte gPackedOamDup_gPokedexPressSelectText4SpriteSet
    .4byte gPackedOamDup_gPokedexPressSelectText5SpriteSet
    .4byte gPackedOamDup_gPokedexPressSelectText6SpriteSet
    .4byte gPackedOamDup_gPokedexPressSelectText7SpriteSet
    .4byte gPackedOamDup_gPokedexPressSelectText8SpriteSet
    .4byte gPackedOamDup_gPokedexPressSelectText9SpriteSet
    .4byte gPackedOamDup_gPokedexPressSelectText10SpriteSet
    .4byte gPackedOamDup_gPokedexMonPortraitSpriteSet
    .4byte gPackedOamDup_gPokedexCatchSpriteSpriteSet
    .4byte gPackedOamDup_gPokedexCatchSpriteSpriteSet_Plus1
    .4byte gPackedOamDup_gPokedexCatchSpriteSpriteSet_Plus2
    .4byte gPackedOamDup_gPokedexScrollIndicatorSpriteSet
    .4byte gPackedOamDup_gPokedexStartTransmissionPopupSpriteSet
    .4byte gPackedOamDup_gPokedexTransmittingPopupSpriteSet
    .4byte gPackedOamDup_gPokedexTransmissionErrorPopupSpriteSet
    .4byte gPackedOamDup_gPokedexTransferCompletePopupSpriteSet
    .4byte gPackedOamDup_gPokedexDeleteConfirmationPopupSpriteSet
    .4byte gPackedOamDup_gPokedexHatchSpriteSpriteSet
    .4byte gPackedOamDup_gPokedexHatchSpriteSpriteSet_Plus1
    .4byte gPackedOamDup_gPokedexHatchSpriteSpriteSet_Plus2
    .4byte gPackedOamDup_gPokedexHatchSpriteSpriteSet_Plus3
    .4byte gPackedOamDup_gPokedexHatchSpriteSpriteSet_Plus4
    .4byte gPackedOamDup_gPokedexHatchSpriteSpriteSet_Plus5
    .4byte gPackedOamDup_gPokedexHatchSpriteSpriteSet_Plus6
    .4byte gPackedOamDup_gPokedexHatchSpriteSpriteSet_Plus7
    .4byte gPackedOamDup_gPokedexHatchSpriteSpriteSet_Plus8
    .4byte gPackedOamDup_gPokedexHatchSpriteSpriteSet_Plus9
    .4byte gPackedOamDup_gPokedexHatchSpriteSpriteSet_Plus10
    .4byte gPackedOamDup_gPokedexHatchSpriteSpriteSet_Plus11
    .4byte gPackedOamDup_gPokedexHatchSpriteSpriteSet_Plus12
    .4byte gPackedOamDup_gPokedexHatchSpriteSpriteSet_Plus13
    .4byte gPackedOamDup_gPokedexHatchSpriteSpriteSet_Plus14
    .4byte gPackedOamDup_gEreaderNotConnectedSpriteSet
    .4byte gPackedOamDup_gEreaderLinkConnectingAnim1SpriteSet
    .4byte gPackedOamDup_gEreaderLinkConnectingAnim2SpriteSet
    .4byte gPackedOamDup_gEreaderLinkConnectingAnim3SpriteSet
    .4byte gPackedOamDup_gEreaderLinkConnectingAnim4SpriteSet
    .4byte gPackedOamDup_gEreaderLinkConnectingAnim5SpriteSet
    .4byte gPackedOamDup_gEreaderLinkConnectingAnim6ConnectedSpriteSet
    .4byte gPackedOamDup_gEreaderLinkConnectionScreenLitSpriteSet
    .4byte gPackedOamDup_gEreaderLinkConnectionFailedSpriteSet
    .4byte gPackedOamDup_gPokedexPressStart0SpriteSet
    .4byte gPackedOamDup_gPokedexPressStart1SpriteSet
    .4byte gPackedOamDup_gPokedexCompletionBadgeSpriteSet
    .4byte gPackedOamDup_gPokedexPressSelectText11SpriteSet
    .4byte gPackedOamDup_gPokedexTextPageChangeArrowDown0SpriteSet
    .4byte gPackedOamDup_gPokedexTextPageChangeArrowDown1SpriteSet
    .4byte gPackedOamDup_gPokedexTextPageChangeArrowUp0SpriteSet
    .4byte gPackedOamDup_gPokedexTextPageChangeArrowUp1SpriteSet

.include "data/pokedex/oam/hand_cursor_packed_dup.inc"
.include "data/pokedex/oam/press_select_packed_dup.inc"
.include "data/pokedex/oam/mon_portrait_packed_dup.inc"
.include "data/pokedex/oam/catch_sprites_packed_dup.inc"

.include "data/pokedex/oam/scroll_indicator_packed_dup.inc"
.include "data/pokedex/oam/transmissions_packed_dup.inc"
.include "data/pokedex/oam/delete_confirmation_packed_dup.inc"
.include "data/pokedex/oam/hatch_sprites_packed_dup.inc"
.include "data/ereader/oam/connectivity_frames_packed_dup.inc"
.include "data/pokedex/oam/press_start_packed_dup.inc"
.include "data/pokedex/oam/completion_badge_packed_dup.inc"
.include "data/pokedex/oam/press_select2_packed_dup.inc"
.include "data/pokedex/oam/page_change_arrows_packed_dup.inc"
.include "data/pokedex/oam/unused_6a9fc0.inc"

.include "data/high_scores/oam/name_entry_cursor_packed_dup.inc"
.include "data/high_scores/oam/page_arrows_packed_dup.inc"
.include "data/high_scores/oam/transmissions_packed_dup.inc"
.include "data/high_scores/oam/delete_confirmation_packed_dup.inc"

.include "data/high_scores/oam/press_start_packed_dup.inc"
.include "data/high_scores/oam/dex_completion_banner_packed_dup.inc"
    .2byte 0xC

gSpriteSetRawDup_gFieldSelectSpriteSets:: @ 0x086AA20C
    .4byte gPackedOamDup_gFieldSelectFullHighlightSpriteSet
    .4byte gPackedOamDup_gFieldSelectFullShadowSpriteSet
    .4byte gPackedOamDup_gFieldSelectDim3SpriteSet
    .4byte gPackedOamDup_gFieldSelectDim2SpriteSet
    .4byte gPackedOamDup_gFieldSelectDim1SpriteSet
    .4byte gPackedOamDup_gFieldSelectRubyBoardNameHighlightSpriteSet
    .4byte gPackedOamDup_gFieldSelectSapphireBoardNameHighlightSpriteSet
    .4byte gPackedOamDup_gBonusFieldSelectBackgroundDimSpriteSet
    .4byte gPackedOamDup_gBonusFieldSelectDusclopsNameSpriteSet
    .4byte gPackedOamDup_gBonusFieldSelectKecleonNameSpriteSet
    .4byte gPackedOamDup_gBonusFieldSelectSphealNameSpriteSet
    .4byte gPackedOamDup_gBonusFieldSelectGroudonNameSpriteSet
    .4byte gPackedOamDup_gBonusFieldSelectKyogreNameSpriteSet
    .4byte gPackedOamDup_gBonusFieldSelectRayquazaNameSpriteSet
    .4byte gPackedOamDup_gFieldSelectBallSpeedNormal0SpriteSet
    .4byte gPackedOamDup_gFieldSelectBallSpeedNormal1SpriteSet
    .4byte gPackedOamDup_gFieldSelectBallSpeedSlow0SpriteSet
    .4byte gPackedOamDup_gFieldSelectBallSpeedSlow1SpriteSet

.include "data/field_select/oam/field_select_spriteset_packed_dup.inc"
.include "data/field_select/oam/bonus_field_select_spriteset_packed_dup.inc"
.include "data/field_select/oam/field_select_ball_speed_spriteset_packed_dup.inc"

gUnknown_086AA4A8:: @ 0x086AA4A8
    .4byte gUnknown_086AA55C
    .4byte gUnknown_086AA564
    .4byte gUnknown_086AA56C
    .4byte gUnknown_086AA574
    .4byte gUnknown_086AA582
    .4byte gUnknown_086AA590
    .4byte gUnknown_086AA5A4
    .4byte gUnknown_086AA5B8
    .4byte gUnknown_086AA5CC
    .4byte gUnknown_086AA5E0
    .4byte gUnknown_086AA5FA
    .4byte gUnknown_086AA620
    .4byte gUnknown_086AA646
    .4byte gUnknown_086AA66C
    .4byte gUnknown_086AA692
    .4byte gUnknown_086AA6B8
    .4byte gUnknown_086AA6E4
    .4byte gUnknown_086AA710
    .4byte gUnknown_086AA742
    .4byte gUnknown_086AA77A
    .4byte gUnknown_086AA7B2
    .4byte gUnknown_086AA7F0
    .4byte gUnknown_086AA82E
    .4byte gUnknown_086AA872
    .4byte gUnknown_086AA8BC
    .4byte gUnknown_086AA906
    .4byte gUnknown_086AA956
    .4byte gUnknown_086AA9A6
    .4byte gUnknown_086AA9FC
    .4byte gUnknown_086AAA52
    .4byte gUnknown_086AAAA8
    .4byte gUnknown_086AAAFE
    .4byte gUnknown_086AAB54
    .4byte gUnknown_086AABAA
    .4byte gUnknown_086AAC00
    .4byte gUnknown_086AAC56
    .4byte gUnknown_086AACAC
    .4byte gUnknown_086AACC6
    .4byte gUnknown_086AACCE
    .4byte gUnknown_086AACD6
    .4byte gUnknown_086AACDE
    .4byte gUnknown_086AACE6
    .4byte gUnknown_086AACEE
    .4byte gUnknown_086AAD08
    .4byte gUnknown_086AAD22

.include "data/unused/oam/unk_086aa55c.inc"

gSpriteSetRawDup_gIntroScene1Torchic_SpriteSets:: @ 0x086AADDC
    .4byte gPackedOamDup_gIntroTitleTextAnimFrame0SpriteSet
    .4byte gPackedOamDup_gIntroTitleTextAnimFrame1SpriteSet
    .4byte gPackedOamDup_gIntroTitleTextAnimFrame2SpriteSet
    .4byte gPackedOamDup_gIntroTitleTextAnimFrame3SpriteSet
    .4byte gPackedOamDup_gIntroTitleTextAnimFrame4SpriteSet
    .4byte gPackedOamDup_gIntroTitleTextAnimFrame5SpriteSet
    .4byte gPackedOamDup_gIntroTitleTextAnimFrame6SpriteSet
    .4byte gPackedOamDup_gIntroTitleTextAnimFrame7SpriteSet
    .4byte gPackedOamDup_gIntroTitleTextAnimFrame8SpriteSet
    .4byte gPackedOamDup_gIntroTitleTextAnimFrame9SpriteSet
    .4byte gPackedOamDup_gIntroTitleTextAnimFrame10SpriteSet
    .4byte gPackedOamDup_gIntroTitleTextAnimFrame11SpriteSet
    .4byte gPackedOamDup_gIntroTitleTextAnimFrame12SpriteSet
    .4byte gPackedOamDup_gIntroTitleTextAnimFrame13SpriteSet
    .4byte gPackedOamDup_gIntroTitleTextAnimFrame14SpriteSet
    .4byte gPackedOamDup_gIntroTitleTextAnimFrame15SpriteSet
    .4byte gPackedOamDup_gIntroTitleTextAnimFrame16SpriteSet
    .4byte gPackedOamDup_gIntroTitleTextAnimFrame17SpriteSet
    .4byte gPackedOamDup_gIntroTitleTextAnimFrame18SpriteSet
    .4byte gPackedOamDup_gIntroTitleTextAnimFrame19SpriteSet
    .4byte gPackedOamDup_gIntroTitleTextAnimFrame20SpriteSet
    .4byte gPackedOamDup_gIntroTitleTextAnimFrame21SpriteSet
    .4byte gPackedOamDup_gIntroTitleTextAnimFrame22SpriteSet
    .4byte gPackedOamDup_gIntroTitleTextAnimFrame23SpriteSet
    .4byte gPackedOamDup_gIntroTitleTextAnimFrame24SpriteSet
    .4byte gPackedOamDup_gIntroTitleTextAnimFrame25SpriteSet
    .4byte gPackedOamDup_gIntroTitleTextAnimFrame26SpriteSet
    .4byte gPackedOamDup_gIntroTitleTextAnimFrame27SpriteSet
    .4byte gPackedOamDup_gIntroTitleTextAnimFrame28SpriteSet
    .4byte gPackedOamDup_gIntroTitleTextAnimFrame29SpriteSet
    .4byte gPackedOamDup_gIntroTitleTextAnimFrame30SpriteSet
    .4byte gPackedOamDup_gIntroTitleTextAnimFrame31SpriteSet
    .4byte gPackedOamDup_gIntroTitleTextAnimFrame32SpriteSet
    .4byte gPackedOamDup_gIntroTitleTextAnimFrame33SpriteSet
    .4byte gPackedOamDup_gIntroTitleTextAnimFrame34SpriteSet
    .4byte gPackedOamDup_gIntroTitleTextAnimFrame35SpriteSet
    .4byte gPackedOamDup_gIntroTitleTextAnimFrame36SpriteSet
    .4byte gPackedOamDup_gIntroTitleTextAnimFrame37SpriteSet
    .4byte gPackedOamDup_gIntroTitleTextAnimFrame38SpriteSet
    .4byte gPackedOamDup_gIntroTitleTextAnimFrame39SpriteSet
    .4byte gPackedOamDup_gIntroTitleTextAnimFrame40SpriteSet
    .4byte gPackedOamDup_gIntroTitleTextAnimFrame41SpriteSet
    .4byte gPackedOamDup_gIntroTitleTextAnimFrame42SpriteSet
    .4byte gPackedOamDup_gIntroTitleTextAnimFrame43SpriteSet
    .4byte gPackedOamDup_gIntroTorchicSpeedLinesSpriteSet
    .4byte gPackedOamDup_gIntroTorchicSpeedLinesHFlipSpriteSet
    .4byte gPackedOamDup_gIntroTorchicShadowSpriteSet
    .4byte gPackedOamDup_gIntroTorchicSpriteSet
    .4byte gPackedOamDup_gIntroTorchicExplosionSpriteSet

.include "data/intro/oam/scene1_title_text_anim_packed_dup.inc"
.include "data/intro/oam/scene1_torchic_packed_dup.inc"

gSpriteSetRawDup_gIntroScene3Treecko_SpriteSets:: @ 0x086AB800
    .4byte gPackedOamDup_gIntroTreeckoShadowSpriteSet

.include "data/intro/oam/scene3_treecko_packed_dup.inc"

    .2byte 0x1, 0x0, 0x4

gSpriteSetRawDup_gIntroScene5Mudkip_SpriteSets:: @ 0x086AB824
    .4byte gPackedOamDup_gIntroMudkipShadowSpriteSet
    .4byte gPackedOamDup_gIntroMudkipSpriteSet
    .4byte gPackedOamDup_gIntroMudkipSceneExplosionSpriteSet

.include "data/intro/oam/scene5_mudkip_packed_dup.inc"

    .2byte 0x0, 0x1, 0x0, 0x4, 0x0

gSpriteSetRawDup_gIntroScene6Chinchou_SpriteSets:: @ 0x086AB8A0
    .4byte gPackedOamDup_gIntroChinchouStarLargeSpriteSet
    .4byte gPackedOamDup_gIntroChinchouStarMediumSpriteSet
    .4byte gPackedOamDup_gIntroChinchouStarSmallSpriteSet
    .4byte gPackedOamDup_gIntroChinchouStarFlippedLargeSpriteSet
    .4byte gPackedOamDup_gIntroChinchouStarFlippedMediumSpriteSet
    .4byte gPackedOamDup_gIntroChinchouStarFlippedSmallSpriteSet

.include "data/intro/oam/scene6_chinchou_packed_dup.inc"

    .2byte 0x3, 0x2, 0x4, 0x1, 0x4, 0x0, 0x4, 0x3
    .2byte 0x5, 0x4, 0x4, 0x4, 0x3, 0x4

gSpriteSetRawDup_gIntroScene7Parade_SpriteSets:: @ 0x086AB910
    .4byte gPackedOamDup_gIntroParadeWailmerSpriteSet

.include "data/intro/oam/scene7_parade_wailmer_packed_dup.inc"
    .2byte 0x1, 0x0, 0x4

gSpriteSetRawDup_gIntroScene8WailmerLaunch_SpriteSets:: @ 0x086AB934
    .4byte gPackedOamDup_gIntroWailmerStarLargeSpriteSet
    .4byte gPackedOamDup_gIntroWailmerStarMediumSpriteSet
    .4byte gPackedOamDup_gIntroWailmerStarSmallSpriteSet
    .4byte gPackedOamDup_gIntroWailmerStarLargeFlippedSpriteSet
    .4byte gPackedOamDup_gIntroWailmerStarMediumFlippedSpriteSet
    .4byte gPackedOamDup_gIntroWailmerStarSmallFlippedSpriteSet
    .4byte gPackedOamDup_gIntroWailmerSpriteSet
    .4byte gPackedOamDup_gIntroWailmerBallSpriteSet

.include "data/intro/oam/scene8_wailmer_packed_dup.inc"

    .2byte 0x3, 0x2, 0x4, 0x1, 0x4, 0x0, 0x4, 0x3
    .2byte 0x5, 0x4, 0x4, 0x4, 0x3, 0x4, 0x0

gSpriteSetRawDup_gIntroScene9BallFlight_SpriteSets:: @ 0x086AB9E8
    .4byte gPackedOamDup_gIntro9BallCardSpinAnim0SpriteSet
    .4byte gPackedOamDup_gIntro9BallCardSpinAnim1SpriteSet
    .4byte gPackedOamDup_gIntro9BallCardSpinAnim2SpriteSet
    .4byte gPackedOamDup_gIntro9BallCardSpinAnim3SpriteSet
    .4byte gPackedOamDup_gIntro9BallCardSpinAnim4SpriteSet
    .4byte gPackedOamDup_gIntro9BallCardSpinAnim5SpriteSet
    .4byte gPackedOamDup_gIntro9BallCardSpinAnim6SpriteSet
    .4byte gPackedOamDup_gIntro9BallCardSpinAnim7SpriteSet
    .4byte gPackedOamDup_gIntro9BallCardSpinAnim8SpriteSet
    .4byte gPackedOamDup_gIntro9BallCardSpinAnim9SpriteSet
    .4byte gPackedOamDup_gIntro9LargeBallSpriteSet

.include "data/intro/oam/scene9_ball_flight_packed_dup.inc"

    .2byte 0xA, 0x0, 0x3, 0x1, 0x3, 0x2, 0x3, 0x3
    .2byte 0x3, 0x4, 0x3, 0x5, 0x3, 0x6, 0x3, 0x7
    .2byte 0x3, 0x8, 0x3, 0x9, 0x3, 0x0, 0x0

gSpriteSetRawDup_gTitlePressStartSpriteSets:: @ 0x086ABAAC
    .4byte gPackedOamDup_gTitleFlippersAndStartAnim0SpriteSet
    .4byte gPackedOamDup_gTitleFlippersAndStartAnim1SpriteSet
    .4byte gPackedOamDup_gTitleFlippersAndStartAnim2SpriteSet
    .4byte gPackedOamDup_gTitleFlippersAndStartAnim3SpriteSet
    .4byte gPackedOamDup_gTitleMenuNoSavePanelAnim0SpriteSet
    .4byte gPackedOamDup_gTitleMenuNoSavePanelAnim1SpriteSet
    .4byte gPackedOamDup_gTitleMenuNoSavePanelAnim2SpriteSet
    .4byte gPackedOamDup_gTitleMenuNoSavePanelAnim3SpriteSet
    .4byte gPackedOamDup_gTitleMenuNoSavePanelAnim4SpriteSet
    .4byte gPackedOamDup_gTitleMenuNoSavePanelAnim5SpriteSet
    .4byte gPackedOamDup_gTitleMenuNoSavePanelAnim6SpriteSet
    .4byte gPackedOamDup_gTitleMenuNoSavePanelAnim7SpriteSet
    .4byte gPackedOamDup_gTitleMenuNoSavePanelAnim8SpriteSet
    .4byte gPackedOamDup_gTitleMenuNoSavePanelAnim9SpriteSet
    .4byte gPackedOamDup_gTitleMenuNoSavePanelAnim10SpriteSet
    .4byte gPackedOamDup_gTitleMenuNoSavePanelAnim11SpriteSet
    .4byte gPackedOamDup_gTitleMenuNoSaveLeftCursorFlipperAnim0SpriteSet
    .4byte gPackedOamDup_gTitleMenuNoSaveLeftCursorFlipperAnim1SpriteSet
    .4byte gPackedOamDup_gTitleMenuNoSaveLeftCursorFlipperAnim2SpriteSet
    .4byte gPackedOamDup_gTitleMenuNoSaveRightCursorFlipperAnim0SpriteSet
    .4byte gPackedOamDup_gTitleMenuNoSaveRightCursorFlipperAnim1SpriteSet
    .4byte gPackedOamDup_gTitleMenuNoSaveRightCursorFlipperAnim2SpriteSet
    .4byte gPackedOamDup_gTitleDeleteSaveConfirmationPopupSpriteSet

.include "data/titlescreen/oam/flippers_and_start_packed_dup.inc"
.include "data/titlescreen/oam/menu_anim_no_save_packed_dup.inc"
.include "data/titlescreen/oam/menu_flipper_cursors_no_save_packed_dup.inc"
.include "data/titlescreen/oam/delete_confirmation_packed_dup.inc"
.include "data/titlescreen/oam/unused_6ac35e.inc"
    .2byte 0x28

gSpriteSetRawDup_gTitleSavedAnimSprites:: @ 0x086AC3D8
    .4byte gPackedOamDup_gTitleMenuSavePanelAnim0SpriteSet_Minus4
    .4byte gPackedOamDup_gTitleMenuSavePanelAnim0SpriteSet_Minus3
    .4byte gPackedOamDup_gTitleMenuSavePanelAnim0SpriteSet_Minus2
    .4byte gPackedOamDup_gTitleMenuSavePanelAnim0SpriteSet_Minus1
    .4byte gPackedOamDup_gTitleMenuSavePanelAnim0SpriteSet
    .4byte gPackedOamDup_gTitleMenuSavePanelAnim1SpriteSet
    .4byte gPackedOamDup_gTitleMenuSavePanelAnim2SpriteSet
    .4byte gPackedOamDup_gTitleMenuSavePanelAnim3SpriteSet
    .4byte gPackedOamDup_gTitleMenuSavePanelAnim4SpriteSet
    .4byte gPackedOamDup_gTitleMenuSavePanelAnim5SpriteSet
    .4byte gPackedOamDup_gTitleMenuSavePanelAnim6SpriteSet
    .4byte gPackedOamDup_gTitleMenuSavePanelAnim7SpriteSet
    .4byte gPackedOamDup_gTitleMenuSavePanelAnim8SpriteSet
    .4byte gPackedOamDup_gTitleMenuSavePanelAnim9SpriteSet
    .4byte gPackedOamDup_gTitleMenuSavePanelAnim10SpriteSet
    .4byte gPackedOamDup_gTitleMenuSavePanelAnim11SpriteSet
    .4byte gPackedOamDup_gTitleMenuSaveLeftCursorFlipperAnim0SpriteSet
    .4byte gPackedOamDup_gTitleMenuSaveLeftCursorFlipperAnim1SpriteSet
    .4byte gPackedOamDup_gTitleMenuSaveLeftCursorFlipperAnim2SpriteSet
    .4byte gPackedOamDup_gTitleMenuSaveRightCursorFlipperAnim0SpriteSet
    .4byte gPackedOamDup_gTitleMenuSaveRightCursorFlipperAnim1SpriteSet
    .4byte gPackedOamDup_gTitleMenuSaveRightCursorFlipperAnim2SpriteSet
    .4byte gPackedOamDup_DeleteSaveConfirmationPopupDuplicate

.include "data/titlescreen/oam/menu_anim_save_packed_dup.inc"
.include "data/titlescreen/oam/menu_flipper_cursors_save_packed_dup.inc"
.include "data/titlescreen/oam/delete_confirmation_dup_packed_dup.inc"

.include "data/unused/oam/unk_6accae.inc"

gWallCollisionPositionCorrection:: @ 0x086ACD50
	.byte 1, 0; .2byte 65280
	.byte 1, 1; .2byte 49408
	.byte 0, 1; .2byte 48896
	.byte -1, 1; .2byte 33024
	.byte -1, 0; .2byte 32512
	.byte -1, -1; .2byte 16640
	.byte 0, -1; .2byte 16128
	.byte 1, -1; .2byte 256
	.byte 1, 0; .2byte 0

gFlipperCollisionAngleCorrection:: @ 0x086ACD74
	.byte 1, 1; .2byte 49152
	.byte -1, 1; .2byte 32768
	.byte -1, -1; .2byte 16384
	.byte 1, -1; .2byte 0

gFlipperCollisionAngles:: @ 0x086ACD84
	.2byte 57512, 62244
	.2byte 58604, 63154
	.2byte 59878, 64064
	.2byte 60970, 64974
	.2byte 62062,   364
	.2byte 63336,  1274
	.2byte 64428,  2184
	.2byte     0,  3094
	.2byte  1274,  4004
	.2byte  2548,  4914
	.2byte  3822,  5824
	.2byte  5096,  6734
	.2byte  6370,  7644

gFlipperCollisionFrameMapping:: @ 0x086ACDB8
    @ 12 sets of 5 bytes
    .byte  0,  0,  0,  0,  0
    .byte  0,  1,  2,  3,  4
    .byte  2,  3,  4,  5,  6
    .byte  4,  5,  6,  7,  8
    .byte  6,  7,  8,  9, 10
    .byte  8,  9, 10, 10, 10
    .byte 10, 10, 10, 10, 10
    .byte  2,  2,  1,  1,  0
    .byte  4,  4,  3,  3,  2
    .byte  6,  6,  5,  5,  4
    .byte  8,  8,  7,  7,  6
    .byte 10, 10,  9,  9,  8

gBounceBackForceMagnitudes:: @ 0x086ACDF4
	.2byte 0x0000, 0x00F0, 0x008C, 0x00C8
	.2byte 0,0,0,0,0,0,0,0

@ suspected as board level collision detection logic; one per board;
@ similar contents for boards decompiled.
BoardCollisionFuncts:: @ 0x086ACE0C
	.4byte CollisionCheck_Ruby, CollisionCheck_Sapphire;
	.4byte CollisionCheck_Dusclops, CollisionCheck_Kecleon;
	.4byte CollisionCheck_Kyogre, CollisionCheck_Groudon;
	.4byte CollisionCheck_Rayquaza, CollisionCheck_Spheal;

gFlipperLaunchVelocityParams:: @ 0x086ACE2C
	.2byte 15456,  8192
	.2byte 16384,  8192
	.2byte 17312,  8192
	.2byte 18240,  8192
	.2byte 19168,  8192
	.2byte 20096,  8192
	.2byte 21024,  8192
	.2byte 21952,  8192
	.2byte 22880,  8192
	.2byte 23808,  8192
	.2byte 24736,  8192
	.2byte 25664,  8192
	.2byte 26592,  8192

gWallEscapeOffsets:: @ 0x086ACE60
	@Vector16 pairs
	.2byte  1,  0;
	.2byte -1,  0;
	.2byte  0,  1;
	.2byte  0, -1;

gSapphireTargetBumperIndexMap:: @ 0x086ACE70
    .2byte 0, 1, 2, 3, 4, 5, 6, 7, 8, 1, 2, 3, 9
    .space 0x2

gFlipperLineGeometry:: @ 0x086ACE8C
	@tagged in sets of 4
	.2byte 0x0004, 0x0010, 0x001B, 0x001E;
	.2byte 0x0004, 0x0010, 0x001D, 0x001B;
	.2byte 0x0004, 0x0010, 0x001C, 0x001A;
	.2byte 0x0004, 0x0010, 0x001D, 0x0017;
	.2byte 0x0004, 0x0010, 0x001E, 0x0015;
	.2byte 0x0004, 0x0010, 0x001E, 0x0012;
	.2byte 0x0004, 0x0010, 0x001E, 0x0010;
	.2byte 0x0004, 0x0010, 0x001E, 0x000E;
	.2byte 0x0004, 0x0010, 0x001D, 0x000D;
	.2byte 0x0004, 0x0010, 0x001C, 0x000A;
	.2byte 0x0004, 0x0010, 0x001C, 0x0008;
	.2byte 0x0004, 0x0010, 0x001B, 0x0005;
	.2byte 0x0004, 0x0010, 0x0019, 0x0003;

gFlipperBaseXPositions:: @ 0x086ACEF4
	.2byte 0x0053, 0x007D

gModeBannerTilemaps:: @ 0x086ACEF8
	.4byte 0x000000
	.4byte gRubyChinchouCatchBurstBanner_Gfx
	.4byte gMainCatchModeBanner_Gfx
	.4byte gMainBoardEvoBanner_Gfx
	.4byte gMainBoardTravel_Gfx
	.4byte gMainBoardJirachiBanner_Gfx
	.4byte gRubyLotadCatchBurstBanner_Gfx
	.4byte gSapphireShroomishCatchBurstBanner_Gfx

gModeBanner_Pals:: @ 0x086ACF18
    .4byte 0x000000
    .4byte gRubyChinchouCatchBurstBanner_Pal
    .4byte gMainCatchModeBanner_Pal
    .4byte gMainBoardEvoBanner_Pal
    .4byte gMainBoardTravel_Pal
    .4byte gMainBoardJirachiBanner_Pal
    .4byte gRubyLotadCatchBurstBanner_Pal
    .4byte gSapphireShroomishCatchBurstBanner_Pal

gCaptureSequenceTimings:: @ 0x086ACF38
    @frame timer, 34 frame states.
    .2byte 20, 5, 4, 4, 4
    .2byte 4, 4, 4, 4, 4
    .2byte 4, 1, 100, 1, 10
    .2byte 4, 4, 4, 6, 6
    .2byte 6, 6, 6, 6, 6
    .2byte 6, 1, 6, 3, 1
    .2byte 120, 1, 238, 280

    .space 0x4

gCaptureHit_Pal:: @ 0x086ACF80
	.incbin "graphics/stage/main/capture.gbapal"

gEvoItemPositions:: @ 0x086ACFA0
    .2byte 52, 151
    .2byte 86, 83
    .2byte 89, 202
    .2byte 132, 186
    .2byte 113, 248
    .2byte 184, 220
    .2byte 14, 140
    .2byte 185, 161
    .2byte 93, 83
    .2byte 113, 248
    .2byte 142, 186
    .2byte 167, 202
    .2byte 66, 197
    .2byte 109, 146
    .2byte 48, 58
    .2byte 200, 192

gCaughtTextChars:: @ 0x086ACFE0
	.2byte 'W','A','S',' ','C','A','U','G','H','T';

gCaptureShakeOffsets:: @ 0x086ACFF4
    .byte 0, 1, 2, 3, 1, 2, 4, 5, 1, 1, 6, 7

gShopItemData:: @ 0x086AD000
    @ 47 sets of data for roulette window display / shop data
    @ (See prize_definitions.h for index position meaning)
    @ slot 46 is confirm bonus game; slot 47 is confirm travel

    @ Lit tile Ix, Unlit TileIx, paletteIx, shop price
	.2byte 1, 0, 0, 10         @ 30 Sec saver
    .2byte 3, 2, 1, 20         @ 60 Sec saver
    .2byte 5, 4, 2, 30         @ 90 Sec saver
    .2byte 7, 6, 3, 50         @ Pichu Saver
    .2byte 0x15, 0x14, 0xa, 99 @ Extra ball
    .2byte 0x9, 0x8, 0x4, 0    @ Small Point Bonus
    .2byte 0xb, 0xa, 0x5, 0    @ Big Point Bonus
    .2byte 0x17, 0x16, 0xb, 0  @ Random Bonus Multiplier
    .2byte 0x19, 0x18, 0xc, 0  @ Start Catch Mode
    .2byte 0x1b, 0x1a, 0xd, 0  @ Start Evo Mode

    .2byte 0xd, 0xc, 0x6, 40   @ Ball Upgrade to Great
    .2byte 0xf, 0xe, 0x7, 40   @ Ball Upgrade to Ultra
    .2byte 0x11, 0x10, 0x8, 40 @ Ball Upgrade to Master
    .2byte 0x13, 0x12, 0x9, 40 @ Ball Upgrade MAX
	.2byte 0x1d, 0x1c, 0xe, 0  @ Start Slots Card
    .2byte 0x1f, 0x1e, 0xf, 0  @ Goto Next Card
    .2byte 0x39, 0x38, 0x1c, 0 @ Travel Ramp Indicator Card
    .2byte 0x33, 0x32, 0x19, 0 @ 10 Coins
    .2byte 0x35, 0x34, 0x1a, 0 @ 30 Coins
    .2byte 0x37, 0x36, 0x1b, 0 @ 50 Coins

    .2byte 0x31, 0x30, 0x18, 40 @ 30 Sec extra bonus stage time
    .2byte 0x2b, 0x2a, 0x15, 0  @ Jirachi catch Mode
    .2byte 0x2d, 0x2c, 0x16, 60 @ Wiscash Spheal delivery (ruby board)
    .2byte 0x2f, 0x2e, 0x17, 60 @ Pelipper Spheal delivery (sapphire board)
    .2byte 0x41, 0x40, 0x20, 0  @ 1M Points
    .2byte 0x43, 0x42, 0x21, 0  @ 2M Points
    .2byte 0x45, 0x44, 0x22, 0  @ 3M Points
    .2byte 0x47, 0x46, 0x23, 0  @ 4M Points
    .2byte 0x49, 0x48, 0x24, 0  @ 5M Points
    .2byte 0x4b, 0x4a, 0x25, 0  @ 6M Points

    .2byte 0x4d, 0x4c, 0x26, 0  @ 7M Points
    .2byte 0x4f, 0x4e, 0x27, 0  @ 8M Points
    .2byte 0x51, 0x50, 0x28, 0  @ 9M Points
    .2byte 0x3b, 0x3a, 0x1d, 0  @ 100 Points
    .2byte 0x3d, 0x3c, 0x1e, 0  @ 500 Points
    .2byte 0x3f, 0x3e, 0x1f, 0  @ 900 Points
    .2byte 0x53, 0x52, 0x29, 0  @ Bonus Mult +1
    .2byte 0x55, 0x54, 0x2a, 0  @ Bonus Mult +2
    .2byte 0x57, 0x56, 0x2b, 0  @ Bonus Mult +3
    .2byte 0x59, 0x58, 0x2c, 0  @ Bonus Mult +4

    .2byte 0x5b, 0x5a, 0x2d, 0  @ Bonus Mult +5
    .2byte 0x23, 0x22, 0x11, 0  @ Duskull Bonus
    .2byte 0x21, 0x20, 0x10, 0  @ Kecleon Bonus
    .2byte 0x27, 0x26, 0x13, 0  @ Kyogre Bonus
    .2byte 0x25, 0x24, 0x12, 0  @ Groudon Bonus
    .2byte 0x29, 0x28, 0x14, 0  @ Rayquaza Bonus
    .2byte 0x5d, 0x5c, 0x2e, 0  @ Confirm bonus game start
    .2byte 0x5f, 0x5e, 0x2f, 0  @ Confirm travel move

.include "data/board/shared/mode_slots//roulette_wheel_contents.inc"

gShopCursorToItemMap:: @ 0x086AD2DE
	.2byte 0x0000, 0x0001, 0x0002, 0x000A, 0x0014;
	.2byte 0x0003, 0x0016, 0x0004;

gEggAnimationFrameData:: @ 0x086AD2EE
    @ sapphireEggOamIx, frameTimer, CaveOamIx, EggTileIx
	.2byte   0,   1,   0,   0
	.2byte   2,   7,   1,   0
	.2byte   3,   7,   2,   0
	.2byte   4,  57,   0,   0
	.2byte   4,  10,   0,   0
	.2byte   5,  10,   3,   0
	.2byte   6,  10,   4,   0
	.2byte   5,  10,   3,   0
	.2byte   7,   7,   5,   0
	.2byte   8,   7,   1,   1
	.2byte   9,   7,   2,   1
	.2byte   0,  40,   0,   0
	.2byte   0,  90,   0,   0
	.2byte  10,   7,   0,   0
	.2byte  11,   7,   0,   0
	.2byte  10,   7,   0,   0
	.2byte  11,   7,   0,   0
	.2byte  10,   7,   0,   0
	.2byte  11,   7,   0,   0
	.2byte   0,  20,   0,   0
	.2byte  10,   7,   0,   0
	.2byte  11,   7,   0,   0
	.2byte  12,   7,   0,   1
	.2byte  13,   7,   0,   2
	.2byte  12,   7,   0,   1
	.2byte  13,   7,   0,   2
	.2byte   0,  20,   0,   0
	.2byte  14,  15,   0,   3
	.2byte  15,   6,   0,   4
	.2byte  16,   6,   0,   5
	.2byte  17,   6,   0,   5
	.2byte  18,   6,   0,   6
	.2byte  19, 256,   0,   6
	.2byte   0, 128,   0,   6

gCatchTile_SequentialFramesetData:: @ 0x086AD3FE
    @ OamIx, timeTillChange
    .2byte 0, 3
    .2byte 1, 1
    .2byte 2, 2
    .2byte 3, 2
    .2byte 4, 1
    .2byte 6, 3
    .2byte 7, 2
    .2byte 10, 4
    .2byte 11, 4
    .2byte 12, 3
    .2byte 8, 2
    .2byte 13, 2

    @ 8 bytes unidentified data
    .byte 0, 0, 0, 0x70, 0, 0, 0xff, 0x7f

gCatchMonRevealFrameData:: @ 0x086AD436
	.2byte 0x0000, 0x0005
	.2byte 0x0001, 0x0003
	.2byte 0x0002, 0x0004
	.2byte 0x0003, 0x0004
	.2byte 0x0004, 0x0005
	.2byte 0x0005, 0x0006
	.2byte 0x0006, 0x0006
	.2byte 0x0006, 0x7000


gEvoShopAnimFrames:: @ 0x086AD456
	.2byte 0x0006, 0x0007, 0x0008, 0x0003, 0x0009, 0x000A, 0x0000;
	.2byte 0x0000, 0x0001, 0x0002, 0x0003, 0x0004, 0x0005, 0x0006;

    .align 2, 0
gEvoItemAppear_GfxList:: @ 0x086AD474
	.4byte gEvoExAppear_Gfx
	.4byte gEvoLeafAppear_Gfx
	.4byte gEvoFireAppear_Gfx
	.4byte gEvoLinkAppear_Gfx
	.4byte gEvoMoonAppear_Gfx
	.4byte gEvoWaterAppear_Gfx
	.4byte gEvoBoltAppear_Gfx
	.4byte gEvoSunAppear_Gfx
	.4byte gEvoHeartAppear_Gfx
	.4byte gEvoBoxAppear_Gfx

gEvoItemTilesGfxPtrs:: @ 0x086AD49C
	.4byte gPickupIcon1_Gfx
    .4byte gPickupIcon2_Gfx
    .4byte gPickupIcon3_Gfx
    .4byte gPickupIcon4_Gfx
    .4byte gPickupIcon5_Gfx
    .4byte gPickupIcon6_Gfx
    .4byte gPickupIcon7_Gfx
    .4byte gPickupIcon8_Gfx
    .4byte gPickupIcon9_Gfx
    .4byte gPickupIcon10_Gfx


gBoardStateInitFuncs:: @ 0x086AD4C4
    .4byte InitBoardIntroMode
    .4byte InitFieldIdle
    .4byte InitCatchTrigger
    .4byte InitBonusStageSelect
    .4byte InitCatchEmMode
    .4byte InitEggMode
    .4byte InitEvolutionMode
    .4byte InitTravelMode
    .4byte InitJirachiBonus

gBoardStateUpdateFuncs:: @ 0x086AD4E8
    .4byte UpdateBoardIntroMode
    .4byte UpdateFieldIdle
    .4byte UpdateCatchTrigger
    .4byte UpdateBonusStageSelect
    .4byte UpdateCatchEmMode
    .4byte UpdateEggMode
    .4byte UpdateEvolutionMode
    .4byte UpdateTravelMode
    .4byte UpdateJirachiBonus

gShopEvoBGAnimFrames:: @ 0x086AD50C
    .4byte gShopModeBG0_0_Tilemap
    .4byte gShopModeBG0_1_Tilemap
    .4byte gShopModeBG0_2_Tilemap
    .4byte gShopModeBG0_3_Tilemap
    .4byte gEvoModeBG0_0_Tilemap
    .4byte gEvoModeBG0_1_Tilemap
    .4byte gEvoModeBG0_2_Tilemap
    .4byte gEvoModeBG0_3_Tilemap

gEggHatchAnimData:: @ 0x086AD52C
	.2byte   0,   1,   0
	.2byte   1,   4,   1
	.2byte   1,   4,   2
	.2byte   1,   4,   3
	.2byte   1,   6,   4
	.2byte   1,   6,   5
	.2byte   1,   6,   6
	.2byte   1,   5,   7
	.2byte   1,   5,   8
	.2byte   1,   5,   9
	.2byte   0, 100,   0
	.2byte  11,  10,   0
	.2byte  12,  34,   0
	.2byte  11,  10,   0

gEggWalkPathWaypoints:: @ 0x086AD580
	.4byte 590, 1580
	.4byte 590, 1720
	.4byte 690, 2180
	.4byte 1050, 2420
	.4byte 1420, 2100
	.4byte 1010, 3000
	.4byte 1360, 2600
	.4byte 1720, 2600
	.4byte 1720, 3200
	.4byte 1200, 2660
	.4byte 900, 3200
	.4byte 930, 2770
	.4byte 1700, 2770
	.4byte 740, 2250
	.4byte 990, 2100
	.4byte 1050, 2420
	.4byte 1420, 2100
	.4byte 1010, 3000
	.4byte 1360, 2600
	.4byte 1720, 2600
	.4byte 1720, 3200
	.4byte 1200, 2660
	.4byte 900, 3200
	.4byte 930, 2770
	.4byte 1700, 2770
	.4byte 740, 2250
	.4byte 990, 2100
	.4byte 900, 1870
	.4byte 870, 1430
	.4byte 590, 1580
	.4byte 590, 1720
	.4byte 690, 2180
	.4byte 1400, 2600
	.4byte 1340, 2270
	.4byte 1100, 1930
	.4byte 1050, 2420
	.4byte 680, 2270
	.4byte 1200, 2800
	.4byte 460, 2720
	.4byte 760, 3200
	.4byte 1200, 2660
	.4byte 1720, 3200
	.4byte 1720, 2600
	.4byte 700, 2640
	.4byte 1400, 2600
	.4byte 1340, 2270
	.4byte 1100, 1930
	.4byte 1050, 2420
	.4byte 680, 2270
	.4byte 1200, 2800
	.4byte 460, 2720
	.4byte 900, 3200
	.4byte 1200, 2660
	.4byte 1720, 3200
	.4byte 1720, 2600
	.4byte 700, 2640
	.4byte 700, 2010
	.4byte 580, 1760

gSapphireEggWaypoints:: @ 0x086AD750
	@Vector32 pairs
    .4byte 0x00000974, 0x00000384
	.4byte 0x00000974, 0x000006cc
	.4byte 0x000007bc, 0x0000085c
	.4byte 0x00000708, 0x0000096a
	.4byte 0x0000049c, 0x00000a0a
	.4byte 0x000006ea, 0x00000c62
	.4byte 0x00000708, 0x00000960


gAngleToDirectionTable:: @ 0x086AD788
	.2byte 0x0005, 0x0008, 0x0008, 0x000B, 0x000B, 0x0002, 0x0002, 0x0005

gPortraitPaletteSlots:: @ 0x086AD798
	.2byte 0x000D, 0x000C;

gRouletteOutcomeFrameOffsets:: @ 0x086AD79C
	.2byte 0, 1, 0, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1

gNuzleafAnimFrameData:: @ 0x086AD7C0
	.2byte 0x000E, 0x0003, 0x0008;
    .2byte 0x000F, 0x0003, 0x0009;
    .2byte 0x0010, 0x0003, 0x0009;
    .2byte 0x0011, 0x0003, 0x0009;
    .2byte 0x0012, 0x0003, 0x000A;
    .2byte 0x0013, 0x0003, 0x000A;
    .2byte 0x0014, 0x0022, 0x000B;
    .2byte 0x0015, 0x0007, 0x000D;
    .2byte 0x0016, 0x0007, 0x000C;
    .2byte 0x0017, 0x0007, 0x000D;
    .2byte 0x0016, 0x0007, 0x000C;
    .2byte 0x0017, 0x0007, 0x000D;
    .2byte 0x0016, 0x0007, 0x000C;
    .2byte 0x0017, 0x0007, 0x000D;
    .2byte 0x0016, 0x0007, 0x000C;
    .2byte 0x0017, 0x0007, 0x000D;
    .2byte 0x0018, 0x0007, 0x000E;
    .2byte 0x0019, 0x0007, 0x000F;
    .2byte 0x001A, 0x001E, 0x0010;
    .2byte 0x001B, 0x0004, 0x0011;
    .2byte 0x001A, 0x0004, 0x0010;
    .2byte 0x001B, 0x0004, 0x0011;
    .2byte 0x001A, 0x0004, 0x0010;
    .2byte 0x001B, 0x0004, 0x0011;
    .2byte 0x001C, 0x0014, 0x0012;

gNuzleafPositions:: @ 0x086AD856
    .2byte 28, 51
    .2byte 64, 33
    .2byte 28, 51

gWhiscashFramesetData:: @ 0x086AD862
    @ ?spritesheet?ix, timeTillChange , xPos, yPos
	.2byte 0x000A, 0x0010, 0x0000, 0x0000
    .2byte 0x0004, 0x0005, 0x0000, 0x0000
    .2byte 0x0003, 0x0004, 0x0000, 0x0000
    .2byte 0x0002, 0x0004, 0x0000, 0x0000
    .2byte 0x0000, 0x0015, 0x0000, 0x0000
    .2byte 0x0001, 0x0015, 0x0000, 0x0000
    .2byte 0x0005, 0x0002, 0x0000, 0x0000
    .2byte 0x0006, 0x0006, 0x0000, 0x0000
    .2byte 0x0000, 0x0007, 0x0000, 0x0000
    .2byte 0x0002, 0x0008, 0x0000, 0x0000
    .2byte 0x0003, 0x0008, 0x0000, 0x0000
    .2byte 0x0004, 0x0008, 0x0000, 0x0000
    .2byte 0x000A, 0x000F, 0x0000, 0x0000
    .2byte 0x0004, 0x0005, 0x0000, 0x0000
    .2byte 0x0003, 0x0004, 0x0000, 0x0000
    .2byte 0x0002, 0x0004, 0x0000, 0x0000
    .2byte 0x0000, 0x0015, 0x0000, 0x0000
    .2byte 0x0001, 0x0015, 0x0000, 0x0000
    .2byte 0x0005, 0x0002, 0x0000, 0x0000
    .2byte 0x0006, 0x0006, 0x0000, 0x0000
    .2byte 0x0007, 0x0006, 0x0000, 0x0000
    .2byte 0x0007, 0x0006, 0x0001, 0xFFFF
    .2byte 0x0007, 0x000E, 0x0002, 0xFFFE
    .2byte 0x0007, 0x0006, 0x0001, 0xFFFF
    .2byte 0x0007, 0x0006, 0x0000, 0x0000
    .2byte 0x0000, 0x0003, 0x0000, 0x0000
    .2byte 0x0001, 0x0003, 0x0000, 0x0000
    .2byte 0x0002, 0x0004, 0x0000, 0x0000
    .2byte 0x0003, 0x0004, 0x0000, 0x0000
    .2byte 0x0004, 0x0004, 0x0000, 0x0000
    .2byte 0x000A, 0x0003, 0x0000, 0x0000
    .2byte 0x0002, 0x0009, 0x0000, 0x0000
    .2byte 0x0000, 0x0013, 0x0000, 0x0000
    .2byte 0x0008, 0x0009, 0x0000, 0x0000
    .2byte 0x0009, 0x0004, 0x0000, 0x0000
    .2byte 0x0009, 0x0004, 0x0001, 0x0000
    .2byte 0x0009, 0x0004, 0x0000, 0x0000
    .2byte 0x0009, 0x0004, 0x0001, 0x0000
    .2byte 0x0009, 0x0004, 0x0000, 0x0000
    .2byte 0x0009, 0x0004, 0x0001, 0x0000
    .2byte 0x0009, 0x0004, 0x0000, 0x0000
    .2byte 0x0009, 0x0004, 0x0001, 0x0000
    .2byte 0x0002, 0x0004, 0x0000, 0x0000
    .2byte 0x0003, 0x0004, 0x0000, 0x0000
    .2byte 0x0004, 0x0004, 0x0000, 0x0000
    .2byte 0x000A, 0x0168, 0x0000, 0x0000
    .2byte 0x000A, 0x0031, 0x0000, 0x0000
    .align 2, 0

gChinchouWaypointPositions:: @ 0x086AD9DC
    @ 4 Vector16
    .2byte 120, 135
    .2byte 159, 144
    .2byte 151, 167
    .2byte 131, 179

gWhiscashShakeOffsets:: @ 0x086AD9EC
    @ 8 s16 vals
    .2byte 1,3,1,0,-1,-3,-1,0

gSharpedoAnimFrameData:: @ 0x086AD9FC
	.2byte 0x0, 0x0
    .2byte 0x1, 0x0
    .2byte 0x2, 0x1
    .2byte 0x3, 0x1
    .2byte 0x4, 0x1
    .2byte 0x0, 0x0
    .2byte 0x5, 0x2
    .2byte 0x6, 0x2
    .2byte 0x7, 0x0
    .2byte 0x8, 0x0
    .2byte 0x9, 0x0
    .2byte 0xA, 0x0
    .2byte 0xB, 0x0
    .2byte 0xC, 0x0
    .2byte 0xD, 0x0
    .2byte 0xE, 0x0
    .2byte 0xF, 0x0
    .2byte 0x5, 0x2
    .2byte 0x10, 0x2
    .2byte 0x11, 0x2
    .2byte 0x12, 0x2
    .2byte 0x13, 0x2
    .2byte 0x14, 0x2

gChikoritaFlashFrameIndices:: @ 0x086ADA58
	.2byte 1, 1, 1, 1, 2, 3, 4, 5, 6, 7, 0

gGulpinAnimData:: @ 0x086ADA6E
	.2byte  0,  4, 0, 1, 0
	.2byte  1,  4, 0, 1, 0
	.2byte  2,  4, 0, 1, 0
	.2byte  3,  4, 0, 1, 0
	.2byte  4,  4, 0, 1, 0
	.2byte  5,  3, 2, 1, 0
	.2byte  6,  4, 3, 1, 0
	.2byte  7,  4, 4, 1, 0
	.2byte  8,  4, 5, 1, 0
	.2byte  9, 15, 0, 1, 0
	.2byte 10, 15, 1, 1, 0
	.2byte  9, 15, 0, 1, 0
	.2byte 10, 15, 1, 1, 0
	.2byte 11,  4, 0, 1, 0
	.2byte 12,  4, 0, 0, 0
	.2byte 13,  4, 0, 0, 0
	.2byte 14,  4, 0, 0, 0
	.2byte 15,  4, 0, 0, 0
	.2byte 16,  4, 0, 0, 0
	.2byte 17,  3, 2, 1, 0
	.2byte 18,  4, 3, 1, 0
	.2byte 19,  4, 4, 1, 0
	.2byte 20,  4, 5, 0, 0
	.2byte 21, 15, 0, 0, 0
	.2byte 22, 15, 1, 1, 0
	.2byte 23,  3, 0, 0, 0
	.2byte 24,  4, 0, 0, 0
	.2byte 25,  4, 0, 0, 0
	.2byte 26,  4, 0, 0, 0
	.2byte 27,  4, 0, 0, 0
	.2byte 28,  4, 0, 0, 0
	.2byte 29,  3, 2, 2, 1
	.2byte 30,  4, 3, 3, 1
	.2byte 31,  4, 4, 4, 1
	.2byte 32,  4, 5, 5, 0
	.2byte 33, 15, 0, 0, 0
	.2byte 34, 15, 1, 1, 1
	.2byte 33, 15, 0, 0, 0
	.2byte 35,  3, 2, 1, 1
	.2byte 36,  4, 3, 1, 1
	.2byte 37,  4, 4, 1, 1
	.2byte 38,  4, 5, 0, 0
	.2byte 33, 15, 0, 0, 0
	.2byte 34, 15, 1, 1, 1
	.2byte 33, 15, 0, 0, 0
	.2byte 39,  3, 1, 2, 1
	.2byte 40,  4, 1, 3, 1
	.2byte 41,  4, 1, 4, 1
	.2byte 42,  4, 0, 5, 0
	.2byte 33, 15, 0, 0, 0
	.2byte 34, 15, 1, 1, 1
	.2byte 33, 15, 0, 0, 0
	.2byte 43,  3, 1, 1, 2
	.2byte 44,  4, 1, 1, 3
	.2byte 45,  4, 1, 1, 4
	.2byte 46,  4, 0, 0, 5
	.2byte 33, 15, 0, 0, 0
	.2byte 34, 15, 1, 1, 1
	.2byte 33, 15, 0, 0, 0
	.2byte 34, 15, 1, 1, 1
	.2byte 47,  4, 0, 0, 0
	.2byte 48,  4, 0, 0, 0
	.2byte 49,  4, 0, 0, 0
	.2byte 50,  4, 0, 0, 0
	.2byte 51,  4, 0, 0, 0
	.2byte 52,  3, 1, 1, 1
	.2byte 53, 15, 1, 1, 0
	.2byte 54, 15, 0, 0, 0
	.2byte 53, 15, 1, 1, 0
	.2byte 55,  4, 0, 0, 0
	.2byte 56,  4, 0, 0, 0
	.2byte 57,  4, 0, 0, 0
	.2byte 58,  4, 0, 0, 0
	.2byte 59,  4, 0, 0, 0
	.2byte 60,  4, 0, 0, 0
	.2byte 61, 15, 1, 0, 0
	.2byte 62, 15, 0, 0, 0
	.2byte 61, 15, 1, 0, 0
	.2byte 63,  4, 0, 0, 0
	.2byte 64,  4, 0, 0, 0
	.2byte 65,  4, 0, 0, 0
	.2byte 66,  4, 0, 0, 0
	.2byte 67,  4, 0, 0, 0
	.2byte 68,  4, 0, 0, 0
	.2byte  9, 15, 0, 0, 0
	.2byte 10, 15, 1, 0, 0
	.2byte  9, 15, 0, 0, 0
	.2byte 10, 15, 1, 0, 0
	.2byte  9, 15, 0, 0, 0
	.2byte 10, 15, 1, 0, 0
	.2byte  9, 15, 0, 0, 0
	.2byte  5,  3, 2, 0, 0
	.2byte  6,  4, 3, 0, 0
	.2byte  7,  4, 4, 0, 0
	.2byte  8,  4, 5, 0, 0
	.2byte 21, 15, 0, 0, 0
	.2byte 22, 15, 1, 1, 0
	.2byte 21, 15, 0, 0, 0
	.2byte 17,  3, 2, 1, 0
	.2byte 18,  4, 3, 1, 0
	.2byte 19,  4, 4, 1, 0
	.2byte 20,  4, 5, 0, 0
	.2byte 21, 15, 0, 0, 0
	.2byte 22, 15, 1, 1, 0
	.2byte 21, 15, 0, 0, 0
	.2byte 69,  3, 1, 2, 0
	.2byte 70,  4, 1, 3, 0
	.2byte 71,  4, 1, 4, 0
	.2byte 72,  4, 1, 5, 0

gLinooneBumperGfxFrameIndices:: @ 0x086ADEB0
	.2byte 0, 200
    .2byte 0,  28
    .2byte 0,  44
    .2byte 1,  10
    .2byte 0,  10
    .2byte 1,  10
    .2byte 0,  40
    .2byte 1,  10
    .2byte 0,  10
    .2byte 1,  10
    .2byte 0,  10
    .2byte 0,  28

gCatchOverlayAnimData:: @ 0x086ADEE0
	.2byte  0, 10
	.2byte  1,  4
	.2byte  2,  4
	.2byte  3,  4
	.2byte  4,  4
	.2byte  5,  4
	.2byte  6,  4
	.2byte  7,  7
	.2byte  1,  4
	.2byte  2,  4
	.2byte  2,  4
	.2byte  3,  4
	.2byte  4,  4
	.2byte  5,  4
	.2byte  6,  4
	.2byte  7,  7
	.2byte  8,  6
	.2byte  9,  6
	.2byte 10,  6
	.2byte 11,  6
	.2byte 10,  6
	.2byte 11,  6
	.2byte 10,  6
	.2byte 11,  6
	.2byte 12,  8
	.2byte 13, 30

gPikaSaverAnimFrameTable:: @ 0x086ADF48
	.2byte 3, 3, 3, 3, 4, 4, 4, 4, 5, 6, 7, 8, 4, 4, 4, 4
	.2byte 4, 3, 3, 3, 3, 4, 4, 4, 4, 5, 6, 7, 8, 4, 4, 4
	.2byte 4

gOutlaneCenterXPositions:: @ 0x086ADF8A
    .2byte 33,206
    .align 2,0

gPikaSaverWaypoints:: @ 0x086ADF90
    @vector32 positions
    .4byte 1320, 4480 @ Start Walk In
    .4byte 1350, 4260
    .4byte 2040, 3860
    .4byte 2100, 3960 @ Home in Chute
    .4byte 1930, 3860 @ Start Walk Out
    .4byte 1340, 4260
    .4byte 1320, 4480

gArrowBounceOffsets:: @ 0x086ADFC8
	.2byte 0, 1, 2, 3, 2, 1

gTimerIndicatorFrames:: @ 0x086ADFD4
	.2byte 0, 0, 3, 2, 1, 0, 0

gTotodileDeliveryFrameData:: @ 0x086ADFE2
@ Declared [][2] but listed here in sets of 10.
	.2byte  0,  3,  1,  3,  2,  3,  3,  3,  4,  7
    .2byte  5,  7,  3, 49,  6,  5,  7,  4,  8,  3
    .2byte  9,  2, 10,  4, 11, 19, 12,  3, 13,  3
    .2byte 14,  3, 15,  3, 16,  3, 17,  3, 18,  3
    .2byte 19,  3, 20,  3, 21,  3, 22,  3, 23,  3
    .2byte 24,  3, 25,  3, 26,  3, 27,  3, 28,  3
    .2byte 29,  3, 30,  3, 32,  9, 33,  4, 34,  3
    .2byte 35,  1, 36,  1, 37,  1, 38,  1, 39,  1
	.2byte 40,  7

    .align 2

gFlyingCreatureCameraOffsets:: @ 0x086AE088
	.2byte 42, 92
	.2byte 42, 91
	.2byte 42, 90
	.2byte 42, 91
	.2byte 42, 93
	.2byte 42, 94
	.2byte 42, 93

gCyndaquilCavePositions:: @ 0x086AE0A4
	.2byte 90, 170
	.2byte 88, 159
	.2byte 87, 148
	.2byte 91, 138

gCyndaquilFrameIndices:: @ 0x086AE0B4
	.2byte 0, 4, 0, 2, 3, 2

gCatchTile_RevealSparkleTimings:: @ 0x086AE0C0
	.2byte 3, 2, 3, 4, 4, 5, 6, 6

gCatchTile_RevealFinalTimings:: @ 0x086AE0D0
	.2byte 2, 4, 4, 3, 2, 3, 2, 3, 3, 2, 2

gEvoItemAppearFrameThresholds:: @ 0x086AE0E6
	.2byte   2,   4,   6,   6,   5,   4,   2,   1,   1,   2,   2,   1,   1,   1,   1,   1
	.2byte   1,   2,   1,   1,   2,   1,   1,   3,   3,   3,   3,   3,   3, 256,   0

gJirachiWaypoints:: @ 0x086AE124
	.2byte -20, -140
	.2byte 300, -510
	.2byte -240, -110
	.2byte 280, -100
	.2byte -180, -530
	.2byte 190, -290
	.2byte -250, -690
	.2byte 450, -150
	.2byte -220, -50
	.2byte 320, -150
	.2byte -150, -260
	.2byte 20, -550

gJirachiStarFrameIndices:: @ 0x086AE154
	.2byte  4,  5,  6,  7,  8,  9, 10, 11, 12, 13
	.2byte 14, 15, 16, 17, 18, 19, 20, 21, 22, 23
	.2byte 24, 25, 26, 27, 28, 29, 30, 31, 32, 33
	.2byte 14, 15, 16, 17, 18, 19, 20, 21, 22, 23

gHatchPieceAnimIndices:: @ 0x086AE1A4
	.2byte 0, 1, 3, 2, 0, 1, 3, 2, 0, 1, 3, 2
	.2byte 2, 3, 1, 2, 3, 1, 2, 3, 1, 2, 3, 1
	.2byte 5, 6, 4, 5, 6, 5, 6, 4, 5, 6, 5, 6
	.2byte 2, 3, 1, 2, 3, 1, 2, 3, 1, 2, 3, 1
	.2byte 6, 4, 6, 4, 6, 4, 6, 4, 6, 4, 6, 4
	.2byte 0, 1, 3, 2, 0, 1, 3, 2, 0, 1, 3, 2

gCatchTile_RevealPieceIndices:: @ 0x086AE234
    .2byte 0, 1, 2, 3, 4, 0, 1, 2, 3, 4, 0, 1, 2, 3, 4, 0
    .2byte 1, 2, 3, 4, 0, 1, 2, 3, 4, 0, 1, 2, 3, 4, 0, 1
    .2byte 0, 1, 2, 3, 4, 0, 1, 2, 3, 4, 0, 1, 2, 3, 4, 0
    .2byte 3, 4, 0, 1, 2, 3, 4, 0, 1, 2, 3, 4, 0, 1, 2, 3
    .2byte 1, 2, 3, 4, 0, 1, 2, 3, 4, 0, 1, 2, 3, 4, 0, 1
    .2byte 4, 0, 1, 2, 3, 4, 0, 1, 2, 3, 4, 0, 1, 2, 3, 4

gHatchPieceVelocities:: @ 0x086AE2F4
    .2byte -240, -130
    .2byte 100, -300
    .2byte 240, -100
    .2byte -300, 120
    .2byte -280, 90
    .2byte 340, 150

gHatchPieceAffineModes:: @ 0x086AE30C
	.2byte 3, 1, 1, 1, 3, 1

gHatchPieceMatrixNums:: @ 0x086AE318
	.2byte 0x0002, 0x0003, 0x0002, 0x0004, 0x0005, 0x0003

gOneUpSprite_Pal:: @ 0x086AE324
	.incbin "graphics/stage/main/one_up_sprite.gbapal"

gSpoinkAnimFrameset:: @ 0x086AE344
	.2byte  0, 14
	.2byte  1, 14
	.2byte  2,  9
	.2byte  3, 19
	.2byte  5,  2
	.2byte  4,  2
	.2byte  5,  2
	.2byte  6,  2
	.2byte  0,  2
	.2byte  3,  2
	.2byte  0,  2
	.2byte  3,  2
	.2byte  0,  2
	.2byte  2,  2
	.2byte  0,  2
	.2byte  2,  2
	.2byte  0,  3
	.2byte  1,  3
	.2byte  0,  3
	.2byte  1,  3

gTravelEventAnimData:: @ 0x086AE394
	.2byte  0, 16, 12
	.2byte  1,  8,  5
	.2byte  2,  8,  3
	.2byte  3,  9,  7
	.2byte  4, 11,  5
	.2byte  5, 11,  3
	.2byte  6, 10,  7
	.2byte  1,  8,  5
	.2byte  2,  8,  3
	.2byte  3,  9,  7
	.2byte  0, 16, 12
	.2byte  0, 16, 12

gPelipperSwallowAnimData:: @ 0x086AE3DC
	.2byte  0,  2,  5
	.2byte  1,  6,  5
	.2byte  2,  7,  5
	.2byte  3,  8,  5
	.2byte  0,  2,  5
	.2byte  1,  6,  5
	.2byte  2,  7,  5
	.2byte  3,  8,  5
	.2byte  0,  2,  5
	.2byte  1,  6,  5
	.2byte  2,  7,  5
	.2byte  3,  8,  5
	.2byte  0,  2,  5
	.2byte  1,  6,  5
	.2byte  2,  7,  5
	.2byte  3,  8,  9
	.2byte  4,  9,  9
	.2byte  5, 10,  7
	.2byte  6, 11,  7
	.2byte  7, 12,  5
	.2byte  8,  9,  3

gPelipperIdleFrameIndices:: @ 0x086AE45A
	.2byte 2, 6, 7, 8

gWailmerAnimFrameMap:: @ 0x086AE462
    .2byte 0x0, 0x0
    .2byte 0x1, 0x1
    .2byte 0x2, 0x2
    .2byte 0x3, 0x3
    .2byte 0x4, 0x2
    .2byte 0x5, 0x1
    .2byte 0x6, 0x0
    .2byte 0x7, 0x1
    .2byte 0x8, 0x2
    .2byte 0x9, 0x3
    .2byte 0xA, 0x4
    .2byte 0xB, 0x4
    .2byte 0xC, 0x0

gZigzagoonAnimKeyframes:: @ 0x086AE496
	.2byte  5,  2,  4
	.2byte  6,  1,  4
	.2byte  7,  3,  4
	.2byte  8,  3,  4
	.2byte  9,  3,  4
	.2byte 10,  7,  1
	.2byte 11, 15,  2
	.2byte 12,  5,  5
	.2byte 13,  7,  6
	.2byte 14,  9,  7
	.2byte 15,  3,  8
	.2byte 16,  6,  8
	.2byte 17,  7,  8
	.2byte 18,  3,  7
	.2byte 19,  5,  6
	.2byte 20,  5,  5
	.2byte  3, 14,  2

gShopGuardianAnimFramesetData:: @ 0x086AE4FC
	.2byte  0, 17
	.2byte  1, 19
	.2byte  2, 17
	.2byte  3, 19
	.2byte  4,  7
	.2byte  5,  5
	.2byte  6, 59
	.2byte  7, 24
	.2byte 10,  9
	.2byte  8, 24
	.2byte  9, 24
	.2byte 10,  9
	.2byte 11,  1
	.2byte 12,  2
	.2byte 13,  4
	.2byte 14,  4
	.2byte 11,  3
	.2byte 10,  9

gSeedotBaseXPositions:: @ 0x086AE544
	.2byte 15, 10, 22

gSeedotBasketBounceFrames:: @ 0x086AE54A
	.2byte 0, 2, 0, 1, 0

gSplashEffectPositions:: @ 0x086AE554
	.2byte 228, 72
	.2byte 228, 37
	.2byte 219, 18
	.2byte 196, 10
	.2byte 173, 18
	.2byte 164, 37
	.2byte 173, 57
	.2byte 196, 65
	.2byte 219, 57
	.2byte 228, 37
	.2byte 219, 18
	.2byte 196, 10
	.2byte 159, 10

gSplashEffectTileIndices:: @ 0x086AE588
    .2byte 0, 1
	.2byte 1, 1
	.2byte 2, 2
	.2byte 3, 0
	.2byte 1, 1
	.2byte 0, 0

gHoleAnimKeyframeData:: @ 0x086AE5A0
	.2byte 0x0006, 0x0001;
	.2byte 0x0007, 0x0003;
	.2byte 0x0008, 0x000E;
	.2byte 0x0009, 0x0009;
	.2byte 0x000A, 0x0009;
	.2byte 0x000B, 0x0027;
	.2byte 0x000C, 0x000B;
	.2byte 0x000D, 0x000B;
	.2byte 0x000E, 0x000B;
	.2byte 0x000F, 0x000D;
	.2byte 0x000F, 0x000B;
	.2byte 0x000E, 0x000B;
	.2byte 0x000D, 0x000B;
	.2byte 0x000C, 0x000B;
	.2byte 0x0000, 0x000B;
	.2byte 0x0000, 0x000B;

gCommonAndEggWeights:: @ 0x086AE5E0
	.2byte 10, 10, 15, 15, 2, 0

DuskullFramesetData:: @ 0x086AE5EC
    @OamIx, timeTillChange, tileOffset
    .2byte 0x0000, 0x000F, 0x0000
    .2byte 0x0001, 0x000F, 0x0001
    .2byte 0x0000, 0x000F, 0x0000
    .2byte 0x0002, 0x000F, 0x0002
    .2byte 0x0003, 0x0005, 0x0003
    .2byte 0x0004, 0x0007, 0x0004
    .2byte 0x0005, 0x000B, 0x0005
    .2byte 0x0006, 0x000F, 0x0000
    .2byte 0x0007, 0x000F, 0x0001
    .2byte 0x0006, 0x000F, 0x0000
    .2byte 0x0008, 0x000F, 0x0002
    .2byte 0x0009, 0x0005, 0x0003
    .2byte 0x000A, 0x0007, 0x0004
    .2byte 0x000B, 0x000B, 0x0005
    .2byte 0x000C, 0x0007, 0x0006
    .2byte 0x000C, 0x0016, 0x0006
    .2byte 0x0003, 0x0005, 0x0003
    .2byte 0x0003, 0x0005, 0x0003
    .2byte 0x000E, 0x0005, 0x0008
    .2byte 0x000F, 0x0004, 0x0009
    .2byte 0x0010, 0x0001, 0x000A
    .2byte 0x000F, 0x0004, 0x0009
    .2byte 0x000E, 0x0005, 0x0008
    .2byte 0x000F, 0x0004, 0x0009
    .2byte 0x0010, 0x0001, 0x000A
    .2byte 0x000F, 0x0004, 0x0009
    .2byte 0x0003, 0x0005, 0x0003

DuclopsFramesetData:: @ 0x086AE68E
	@ tileOffset, timeTillChange
    .2byte 0x0000, 0x000F
    .2byte 0x0001, 0x000F
    .2byte 0x0002, 0x000F
    .2byte 0x0003, 0x000F
    .2byte 0x0000, 0x000F
    .2byte 0x0004, 0x000F
    .2byte 0x0005, 0x000F
    .2byte 0x0006, 0x000F
    .2byte 0x0007, 0x0013
    .2byte 0x0008, 0x000F
    .2byte 0x0009, 0x0011
    .2byte 0x0008, 0x0007
    .2byte 0x000A, 0x0005
    .2byte 0x000B, 0x0047
    .2byte 0x000B, 0x000B
    .2byte 0x000A, 0x0005
    .2byte 0x0008, 0x0013
    .2byte 0x000C, 0x000F
    .2byte 0x000D, 0x000F
    .2byte 0x000C, 0x000F
    .2byte 0x000E, 0x000F
    .2byte 0x0000, 0x001B
    .2byte 0x0001, 0x001B
    .2byte 0x0002, 0x001B
    .2byte 0x0003, 0x001B
    .2byte 0x0000, 0x001B
    .2byte 0x0004, 0x001B
    .2byte 0x0005, 0x001B
    .2byte 0x0006, 0x001B

    @ Likely pointed to by something else.
    .2byte 0x0000, 0x049C
    .2byte 0x01C2, 0x049C
    .2byte 0x02EE, 0x049C
    .2byte 0x041A, 0x049C
    .2byte 0x02EE, 0x049C, 0x01C2

gKecleonAnimFramesetTable:: @ 0x086AE718
@ 114 framesets of 3 u16: OAM animation frame index, how many game frames to
@ hold it, and the value copied into bossNextFrameId (an s8 state id that the
@ process code compares against specific values, not a boolean).
	.2byte  0,   7,  0
	.2byte  1,   7,  1
	.2byte  2, 180,  2
	.2byte  3,   7,  3
	.2byte  4,   7,  4
	.2byte  5,   7,  5
	.2byte  3,   7,  3
	.2byte  6,   7,  6
	.2byte  7,   7,  7
	.2byte  8,   7,  3
	.2byte  9,   7,  4
	.2byte 10,   7,  5
	.2byte  8,   7,  3
	.2byte 11,   7,  6
	.2byte 12,   7,  7
	.2byte 13,   7,  8
	.2byte 14,   7,  9
	.2byte 15,   7, 10
	.2byte 13,   7,  8
	.2byte 16,   7, 11
	.2byte 17,   7, 12
	.2byte 18,   7, 13
	.2byte 19,   7, 14
	.2byte 20,   7, 15
	.2byte 18,   7, 13
	.2byte 21,   7, 16
	.2byte 22,   7, 17
	.2byte 23,   5, 18
	.2byte 24, 240, 19
	.2byte 25,  40, 20
	.2byte 24,  31, 19
	.2byte 26,   7, 21
	.2byte 27,   5, 18
	.2byte 28, 240, 19
	.2byte 29,  40, 20
	.2byte 28,  31, 19
	.2byte 30,   7, 21
	.2byte 31,  16, 22
	.2byte 32,   6, 23
	.2byte 33,   6, 24
	.2byte 34,   6, 25
	.2byte 35,   6, 26
	.2byte 36,  22, 27
	.2byte 37,  26, 28
	.2byte 36,  22, 27
	.2byte 37,  26, 28
	.2byte 36,  22, 27
	.2byte 37,  26, 28
	.2byte 38,  16, 22
	.2byte 39,   6, 23
	.2byte 40,   6, 24
	.2byte 41,   6, 25
	.2byte 42,   6, 26
	.2byte 43,  22, 27
	.2byte 44,  26, 28
	.2byte 43,  22, 27
	.2byte 44,  26, 28
	.2byte 43,  22, 27
	.2byte 44,  26, 28
	.2byte  3,  20,  3
	.2byte  8,  40,  3
	.2byte  3,  30,  3
	.2byte  0,  12,  0
	.2byte  1,   8,  1
	.2byte  2,  32,  2
	.2byte  2,   2,  2
	.2byte  8,  30,  3
	.2byte  3,  30,  3
	.2byte  2,  30,  2
	.2byte  3,  30,  3
	.2byte  8,  30,  3
	.2byte  2,  30,  2
	.2byte  3,   7, 21
	.2byte  8,   7, 21
	.2byte 45,   7, 29
	.2byte 26,   7, 21
	.2byte 46,   7, 30
	.2byte 47,   9, 31
	.2byte 48,   9, 32
	.2byte 47,   9, 31
	.2byte 48,   9, 32
	.2byte 49,   4, 33
	.2byte 50,   9, 34
	.2byte 51,   9, 35
	.2byte 52,   9, 36
	.2byte 53,   9, 37
	.2byte 50,   9, 34
	.2byte 51,   9, 35
	.2byte 52,   9, 36
	.2byte 53,   9, 37
	.2byte 50,   9, 34
	.2byte 51,   9, 35
	.2byte 52,   9, 36
	.2byte 53,   9, 37
	.2byte 54,   7, 29
	.2byte 30,   7, 21
	.2byte 55,   7, 30
	.2byte 56,   9, 31
	.2byte 57,   9, 32
	.2byte 56,   9, 31
	.2byte 57,   9, 32
	.2byte 58,   4, 33
	.2byte 59,   9, 34
	.2byte 60,   9, 35
	.2byte 61,   9, 36
	.2byte 62,   9, 37
	.2byte 59,   9, 34
	.2byte 60,   9, 35
	.2byte 61,   9, 36
	.2byte 62,   9, 37
	.2byte 59,   9, 34
	.2byte 60,   9, 35
	.2byte 61,   9, 36
	.2byte 62,   9, 37

gKecleonVisibleWalkDirectionMap:: @ 0x086AE9C4
	.2byte  9, 21, 21,  3,  3, 15, 15,  9

gKecleonInvisibleDashDirectionMap:: @ 0x086AE9D4
	.2byte 49, 49, 38, 38, 38, 38, 49, 49

gKecleonMovementTargetGraph:: @ 0x086AE9E4
	.byte 2, 4, 5, 9; .2byte 64668, 65326
	.byte 2, 7, 8, 9; .2byte 64720, 160
	.byte 0, 1, 6, 9; .2byte 64736, 624
	.byte 0, 7, 8, 9; .2byte 65320, 172
	.byte 0, 2, 5, 8; .2byte 65400, 484
	.byte 1, 4, 8, 9; .2byte 336, 24
	.byte 0, 1, 2, 7; .2byte 276, 400
	.byte 1, 3, 4, 8; .2byte 844, 65340
	.byte 1, 2, 7, 9; .2byte 852, 520
	.byte 3, 2, 5, 8; .2byte 620, 732
	.byte 0, 2, 7, 9; .2byte 620, 732

gKecleonScopeFallTargets:: @ 0x086AEA3C
	.2byte 700, 300
	.2byte 880, 410
	.2byte 1130, 450
	.2byte 1430, 400
	.2byte 1590, 300

gKecleonOverlayTilemapPointers:: @ 0x086AEA50
    .4byte gKecleonScopeOverlayTilemap
    .4byte gKecleonOverlayTilemap1
    .4byte gKecleonOverlayTilemap2
    .4byte gKecleonOverlayTilemap3

gKecleonOverlayTileAnimIndices:: @ 0x086AEA60
	.byte 0,0,1,0,2,0,1,0

gKecleonPlantAnimIndices:: @ 0x086AEA68
	.byte 0,0,1,0,0,0,2,0

gKecleonSpriteYSortData:: @ 0x086AEA70
    @ 14 sets: {spriteset pointer, ySortKey, spriteIndex, 0x2 spacer}
    .4byte gKecleonBushBottomRightBottomSpriteSet
    .byte 131,0
    .space 0x2

    .4byte gKecleonBushBottomRightMiddleSpriteSet
    .byte 124,1
    .space 0x2

    .4byte gKecleonBushBottomLeftBottomSpriteSet
    .byte 123,2
    .space 0x2

    .4byte gKecleonBushBottomRightTopSpriteSet
    .byte 116,3
    .space 0x2

    .4byte gKecleonBushBottomLeftMiddleSpriteSet
    .byte 115,4
    .space 0x2

    .4byte gKecleonBushBottomLeftTopSpriteSet
    .byte 112,5
    .space 0x2

    .4byte gKecleonSignSpriteSet
    .byte 109,6
    .space 0x2

    .4byte gKecleonRockSpriteSet
    .byte 76,7
    .space 0x2

    .4byte gKecleonBushTopRightBottomSpriteSet
    .byte 40,8
    .space 0x2

    .4byte gKecleonBushTopLeftBottomSpriteSet
    .byte 40,9
    .space 0x2

    .4byte gKecleonBushTopRightTopSpriteSet
    .byte 30,10
    .space 0x2

    .4byte gKecleonBushTopLeftTopSpriteSet
    .byte 30,11
    .space 0x2

    .4byte gBonusBoardBallSpriteSet
    .byte 0,12
    .space 0x2

    .4byte gKecleonEntitySpriteSet
    .byte 0,13
    .space 0x2

gKyogreFadeInPaletteProgression:: @ 0x086AEAE0
    .4byte gKyogreFadeInPaletteStep0
    .4byte gKyogreFadeInPaletteStep1
    .4byte gKyogreFadeInPaletteStep2
    .4byte gKyogreFadeInPaletteStep3
    .4byte gKyogreFadeInPaletteStep4
    .4byte gKyogreBoardPalette

gKyogreAnimFramesetTable:: @ 0x086AEAF8
@ 114 framesets of 3 u16: OAM animation frame index, how many game frames to
@ hold it, and the value copied into bossNextFrameId (an s8 state id that the
@ process code compares against specific values, not a boolean).
	.2byte  0,  18,  0
	.2byte  1,  18,  1
	.2byte  0,  18,  0
	.2byte  2,  18,  2
	.2byte  3,  13,  3
	.2byte  4,  13,  4
	.2byte  5,  13,  5
	.2byte  5,  10, 14
	.2byte  5, 120, 14
	.2byte  5,  13,  5
	.2byte  4,  13,  4
	.2byte  3,  13,  3
	.2byte  5,  80, 13
	.2byte  5,   8, 13
	.2byte  5,   8, 13
	.2byte  5,  40, 13
	.2byte  5,  18, 13
	.2byte  5,  12, 13
	.2byte  5, 100, 13
	.2byte  5,   8, 13
	.2byte  5,   8, 13
	.2byte  5,  40, 13
	.2byte  5,  18, 13
	.2byte  5,  12, 13
	.2byte  5, 100, 13
	.2byte  5,   8, 13
	.2byte  5,   8, 13
	.2byte  5,  40, 13
	.2byte  5,  18, 14
	.2byte  5,  12, 14
	.2byte  5, 100, 14
	.2byte  5,  13,  5
	.2byte  4,  13,  4
	.2byte  3,  13,  3
	.2byte 16,   2,  0
	.2byte  0,   2,  0
	.2byte 16,   2,  0
	.2byte  0,   2,  0
	.2byte 16,   2,  0
	.2byte  0,   2,  0
	.2byte 16,   2,  0
	.2byte 20,   3,  0
	.2byte 21,   3,  0
	.2byte 20,   3,  0
	.2byte 16,   2,  0
	.2byte  0,  18,  0
	.2byte  1,  18,  1
	.2byte  0,  18,  0
	.2byte  2,  18,  2
	.2byte  6,   9,  6
	.2byte  7,   9,  7
	.2byte  8,   9,  8
	.2byte  9,   9,  9
	.2byte 10,   9, 10
	.2byte  2,   9,  2
	.2byte  6,   8,  6
	.2byte  7,   8,  7
	.2byte  8,   8,  8
	.2byte  9,   8,  9
	.2byte 10,   8, 10
	.2byte  2,   8,  2
	.2byte  6,   7,  6
	.2byte  7,   7,  7
	.2byte  8,   7,  8
	.2byte  9,   7,  9
	.2byte 10,   7, 10
	.2byte  2,   9,  2
	.2byte 22,   7, 15
	.2byte 23,   7, 16
	.2byte 24,   7, 17
	.2byte 25,   7, 18
	.2byte 26,   7, 19
	.2byte 27,   7, 20
	.2byte 28,   7, 21
	.2byte 29,   7, 22
	.2byte 30,   7, 23
	.2byte 31,   7, 24
	.2byte 32,   7, 25
	.2byte 32,  20, 26
	.2byte  0,   2,  0
	.2byte 16,   2,  0
	.2byte  0,   2,  0
	.2byte 16,   2,  0
	.2byte  0,   2,  0
	.2byte 16,   2,  0
	.2byte  0,   2,  0
	.2byte 16,   2,  0
	.2byte  0,   2,  0
	.2byte 16,   2,  0
	.2byte  0,   2,  0
	.2byte 16,   2,  0
	.2byte  0,   2,  0
	.2byte 16,   2,  0
	.2byte  0,   2,  0
	.2byte 16,   2,  0
	.2byte  3,   2,  3
	.2byte 17,   2,  3
	.2byte  3,   2,  3
	.2byte 17,   2,  3
	.2byte 18,   2,  4
	.2byte  4,   2,  4
	.2byte 18,   2,  4
	.2byte  4,   2,  4
	.2byte  5,   2,  5
	.2byte 19,   2,  5
	.2byte  5,   2,  5
	.2byte 19,   2,  5
	.2byte 19,  49, 14
	.2byte  0,  18,  0
	.2byte  1,  18,  1
	.2byte  0,  18,  0
	.2byte  2,  18,  2
	.2byte  0,  18, 11
	.2byte  0,  18, 12

gKyogreRisingPaletteCycleIndices:: @ 0x086AEDA4
	.2byte 0, 0, 0, 0, 0, 1, 2, 3, 4, 5, 5, 5, 4, 3, 2, 1
	.2byte 0, 0, 0, 0

gKyogreSplashAnimIndices:: @ 0x086AEDCC
	.2byte 0, 1, 2, 3, 4, 5, 8, 8, 8, 8, 8, 8, 6, 7

gKyogreWhirlpoolTargetPositions:: @ 0x086AEDE8
	.2byte -660, -160
	.2byte -720, 145
	.2byte -605, 425
	.2byte -240, 50
	.2byte -205, 525
	.2byte -167, 153
	.2byte -15, 270
	.2byte 260, -10
	.2byte 225, 300
	.2byte 310, 545
	.2byte 550, 115
	.2byte 695, -195
	.2byte 760, 15
	.2byte 625, 350

gShockwaveSplashDistanceThresholds:: @ 0x086AEE20
	.2byte     0,    50,   100,   170,   290,   400,   580,   780,  1025,  1225,  1600,  1850,  2200,  2500,  2920,  3360
	.2byte  3720,  4350,  4620,  5180,  5930,  6560,  7050,  7920,  8460,  9000,  9600, 10200, 10400, 10400, 10400

gKyogrefreezeTrapAnimFrameset:: @ 0x086AEE5E
	.2byte  0,  2,  0
	.2byte  1,  2,  1
	.2byte  2,  2,  2
	.2byte  3,  2,  2
	.2byte  2,  2,  2
	.2byte  4,  2,  3
	.2byte  5,  2,  3
	.2byte  6,  2,  3
	.2byte  4,  2,  3
	.2byte  7,  2,  4
	.2byte  8,  2,  4
	.2byte  9,  2,  4
	.2byte  7,  2,  4
	.2byte  8,  2,  4
	.2byte  9,  2,  4
	.2byte 10,  5,  5
	.2byte 11,  5,  6
	.2byte 12,  5,  7
	.2byte 13,  5,  8
	.2byte 13,  5,  8

gWaterTilePaletteCycle:: @ 0x086AEED6
	.2byte 0, 1, 0, 2

gKyogreWaterPaletteSegmentCycle:: @ 0x086AEEDE
	.2byte 3, 6, 7, 6

gKyogreBgTileVariantCycle:: @ 0x086AEEE6
	.2byte 0, 1, 2, 1, 0, 1, 2, 3, 4, 3, 2, 1

gKyogreBgSpriteBaseTileNums:: @ 0x086AEEFE
	.2byte 265, 267, 271

gKyogreIntroPaletteCycleIndices:: @ 0x086AEF04
	.2byte 1, 2, 3, 4, 5, 4, 3, 2, 1, 0, 5, 4, 3, 4, 5, 4
	.2byte 3, 4

gScreenShakeOscillationValues:: @ 0x086AEF28
	.2byte  1,  2,  0, -1, -2,  0,  2,  1,  0, -2, -1,  0

gGroudonFootstepShakePatterns:: @ 0x086AEF40
	.2byte  1,  0, -1,  1,  0, -1,  1,  0, -1,  1,  0, -1,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0
	.2byte  2,  0, -2,  2,  0, -2,  2,  0, -2,  1,  0, -1,  1,  0, -1,  1,  0, -1,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0
	.2byte  3,  0, -3,  3,  0, -3,  3,  0, -3,  2,  0, -2,  2,  0, -2,  1,  0, -1,  1,  0, -1,  1,  0, -1,  0,  0,  0,  0,  0,  0,  0
	.2byte  4,  0, -4,  4,  0, -4,  3,  0, -3,  2,  0, -2,  2,  0, -2,  2,  0, -2,  1,  0, -1,  1,  0, -1,  1,  0, -1,  1,  0, -1,  0
	.2byte  6,  0, -6,  5,  0, -5,  4,  0, -4,  3,  0, -3,  2,  0, -2,  1,  0, -1,  1,  0, -1,  1,  0, -1,  0,  0,  0,  0,  0,  0,  0
	.2byte  3,  0, -3,  3,  0, -3,  2,  0, -2,  2,  0, -2,  1,  0, -1,  1,  0, -1,  1,  0, -1,  1,  0, -1,  0,  0,  0,  0,  0,  0,  0

gGroudonCryShakePattern:: @ 0x086AF0B4
	.2byte  1,  0, -1,  1,  0, -1,  1,  0, -1,  1,  0, -1,  1,  0, -1,  1
	.2byte  0, -1,  1,  0, -1,  1,  0, -1,  1,  0, -1,  1,  0, -1,  1,  0
	.2byte -1,  1,  0, -1,  1,  0, -1,  1,  0, -1,  1,  0, -1,  1,  0, -1
	.2byte  1,  0, -1,  1,  0, -1,  1,  0, -1,  1,  0, -1,  1,  0, -1,  1
	.2byte  0, -1,  1,  0, -1,  0

gGroudonAnimFramesetTable:: @ 0x086AF140
@ 99 framesets of 2 u16: OAM animation frame index and how many game frames to
@ hold it. Unlike the other bosses there is no third field.
	.2byte  0,  25
	.2byte  1,  25
	.2byte  0,  60
	.2byte  0,   7
	.2byte 14,  10
	.2byte 10,   7
	.2byte 11,   4
	.2byte 12,   4
	.2byte 13,  19
	.2byte 12,   4
	.2byte 11,   4
	.2byte 10,   7
	.2byte  9,   7
	.2byte  8,  10
	.2byte  4,   7
	.2byte  5,   4
	.2byte  6,   4
	.2byte  7,  19
	.2byte  6,   4
	.2byte  5,   4
	.2byte  4,   7
	.2byte 16,   7
	.2byte 20, 653
	.2byte 21,   4
	.2byte 22,   4
	.2byte 23,   4
	.2byte 20,   4
	.2byte 24,  24
	.2byte 25,   6
	.2byte 26,   6
	.2byte 27,   6
	.2byte 28,   6
	.2byte 29,   7
	.2byte 30,  19
	.2byte 31,   1
	.2byte 32,   1
	.2byte 35,   3
	.2byte 36,   1
	.2byte 35,   1
	.2byte 37,   1
	.2byte 35,   1
	.2byte 36,   1
	.2byte 35,   1
	.2byte 37,   1
	.2byte 35,   1
	.2byte 38,   2
	.2byte 39,   7
	.2byte 40,  12
	.2byte 41,   2
	.2byte 42,   2
	.2byte 43,   1
	.2byte 44,   1
	.2byte 43,   1
	.2byte 46,   1
	.2byte 45,   1
	.2byte 46,   1
	.2byte 35,   1
	.2byte 38,   1
	.2byte 47,  19
	.2byte 48,  19
	.2byte 49,  19
	.2byte 50,   6
	.2byte 51,   7
	.2byte 52,   2
	.2byte 53,   2
	.2byte 54,   5
	.2byte 55,   5
	.2byte 56,   5
	.2byte 57,   4
	.2byte 58,   2
	.2byte 59,   2
	.2byte 60,   4
	.2byte 61,   4
	.2byte 62,   4
	.2byte 63,   3
	.2byte 64,   3
	.2byte 67,   6
	.2byte 68,   6
	.2byte 69,   6
	.2byte 70,   6
	.2byte 71,   7
	.2byte 72,   1
	.2byte 73,   1
	.2byte 72,   1
	.2byte 75,   1
	.2byte 74,   1
	.2byte 75,   1
	.2byte 74,   1
	.2byte 75,   1
	.2byte 74,   1
	.2byte 76,   7
	.2byte 77,   5
	.2byte 78,   1
	.2byte 79,   7
	.2byte 80,   5
	.2byte 78,   1
	.2byte 81,   7
	.2byte 82,   5
	.2byte 78,   1

gGroudonFirePillarBasePositions:: @ 0x086AF2CC
	.2byte 22, 22
	.2byte 56, 22
	.2byte 0, 0
	.2byte 78, 0

gGroudonFirePillarAnimFrameset:: @ 0x086AF2DC
	.2byte  0,  2
	.2byte  1,  1
	.2byte  2,  2
	.2byte  3,  2
	.2byte  4,  5
	.2byte  5,  5
	.2byte  6,  5
	.2byte  7,  6
	.2byte 12,  9
	.2byte 13,  9
	.2byte 14,  9
	.2byte 15,  9
	.2byte 16,  9
	.2byte 17,  9
	.2byte 18,  9
	.2byte 19,  9
	.2byte 20,  9
	.2byte 21,  9
	.2byte 22,  9
	.2byte 23,  9
	.2byte 24,  9
	.2byte 25,  9
	.2byte 26,  9
	.2byte 27,  9
	.2byte  2,  2
	.2byte  1,  2
	.2byte  0,  2
	.2byte 28,  2

gGroudonBoulderPositionTable:: @ 0x086AF34C
    @ 16 positions the boulder can be.
    @ {xPos, yPos, breakAtShockwaveTime}
	.2byte 145, 113,   9
	.2byte  23,  86,  18
	.2byte  54, 113,   8
	.2byte 172,  96,  17
	.2byte  74, 147,   6
	.2byte  86, 170,   9
	.2byte 127, 143,   5
	.2byte  78, 129,   2
	.2byte  21, 157,  19
	.2byte 140, 119,   7
	.2byte  49, 172,  15
	.2byte 158, 153,  14
	.2byte 108, 135,   2
	.2byte 174, 132,  16
	.2byte  27, 123,  15
	.2byte 113, 177,  11

gGroudonBoulderBaseSpriteIndices:: @ 0x086AF3AC
	.2byte  0, 13, 22

gGroudonLavaPaletteAnimIndices:: @ 0x086AF3B2
	.2byte 0, 1, 2, 3, 2, 1

gGroudonBgTileAnimIndices:: @ 0x086AF3BE
	.2byte 0, 1, 2, 1

gGroudonBgSpriteBaseTileNums:: @ 0x086AF3C6
	.2byte 261, 263, 265

gRayquazaAnimFramesetTable:: @ 0x086AF3CC
@ 148 framesets of 3 u16: OAM animation frame index, how many game frames to
@ hold it, and the value copied into bossNextFrameId (an s8 state id that the
@ process code compares against specific values, not a boolean).
	.2byte   0,  4,  0
	.2byte   1,  4,  0
	.2byte   2,  3,  0
	.2byte   3,  3,  0
	.2byte   4,  4,  0
	.2byte   5,  4,  0
	.2byte   6,  5,  1
	.2byte   7,  4,  1
	.2byte   8,  4,  1
	.2byte   9,  4,  1
	.2byte  10,  4,  1
	.2byte  11,  5,  1
	.2byte  12,  5,  1
	.2byte  13,  0,  0
	.2byte  14,  0,  0
	.2byte  15,  0,  0
	.2byte  16,  0,  0
	.2byte  17,  0,  0
	.2byte  18,  0,  0
	.2byte  19,  0,  0
	.2byte  20,  0,  0
	.2byte  21,  0,  0
	.2byte  22,  0,  0
	.2byte  23,  0,  0
	.2byte  24,  0,  0
	.2byte  25,  0,  0
	.2byte  26,  0,  0
	.2byte  27,  1,  0
	.2byte  28,  1,  0
	.2byte  29,  2,  0
	.2byte  30,  3,  1
	.2byte  31,  2,  1
	.2byte  32,  1,  1
	.2byte  33,  1,  1
	.2byte  34,  0,  1
	.2byte  35,  0,  1
	.2byte  36,  0,  1
	.2byte  37,  0,  1
	.2byte  38,  0,  1
	.2byte  39,  0,  1
	.2byte  40,  0,  1
	.2byte  41,  0,  1
	.2byte  42,  0,  1
	.2byte  43,  0,  1
	.2byte  44,  0,  1
	.2byte  45,  0,  1
	.2byte  46,  0,  1
	.2byte  47,  0,  1
	.2byte  48,  0,  1
	.2byte  49,  0,  1
	.2byte  50,  0,  1
	.2byte  51,  0,  1
	.2byte  52,  1,  1
	.2byte  53,  1,  1
	.2byte  54,  2,  1
	.2byte  55,  3,  1
	.2byte  56,  2,  0
	.2byte  57,  1,  0
	.2byte  58,  1,  0
	.2byte  59,  0,  0
	.2byte  60,  0,  0
	.2byte  61,  0,  0
	.2byte  62,  0,  0
	.2byte  63,  4,  0
	.2byte  64,  3,  0
	.2byte  65,  2,  0
	.2byte  66,  2,  0
	.2byte  67,  2,  0
	.2byte  68,  2,  0
	.2byte  69,  1,  1
	.2byte  69,  1,  1
	.2byte  69,  1,  1
	.2byte  69,  1,  1
	.2byte  69,  1,  1
	.2byte  69,  1,  1
	.2byte  69,  1,  1
	.2byte  70,  1,  1
	.2byte  71,  1,  1
	.2byte  72,  1,  0
	.2byte  73,  1,  0
	.2byte  74,  1,  0
	.2byte  75,  3,  3
	.2byte  76,  3,  3
	.2byte  77,  3,  3
	.2byte  76,  2,  3
	.2byte  75,  2,  3
	.2byte  74,  1,  0
	.2byte  73,  1,  0
	.2byte  72,  0,  0
	.2byte  71,  0,  1
	.2byte  78,  2,  4
	.2byte  79, 23,  4
	.2byte  69,  2,  1
	.2byte  68,  2,  0
	.2byte  67,  3,  0
	.2byte  66,  4,  0
	.2byte  65,  4,  0
	.2byte  64,  5,  0
	.2byte  80,  0,  0
	.2byte  81,  0,  0
	.2byte  82,  0,  0
	.2byte  83,  0,  0
	.2byte  84,  0,  0
	.2byte  85,  0,  0
	.2byte  86,  0,  0
	.2byte  87,  0,  0
	.2byte  88,  0,  0
	.2byte  89,  0,  0
	.2byte  90,  0,  0
	.2byte  91,  0,  0
	.2byte  92,  0,  0
	.2byte  93,  0,  0
	.2byte  94,  1,  0
	.2byte  95,  1,  0
	.2byte  96,  2,  0
	.2byte  97,  1,  0
	.2byte  98,  1,  0
	.2byte  99,  2,  0
	.2byte 100,  2,  3
	.2byte 101,  2,  5
	.2byte 102,  2,  7
	.2byte 103,  1,  6
	.2byte 105,  1,  7
	.2byte 104,  2,  6
	.2byte 104,  3,  6
	.2byte 105,  1,  7
	.2byte 103,  1,  6
	.2byte 105,  1,  7
	.2byte 103,  1,  6
	.2byte 102, 17,  7
	.2byte 101,  2,  5
	.2byte 100,  2,  3
	.2byte   0,  1,  1
	.2byte   1,  2,  1
	.2byte   3,  1,  4
	.2byte   1,  5,  1
	.2byte   6,  1,  7
	.2byte  27,  0,  1
	.2byte   1,  1,  2
	.2byte   1,  3,  1
	.2byte   4,  1,  5
	.2byte   1,  6,  1
	.2byte   7,  4,  0
	.2byte   1,  1,  1
	.2byte   2,  1,  3
	.2byte   1,  4,  1
	.2byte   5,  1,  6
	.2byte   1,  7, 29

gRayquazaTornadoSpawnPos:: @ 0x086AF744
	.2byte 310, 1220
	.2byte 480, 1480
	.2byte 250, 1480
	.2byte 670, 1640
	.2byte 780, 1450
	.2byte 830, 1250
	.2byte 990, 1450
	.2byte 820, 1670
	.2byte 1110, 1400
	.2byte 1210, 1220
	.2byte 1360, 1560
	.2byte 1560, 1200
	.2byte 1670, 1390
	.2byte 1600, 1640
	.2byte 1800, 1210
	.2byte 1770, 1390

gRayquazaCloudScrollPositions:: @ 0x086AF784
	.2byte 2, 3, 4, 3, 2, 0

gSphealFlightPath0:: @ 0x086AF790
    @vector 16 points
    .2byte 0x00B5, 0x009E
    .2byte 0x00B7, 0x009B
    .2byte 0x00B9, 0x0097
    .2byte 0x00BB, 0x0094
    .2byte 0x00BD, 0x0090
    .2byte 0x00C0, 0x008C
    .2byte 0x00C2, 0x0089
    .2byte 0x00C4, 0x0085
    .2byte 0x00C7, 0x0082
    .2byte 0x00C9, 0x007E
    .2byte 0x00CB, 0x007B
    .2byte 0x00CE, 0x0077
    .2byte 0x00D0, 0x0074
    .2byte 0x00D2, 0x0071
    .2byte 0x00D4, 0x006D
    .2byte 0x00D4, 0x0069
    .2byte 0x00D4, 0x0066
    .2byte 0x00D4, 0x0062
    .2byte 0x00D4, 0x005F
    .2byte 0x00D4, 0x005C
    .2byte 0x00D4, 0x0058
    .2byte 0x00D5, 0x0055
    .2byte 0x00D5, 0x0052
    .2byte 0x00D5, 0x004E
    .2byte 0x00D5, 0x004B
    .2byte 0x00D4, 0x0049
    .2byte 0x00D2, 0x0047
    .2byte 0x00D1, 0x0045
    .2byte 0x00CF, 0x0043
    .2byte 0x00CE, 0x0041
    .2byte 0x00CB, 0x0040
    .2byte 0x00C9, 0x003F
    .2byte 0x00C7, 0x003F
    .2byte 0x00C5, 0x003E
    .2byte 0x00C2, 0x003D
    .2byte 0x00C0, 0x003C
    .2byte 0x00BE, 0x003D
    .2byte 0x00BC, 0x003D
    .2byte 0x00BA, 0x003D
    .2byte 0x00B8, 0x003D
    .2byte 0x00B6, 0x003E
    .2byte 0x00B5, 0x003F
    .2byte 0x00B3, 0x0040
    .2byte 0x00B1, 0x0041
    .2byte 0x00B0, 0x0042
    .2byte 0x00AE, 0x0044
    .2byte 0x00AD, 0x0045
    .2byte 0x00AB, 0x0046
    .2byte 0x00AA, 0x0048
    .2byte 0x00A9, 0x004A
    .2byte 0x00A8, 0x004C

gSphealFlightPath1:: @ 0x086AF85C
    @vector 16 points
    .2byte 0x00B4, 0x009F
    .2byte 0x00B6, 0x009B
    .2byte 0x00B9, 0x0098
    .2byte 0x00BB, 0x0094
    .2byte 0x00BD, 0x0090
    .2byte 0x00BF, 0x008D
    .2byte 0x00C2, 0x0089
    .2byte 0x00C4, 0x0086
    .2byte 0x00C6, 0x0082
    .2byte 0x00C9, 0x007F
    .2byte 0x00CB, 0x007B
    .2byte 0x00CD, 0x0078
    .2byte 0x00D0, 0x0074
    .2byte 0x00D2, 0x0071
    .2byte 0x00D3, 0x006D
    .2byte 0x00D3, 0x006A
    .2byte 0x00D3, 0x0066
    .2byte 0x00D3, 0x0063
    .2byte 0x00D4, 0x005F
    .2byte 0x00D4, 0x005C
    .2byte 0x00D4, 0x0059
    .2byte 0x00D5, 0x0056
    .2byte 0x00D5, 0x0053
    .2byte 0x00D6, 0x0050
    .2byte 0x00D6, 0x004D
    .2byte 0x00D5, 0x004B
    .2byte 0x00D3, 0x0049
    .2byte 0x00D2, 0x0047
    .2byte 0x00D0, 0x0045
    .2byte 0x00CF, 0x0043
    .2byte 0x00CD, 0x0041
    .2byte 0x00CB, 0x0040
    .2byte 0x00C9, 0x0040
    .2byte 0x00C7, 0x003F
    .2byte 0x00C5, 0x003E
    .2byte 0x00C3, 0x003D
    .2byte 0x00C1, 0x003D
    .2byte 0x00BF, 0x003D
    .2byte 0x00BD, 0x003D
    .2byte 0x00BB, 0x003D
    .2byte 0x00B9, 0x003D
    .2byte 0x00B7, 0x003D
    .2byte 0x00B6, 0x003E
    .2byte 0x00B5, 0x003F
    .2byte 0x00B3, 0x0040
    .2byte 0x00B2, 0x0041
    .2byte 0x00B0, 0x0042
    .2byte 0x00AF, 0x0044
    .2byte 0x00AD, 0x0045
    .2byte 0x00AC, 0x0046
    .2byte 0x00AA, 0x0048
    .2byte 0x00A9, 0x004A
    .2byte 0x00A8, 0x004B

gSphealFlightPath2:: @ 0x086AF930
    @vector 16 points
    .2byte 0x003B, 0x009E
    .2byte 0x0039, 0x009B
    .2byte 0x0037, 0x0097
    .2byte 0x0034, 0x0093
    .2byte 0x0032, 0x0090
    .2byte 0x0030, 0x008C
    .2byte 0x002E, 0x0089
    .2byte 0x002B, 0x0085
    .2byte 0x0029, 0x0082
    .2byte 0x0027, 0x007E
    .2byte 0x0024, 0x007B
    .2byte 0x0022, 0x0077
    .2byte 0x0020, 0x0074
    .2byte 0x001D, 0x0070
    .2byte 0x001B, 0x006D
    .2byte 0x001A, 0x0069
    .2byte 0x0019, 0x0066
    .2byte 0x0019, 0x0062
    .2byte 0x0018, 0x005F
    .2byte 0x0017, 0x005B
    .2byte 0x0017, 0x0058
    .2byte 0x0016, 0x0054
    .2byte 0x0018, 0x0052
    .2byte 0x0018, 0x004F
    .2byte 0x0019, 0x004C
    .2byte 0x001A, 0x0049
    .2byte 0x001B, 0x0047
    .2byte 0x001D, 0x0045
    .2byte 0x001F, 0x0043
    .2byte 0x0021, 0x0041
    .2byte 0x0024, 0x0040
    .2byte 0x0026, 0x003F
    .2byte 0x0028, 0x003E
    .2byte 0x002A, 0x003D
    .2byte 0x002D, 0x003D
    .2byte 0x002F, 0x003D
    .2byte 0x0032, 0x003D
    .2byte 0x0034, 0x003D
    .2byte 0x0036, 0x003D
    .2byte 0x0038, 0x003E
    .2byte 0x003A, 0x003F
    .2byte 0x003C, 0x0040
    .2byte 0x003E, 0x0041
    .2byte 0x0040, 0x0042
    .2byte 0x0041, 0x0044
    .2byte 0x0042, 0x0045
    .2byte 0x0043, 0x0047
    .2byte 0x0044, 0x0049
    .2byte 0x0045, 0x004B

gSphealFlightPath3:: @ 0x086AF9F4
    @vector 16 points
    .2byte 0x003D, 0x00A0
    .2byte 0x003A, 0x009C
    .2byte 0x0038, 0x0099
    .2byte 0x0036, 0x0095
    .2byte 0x0034, 0x0091
    .2byte 0x0031, 0x008E
    .2byte 0x002F, 0x008A
    .2byte 0x002D, 0x0087
    .2byte 0x002A, 0x0083
    .2byte 0x0028, 0x0080
    .2byte 0x0026, 0x007C
    .2byte 0x0023, 0x0079
    .2byte 0x0021, 0x0075
    .2byte 0x001F, 0x0072
    .2byte 0x001C, 0x006F
    .2byte 0x001A, 0x006C
    .2byte 0x001A, 0x0068
    .2byte 0x0019, 0x0064
    .2byte 0x0018, 0x0061
    .2byte 0x0018, 0x005D
    .2byte 0x0017, 0x005A
    .2byte 0x0016, 0x0056
    .2byte 0x0017, 0x0054
    .2byte 0x0018, 0x0051
    .2byte 0x0018, 0x004E
    .2byte 0x0019, 0x004C
    .2byte 0x001A, 0x004A
    .2byte 0x001C, 0x0047
    .2byte 0x001D, 0x0045
    .2byte 0x001F, 0x0043
    .2byte 0x0021, 0x0042
    .2byte 0x0023, 0x0040
    .2byte 0x0026, 0x003F
    .2byte 0x0028, 0x003E
    .2byte 0x002A, 0x003D
    .2byte 0x002D, 0x003D
    .2byte 0x002F, 0x003D
    .2byte 0x0031, 0x003D
    .2byte 0x0033, 0x003D
    .2byte 0x0035, 0x003D
    .2byte 0x0037, 0x003D
    .2byte 0x0039, 0x003E
    .2byte 0x003B, 0x003F
    .2byte 0x003D, 0x0040
    .2byte 0x003F, 0x0041
    .2byte 0x0040, 0x0042
    .2byte 0x0042, 0x0044
    .2byte 0x0043, 0x0046
    .2byte 0x0044, 0x0048
    .2byte 0x0045, 0x0049
    .2byte 0x0046, 0x004B

gSphealFlightPathData:: @ 0x086AFAC0
    @ 4 sets {pointer, s16, space}
	.4byte gSphealFlightPath0
    .2byte 51
    .space 0x2

    .4byte gSphealFlightPath1
    .2byte 53
    .space 0x2

    .4byte gSphealFlightPath2
    .2byte 49
    .space 0x2

    .4byte gSphealFlightPath3
    .2byte 51
    .space 0x2

gSealeoFramesetData:: @ 0x086AFAE0
	.2byte  0, 59
	.2byte  0, 59
	.2byte  0,  3
	.2byte  0, 14
	.2byte  1, 29
	.2byte  2, 29
	.2byte  1,  5
	.2byte  3,  5
	.2byte  4, 11
	.2byte  3,  7
	.2byte  3,  5
	.2byte  4,  5
	.2byte  5,  7
	.2byte  4, 11
	.2byte  3,  7
	.2byte  1,  7
	.2byte  0,  3
	.2byte  0, 59
	.2byte  0, 59

gSphealFramesetData:: @ 0x086AFB2C
	.2byte  0,  7,  0
	.2byte  0,  7,  3
	.2byte  1, 11,  4
	.2byte  2, 19,  5
	.2byte  3, 19,  6
	.2byte  4,  9,  7
	.2byte  5,  7,  8
	.2byte  6,  5,  9
	.2byte  7,  5, 10
	.2byte  7,  5, 10
	.2byte  8,  5, 11
	.2byte  9,  7, 12
	.2byte 10,  5, 12
	.2byte 11,  3, 14
	.2byte  0,  9, 14
	.2byte  0, 19, 13
	.2byte  0,  2, 14
	.2byte  0,  3, 11
	.2byte  0,  7,  8
	.2byte  0,  5,  9
	.2byte  0,  7, 13
	.2byte  0,  7, 22
	.2byte  0,  7, 19
	.2byte  0,  7, 20
	.2byte  0,  7,  8
	.2byte  0,  5,  9
	.2byte  0,  5, 23
	.2byte  0,  5, 24
	.2byte  0,  5, 25
	.2byte  0,  5, 26
	.2byte  0,  3, 15
	.2byte  0,  3, 16
	.2byte  0,  3, 17
	.2byte  0,  3, 18
	.2byte  0,  3, 29
	.2byte  0,  3, 28
	.2byte  0,  3, 27
	.2byte  0,  3, 19
	.2byte  0,  3, 21

gSphealWhiscashAnimFrameset:: @ 0x086AFC16
@ Declared [][4]
	.2byte  10, 260,   0,   0
    .2byte   4,   8,   0,   0
    .2byte   3,   8,   0,   0
    .2byte   2,   8,   0,   0
	.2byte   0,  21,   0,   0
    .2byte   1,  21,   0,   0
    .2byte   5,   2,   0,   0
    .2byte   6,   6,   0,   0
	.2byte   7,   6,   0,   0
    .2byte   7,   6,   1,  -1
    .2byte   7,  14,   2,  -2
    .2byte   7,   6,   1,  -1
	.2byte   7,   6,   0,   0
    .2byte   0,   9,   0,   0
    .2byte   1,   9,   0,   0
    .2byte   2,   8,   0,   0
	.2byte   3,   8,   0,   0
    .2byte   4,   8,   0,   0
    .2byte  10,   3,   0,   0

    .align 2

gBoardCollisionDataSets:: @ 0x086AFCB0
    @ Note: Only the layer 0 (1st column) from this data is referenced in code.
    @ Also, only the ruby board has any actual differences when on the second set here.
    @ Otherwise, all entries match what is listed in gFieldBoardConfigs
    @ 2 sets each for Ruby/Sapphire board.

    @ TileData, ???, ???, ???
    @ AngleData, ???, ???, ???
    @ TypeData, ???, ???, ???

    @ Ruby default
    .4byte gRubyBoardCollisionTileDataLayer0, gRubyBoardCollisionTileDataLayer1, gRubyBoardCollisionTileDataLayer2, 0
    .4byte gRubyBoardCollisionAngleDataLayer0, gRubyBoardCollisionAngleDataLayer1, gRubyBoardCollisionAngleDataLayer2, 0
    .4byte gRubyBoardCollisionTypeDataLayer0, gRubyBoardCollisionTypeDataLayer1, gRubyBoardCollisionTypeDataLayer2, 0

    @ Ruby alternate
    .4byte gRubyBoardCollisionTileDataLayer0Alt, gRubyBoardCollisionTileDataLayer1, gRubyBoardCollisionTileDataLayer2, 0
    .4byte gRubyBoardCollisionAngleDataLayer0Alt, gRubyBoardCollisionAngleDataLayer1, gRubyBoardCollisionAngleDataLayer2, 0
    .4byte gRubyBoardCollisionTypeDataLayer0Alt, gRubyBoardCollisionTypeDataLayer1, gRubyBoardCollisionTypeDataLayer2, 0

    @ Sapphire default
    .4byte gSapphireBoardCollisionTileDataLayer0, gSapphireBoardCollisionTileDataLayer1, gSapphireBoardCollisionTileDataLayer2, gSapphireBoardCollisionTileDataLayer3
    .4byte gSapphireBoardCollisionAngleDataLayer0, gSapphireBoardCollisionAngleDataLayer1, gSapphireBoardCollisionAngleDataLayer2, gSapphireBoardCollisionAngleDataLayer3
    .4byte gSapphireBoardCollisionTypeDataLayer0, gSapphireBoardCollisionTypeDataLayer1, gSapphireBoardCollisionTypeDataLayer2, gSapphireBoardCollisionTypeDataLayer3

    @ Sapphire alternate (same as default)
    .4byte gSapphireBoardCollisionTileDataLayer0, gSapphireBoardCollisionTileDataLayer1, gSapphireBoardCollisionTileDataLayer2, gSapphireBoardCollisionTileDataLayer3
    .4byte gSapphireBoardCollisionAngleDataLayer0, gSapphireBoardCollisionAngleDataLayer1, gSapphireBoardCollisionAngleDataLayer2, gSapphireBoardCollisionAngleDataLayer3
    .4byte gSapphireBoardCollisionTypeDataLayer0, gSapphireBoardCollisionTypeDataLayer1, gSapphireBoardCollisionTypeDataLayer2, gSapphireBoardCollisionTypeDataLayer3

gFieldBoardConfigs:: @ 0x086AFD70
    @ 8 boards of type FieldBoardLayout
	@ each board has 12 u/s16, then 3 pointers, then 3 sets of 4 pointers

    @ Ruby board 0x086AFD70
    .2byte 0x0010, 0x010C, 0x0164, 0x0064, 0x0180, 0x0078
    .2byte 0x0178, 0x004B, 0x0075, 0x00F2, 0x0171, 0x01C0

    .4byte gRubyBoardPaletteSet0, gRubyBoardPaletteSet1, gRubyBoardPaletteSet2
    .4byte gRubyBoardCollisionTileDataLayer0, gRubyBoardCollisionTileDataLayer1, gRubyBoardCollisionTileDataLayer2, 0
    .4byte gRubyBoardCollisionAngleDataLayer0, gRubyBoardCollisionAngleDataLayer1, gRubyBoardCollisionAngleDataLayer2, 0
    .4byte gRubyBoardCollisionTypeDataLayer0, gRubyBoardCollisionTypeDataLayer1, gRubyBoardCollisionTypeDataLayer2, 0

    @ Sapphire board 0x086AFDC4
    .2byte 0x0010, 0x010C, 0x0164, 0x004C, 0x0180, 0x0078
    .2byte 0x0178, 0x004B, 0x0075, 0x00F2, 0x0171, 0x01C0
    .4byte gSapphireBoardPaletteSet0, gSapphireBoardPaletteSet1, gSapphireBoardPaletteSet2
    .4byte gSapphireBoardCollisionTileDataLayer0, gSapphireBoardCollisionTileDataLayer1, gSapphireBoardCollisionTileDataLayer2, gSapphireBoardCollisionTileDataLayer3
    .4byte gSapphireBoardCollisionAngleDataLayer0, gSapphireBoardCollisionAngleDataLayer1, gSapphireBoardCollisionAngleDataLayer2, gSapphireBoardCollisionAngleDataLayer3
    .4byte gSapphireBoardCollisionTypeDataLayer0, gSapphireBoardCollisionTypeDataLayer1, gSapphireBoardCollisionTypeDataLayer2, gSapphireBoardCollisionTypeDataLayer3

    @ Dusclops board 0x086AFE18
    .2byte 0x0000, 0x0018, 0x006C, 0x0051, 0x0098, 0x0000
    .2byte 0x0090, 0x004B, 0x0075, 0x00A0, 0x0088, 0x00CA
    .4byte gDusclopsBoardPaletteSet0, gDusclopsBoardPaletteSet1, gDusclopsBoardPaletteSet2
    .4byte gDusclopsBoardCollisionTileDataAllLayers, gDusclopsBoardCollisionTileDataAllLayers, gDusclopsBoardCollisionTileDataAllLayers, gDusclopsBoardCollisionTileDataAllLayers
    .4byte gDusclopsBoardCollisionAngleDataAllLayers, gDusclopsBoardCollisionAngleDataAllLayers, gDusclopsBoardCollisionAngleDataAllLayers, gDusclopsBoardCollisionAngleDataAllLayers
    .4byte gDusclopsBoardCollisionTypeDataAllLayers, gDusclopsBoardCollisionTypeDataAllLayers, gDusclopsBoardCollisionTypeDataAllLayers, gDusclopsBoardCollisionTypeDataAllLayers

    @ Kecleon board 0x086AFE6C
    .2byte 0x0000, 0x0018, 0x006C, 0x0051, 0x0098, 0x0000
    .2byte 0x0090, 0x004B, 0x0075, 0x00A0, 0x0088, 0x00CA
    .4byte gKecleonBoardPaletteSet0, gKecleonBoardPaletteSet1, gKecleonBoardPaletteSet2
    .4byte gKecleonBoardCollisionTileDataAllLayers, gKecleonBoardCollisionTileDataAllLayers, gKecleonBoardCollisionTileDataAllLayers, gKecleonBoardCollisionTileDataAllLayers
    .4byte gKecleonBoardCollisionAngleDataAllLayers, gKecleonBoardCollisionAngleDataAllLayers, gKecleonBoardCollisionAngleDataAllLayers, gKecleonBoardCollisionAngleDataAllLayers
    .4byte gKecleonBoardCollisionTypeDataAllLayers, gKecleonBoardCollisionTypeDataAllLayers, gKecleonBoardCollisionTypeDataAllLayers, gKecleonBoardCollisionTypeDataAllLayers

    @ Kyogre board 0x086AFEC0
    .2byte 0x0000, 0x0058, 0x00AC, 0x0091, 0x00D8, 0x0000
    .2byte 0x00D0, 0x004B, 0x0075, 0x00A0, 0x00C8, 0x010A
    .4byte gKyogreBoardPaletteSet0, gKyogreBoardPaletteSet1, gKyogreBoardPaletteSet2
    .4byte gKyrGrouBoardCollisionTileDataAllLayers, gKyrGrouBoardCollisionTileDataAllLayers, gKyrGrouBoardCollisionTileDataAllLayers, gKyrGrouBoardCollisionTileDataAllLayers
    .4byte gKyrGrouBoardCollisionAngleDataAllLayers, gKyrGrouBoardCollisionAngleDataAllLayers, gKyrGrouBoardCollisionAngleDataAllLayers, gKyrGrouBoardCollisionAngleDataAllLayers
    .4byte gKyrGrouBoardCollisionTypeDataAllLayers, gKyrGrouBoardCollisionTypeDataAllLayers, gKyrGrouBoardCollisionTypeDataAllLayers, gKyrGrouBoardCollisionTypeDataAllLayers

    @ Groudon board 0x086AFF14
    .2byte 0x0000, 0x0058, 0x00AC, 0x0091, 0x00D8, 0x0000
    .2byte 0x00D0, 0x004B, 0x0075, 0x00A0, 0x00C8, 0x010A
    .4byte gGroudonBoardPaletteSet0, gGroudonBoardPaletteSet1, gGroudonBoardPaletteSet2
    .4byte gKyrGrouBoardCollisionTileDataAllLayers, gKyrGrouBoardCollisionTileDataAllLayers, gKyrGrouBoardCollisionTileDataAllLayers, gKyrGrouBoardCollisionTileDataAllLayers
    .4byte gKyrGrouBoardCollisionAngleDataAllLayers, gKyrGrouBoardCollisionAngleDataAllLayers, gKyrGrouBoardCollisionAngleDataAllLayers, gKyrGrouBoardCollisionAngleDataAllLayers
    .4byte gKyrGrouBoardCollisionTypeDataAllLayers, gKyrGrouBoardCollisionTypeDataAllLayers, gKyrGrouBoardCollisionTypeDataAllLayers, gKyrGrouBoardCollisionTypeDataAllLayers

    @ Rayquaza board 0x086AFF68
    .2byte 0x0000, 0x0058, 0x00AC, 0x0091, 0x00D8, 0x0000
    .2byte 0x00D0, 0x004B, 0x0075, 0x00A0, 0x00C8, 0x010A
    .4byte gRayquazaBoardPaletteSet0, gRayquazaBoardPaletteSet1, gRayquazaBoardPaletteSet2
    .4byte gRayquazaBoardCollisionTileDataAllLayers, gRayquazaBoardCollisionTileDataAllLayers, gRayquazaBoardCollisionTileDataAllLayers, gRayquazaBoardCollisionTileDataAllLayers
    .4byte gRayquazaBoardCollisionAngleDataAllLayers, gRayquazaBoardCollisionAngleDataAllLayers, gRayquazaBoardCollisionAngleDataAllLayers, gRayquazaBoardCollisionAngleDataAllLayers
    .4byte gRayquazaBoardCollisionTypeDataAllLayers, gRayquazaBoardCollisionTypeDataAllLayers, gRayquazaBoardCollisionTypeDataAllLayers, gRayquazaBoardCollisionTypeDataAllLayers

    @ Spheal board 0x086AFFBC
    .2byte 0x0000, 0x0058, 0x00AC, 0x0081, 0x00D8, 0x0000
    .2byte 0x00D0, 0x004B, 0x0075, 0x00A0, 0x00C8, 0x010A
    .4byte gSphealBoardPaletteSet0, gSphealBoardPaletteSet1, gSphealBoardPaletteSet2
    .4byte gSphealBoardCollisionTileDataAllLayers, gSphealBoardCollisionTileDataAllLayers, gSphealBoardCollisionTileDataAllLayers, gSphealBoardCollisionTileDataAllLayers
    .4byte gSphealBoardCollisionAngleDataAllLayers, gSphealBoardCollisionAngleDataAllLayers, gSphealBoardCollisionAngleDataAllLayers, gSphealBoardCollisionAngleDataAllLayers
    .4byte gSphealBoardCollisionTypeDataAllLayers, gSphealBoardCollisionTypeDataAllLayers, gSphealBoardCollisionTypeDataAllLayers, gSphealBoardCollisionTypeDataAllLayers

gScrollTileUpdateTable:: @ 0x086B0010
	.2byte 21,  9,  0, 10
	.2byte 22, 10,  1, 11
	.2byte 23, 11,  2, 12
	.2byte 24, 12,  3, 13
	.2byte 25, 13,  4, 14
	.2byte 26, 14,  5, 15
	.2byte 27, 15,  6, 16
	.2byte 28, 16,  7, 17
	.2byte 29, 17,  8, 18
	.2byte 30, 18,  9, 19
	.2byte 31, 19, 10, 20
	.2byte 32, 20, 11, 21
	.2byte 33, 21, 12,  0
	.2byte 34,  0, 13,  1
	.2byte 35,  1, 14,  2
	.2byte 36,  2, 15,  3
	.2byte 37,  3, 16,  4
	.2byte 38,  4, 17,  5
	.2byte 39,  5, 18,  6
	.2byte 40,  6, 19,  7
	.2byte 41,  7, 20,  8
	.2byte 42,  8, 21,  9
	.2byte 43,  9, 22, 10
	.2byte 44, 10, 23, 11
	.2byte 45, 11, 24, 12
	.2byte 46, 12, 25, 13
	.2byte 47, 13, 26, 14
	.2byte 48, 14, 27, 15
	.2byte 49, 15, 28, 16
	.2byte 50, 16, 29, 17
	.2byte 51, 17, 30, 18
	.2byte 52, 18, 31, 19
	.2byte 53, 19, 32, 20
	.2byte 54, 20, 33, 21
	.2byte 55, 21, 34,  0

gBonusSummaryTextTemplates:: @ 0x086B0128
    @ 7 Sets of 3 sets of 20 characters each
	.ascii "POK^MON_CAUGHT______", "BONUS_______________", "SUBTOTAL____________"
	.ascii "POK^MON_EVOLVED_____", "BONUS_______________", "SUBTOTAL____________"
    .ascii "TRAVELED_AREA_______", "BONUS_______________", "SUBTOTAL____________"
    .ascii "SLOT_PLAYED_________", "BONUS_______________", "SUBTOTAL____________"
    .ascii "PIKA_SAVER__________", "BONUS_______________", "SUBTOTAL____________"
    .ascii "SUBTOTAL____________", "SUBTOTAL____________", "SUBTOTAL____________"
    .ascii "SUBTOTAL____________", "MULTIPLIER__________", "TOTAL_______________"

gMainFieldSpriteGroups:: @ 0x086B02CC
    @ ruby
    spriteGroupAddrs 70, 41, 42, 50, 15, 16, 17, 18, 19, 20
    spriteGroupAddrs 21, 22, 23, 24, 25, 26, 27, 28, 29, 30
    spriteGroupAddrs 31, 32, 33, 34, 35, 36, 37, 38, 39, 54
    spriteGroupAddrs 55, 64, 67, 43, 72, 73, 74, 75, 76, 77
    spriteGroupAddrs 79, 49, 80, 69, 56, 44, 45, 46, 47, 40
    spriteGroupAddrs 83
    .4byte 0,0,0,0,0,0,0,0,0

    @ sapphire
    spriteGroupAddrs 74, 40, 41, 54, 12, 13, 14, 15, 16, 17
    spriteGroupAddrs 18, 19, 20, 21, 22, 23, 24, 25, 28, 29
    spriteGroupAddrs 30, 31, 32, 33, 34, 35, 36, 37, 38, 55
    spriteGroupAddrs 56, 72, 71, 42, 77, 78, 79, 80, 81, 82
    spriteGroupAddrs 83, 53, 84, 73, 57, 43, 44, 45, 46, 39
    spriteGroupAddrs 86
    .4byte 0,0,0,0,0,0,0,0,0

gBonusFieldSpriteGroups:: @ 0x086B04AC
    @ dusclops
    spriteGroupAddrs 11, 10
    .4byte 0,0,0,0,0,0,0,0
    .4byte 0,0,0,0,0,0,0,0,0,0
    .4byte 0,0,0,0,0,0,0,0,0,0

    @ kecleon
    spriteGroupAddrs 22, 8
    .4byte 0,0,0,0,0,0,0,0
    .4byte 0,0,0,0,0,0,0,0,0,0
    .4byte 0,0,0,0,0,0,0,0,0,0

    @ kyogre
    spriteGroupAddrs 18, 17, 0, 25, 7, 8, 19, 20
    .4byte 0,0
    .4byte 0,0,0,0,0,0,0,0,0,0
    .4byte 0,0,0,0,0,0,0,0,0,0

    @ groudon
    spriteGroupAddrs 26, 25, 0, 31, 7, 8, 27, 28
    .4byte 0,0
    .4byte 0,0,0,0,0,0,0,0,0,0
    .4byte 0,0,0,0,0,0,0,0,0,0

    @ rayquaza
    spriteGroupAddrs 38, 37, 0, 44, 7, 8, 39, 40
    .4byte 0,0
    .4byte 0,0,0,0,0,0,0,0,0,0
    .4byte 0,0,0,0,0,0,0,0,0,0

    @ spheal
    spriteGroupAddrs 13, 12
	.4byte 0,0,0,0,0,0,0,0
    .4byte 0,0,0,0,0,0,0,0,0,0
    .4byte 0,0,0,0,0,0,0,0,0,0

gBoardProcPairs:: @ 0x086B077C
	.4byte InitFrameProcess1_PauseLogic_AllBoards,                  UpdateFrameProcess1_PauseLogic_AllBoards
	.4byte InitFrameProcess2_CameraShakeDrain_AllBoards,       UpdateFrameProcess2_CameraShakeDrain_MainBoards
	.4byte InitFrameProcess2_CameraShakeDrain_AllBoards,       UpdateFrameProcess2_CameraShakeDrain_BonusBoards
	.4byte InitFrameProcess3_BoardLogic_RubyBoard,             UpdateFrameProcess3_BoardLogic_RubyBoard
	.4byte InitFrameProcess3_BoardLogic_SapphireBoard,         UpdateFrameProcess3_BoardLogic_SapphireBoard
	.4byte InitFrameProcess3_BoardLogic_DusclopsBoard,         UpdateFrameProcess3_BoardLogic_DusclopsBoard
	.4byte InitFrameProcess3_BoardLogic_KecleonBoard,          UpdateFrameProcess3_BoardLogic_KecleonBoard
	.4byte InitFrameProcess3_BoardLogic_KyogreBoard,           UpdateFrameProcess3_BoardLogic_KyogreBoard
	.4byte InitFrameProcess3_BoardLogic_GroudonBoard,          UpdateFrameProcess3_BoardLogic_GroudonBoard
	.4byte InitFrameProcess3_BoardLogic_RayquazaBoard,         UpdateFrameProcess3_BoardLogic_RayquazaBoard
	.4byte InitFrameProcess3_BoardLogic_SphealBoard,           UpdateFrameProcess3_BoardLogic_SphealBoard
	.4byte InitFrameProcess4_FlipperLogic_AllBoards,           UpdateFrameProcess4_FlipperLogic_MainBoards
	.4byte InitFrameProcess4_FlipperLogic_AllBoards,           UpdateFrameProcess4_FlipperLogic_BonusBoards
	.4byte InitFrameProcess5_BallMovement_AllBoards,           UpdateFrameProcess5_BallMovement_MainBoards
	.4byte InitFrameProcess5_BallMovement_AllBoards,           UpdateFrameProcess5_BallMovement_BonusBoards
	.4byte InitFrameProcess6_Collision_AllBoards,              UpdateFrameProcess6_Collision_AllBoards
	.4byte nullsub_19,                                         UpdateFrameProcess7_DrawBall_MainBoards
	.4byte nullsub_19,                                         UpdateFrameProcess7_DrawBall_BonusBoards
	.4byte InitFrameProcess8_HudUpdate_AllBoards,              UpdateFrameProcess8_HudUpdate_AllBoards
	.4byte InitFrameProcess0_DefaultSpriteState_RubyBoard,     UpdateFrameProcess0_DefaultSpriteState_RubyBoard
	.4byte InitFrameProcess0_DefaultSpriteState_SapphireBoard, UpdateFrameProcess0_DefaultSpriteState_SapphireBoard
	.4byte InitFrameProcess0_DefaultSpriteState_DusclopsBoard, UpdateFrameProcess0_DefaultSpriteState_DusclopsBoard
	.4byte InitFrameProcess0_DefaultSpriteState_KecleonBoard,  nullsub_20
	.4byte InitFrameProcess0_DefaultSpriteState_KyogreBoard,   UpdateFrameProcess0_DefaultSpriteState_KyogreBoard
	.4byte InitFrameProcess0_DefaultSpriteState_GroudonBoard,  UpdateFrameProcess0_DefaultSpriteState_GroudonBoard
	.4byte InitFrameProcess0_DefaultSpriteState_RayquazaBoard, UpdateFrameProcess0_DefaultSpriteState_RayquazaBoard
	.4byte InitFrameProcess0_DefaultSpriteState_SphealBoard,   UpdateFrameProcess0_DefaultSpriteState_SphealBoard
	.4byte nullsub_19, nullsub_19

gFieldInitFuncs:: @ 0x086B085C
	.4byte MainGameFrameUpdate
	.4byte BonusFieldFrameUpdate

@ The white member of the timer warning set: identical to _Fast and _Slow except for
@ colour 3, which is white where they are red and yellow. Nothing in the ROM points at
@ it - the code alternates _Fast and _Slow against gTimer_Default_Pal instead.
gTimer_WarningWhite_Pal:: @ 0x086B0864
    .incbin "graphics/stage/main/timer_warning_white.gbapal.bin"

gTimer_Warning_Pal:: @ 0x086B0884
	.incbin "graphics/stage/main/timer_warning_fast.gbapal"

gTimer_Slow_Pal:: @ 0x086B08A4
	.incbin "graphics/stage/main/timer_warning_slow.gbapal"

gCoinRewardLevelTimerThresholds:: @ 0x086B08C4
	.2byte 3600, 1800,  900

gRubySlingshotAnimIndices:: @ 0x086B08CA
	.2byte 0, 1, 1, 1, 1

gRubySlingshotTilePointers:: @ 0x086B08D4
    @ Arranged into 2(sides) sets of 3 sets of 5.
    @ Third set of 5 is the destination address.
	.4byte gRuby_LSlingshot_Off_R0, gRuby_LSlingshot_Off_R1, gRuby_LSlingshot_Off_R2, gRuby_LSlingshot_Off_R3, gRuby_LSlingshot_Off_R4
    .4byte gRuby_LSlingshot_On_R0,  gRuby_LSlingshot_On_R1,  gRuby_LSlingshot_On_R2,  gRuby_LSlingshot_On_R3,  gRuby_LSlingshot_On_R4
    .4byte BG_VRAM_ADDR_RUBY_LSLINGSHOT_ROW0_TILES, BG_VRAM_ADDR_RUBY_LSLINGSHOT_ROW1_TILES, BG_VRAM_ADDR_RUBY_LSLINGSHOT_ROW2_TILES, BG_VRAM_ADDR_RUBY_LSLINGSHOT_ROW3_TILES, BG_VRAM_ADDR_RUBY_LSLINGSHOT_ROW4_TILES

    .4byte gRuby_RSlingshot_Off_R0, gRuby_RSlingshot_Off_R1, gRuby_RSlingshot_Off_R2, gRuby_RSlingshot_Off_R3, gRuby_RSlingshot_Off_R4
    .4byte gRuby_RSlingshot_On_R0, gRuby_RSlingshot_On_R1, gRuby_RSlingshot_On_R2, gRuby_RSlingshot_On_R3, gRuby_RSlingshot_On_R4
    .4byte BG_VRAM_ADDR_RUBY_RSLINGSHOT_ROW0_TILES, BG_VRAM_ADDR_RUBY_RSLINGSHOT_ROW1_TILES, BG_VRAM_ADDR_RUBY_RSLINGSHOT_ROW2_TILES, BG_VRAM_ADDR_RUBY_RSLINGSHOT_ROW3_TILES, BG_VRAM_ADDR_RUBY_RSLINGSHOT_ROW4_TILES

gRubyShopSignTilePointers:: @ 0x086B094C
    @ Arranged into 3 sets of 3.
    @ Third set is the destination address.
	.4byte gRubyShopSignMartPiece0, gRubyShopSignMartPiece1, gRubyShopSignMartPiece2
    .4byte gRubyShopSignCenterPiece0, gRubyShopSignCenterPiece1, gRubyShopSignCenterPiece2
    .4byte BG_VRAM_ADDR_RUBY_SHOP_SIGN_ROW0_TILES, BG_VRAM_ADDR_RUBY_SHOP_SIGN_ROW1_TILES, BG_VRAM_ADDR_RUBY_SHOP_SIGN_ROW2_TILES

gRubyProgressDigitTilePointers:: @ 0x086B0970
    @ 11 sets of 2.
    @ Eleventh has the destination address.
    .4byte gRubyProgressDigit0_Tens, gRubyProgressDigit0_Ones
    .4byte gRubyProgressDigit1_Tens, gRubyProgressDigit1_Ones
    .4byte gRubyProgressDigit2_Tens, gRubyProgressDigit2_Ones
    .4byte gRubyProgressDigit3_Tens, gRubyProgressDigit3_Ones
    .4byte gRubyProgressDigit4_Tens, gRubyProgressDigit4_Ones
    .4byte gRubyProgressDigit5_Tens, gRubyProgressDigit5_Ones
    .4byte gRubyProgressDigit6_Tens, gRubyProgressDigit6_Ones
    .4byte gRubyProgressDigit7_Tens, gRubyProgressDigit7_Ones
    .4byte gRubyProgressDigit8_Tens, gRubyProgressDigit8_Ones
    .4byte gRubyProgressDigit9_Tens, gRubyProgressDigit9_Ones
    .4byte BG_VRAM_ADDR_RUBY_BMULT_SIGN_ROW0_TILES, BG_VRAM_ADDR_RUBY_BMULT_SIGN_ROW1_TILES

gRubyTrapIndicatorTilePointers:: @ 0x086B09C8
    @ 4 sets of 2
    @ fourth set has destination address
    .4byte gRubyTrapIndicatorState0Top, gRubyTrapIndicatorState0Bot
    .4byte gRubyTrapIndicatorState1Top, gRubyTrapIndicatorState1Bot
    .4byte gRubyTrapIndicatorState2Top, gRubyTrapIndicatorState2Bot
    .4byte BG_ADDR_FOR_BOARD_WRAP(33, 14), BG_ADDR_FOR_BOARD_WRAP(34, 14)

gRubyCatchLightTilePointers:: @ 0x086B09E8
    @ 3 sets of 7 sets of 2
    @ seventh set has destination address
    .4byte gRubyCatchLightState0Top, gRubyCatchLightState0Bot
    .4byte gRubyCatchLightState1Top, gRubyCatchLightState1Bot
    .4byte gRubyCatchLightSlot0State2Top, gRubyCatchLightSlot0State2Bot
    .4byte gRubyCatchLightSlot0State3Top, gRubyCatchLightSlot0State3Bot
    .4byte gRubyCatchLightSlot0State4Top, gRubyCatchLightSlot0State4Bot
    .4byte gRubyCatchLightSlot0State5Top, gRubyCatchLightSlot0State5Bot
    .4byte BG_ADDR_FOR_BOARD_WRAP(41, 12), BG_ADDR_FOR_BOARD_WRAP(42, 12)

    .4byte gRubyCatchLightState0Top, gRubyCatchLightState0Bot
    .4byte gRubyCatchLightState1Top, gRubyCatchLightState1Bot
    .4byte gRubyCatchLightSlot1State2Top, gRubyCatchLightSlot1State2Bot
    .4byte gRubyCatchLightSlot1State3Top, gRubyCatchLightSlot1State3Bot
    .4byte gRubyCatchLightSlot1State4Top, gRubyCatchLightSlot1State4Bot
    .4byte gRubyCatchLightSlot1State5Top, gRubyCatchLightSlot1State5Bot
    .4byte BG_ADDR_FOR_BOARD_WRAP(41, 14), BG_ADDR_FOR_BOARD_WRAP(42, 14)

    .4byte gRubyCatchLightState0Top, gRubyCatchLightState0Bot
    .4byte gRubyCatchLightState1Top, gRubyCatchLightState1Bot
    .4byte gRubyCatchLightSlot2State2Top, gRubyCatchLightSlot2State2Bot
    .4byte gRubyCatchLightSlot2State3Top, gRubyCatchLightSlot2State3Bot
    .4byte gRubyCatchLightSlot2State4Top, gRubyCatchLightSlot2State4Bot
    .4byte gRubyCatchLightSlot2State5Top, gRubyCatchLightSlot2State5Bot
    .4byte BG_ADDR_FOR_BOARD_WRAP(41, 16), BG_ADDR_FOR_BOARD_WRAP(42, 16)

gRubySaverTilePointers:: @ 0x086B0A90
    @ 3 sets of 4
    @ third set has destination address
    .4byte gRubySaverRow0Tile_Off, gRubySaverRow1Tile_Off, gRubySaverRow2Tile_Off, gRubySaverRow3Tile_Off
    .4byte gRubySaverRow0Tile_On, gRubySaverRow1Tile_On, gRubySaverRow2Tile_On, gRubySaverRow3Tile_On
    .4byte BG_ADDR_FOR_BOARD_WRAP(44, 12), BG_ADDR_FOR_BOARD_WRAP(45, 12), BG_ADDR_FOR_BOARD_WRAP(46, 13), BG_ADDR_FOR_BOARD_WRAP(47, 16)

gRubyHatchArrowTilePointer:: @ 0x086B0AC0
    @ 3 sets of 4
    @ third set has destination address
    .4byte gRubyHatchArrowRow0Tile_Off, gRubyHatchArrowRow1Tile_Off, gRubyHatchArrowRow2Tile_Off, gRubyHatchArrowRow3Tile_Off
    .4byte gRubyHatchArrowRow0Tile_On, gRubyHatchArrowRow1Tile_On, gRubyHatchArrowRow2Tile_On, gRubyHatchArrowRow3Tile_On
    .4byte BG_ADDR_FOR_BOARD_WRAP(25, 11), BG_ADDR_FOR_BOARD_WRAP(26, 11), BG_ADDR_FOR_BOARD_WRAP(27, 11), BG_ADDR_FOR_BOARD_WRAP(28, 11)

gRubyBumperArrowTilePointer:: @ 0x086B0AF0
    @ 3 sets of 4
    @ third set has destination address
    .4byte gRubyBumperArrowRow0Tile_Off, gRubyBumperArrowRow1Tile_Off, gRubyBumperArrowRow2Tile_Off, gRubyBumperArrowRow3Tile_Off
    .4byte gRubyBumperArrowRow0Tile_On, gRubyBumperArrowRow1Tile_On, gRubyBumperArrowRow2Tile_On, gRubyBumperArrowRow3Tile_On
    .4byte BG_ADDR_FOR_BOARD_WRAP(24, 17), BG_ADDR_FOR_BOARD_WRAP(25, 15), BG_ADDR_FOR_BOARD_WRAP(26, 15), BG_ADDR_FOR_BOARD_WRAP(27, 15)

gRubyShopRampArrowTilePointsers:: @ 0x086B0B20
    @ 5 sets of 4
    @ Mart mode is set one and two
    @ Evo mode is set sets three and four:
    @ fifth set has the destination address
    .4byte gRubyMartArrow_R0_Off, gRubyMartArrow_R1_Off, gRubyMartArrow_R2_Off, gRubyMartArrow_R3_Off
    .4byte gRubyMartArrow_R0_On,  gRubyMartArrow_R1_On,  gRubyMartArrow_R2_On,  gRubyMartArrow_R3_On
    .4byte gRubyEvoArrow_R0_Off,  gRubyEvoArrow_R1_Off,  gRubyEvoArrow_R2_Off,  gRubyEvoArrow_R3_Off
    .4byte gRubyEvoArrow_R0_On,   gRubyEvoArrow_R1_On,   gRubyEvoArrow_R2_On,   gRubyEvoArrow_R3_On
    .4byte BG_ADDR_FOR_BOARD_WRAP(28, 17), BG_ADDR_FOR_BOARD_WRAP(29, 17), BG_ADDR_FOR_BOARD_WRAP(30, 17), BG_ADDR_FOR_BOARD_WRAP(31, 17)

gRubyBallPowerUpLightTilePointers:: @ 0x086B0B70
    @ 3 sets of 3
    @ third value has the destination address
    .4byte gRubyBallPowerUpLight0off, gRubyBallPowerUpLight0on, BG_ADDR_FOR_BOARD_WRAP(12, 14)
    .4byte gRubyBallPowerUpLight1off, gRubyBallPowerUpLight1on, BG_ADDR_FOR_BOARD_WRAP(12, 16)
    .4byte gRubyBallPowerUpLight2off, gRubyBallPowerUpLight2on, BG_ADDR_FOR_BOARD_WRAP(12, 19)

gRubyCatchArrowTilePointer:: @ 0x086B0B94
    @ 3 sets of 4
    @ third set has the destination address
	.4byte gRubyCatchArrowRow0Tile_Off, gRubyCatchArrowRow1Tile_Off, gRubyCatchArrowRow2Tile_Off, gRubyCatchArrowRow3Tile_Off
    .4byte gRubyCatchArrowRow0Tile_On, gRubyCatchArrowRow1Tile_On, gRubyCatchArrowRow2Tile_On, gRubyCatchArrowRow3Tile_On
    .4byte BG_ADDR_FOR_BOARD_WRAP(31, 21), BG_ADDR_FOR_BOARD_WRAP(32, 19), BG_ADDR_FOR_BOARD_WRAP(33, 19), BG_ADDR_FOR_BOARD_WRAP(34, 19)

gRubyHoleIndicatorTilePointers:: @ 0x086B0BC4
    @ 4 sets of 4
    @ third value has the destination; fouth value blank.
    .4byte gRubyHoleLightH_Off, gRubyHoleLightH_On, BG_ADDR_FOR_BOARD_WRAP(42, 3), 0
    .4byte gRubyHoleLightO_Off, gRubyHoleLightO_On, BG_ADDR_FOR_BOARD_WRAP(42, 6), 0
    .4byte gRubyHoleLightL_Off, gRubyHoleLightL_On, BG_ADDR_FOR_BOARD_WRAP(42, 22), 0
    .4byte gRubyHoleLightE_Off, gRubyHoleLightE_On, BG_ADDR_FOR_BOARD_WRAP(42, 25), 0

gRubyEvoArrowTilePtrs:: @ 0x086B0C04
    @ 3 sets of 5 sets of 3
    @ fifth set has the destination address
	.4byte gRubyEvoArrow_E_0Lit_Top, gRubyEvoArrow_E_0Lit_Mid, gRubyEvoArrow_E_0Lit_Bot
    .4byte gRubyEvoArrow_E_0Lit_Top, gRubyEvoArrow_E_0Lit_Mid, gRubyEvoArrow_E_0Lit_Bot
    .4byte gRubyEvoArrow_E_1Lit_Top, gRubyEvoArrow_E_1Lit_Mid, gRubyEvoArrow_E_1Lit_Bot
    .4byte gRubyEvoArrow_E_2PlusLit_Top, gRubyEvoArrow_E_2PlusLit_Mid, gRubyEvoArrow_E_2PlusLit_Bot
    .4byte BG_ADDR_FOR_BOARD_WRAP(31, 4), BG_ADDR_FOR_BOARD_WRAP(32, 4), BG_ADDR_FOR_BOARD_WRAP(33, 4)

    .4byte gRubyEvoArrow_V_0Lit_Top, gRubyEvoArrow_V_0Lit_Mid, gRubyEvoArrow_V_0Lit_Bot
    .4byte gRubyEvoArrow_V_1Lit_Top, gRubyEvoArrow_V_1Lit_Mid, gRubyEvoArrow_V_1Lit_Bot
    .4byte gRubyEvoArrow_V_2Lit_Top, gRubyEvoArrow_V_2Lit_Mid, gRubyEvoArrow_V_2Lit_Bot
    .4byte gRubyEvoArrow_V_3Lit_Top, gRubyEvoArrow_V_3Lit_Mid, gRubyEvoArrow_V_3Lit_Bot
    .4byte BG_ADDR_FOR_BOARD_WRAP(33, 5), BG_ADDR_FOR_BOARD_WRAP(34, 5), BG_ADDR_FOR_BOARD_WRAP(35, 5)

    .4byte gRubyEvoArrow_O_Under2Lit_Top, gRubyEvoArrow_O_Under2Lit_Mid, gRubyEvoArrow_O_Under2Lit_Bot
    .4byte gRubyEvoArrow_O_Under2Lit_Top, gRubyEvoArrow_O_Under2Lit_Mid, gRubyEvoArrow_O_Under2Lit_Bot
    .4byte gRubyEvoArrow_O_2Lit_Top, gRubyEvoArrow_O_2Lit_Mid, gRubyEvoArrow_O_2Lit_Bot
    .4byte gRubyEvoArrow_O_3Lit_Top, gRubyEvoArrow_O_3Lit_Mid, gRubyEvoArrow_O_3Lit_Bot
    .4byte BG_ADDR_FOR_BOARD_WRAP(35, 6), BG_ADDR_FOR_BOARD_WRAP(36, 6), BG_ADDR_FOR_BOARD_WRAP(37, 6)

gRubyCoinRewardTilePtrs:: @ 0x086B0CB8
    @ 3 sets of 5 sets of 3
    @ fifth set has the destination address
    .4byte gRubyCoinArrow_1_0Lit_Top, gRubyCoinArrow_1_0Lit_Mid, gRubyCoinArrow_1_0Lit_Bot
    .4byte gRubyCoinArrow_1_0Lit_Top, gRubyCoinArrow_1_0Lit_Mid, gRubyCoinArrow_1_0Lit_Bot
    .4byte gRubyCoinArrow_1_1Lit_Top, gRubyCoinArrow_1_1Lit_Mid, gRubyCoinArrow_1_1Lit_Bot
    .4byte gRubyCoinArrow_1_2PlusLit_Top, gRubyCoinArrow_1_2PlusLit_Mid, gRubyCoinArrow_1_2PlusLit_Bot
    .4byte BG_ADDR_FOR_BOARD_WRAP(24, 7), BG_ADDR_FOR_BOARD_WRAP(25, 7), BG_ADDR_FOR_BOARD_WRAP(26, 7)

    .4byte gRubyCoinArrow_5_0Lit_Top, gRubyCoinArrow_5_0Lit_Mid, gRubyCoinArrow_5_0Lit_Bot
    .4byte gRubyCoinArrow_5_1Lit_Top, gRubyCoinArrow_5_1Lit_Mid, gRubyCoinArrow_5_1Lit_Bot
    .4byte gRubyCoinArrow_5_2Lit_Top, gRubyCoinArrow_5_2Lit_Mid, gRubyCoinArrow_5_2Lit_Bot
    .4byte gRubyCoinArrow_5_3Lit_Top, gRubyCoinArrow_5_3Lit_Mid, gRubyCoinArrow_5_3Lit_Bot
    .4byte BG_ADDR_FOR_BOARD_WRAP(26, 7), BG_ADDR_FOR_BOARD_WRAP(27, 7), BG_ADDR_FOR_BOARD_WRAP(28, 7)

    .4byte gRubyCoinArrow_10_Under2Lit_Top, gRubyCoinArrow_10_Under2Lit_Mid, gRubyCoinArrow_10_Under2Lit_Bot
    .4byte gRubyCoinArrow_10_Under2Lit_Top, gRubyCoinArrow_10_Under2Lit_Mid, gRubyCoinArrow_10_Under2Lit_Bot
    .4byte gRubyCoinArrow_10_2Lit_Top, gRubyCoinArrow_10_2Lit_Mid, gRubyCoinArrow_10_2Lit_Bot
    .4byte gRubyCoinArrow_10_3Lit_Top, gRubyCoinArrow_10_3Lit_Mid, gRubyCoinArrow_10_3Lit_Bot
    .4byte BG_ADDR_FOR_BOARD_WRAP(28, 8), BG_ADDR_FOR_BOARD_WRAP(29, 8), BG_ADDR_FOR_BOARD_WRAP(30, 8)

gRubyGetArrowTilePtrs:: @ 0x086B0D6C
    @ 3 sets of 5 sets of 3
    @ fifth set has the destination address
    .4byte gRubyGetArrow_G_0Lit_Top, gRubyGetArrow_G_0Lit_Mid, gRubyGetArrow_G_0Lit_Bot
    .4byte gRubyGetArrow_G_0Lit_Top, gRubyGetArrow_G_0Lit_Mid, gRubyGetArrow_G_0Lit_Bot
    .4byte gRubyGetArrow_G_1Lit_Top, gRubyGetArrow_G_1Lit_Mid, gRubyGetArrow_G_1Lit_Bot
    .4byte gRubyGetArrow_G_2PlusLit_Top, gRubyGetArrow_G_2PlusLit_Mid, gRubyGetArrow_G_2PlusLit_Bot
    .4byte BG_ADDR_FOR_BOARD_WRAP(31, 23), BG_ADDR_FOR_BOARD_WRAP(32, 23), BG_ADDR_FOR_BOARD_WRAP(33, 23)

    .4byte gRubyGetArrow_E_0Lit_Top, gRubyGetArrow_E_0Lit_Mid, gRubyGetArrow_E_0Lit_Bot
    .4byte gRubyGetArrow_E_1Lit_Top, gRubyGetArrow_E_1Lit_Mid, gRubyGetArrow_E_1Lit_Bot
    .4byte gRubyGetArrow_E_2Lit_Top, gRubyGetArrow_E_2Lit_Mid, gRubyGetArrow_E_2Lit_Bot
    .4byte gRubyGetArrow_E_3Lit_Top, gRubyGetArrow_E_3Lit_Mid, gRubyGetArrow_E_3Lit_Bot
    .4byte BG_ADDR_FOR_BOARD_WRAP(33, 23), BG_ADDR_FOR_BOARD_WRAP(34, 23), BG_ADDR_FOR_BOARD_WRAP(35, 22)

    .4byte gRubyGetArrow_T_Under2Lit_Top, gRubyGetArrow_T_Under2Lit_Mid, gRubyGetArrow_T_Under2Lit_Bot
    .4byte gRubyGetArrow_T_Under2Lit_Top, gRubyGetArrow_T_Under2Lit_Mid, gRubyGetArrow_T_Under2Lit_Bot
    .4byte gRubyGetArrow_T_2Lit_Top, gRubyGetArrow_T_2Lit_Mid, gRubyGetArrow_T_2Lit_Bot
    .4byte gRubyGetArrow_T_3Lit_Top, gRubyGetArrow_T_3Lit_Mid, gRubyGetArrow_T_3Lit_Bot
    .4byte BG_ADDR_FOR_BOARD_WRAP(35, 22), BG_ADDR_FOR_BOARD_WRAP(36, 21), BG_ADDR_FOR_BOARD_WRAP(37, 21)

gBallUpgradeFx_TileIndicies:: @ 0x086B0E20
    @ 31 values (ix 0 - 30) used, then padding
	.2byte 0,0,0,0,1,1,1,1,2,2
    .2byte 2,2,3,3,3,3,4,4,4,4
    .2byte 4,5,5,5,5,5,5,5,5,5
    .2byte 5
    .align 2, 0

gSapphireSlingshotHitFrameIndices:: @ 0x086B0E60
    .2byte 0,1,1,1,1,0

gSapphirePSquareIndicator:: @ 0x086B0E6C
    @ 6 sets of 2
    @ sixth set has destination address
    .4byte gSapphirePSquareFrame0Top, gSapphirePSquareFrame0Bot
    .4byte gSapphirePSquareFrame1Top, gSapphirePSquareFrame1Bot
    .4byte gSapphirePSquareFrame2Top, gSapphirePSquareFrame2Bot
    .4byte gSapphirePSquareFrame3Top, gSapphirePSquareFrame3Bot
    .4byte gSapphirePSquareFrame4Top, gSapphirePSquareFrame4Bot
    .4byte BG_ADDR_FOR_BOARD_WRAP(20, 18), BG_ADDR_FOR_BOARD_WRAP(21, 18)

gSapphireProgressDigitTilePtrs:: @ 0x086B0E9C
	@ 11 sets of 4
    @ eleventh set has destination address
    .4byte gSapphireProgressDigit0_TensTop, gSapphireProgressDigit0_TensBot, gSapphireProgressDigit0_OnesTop, gSapphireProgressDigit0_OnesBot
    .4byte gSapphireProgressDigit1_TensTop, gSapphireProgressDigit1_TensBot, gSapphireProgressDigit1_OnesTop, gSapphireProgressDigit1_OnesBot
    .4byte gSapphireProgressDigit2_TensTop, gSapphireProgressDigit2_TensBot, gSapphireProgressDigit2_OnesTop, gSapphireProgressDigit2_OnesBot
    .4byte gSapphireProgressDigit3_TensTop, gSapphireProgressDigit3_TensBot, gSapphireProgressDigit3_OnesTop, gSapphireProgressDigit3_OnesBot
    .4byte gSapphireProgressDigit4_TensTop, gSapphireProgressDigit4_TensBot, gSapphireProgressDigit4_OnesTop, gSapphireProgressDigit4_OnesBot
    .4byte gSapphireProgressDigit5_TensTop, gSapphireProgressDigit5_TensBot, gSapphireProgressDigit5_OnesTop, gSapphireProgressDigit5_OnesBot
    .4byte gSapphireProgressDigit6_TensTop, gSapphireProgressDigit6_TensBot, gSapphireProgressDigit6_OnesTop, gSapphireProgressDigit6_OnesBot
    .4byte gSapphireProgressDigit7_TensTop, gSapphireProgressDigit7_TensBot, gSapphireProgressDigit7_OnesTop, gSapphireProgressDigit7_OnesBot
    .4byte gSapphireProgressDigit8_TensTop, gSapphireProgressDigit8_TensBot, gSapphireProgressDigit8_OnesTop, gSapphireProgressDigit8_OnesBot
    .4byte gSapphireProgressDigit9_TensTop, gSapphireProgressDigit9_TensBot, gSapphireProgressDigit9_OnesTop, gSapphireProgressDigit9_OnesBot
    .4byte BG_ADDR_FOR_BOARD_WRAP(23, 17), BG_ADDR_FOR_BOARD_WRAP(24, 17), BG_ADDR_FOR_BOARD_WRAP(23, 18), BG_ADDR_FOR_BOARD_WRAP(24, 18)

gWailmerWaterTilePtrs:: @ 0x086B0F4C
    @ 5 sets of 4
    @ fifth set has destination address
    .4byte gWailmerWaterFrame0Row0, gWailmerWaterFrame0Row1, gWailmerWaterFrame0Row2, gWailmerWaterFrame0Row3
    .4byte gWailmerWaterFrame1Row0, gWailmerWaterFrame1Row1, gWailmerWaterFrame1Row2, gWailmerWaterFrame1Row3
    .4byte gWailmerWaterFrame2Row0, gWailmerWaterFrame2Row1, gWailmerWaterFrame2Row2, gWailmerWaterFrame2Row3
    .4byte gWailmerWaterFrame1Row0, gWailmerWaterFrame1Row1, gWailmerWaterFrame1Row2, gWailmerWaterFrame1Row3
    .4byte BG_ADDR_FOR_BOARD_WRAP(22, 21), BG_ADDR_FOR_BOARD_WRAP(23, 21), BG_ADDR_FOR_BOARD_WRAP(24, 21), BG_ADDR_FOR_BOARD_WRAP(25, 21)

gHatchMachineDrawSegment:: @ 0x086B0F9C
    @ 10 sets of 3 sets of 2
    @ third set has destination address
    .4byte gHatchMachineSeg0IdleA, gHatchMachineSeg0IdleB
    .4byte gHatchMachineSeg0HitA, gHatchMachineSeg0HitB
    .4byte BG_VRAM_ADDR_HATCH_MACHINE_SEG0_ROW0_TILES, BG_VRAM_ADDR_HATCH_MACHINE_SEG0_ROW1_TILES

    .4byte gHatchMachineSeg1IdleA, gHatchMachineSeg1IdleB
    .4byte gHatchMachineSeg1HitA, gHatchMachineSeg1HitB
    .4byte BG_VRAM_ADDR_HATCH_MACHINE_SEG1_ROW0_TILES, BG_VRAM_ADDR_HATCH_MACHINE_SEG1_ROW1_TILES

    .4byte gHatchMachineSeg2IdleA, gHatchMachineSeg2IdleB
    .4byte gHatchMachineSeg2HitA, gHatchMachineSeg2HitB
    .4byte BG_VRAM_ADDR_HATCH_MACHINE_SEG2_ROW0_TILES, BG_VRAM_ADDR_HATCH_MACHINE_SEG2_ROW1_TILES

    .4byte gHatchMachineSeg3Idle, gHatchMachineSeg3Idle
    .4byte gHatchMachineSeg3Hit, gHatchMachineSeg3Hit
    .4byte BG_VRAM_ADDR_HATCH_MACHINE_SEG3_TILES, BG_VRAM_ADDR_HATCH_MACHINE_SEG3_TILES

    .4byte gHatchMachineSeg4IdleA, gHatchMachineSeg4IdleB
    .4byte gHatchMachineSeg4HitA, gHatchMachineSeg4HitB
    .4byte BG_VRAM_ADDR_HATCH_MACHINE_SEG4_ROW0_TILES, BG_VRAM_ADDR_HATCH_MACHINE_SEG4_ROW1_TILES

    .4byte gHatchMachineSeg5IdleA, gHatchMachineSeg5IdleB
    .4byte gHatchMachineSeg5HitA, gHatchMachineSeg5HitB
    .4byte BG_VRAM_ADDR_HATCH_MACHINE_SEG5_ROW0_TILES, BG_VRAM_ADDR_HATCH_MACHINE_SEG5_ROW1_TILES

    .4byte gHatchMachineSeg6IdleA, gHatchMachineSeg6IdleB
    .4byte gHatchMachineSeg6HitA, gHatchMachineSeg6HitB
    .4byte BG_VRAM_ADDR_HATCH_MACHINE_SEG6_ROW0_TILES, BG_VRAM_ADDR_HATCH_MACHINE_SEG6_ROW1_TILES

    .4byte gHatchMachineSeg7IdleA, gHatchMachineSeg7IdleB
    .4byte gHatchMachineSeg7HitA, gHatchMachineSeg7HitB
    .4byte BG_VRAM_ADDR_HATCH_MACHINE_SEG7_ROW0_TILES, BG_VRAM_ADDR_HATCH_MACHINE_SEG7_ROW1_TILES

    .4byte gHatchMachineSeg8IdleA, gHatchMachineSeg8IdleB
    .4byte gHatchMachineSeg8HitA, gHatchMachineSeg8HitB
    .4byte BG_VRAM_ADDR_HATCH_MACHINE_SEG8_ROW0_TILES, BG_VRAM_ADDR_HATCH_MACHINE_SEG8_ROW1_TILES

    .4byte gHatchMachineSeg9IdleA, gHatchMachineSeg9IdleB
    .4byte gHatchMachineSeg9HitA, gHatchMachineSeg9HitB
    .4byte BG_VRAM_ADDR_HATCH_MACHINE_SEG9_ROW0_TILES, BG_VRAM_ADDR_HATCH_MACHINE_SEG9_ROW1_TILES

gSapphireSlingshotTilePtrs:: @ 0x086B108C
    @ 2 sets (sides) of 3 sets of 5
    @ third set has destination address
    .4byte gSapphire_LSlingshot_Off_R0, gSapphire_LSlingshot_Off_R1, gSapphire_LSlingshot_Off_R2, gSapphire_LSlingshot_Off_R3, gSapphire_LSlingshot_Off_R4
    .4byte gSapphire_LSlingshot_On_R0, gSapphire_LSlingshot_On_R1, gSapphire_LSlingshot_On_R2, gSapphire_LSlingshot_On_R3, gSapphire_LSlingshot_On_R4
    .4byte BG_VRAM_ADDR_SAPPHIRE_LSLINGSHOT_ROW0_TILES, BG_VRAM_ADDR_SAPPHIRE_LSLINGSHOT_ROW1_TILES, BG_VRAM_ADDR_SAPPHIRE_LSLINGSHOT_ROW2_TILES, BG_VRAM_ADDR_SAPPHIRE_LSLINGSHOT_ROW3_TILES, BG_VRAM_ADDR_SAPPHIRE_LSLINGSHOT_ROW4_TILES

    .4byte gSapphire_RSlingshot_Off_R0, gSapphire_RSlingshot_Off_R1, gSapphire_RSlingshot_Off_R2, gSapphire_RSlingshot_Off_R3, gSapphire_RSlingshot_Off_R4
    .4byte gSapphire_RSlingshot_On_R0, gSapphire_RSlingshot_On_R1, gSapphire_RSlingshot_On_R2, gSapphire_RSlingshot_On_R3, gSapphire_RSlingshot_On_R4
    .4byte BG_VRAM_ADDR_SAPPHIRE_RSLINGSHOT_ROW0_TILES, BG_VRAM_ADDR_SAPPHIRE_RSLINGSHOT_ROW1_TILES, BG_VRAM_ADDR_SAPPHIRE_RSLINGSHOT_ROW2_TILES, BG_VRAM_ADDR_SAPPHIRE_RSLINGSHOT_ROW3_TILES, BG_VRAM_ADDR_SAPPHIRE_RSLINGSHOT_ROW4_TILES

gSapphireTrapIndicatorTilePtrs:: @ 0x086B1104
    @ 4 sets of 2
    @ fourth set has destination address
    .4byte gSapphireTrapIndicatorState0Top, gSapphireTrapIndicatorState0Bot
    .4byte gSapphireTrapIndicatorState1Top, gSapphireTrapIndicatorState1Bot
    .4byte gSapphireTrapIndicatorState2Top, gSapphireTrapIndicatorState2Bot
    .4byte BG_ADDR_FOR_BOARD_WRAP(33, 14), BG_ADDR_FOR_BOARD_WRAP(34, 14)

gSapphireCatchLightTilePtrs:: @ 0x086B1124
    @ 3 sets of 7 sets of 2
    @ seventh set has destination address
    .4byte gSapphireCatchLightState0Top, gSapphireCatchLightState0Bot
    .4byte gSapphireCatchLightState1Top, gSapphireCatchLightState1Bot
    .4byte gSapphireCatchLightSlot0State2Top, gSapphireCatchLightSlot0State2Bot
    .4byte gSapphireCatchLightSlot0State3Top, gSapphireCatchLightSlot0State3Bot
    .4byte gSapphireCatchLightSlot0State4Top, gSapphireCatchLightSlot0State4Bot
    .4byte gSapphireCatchLightSlot0State5Top, gSapphireCatchLightSlot0State5Bot
    .4byte BG_ADDR_FOR_BOARD_WRAP(41, 12), BG_ADDR_FOR_BOARD_WRAP(42, 12)

    .4byte gSapphireCatchLightState0Top, gSapphireCatchLightState0Bot
    .4byte gSapphireCatchLightState1Top, gSapphireCatchLightState1Bot
    .4byte gSapphireCatchLightSlot1State2Top, gSapphireCatchLightSlot1State2Bot
    .4byte gSapphireCatchLightSlot1State3Top, gSapphireCatchLightSlot1State3Bot
    .4byte gSapphireCatchLightSlot1State4Top, gSapphireCatchLightSlot1State4Bot
    .4byte gSapphireCatchLightSlot1State5Top, gSapphireCatchLightSlot1State5Bot
    .4byte BG_ADDR_FOR_BOARD_WRAP(41, 14), BG_ADDR_FOR_BOARD_WRAP(42, 14)

    .4byte gSapphireCatchLightState0Top, gSapphireCatchLightState0Bot
    .4byte gSapphireCatchLightState1Top, gSapphireCatchLightState1Bot
    .4byte gSapphireCatchLightSlot2State2Top, gSapphireCatchLightSlot2State2Bot
    .4byte gSapphireCatchLightSlot2State3Top, gSapphireCatchLightSlot2State3Bot
    .4byte gSapphireCatchLightSlot2State4Top, gSapphireCatchLightSlot2State4Bot
    .4byte gSapphireCatchLightSlot2State5Top, gSapphireCatchLightSlot2State5Bot
    .4byte BG_ADDR_FOR_BOARD_WRAP(41, 16), BG_ADDR_FOR_BOARD_WRAP(42, 16)

gSapphireSaverDisplayTilePtrs:: @ 0x086B11CC
    @ 3 sets of 4
    @ third set has destination address
    .4byte gSapphireSaverRow0Tile_Off, gSapphireSaverRow1Tile_Off, gSapphireSaverRow2Tile_Off, gSapphireSaverRow3Tile_Off
    .4byte gSapphireSaverRow0Tile_On, gSapphireSaverRow1Tile_On, gSapphireSaverRow2Tile_On, gSapphireSaverRow3Tile_On
    .4byte BG_ADDR_FOR_BOARD_WRAP(44, 12), BG_ADDR_FOR_BOARD_WRAP(45, 12), BG_ADDR_FOR_BOARD_WRAP(46, 13), BG_ADDR_FOR_BOARD_WRAP(47, 16)

gSapphireHatchArrowTilePtrs:: @ 0x086B11FC
    @ 3 sets of 4
    @ third set has destination address
    .4byte gSapphireHatchArrow_R0_Off, gSapphireHatchArrow_R1_Off, gSapphireHatchArrow_R2_Off, gSapphireHatchArrow_R3_Off
    .4byte gSapphireHatchArrow_R0_On, gSapphireHatchArrow_R1_On, gSapphireHatchArrow_R2_On, gSapphireHatchArrow_R3_On
    .4byte BG_ADDR_FOR_BOARD_WRAP(30, 21), BG_ADDR_FOR_BOARD_WRAP(31, 19), BG_ADDR_FOR_BOARD_WRAP(32, 19), BG_ADDR_FOR_BOARD_WRAP(33, 19)

gSapphireBumperArrowTilePtrs:: @ 0x086B122C
    @ 3 sets of 4
    @ third set has destination address
    @ note: first row data has blank tiles, and not actually referenced.
    .4byte gSapphireBumperArrow_R0_Off, gSapphireBumperArrow_R1_Off, gSapphireBumperArrow_R2_Off, gSapphireBumperArrow_R3_Off
    .4byte gSapphireBumperArrow_R0_On, gSapphireBumperArrow_R1_On, gSapphireBumperArrow_R2_On, gSapphireBumperArrow_R3_On
    .4byte BG_ADDR_FOR_BOARD_WRAP(21, 13), BG_ADDR_FOR_BOARD_WRAP(22, 13), BG_ADDR_FOR_BOARD_WRAP(23, 13), BG_ADDR_FOR_BOARD_WRAP(24, 13)

gSapphireShopArrowTilePtrs:: @ 0x086B125C
    @ 5 sets of 4
    @ fifth set has destination address
    .4byte gSapphireMartArrow_R0_Off, gSapphireMartArrow_R1_Off, gSapphireMartArrow_R2_Off, gSapphireMartArrow_R3_Off
    .4byte gSapphireMartArrow_R0_On, gSapphireMartArrow_R1_On, gSapphireMartArrow_R2_On, gSapphireMartArrow_R3_On
    .4byte gSapphireEvoArrow_R0_Off, gSapphireEvoArrow_R1_Off, gSapphireEvoArrow_R2_Off, gSapphireEvoArrow_R3_Off
    .4byte gSapphireEvoArrow_R0_On, gSapphireEvoArrow_R1_On, gSapphireEvoArrow_R2_On, gSapphireEvoArrow_R3_On
    .4byte BG_ADDR_FOR_BOARD_WRAP(26, 9), BG_ADDR_FOR_BOARD_WRAP(27, 9), BG_ADDR_FOR_BOARD_WRAP(28, 9), BG_ADDR_FOR_BOARD_WRAP(29, 9)

gSapphireBallPowerUpLightTilePtrs:: @ 0x086B12AC
    @ 3 sets of 3
    @ third value has destination address
    .4byte gSapphireBallPowerUpLight0off, gSapphireBallPowerUpLight0on, BG_ADDR_FOR_BOARD_WRAP(12, 10)
    .4byte gSapphireBallPowerUpLight1off, gSapphireBallPowerUpLight1on, BG_ADDR_FOR_BOARD_WRAP(12, 13)
    .4byte gSapphireBallPowerUpLight2off, gSapphireBallPowerUpLight2on, BG_ADDR_FOR_BOARD_WRAP(12, 15)

gSapphireCatchArrowTilePtrs:: @ 0x086B12D0
    @ 3 sets of 4
    @ third set has destination address
    .4byte gSapphireCatchArrow_R0_Off, gSapphireCatchArrow_R1_Off, gSapphireCatchArrow_R2_Off, gSapphireCatchArrow_R3_Off
    .4byte gSapphireCatchArrow_R0_On, gSapphireCatchArrow_R1_On, gSapphireCatchArrow_R2_On, gSapphireCatchArrow_R3_On
    .4byte BG_ADDR_FOR_BOARD_WRAP(27, 19), BG_ADDR_FOR_BOARD_WRAP(28, 18), BG_ADDR_FOR_BOARD_WRAP(29, 18), BG_ADDR_FOR_BOARD_WRAP(30, 18)

gSapphireHoleIndicatorTilePtrs:: @ 0x086B1300
    @ 4 sets of 4
    @ third value has the destination; fouth value blank.
	.4byte gSapphireHoleLightH_Off, gSapphireHoleLightH_On, BG_ADDR_FOR_BOARD_WRAP(42, 3), 0
    .4byte gSapphireHoleLightO_Off, gSapphireHoleLightO_On, BG_ADDR_FOR_BOARD_WRAP(42, 6), 0
    .4byte gSapphireHoleLightL_Off, gSapphireHoleLightL_On, BG_ADDR_FOR_BOARD_WRAP(42, 22), 0
    .4byte gSapphireHoleLightE_Off, gSapphireHoleLightE_On, BG_ADDR_FOR_BOARD_WRAP(42, 25), 0

gSapphireEvoArrowTilePtrs:: @ 0x086B1340
    @ 3 sets of 5 sets of 3
    @ fifth set has destination address
    .4byte gSapphireEvoArrow_E_0Lit_Top, gSapphireEvoArrow_E_0Lit_Mid, gSapphireEvoArrow_E_0Lit_Bot
    .4byte gSapphireEvoArrow_E_0Lit_Top, gSapphireEvoArrow_E_0Lit_Mid, gSapphireEvoArrow_E_0Lit_Bot
    .4byte gSapphireEvoArrow_E_1Lit_Top, gSapphireEvoArrow_E_1Lit_Mid, gSapphireEvoArrow_E_1Lit_Bot
    .4byte gSapphireEvoArrow_E_2Lit_Top, gSapphireEvoArrow_E_2Lit_Mid, gSapphireEvoArrow_E_2Lit_Bot
    .4byte BG_ADDR_FOR_BOARD_WRAP(31, 4), BG_ADDR_FOR_BOARD_WRAP(32, 4), BG_ADDR_FOR_BOARD_WRAP(33, 4)

    .4byte gSapphireEvoArrow_V_0Lit_Top, gSapphireEvoArrow_V_0Lit_Mid, gSapphireEvoArrow_V_0Lit_Bot
    .4byte gSapphireEvoArrow_V_1Lit_Top, gSapphireEvoArrow_V_1Lit_Mid, gSapphireEvoArrow_V_1Lit_Bot
    .4byte gSapphireEvoArrow_V_2Lit_Top, gSapphireEvoArrow_V_2Lit_Mid, gSapphireEvoArrow_V_2Lit_Bot
    .4byte gSapphireEvoArrow_V_3Lit_Top, gSapphireEvoArrow_V_3Lit_Mid, gSapphireEvoArrow_V_3Lit_Bot
    .4byte BG_ADDR_FOR_BOARD_WRAP(33, 5), BG_ADDR_FOR_BOARD_WRAP(34, 5), BG_ADDR_FOR_BOARD_WRAP(35, 5)

    .4byte gSapphireEvoArrow_O_Under2Lit_Top, gSapphireEvoArrow_O_Under2Lit_Mid, gSapphireEvoArrow_O_Under2Lit_Bot
    .4byte gSapphireEvoArrow_O_Under2Lit_Top, gSapphireEvoArrow_O_Under2Lit_Mid, gSapphireEvoArrow_O_Under2Lit_Bot
    .4byte gSapphireEvoArrow_O_2Lit_Top, gSapphireEvoArrow_O_2Lit_Mid, gSapphireEvoArrow_O_2Lit_Bot
    .4byte gSapphireEvoArrow_O_3Lit_Top, gSapphireEvoArrow_O_3Lit_Mid, gSapphireEvoArrow_O_3Lit_Bot
    .4byte BG_ADDR_FOR_BOARD_WRAP(35, 6), BG_ADDR_FOR_BOARD_WRAP(36, 6), BG_ADDR_FOR_BOARD_WRAP(37, 7)

gSapphireCoinRewardTilePtrs:: @ 0x086B13F4
    @ 3 sets of 5 sets of 3
    @ fourth set has destination address; fifth has spacers
    .4byte gSapphireCoinArrow_1_0Lit_Top, gSapphireCoinArrow_1_0Lit_Mid, gSapphireCoinArrow_1_0Lit_Bot
    .4byte gSapphireCoinArrow_1_1Lit_Top, gSapphireCoinArrow_1_1Lit_Mid, gSapphireCoinArrow_1_1Lit_Bot
    .4byte gSapphireCoinArrow_1_2PlusLit_Top, gSapphireCoinArrow_1_2PlusLit_Mid, gSapphireCoinArrow_1_2PlusLit_Bot
    .4byte BG_ADDR_FOR_BOARD_WRAP(28, 5), BG_ADDR_FOR_BOARD_WRAP(29, 5), BG_ADDR_FOR_BOARD_WRAP(30, 5)
    .4byte 0,0,0

    .4byte gSapphireCoinArrow_5_Under2Lit_Top, gSapphireCoinArrow_5_Under2Lit_Mid, gSapphireCoinArrow_5_Under2Lit_Bot
    .4byte gSapphireCoinArrow_5_2Lit_Top, gSapphireCoinArrow_5_2Lit_Mid, gSapphireCoinArrow_5_2Lit_Bot
    .4byte gSapphireCoinArrow_5_3Lit_Top, gSapphireCoinArrow_5_3Lit_Mid, gSapphireCoinArrow_5_3Lit_Bot
    .4byte BG_ADDR_FOR_BOARD_WRAP(30, 7), BG_ADDR_FOR_BOARD_WRAP(31, 7), BG_ADDR_FOR_BOARD_WRAP(32, 6)
    .4byte 0,0,0

    .4byte gSapphireCoinArrow_10_Under2Lit_Top, gSapphireCoinArrow_10_Under2Lit_Mid, gSapphireCoinArrow_10_Under2Lit_Bot
    .4byte gSapphireCoinArrow_10_2Lit_Top, gSapphireCoinArrow_10_2Lit_Mid, gSapphireCoinArrow_10_2Lit_Bot
    .4byte gSapphireCoinArrow_10_3Lit_Top, gSapphireCoinArrow_10_3Lit_Mid, gSapphireCoinArrow_10_3Lit_Bot
    .4byte BG_ADDR_FOR_BOARD_WRAP(31, 7), BG_ADDR_FOR_BOARD_WRAP(32, 7), BG_ADDR_FOR_BOARD_WRAP(33, 7)
    .4byte 0,0,0

gSapphireGetArrowTilePtrs:: @ 0x086B14A8
	@ 3 sets of 5 sets of 3
    @ fifth set has destination address
    .4byte gSapphireGetArrow_G_0Lit_Top, gSapphireGetArrow_G_0Lit_Mid, gSapphireGetArrow_G_0Lit_Bot
    .4byte gSapphireGetArrow_G_0Lit_Top, gSapphireGetArrow_G_0Lit_Mid, gSapphireGetArrow_G_0Lit_Bot
    .4byte gSapphireGetArrow_G_1Lit_Top, gSapphireGetArrow_G_1Lit_Mid, gSapphireGetArrow_G_1Lit_Bot
    .4byte gSapphireGetArrow_G_2PlusLit_Top, gSapphireGetArrow_G_2PlusLit_Mid, gSapphireGetArrow_G_2PlusLit_Bot
    .4byte BG_ADDR_FOR_BOARD_WRAP(31, 23), BG_ADDR_FOR_BOARD_WRAP(32, 23), BG_ADDR_FOR_BOARD_WRAP(33, 23)

    .4byte gSapphireGetArrow_E_0Lit_Top, gSapphireGetArrow_E_0Lit_Mid, gSapphireGetArrow_E_0Lit_Bot
    .4byte gSapphireGetArrow_E_1Lit_Top, gSapphireGetArrow_E_1Lit_Mid, gSapphireGetArrow_E_1Lit_Bot
    .4byte gSapphireGetArrow_E_2Lit_Top, gSapphireGetArrow_E_2Lit_Mid, gSapphireGetArrow_E_2Lit_Bot
    .4byte gSapphireGetArrow_E_3Lit_Top, gSapphireGetArrow_E_3Lit_Mid, gSapphireGetArrow_E_3Lit_Bot
    .4byte BG_ADDR_FOR_BOARD_WRAP(33, 23), BG_ADDR_FOR_BOARD_WRAP(34, 23), BG_ADDR_FOR_BOARD_WRAP(35, 22)

    .4byte gSapphireGetArrow_T_Under2Lit_Top, gSapphireGetArrow_T_Under2Lit_Mid, gSapphireGetArrow_T_Under2Lit_Bot
    .4byte gSapphireGetArrow_T_Under2Lit_Top, gSapphireGetArrow_T_Under2Lit_Mid, gSapphireGetArrow_T_Under2Lit_Bot
    .4byte gSapphireGetArrow_T_2Lit_Top, gSapphireGetArrow_T_2Lit_Mid, gSapphireGetArrow_T_2Lit_Bot
    .4byte gSapphireGetArrow_T_3Lit_Top, gSapphireGetArrow_T_3Lit_Mid, gSapphireGetArrow_T_3Lit_Bot
    .4byte BG_ADDR_FOR_BOARD_WRAP(35, 22), BG_ADDR_FOR_BOARD_WRAP(36, 21), BG_ADDR_FOR_BOARD_WRAP(37, 21)

gFieldSpriteSets:: @ 0x086B155C
    .4byte gRubyBoardSpriteSets
    .2byte 84, 0
    .4byte gSapphireBoardSpriteSets
    .2byte 87, 0
    .4byte gDusclopsBoardSpriteSets
    .2byte 15, 0
    .4byte gKecleonBoardSpriteSets
    .2byte 33, 0
    .4byte gKyogreBoardSpriteSets
    .2byte 27, 0
    .4byte gGroudonBoardSpriteSets
    .2byte 32, 0
    .4byte gRayquazaBoardSpriteSets
    .2byte 46, 0
    .4byte gSphealBoardSpriteSets
    .2byte 23, 0

gMonHatchSpriteGroupPals:: @ 0x086B159C
	.4byte gMonHatchSpriteGroup0_Pals
	.4byte gMonHatchSpriteGroup1_Pals
	.4byte gMonHatchSpriteGroup2_Pals
	.4byte gMonHatchSpriteGroup3_Pals
	.4byte gMonHatchSpriteGroup4_Pals
	.4byte gMonHatchSpriteGroup5_Pals

gCatchMonPaletteGroups:: @ 0x086B15B4
    .4byte gMonCatchSpriteGroup0_Pal
    .4byte gMonCatchSpriteGroup1_Pal
    .4byte gMonCatchSpriteGroup2_Pal
    .4byte gMonCatchSpriteGroup3_Pal
    .4byte gMonCatchSpriteGroup4_Pal
    .4byte gMonCatchSpriteGroup5_Pal
    .4byte gMonCatchSpriteGroup6_Pal
    .4byte gMonCatchSpriteGroup7_Pal
    .4byte gMonCatchSpriteGroup8_Pal
    .4byte gMonCatchSpriteGroup9_Pal
    .4byte gMonCatchSpriteGroup10_Pal
    .4byte gMonCatchSpriteGroup11_Pal
    .4byte gMonCatchSpriteGroup12_Pal
    .4byte gMonCatchSpriteGroup13_Pal
    .4byte gMonCatchSpriteGroup14_Pal
    .4byte gMonCatchSpriteGroup15_Pal
    .4byte gMonCatchSpriteGroup16_Pal

.include "data/board/shared/flippers/oam/flippers.inc"
.include "data/board/shared/ball/oam/ball.inc"
.include "data/board/shared/kickback/oam/pika_kickback.inc"
.include "data/board/shared/kickback/oam/charge_spinner.inc"
.include "data/board/shared/kickback/oam/charge_device.inc"
.include "data/board/shared/portrait/oam/portrait.inc"
.include "data/board/shared/mode_catch/oam/catch_mon_sprites.inc"
.include "data/board/shared/mode_hatch/oam/hatch_mon_sprites.inc"
.include "data/board/shared/center_hole/oam/gravity_fx.inc"

.include "data/board/shared/mode_evo/oam/evo_item.inc"
.include "data/board/shared/pause/oam/pause_panel.inc"

.include "data/board/shared/oam/coin_collected.inc"
.include "data/board/shared/mode_hatch/oam/hatch_egg.inc"
.include "data/board/shared/ball/oam/ball_upgrade.inc"
.include "data/board/shared/launcher/oam/spoink_launcher.inc"

.include "data/board/ruby/oam/hatch_cave.inc"
.include "data/board/ruby/oam/chikorita.inc"
.include "data/board/ruby/oam/linoone.inc"
.include "data/board/ruby/oam/sharpedo_start.inc"
.include "data/board/ruby/oam/board_sprites.inc"

.include "data/board/shared/mode_catch/oam/jirachi_star_trail.inc"
.include "data/board/shared/oam/treecko_1up_delivery.inc"

.include "data/board/sapphire/oam/board_mons.inc"
.include "data/board/sapphire/oam/hatch_machine.inc"
.include "data/board/sapphire/oam/shop_electricity.inc"
.include "data/board/sapphire/oam/shop_sign.inc"
.include "data/board/sapphire/oam/zigzagoon_speech_bubble.inc"
.include "data/board/sapphire/oam/board_edge.inc"

.include "data/board/shared/mode_evo/oam/item_spawn.inc"
.include "data/board/shared/areas/oam/starting_location_selected_fx.inc"
.include "data/board/shared/mode_catch/oam/reveal_tiles.inc"
.include "data/board/shared/mode_catch/oam/catch_cutscene.inc"
.include "data/board/shared/oam/mode_start_banner.inc"
.include "data/board/shared/mode_travel/oam/travel_signpost.inc"
.include "data/board/shared/kickback/oam/kickback_launch.inc"
.include "data/board/shared/mode_catch/oam/legendary_catch_banner.inc"
.include "data/board/ruby/oam/aerodactyl_delivery.inc"
.include "data/board/shared/evo_shop/oam/shop_menu.inc"
.include "data/board/shared/ball_save/oam/save_cutscene.inc"

.include "data/board/shared/end_of_ball/oam/end_of_ball_bonus.inc"
.include "data/board/shared/end_of_ball/oam/game_over_text.inc"
.include "data/board/shared/mode_evo/oam/banner_text.inc"

.include "data/board/shared/mode_evo/oam/banner_lightning.inc"
.include "data/board/shared/mode_travel/oam/travel_painter.inc"
.include "data/board/sapphire/oam/zigzagoon_trail_fx.inc"
.include "data/board/ruby/oam/totodile_delivery.inc"


gRubyBoardSpriteSets:: @ 0x086B2390
.4byte gMainBoardPausePanelSpriteSet
.4byte gMainBoardPauseTopBorderSpriteSet
.4byte gMainBoardPauseBottomBorderSpriteSet
.4byte gMainBallSaveLatiArmSpriteSet
.4byte gMainBallSaveLatiSpriteSet
.4byte gMainBallSaveBannerSpriteSet
.4byte gMainEndOfBallBonusTextLine0SpriteSet
.4byte gMainEndOfBallBonusTextLine1SpriteSet
.4byte gMainEndOfBallBonusTextLine2SpriteSet
.4byte gMainEndOfBallBonusBannerSpriteSet
.4byte gMainLeftFlipperSpriteSet    @ 10
.4byte gMainRightFlipperSpriteSet
.4byte gRubyAerodactylEggDeliverySpriteSet
.4byte gRubyChikoritaProjectileSpriteSet
.4byte gRubyChikoritaProjectileCollisionFxSpriteSet
.4byte gLegendaryCatchNameBannerSpriteSet
.4byte gLegendaryCatchWasCaughtTextSpriteSet
.4byte gMainShopArrowsSpriteSet
.4byte gMainShopPriceSpriteSet
.4byte gMainShopConfirmationPanelSpriteSet
.4byte gMainShopPortraitOverlaySpriteSet    @ 20
.4byte gMainTravelBanner_SignpostSpriteSet
.4byte gMainModeStartBannerSpriteSet
.4byte gMainTileBreakSpriteSet
.4byte gCenterHoleGravityFxSpriteSet
.4byte gUnknown_086B22AE @ Unused?
.4byte gEvolutionBannerLightningSpriteSet
.4byte gTravelPainterSpriteSet
.4byte gChargeIndicatorDeviceSpriteSet
.4byte gUnknown_086B1CDA @ Catch tile related, can't narrow further
.4byte gPortraitBordersSpriteSet    @ 30
.4byte gPortraitTrimSpriteSet
.4byte gPortraitTrimSpriteSet
.4byte gPortraitSpriteSet
.4byte gPortrait1SpriteSet
.4byte gEvolutionBannerTextLargeBottomSpriteSet
.4byte gEvolutionBannerTextLargeTopSpriteSet
.4byte gEvolutionBannerTextMediumLowerSpriteSet
.4byte gEvolutionBannerTextMediumUpperSpriteSet
.4byte gEvolutionBannerTextSmallMiddleSpriteSet
.4byte gMainBoardBallSpriteSet    @ 40
.4byte gMonCatchBallTrailSpriteSet
.4byte gMonCatchBallTrailSpriteSet
.4byte gCatchMonEntitySpriteSet
.4byte gJirachiStarTrailFx0SpriteSet
.4byte gJirachiStarTrailFx1SpriteSet
.4byte gJirachiStarTrailFx2SpriteSet
.4byte gJirachiStarTrailFx3SpriteSet
.4byte gMainBoardHatchEggSprite
.4byte gHatchMonEntitySpriteSet
.4byte gMonCatchBallAbsorbPokemonFxSpriteSet    @ 50
.4byte gRubyCyndaquilSpriteSet
.4byte gRubyHatchCaveSpriteSet
.4byte gRubyChikoritaSpriteSet
.4byte gPikachuKickbackSpriteSet
.4byte gPichuKickbackSpriteSet
.4byte gSpoinkLauncherSpriteSet
.4byte gRubyGulpinStackSpriteSet
.4byte gRubyMakuhitaSpriteSet
.4byte gRubyLinooneLeftSpriteSet
.4byte gRubyLinooneRightSpriteSet    @ 60
.4byte gRubySharpedoSpriteSet
.4byte gRubyBumpersSpriteSet
.4byte gRubyWhiscashSpriteSet
.4byte gPikaChargingSpinnerSpriteSet
.4byte gRubyMartDoorSpriteSet
.4byte gRubyRampPrizeSpriteSet
.4byte gEvoItemSpriteSet
.4byte gRubyMakuhitaPunchFxSpriteSet
.4byte gBallUpgradeFxSpriteSet
.4byte gMainBoardBallSpriteSet    @ 70
.4byte gRubyNuzleafSpriteSet
.4byte gInitialLocationSelectedFxSpriteSet
.4byte gCatchBurstLightningStrikeSpriteSet
.4byte gCatchBurstTileFlashFxSpriteSet
.4byte gCatchBurstPanelElectrifyFxSpriteSet
.4byte gPikaKickbackLaunchFxSpriteSet
.4byte gCoinsCollectedSpriteSet
.4byte gRubyShopSignChangeSpriteSet
.4byte gEvoItemSpawnFxSpriteSet
.4byte gGameOverTextSpriteSet    @ 80
.4byte gRubyBoardRightEdgeSpriteSet
.4byte gRubyTotodileEggDeliverySpriteSet
.4byte gTreecko1UpDeliverySpriteSet

gSapphireBoardSpriteSets:: @ 0x086B24E0
.4byte gMainBoardPausePanelSpriteSet
.4byte gMainBoardPauseTopBorderSpriteSet
.4byte gMainBoardPauseBottomBorderSpriteSet
.4byte gMainBallSaveLatiArmSpriteSet
.4byte gMainBallSaveLatiSpriteSet
.4byte gMainBallSaveBannerSpriteSet
.4byte gMainEndOfBallBonusTextLine0SpriteSet
.4byte gMainEndOfBallBonusTextLine1SpriteSet
.4byte gMainEndOfBallBonusTextLine2SpriteSet
.4byte gMainEndOfBallBonusBannerSpriteSet
.4byte gMainLeftFlipperSpriteSet    @ 10
.4byte gMainRightFlipperSpriteSet
.4byte gLegendaryCatchNameBannerSpriteSet
.4byte gLegendaryCatchWasCaughtTextSpriteSet
.4byte gMainShopArrowsSpriteSet
.4byte gMainShopPriceSpriteSet
.4byte gMainShopConfirmationPanelSpriteSet
.4byte gMainShopPortraitOverlaySpriteSet
.4byte gMainTravelBanner_SignpostSpriteSet
.4byte gMainModeStartBannerSpriteSet
.4byte gMainTileBreakSpriteSet    @ 20
.4byte gCenterHoleGravityFxSpriteSet
.4byte gUnknown_086B22AE @ Unused?
.4byte gEvolutionBannerLightningSpriteSet
.4byte gTravelPainterSpriteSet
.4byte gChargeIndicatorDeviceSpriteSet
.4byte gSapphireZigzagoonSpriteSet
.4byte gSapphireZigzagoonTrailFxSpriteSet
.4byte gUnknown_086B1CDA @ Catch tile related, can't narrow further
.4byte gPortraitBordersSpriteSet
.4byte gPortraitTrimSpriteSet    @ 30
.4byte gPortraitTrimSpriteSet
.4byte gPortraitSpriteSet
.4byte gPortrait1SpriteSet
.4byte gEvolutionBannerTextLargeBottomSpriteSet
.4byte gEvolutionBannerTextLargeTopSpriteSet
.4byte gEvolutionBannerTextMediumLowerSpriteSet
.4byte gEvolutionBannerTextMediumUpperSpriteSet
.4byte gEvolutionBannerTextSmallMiddleSpriteSet
.4byte gMonCatchBallTrailSpriteSet
.4byte gMonCatchBallTrailSpriteSet    @40
.4byte gMainBoardBallSpriteSet
.4byte gCatchMonEntitySpriteSet
.4byte gJirachiStarTrailFx0SpriteSet
.4byte gJirachiStarTrailFx1SpriteSet
.4byte gJirachiStarTrailFx2SpriteSet
.4byte gJirachiStarTrailFx3SpriteSet
.4byte gSapphireHatchMachineLightSparkFx0SpriteSet
.4byte gSapphireHatchMachineLightSparkFx1SpriteSet
.4byte gSapphireHatchMachineLightSparkFx2SpriteSet
.4byte gSapphireHatchMachineLightSparkFx3SpriteSet    @ 50
.4byte gSapphireHatchMachineLowerSegmentSpriteSet
.4byte gMainBoardHatchEggSprite
.4byte gHatchMonEntitySpriteSet
.4byte gMonCatchBallAbsorbPokemonFxSpriteSet
.4byte gPikachuKickbackSpriteSet
.4byte gPichuKickbackSpriteSet
.4byte gSpoinkLauncherSpriteSet
.4byte gSapphireMinunElectricityFxSpriteSet
.4byte gSapphirePlusleElectricityFxSpriteSet
.4byte gSapphirePelipperSpriteSet    @ 60
.4byte gSapphireMinunSpriteSet
.4byte gSapphirePlusleSpriteSet
.4byte gSapphireShroomishBumpersSpriteSet
.4byte gSapphireSeedotBasketBackSpriteSet
.4byte gSapphireSeedotEntity0SpriteSet
.4byte gSapphireSeedotEntity1SpriteSet
.4byte gSapphireSeedotEntity2SpriteSet
.4byte gSapphireSeedotBasketFrontSpriteSet
.4byte gSapphireMartSignSpriteSet
.4byte gSapphireZigzagoonSpeechBubbleSpriteSet    @ 70
.4byte gEvoItemSpriteSet
.4byte gPikaChargingSpinnerSpriteSet
.4byte gBallUpgradeFxSpriteSet
.4byte gMainBoardBallSpriteSet
.4byte gSapphireWailmerSpriteSet
.4byte gSapphireMartElectricalGateFxSpriteSet
.4byte gInitialLocationSelectedFxSpriteSet
.4byte gCatchBurstLightningStrikeSpriteSet
.4byte gCatchBurstTileFlashFxSpriteSet
.4byte gCatchBurstPanelElectrifyFxSpriteSet    @ 80
.4byte gPikaKickbackLaunchFxSpriteSet
.4byte gCoinsCollectedSpriteSet
.4byte gEvoItemSpawnFxSpriteSet
.4byte gGameOverTextSpriteSet
.4byte gSapphireBoardRightEdgeSpriteSet
.4byte gTreecko1UpDeliverySpriteSet


.include "data/board/shared/mode_catch/oam/jirachi_float.inc"
.include "data/board/ruby/oam/totodile_delivery_cutscene.inc"
.include "data/board/ruby/oam/nuzleaf.inc"
.include "data/board/ruby/oam/gulpin_stack.inc"
.include "data/board/ruby/oam/sharpedo.inc"

.include "data/board/sapphire/oam/zigzagoon.inc"
.include "data/board/sapphire/oam/seedot.inc"
.include "data/board/sapphire/oam/pelipper.inc"

.include "data/board/shared/mode_travel/oam/travel_cutscene.inc"
.include "data/board/shared/mode_evo/oam/evolution_sparkle.inc"
.include "data/board/shared/mode_evo/oam/evo_item_animation.inc"
.include "data/board/shared/oam/mode_start_banner_animation.inc"
.include "data/board/shared/evo_shop/oam/shop_numbers.inc"
.include "data/board/shared/oam/coin_reward_anim.inc"
.include "data/board/ruby/oam/aerodactyl_delivery_cutscene.inc"
.include "data/board/shared/kickback/oam/kickback_launch_anim.inc"
.include "data/board/sapphire/oam/wailmer.inc"
.include "data/board/shared/mode_catch/oam/catch_mon_anim.inc"
.include "data/board/shared/mode_hatch/oam/hatch_egg_anim.inc"
.include "data/board/shared/mode_catch/oam/reveal_tiles_anim.inc"
.include "data/board/shared/areas/oam/area_roulette_anim.inc"
.include "data/board/shared/mode_hatch/oam/hatch_anim.inc"
.include "data/board/shared/mode_catch/oam/tile_sequential_break.inc"
.include "data/board/shared/mode_catch/oam/reveal_mon_anim.inc"

.include "data/board/spheal/oam/spheal.inc"

.include "data/board/rayquaza/oam/hit_burst.inc"
.include "data/board/rayquaza/oam/whirlwind_grab.inc"
.include "data/board/rayquaza/oam/lightning_strike.inc"
.include "data/board/rayquaza/oam/lightning_warning_strike.inc"
.include "data/board/rayquaza/oam/charge_ring.inc"
.include "data/board/rayquaza/oam/rayquaza_body.inc"

.include "data/board/groudon/oam/ball_grab.inc"
.include "data/board/groudon/oam/projectile.inc"
.include "data/board/groudon/oam/projectile_attack.inc"
.include "data/board/groudon/oam/groudon_main_body.inc"
.include "data/board/groudon/oam/fire_pillar.inc"

.include "data/board/kyogre/oam/freeze_trap.inc"
.include "data/board/kyogre/oam/kyogre_main_body.inc"

.include "data/board/kecleon/oam/kecleon_lower_body.inc"
.include "data/board/kecleon/oam/kecleon_upper_body.inc"

.include "data/board/dusclops/oam/duskull.inc"

.include "data/board/shared/flippers/oam/bonus_board_flippers.inc"
.include "data/board/shared/ball/oam/bonus_board_ball.inc"
.include "data/board/shared/pause/oam/bonus_board_pause_panel.inc"
.include "data/board/shared/ball/oam/bonus_board_ball_respawn.inc"

.include "data/board/dusclops/oam/duskull_anim.inc"
.include "data/board/dusclops/oam/dusclops.inc"
.include "data/board/dusclops/oam/capture_vortex.inc"
.include "data/board/dusclops/oam/phasing_fx.inc"

.include "data/board/kecleon/oam/kecleon.inc"
.include "data/board/kecleon/oam/dust_fx.inc"
.include "data/board/kecleon/oam/scope_item.inc"
.include "data/board/kecleon/oam/sign.inc"
.include "data/board/kecleon/oam/rock.inc"
.include "data/board/kecleon/oam/tree_leaves.inc"
.include "data/board/kecleon/oam/bushes.inc"
.include "data/board/kecleon/oam/flowers.inc"
.include "data/board/kecleon/oam/reflection.inc"
.include "data/board/kecleon/oam/ripple_fx.inc"

.include "data/board/kyogre/oam/kyogre.inc"
.include "data/board/kyogre/oam/whirlpool.inc"
.include "data/board/kyogre/oam/shockwave.inc"
.include "data/board/kyogre/oam/crystals.inc"
.include "data/board/kyogre/oam/kyogre_surfacing.inc"
.include "data/board/kyogre/oam/freeze_trap_base.inc"
.include "data/board/kyogre/oam/crystal_ground.inc"

.include "data/board/groudon/oam/boulder.inc"
.include "data/board/groudon/oam/shockwave.inc"
.include "data/board/groudon/oam/crystals.inc"
.include "data/board/groudon/oam/fire_pillar_start_frame.inc"
.include "data/board/groudon/oam/groudon.inc"

.include "data/board/rayquaza/oam/flying_sparkle.inc"
.include "data/board/rayquaza/oam/flies_up.inc"
.include "data/board/rayquaza/oam/flies_down.inc"
.include "data/board/rayquaza/oam/rayquaza_shadow.inc"
.include "data/board/rayquaza/oam/bounces.inc"
.include "data/board/rayquaza/oam/tornado.inc"
.include "data/board/rayquaza/oam/rayquaza_roar_head.inc"
.include "data/board/rayquaza/oam/whirlwind_launch.inc"
.include "data/board/rayquaza/oam/lightning_grab.inc"
.include "data/board/rayquaza/oam/lightning.inc"

.include "data/board/spheal/oam/net.inc"
.include "data/board/spheal/oam/sealeo.inc"
.include "data/board/spheal/oam/spheal_initial.inc"
.include "data/board/spheal/oam/reflection.inc"
.include "data/board/spheal/oam/whiscash_delivery.inc"
.include "data/board/spheal/oam/pelipper_delivery.inc"

.include "data/board/shared/oam/bonus_board_score.inc"

.include "data/board/groudon/oam/fireball.inc"

.include "data/board/rayquaza/oam/intro_clouds.inc"
.include "data/board/rayquaza/oam/flies_right.inc"
.include "data/board/rayquaza/oam/flies_left.inc"
.include "data/board/rayquaza/oam/flies_right_wind.inc"
.include "data/board/rayquaza/oam/flies_left_wind.inc"

.include "data/board/spheal/oam/end_scoring.inc"


gDusclopsBoardSpriteSets:: @ 0x086BB3E4
    .4byte gBonusBoardPausePanelSpriteSet
    .4byte gBonusBoardPauseTopBorderSpriteSet
    .4byte gBonusBoardPauseBottomBorderSpriteSet
    .4byte gBonusBoardLeftFlipperSpriteSet
    .4byte gBonusBoardRightFlipperSpriteSet
    .4byte gBonusBoardEndScoreSpriteSet
    .4byte gBonusBoardScoreBannerGraphicSpriteSet
    .4byte gDusclopsBoardDuskullEntity0SpriteSet
    .4byte gDusclopsBoardDuskullEntity1SpriteSet
    .4byte gDusclopsBoardDuskullEntity2SpriteSet
    .4byte gBonusBoardBallRespawnFxSpriteSet
    .4byte gBonusBoardBallSpriteSet
    .4byte gDusclopsBoardPhasingFxSpriteSet
    .4byte gDusclopsBoardBallCaptureVortexFxSpriteSet
    .4byte gDusclopsBoardDusclopsEntitySpriteSet

gKecleonBoardSpriteSets:: @ 0x086BB420
    .4byte gBonusBoardPausePanelSpriteSet
    .4byte gBonusBoardPauseTopBorderSpriteSet
    .4byte gBonusBoardPauseBottomBorderSpriteSet
    .4byte gBonusBoardLeftFlipperSpriteSet
    .4byte gBonusBoardRightFlipperSpriteSet
    .4byte gBonusBoardEndScoreSpriteSet
    .4byte gBonusBoardScoreBannerGraphicSpriteSet
    .4byte gKecleonTreeLeavesSpriteSet
    .4byte gBonusBoardBallRespawnFxSpriteSet
    .4byte gKecleonDustFxSpriteSet
    .4byte gKecleonBushBottomRightBottomSpriteSet
    .4byte gKecleonBushBottomRightMiddleSpriteSet
    .4byte gKecleonBushBottomLeftBottomSpriteSet
    .4byte gKecleonBushBottomRightTopSpriteSet
    .4byte gKecleonBushBottomLeftMiddleSpriteSet
    .4byte gKecleonBushBottomLeftTopSpriteSet
    .4byte gKecleonSignSpriteSet
    .4byte gKecleonRockSpriteSet
    .4byte gKecleonBushTopRightBottomSpriteSet
    .4byte gKecleonBushTopLeftBottomSpriteSet
    .4byte gKecleonBushTopRightTopSpriteSet
    .4byte gKecleonBushTopLeftTopSpriteSet
    .4byte gBonusBoardBallSpriteSet
    .4byte gKecleonEntitySpriteSet
    .4byte gKecleonScopeItemSpriteSet
    .4byte gKecleonFlowerByTreeSpriteSet
    .4byte gKecleonFlowerPairLeftSpriteSet
    .4byte gKecleonFlowerPairBottomRightSpriteSet
    .4byte gKecleonFlowerTrippleRightSpriteSet
    .4byte gKecleonBallRippleFxSpriteSet
    .4byte gKecleonStepRippleFxSpriteSet
    .4byte gKecleonReflectionHeadSpriteSet
    .4byte gKecleonReflectionBallSpriteSet

gKyogreBoardSpriteSets:: @ 0x086BB4A4
    .4byte gBonusBoardPausePanelSpriteSet
    .4byte gBonusBoardPauseTopBorderSpriteSet
    .4byte gBonusBoardPauseBottomBorderSpriteSet
    .4byte gBonusBoardLeftFlipperSpriteSet
    .4byte gBonusBoardRightFlipperSpriteSet
    .4byte gBonusBoardEndScoreSpriteSet
    .4byte gBonusBoardScoreBannerGraphicSpriteSet
    .4byte gLegendaryCatchNameBannerSpriteSet
    .4byte gLegendaryCatchWasCaughtTextSpriteSet
    .4byte gPortraitBordersSpriteSet
    .4byte gPortraitSpriteSet
    .4byte gKyogreCrystalTopRightSpriteSet
    .4byte gKyogreCrystalTopLeftSpriteSet
    .4byte gKyogreCrystalBottomRightSpriteSet
    .4byte gKyogreCrystalBottomLeftSpriteSet
    .4byte gKyogreIntroCrystalGroundSpriteSet
    .4byte gKyogreFreezeTrapSpriteSet
    .4byte gBonusBoardBallRespawnFxSpriteSet
    .4byte gBonusBoardBallSpriteSet
    .4byte gMonCatchBallTrailSpriteSet
    .4byte gMonCatchBallTrailSpriteSet
    .4byte gKyogreEntitySpriteSet
    .4byte gKyogreWhirlpool0SpriteSet
    .4byte gKyogreWhirlpool1SpriteSet
    .4byte gKyogreShockwaveSpriteSet
    .4byte gMonCatchBallAbsorbPokemonFxSpriteSet
    .4byte gKyogreSurfacingFxSpriteSet

gGroudonBoardSpriteSets:: @ 0x086BB510
    .4byte gBonusBoardPausePanelSpriteSet
    .4byte gBonusBoardPauseTopBorderSpriteSet
    .4byte gBonusBoardPauseBottomBorderSpriteSet
    .4byte gBonusBoardLeftFlipperSpriteSet
    .4byte gBonusBoardRightFlipperSpriteSet
    .4byte gBonusBoardEndScoreSpriteSet
    .4byte gBonusBoardScoreBannerGraphicSpriteSet
    .4byte gLegendaryCatchNameBannerSpriteSet
    .4byte gLegendaryCatchWasCaughtTextSpriteSet
    .4byte gPortraitBordersSpriteSet
    .4byte gPortraitSpriteSet
    .4byte gGroudonCrystalTopRightSpriteSet
    .4byte gGroudonCrystalBottomRightSpriteSet
    .4byte gGroudonCrystalTopLeftSpriteSet
    .4byte gGroudonCrystalBottomLeftSpriteSet
    .4byte gGroudonBoulder0SpriteSet
    .4byte gGroudonBoulder1SpriteSet
    .4byte gGroudonBoulder2SpriteSet
    .4byte gGroudonFirePillarSpriteSet
    .4byte gGroudonFirePillarSpriteSet
    .4byte gGroudonFirePillarSpriteSet
    .4byte gGroudonFirePillarSpriteSet
    .4byte gGroudonFireballSpriteSet
    .4byte gGroudonFireballLaunchFxSpriteSet
    .4byte gGroudonFireballCaughtBallSpriteSet
    .4byte gBonusBoardBallRespawnFxSpriteSet
    .4byte gBonusBoardBallSpriteSet
    .4byte gMonCatchBallTrailSpriteSet
    .4byte gMonCatchBallTrailSpriteSet
    .4byte gGroudonEntitySpriteSet
    .4byte gGroudonShockwaveSpriteSet
    .4byte gMonCatchBallAbsorbPokemonFxSpriteSet

gRayquazaBoardSpriteSets:: @ 0x086BB590
    .4byte gBonusBoardPausePanelSpriteSet
    .4byte gBonusBoardPauseTopBorderSpriteSet
    .4byte gBonusBoardPauseBottomBorderSpriteSet
    .4byte gBonusBoardLeftFlipperSpriteSet
    .4byte gBonusBoardRightFlipperSpriteSet
    .4byte gBonusBoardEndScoreSpriteSet
    .4byte gBonusBoardScoreBannerGraphicSpriteSet
    .4byte gLegendaryCatchNameBannerSpriteSet
    .4byte gLegendaryCatchWasCaughtTextSpriteSet
    .4byte gPortraitBordersSpriteSet
    .4byte gPortraitSpriteSet
    .4byte gRaquazaIntroCloud0SpriteSet
    .4byte gRaquazaIntroCloud1SpriteSet
    .4byte gRaquazaIntroCloud2SpriteSet
    .4byte gRaquazaFlyingSparkleSpriteSet
    .4byte gRaquazaTornadoSpriteSet
    .4byte gRaquazaTornadoSpriteSet
    .4byte gRaquazaLightningChargeRingSpriteSet
    .4byte gRaquazaLightningWarningStrikeSpriteSet
    .4byte gRaquazaLightningStrikeSpriteSet
    .4byte gRaquazaWhirlwindBallLaunchSpriteSet
    .4byte gRaquazaEntityRoarHeadExtensionSpriteSet
    .4byte gRaquazaEntityFlybyRightSpriteSet
    .4byte gRaquazaEntityFlybyLeftSpriteSet
    .4byte gRaquazaFlybyRightWindSpeedlines0ASpriteSet
    .4byte gRaquazaFlybyRightWindSpeedlines0BSpriteSet
    .4byte gRaquazaFlybyRightWindSpeedlines1ASpriteSet
    .4byte gRaquazaFlybyRightWindSpeedlines1BSpriteSet
    .4byte gRaquazaFlybyRightWindSpeedlines2ASpriteSet
    .4byte gRaquazaFlybyRightWindSpeedlines2BSpriteSet
    .4byte gRaquazaFlybyLeftWindSpeedlines0ASpriteSet
    .4byte gRaquazaFlybyLeftWindSpeedlines0BSpriteSet
    .4byte gRaquazaFlybyLeftWindSpeedlines1ASpriteSet
    .4byte gRaquazaFlybyLeftWindSpeedlines1BSpriteSet
    .4byte gRaquazaFlybyLeftWindSpeedlines2ASpriteSet
    .4byte gRaquazaFlybyLeftWindSpeedlines2BSpriteSet
    .4byte gRaquazaLightningBallGrabSpriteSet
    .4byte gBonusBoardBallRespawnFxSpriteSet
    .4byte gBonusBoardBallSpriteSet
    .4byte gMonCatchBallTrailSpriteSet
    .4byte gMonCatchBallTrailSpriteSet
    .4byte gRaquazaEntityBouncingSpriteSet
    .4byte gRaquazaEntityFlyingUpSpriteSet
    .4byte gRaquazaEntityFlyingDownSpriteSet
    .4byte gMonCatchBallAbsorbPokemonFxSpriteSet
    .4byte gRaquazaEntityShadowFxSpriteSet

gSphealBoardSpriteSets:: @ 0x086BB648
    .4byte gBonusBoardPausePanelSpriteSet
    .4byte gBonusBoardPauseTopBorderSpriteSet
    .4byte gBonusBoardPauseBottomBorderSpriteSet
    .4byte gBonusBoardLeftFlipperSpriteSet
    .4byte gBonusBoardRightFlipperSpriteSet
    .4byte gBonusBoardEndScoreSpriteSet
    .4byte gBonusBoardScoreBannerGraphicSpriteSet
    .4byte gSphealEndScorePanelSpriteSet
    .4byte gSphealEndScoreSphealsSunkSpriteSet
    .4byte gSphealEndScoreBallsSunkSpriteSet
    .4byte gSphealEndScoreTotalSpriteSet
    .4byte gSphealNetFrontSpriteSet
    .4byte gBonusBoardBallRespawnFxSpriteSet
    .4byte gBonusBoardBallSpriteSet
    .4byte gSphealEntity0SpriteSet
    .4byte gSphealEntity1SpriteSet
    .4byte gSphealEntity0ReflectionSpriteSet
    .4byte gSphealEntity1ReflectionSpriteSet
    .4byte gSphealNetBackSpriteSet
    .4byte gSphealWhiscashEntitySpriteSet
    .4byte gSphealPelipperEntitySpriteSet
    .4byte gSphealLeftSealeoEntitySpriteSet
    .4byte gSphealRightSealeoEntitySpriteSet



gMonPortraitGroupPals:: @ 0x086BB6A4
	.4byte gMonPortraitsGroup0_Pals
	.4byte gMonPortraitsGroup1_Pals
	.4byte gMonPortraitsGroup2_Pals
	.4byte gMonPortraitsGroup3_Pals
	.4byte gMonPortraitsGroup4_Pals
	.4byte gMonPortraitsGroup5_Pals
	.4byte gMonPortraitsGroup6_Pals
	.4byte gMonPortraitsGroup7_Pals
	.4byte gMonPortraitsGroup8_Pals
	.4byte gMonPortraitsGroup9_Pals
	.4byte gMonPortraitsGroup10_Pals
	.4byte gMonPortraitsGroup11_Pals
	.4byte gMonPortraitsGroup12_Pals
	.4byte gMonPortraitsGroup13_Pals

gMonHatchSpriteGroupGfx:: @ 0x086BB6DC
	.4byte gMonHatchSpriteGroup0_Gfx
	.4byte gMonHatchSpriteGroup1_Gfx
	.4byte gMonHatchSpriteGroup2_Gfx
	.4byte gMonHatchSpriteGroup3_Gfx
	.4byte gMonHatchSpriteGroup4_Gfx
	.4byte gMonHatchSpriteGroup5_Gfx

gCatchSpriteGfxPtrs:: @ 0x086BB6F4
    .4byte gMonCatchSpriteGroup0_Gfx
    .4byte gMonCatchSpriteGroup1_Gfx
    .4byte gMonCatchSpriteGroup2_Gfx
    .4byte gMonCatchSpriteGroup3_Gfx
    .4byte gMonCatchSpriteGroup4_Gfx
    .4byte gMonCatchSpriteGroup5_Gfx
    .4byte gMonCatchSpriteGroup6_Gfx
    .4byte gMonCatchSpriteGroup7_Gfx
    .4byte gMonCatchSpriteGroup8_Gfx
    .4byte gMonCatchSpriteGroup9_Gfx
    .4byte gMonCatchSpriteGroup10_Gfx
    .4byte gMonCatchSpriteGroup11_Gfx
    .4byte gMonCatchSpriteGroup12_Gfx
    .4byte gMonCatchSpriteGroup13_Gfx
    .4byte gMonCatchSpriteGroup14_Gfx
    .4byte gMonCatchSpriteGroup15_Gfx
    .4byte gMonCatchSpriteGroup16_Gfx

gMonPortraitGroupGfx:: @ 0x086BB738
	.4byte gMonPortraitsGroup0_Gfx
	.4byte gMonPortraitsGroup1_Gfx
	.4byte gMonPortraitsGroup2_Gfx
	.4byte gMonPortraitsGroup3_Gfx
	.4byte gMonPortraitsGroup4_Gfx
	.4byte gMonPortraitsGroup5_Gfx
	.4byte gMonPortraitsGroup6_Gfx
	.4byte gMonPortraitsGroup7_Gfx
	.4byte gMonPortraitsGroup8_Gfx
	.4byte gMonPortraitsGroup9_Gfx
	.4byte gMonPortraitsGroup10_Gfx
	.4byte gMonPortraitsGroup11_Gfx
	.4byte gMonPortraitsGroup12_Gfx
	.4byte gMonPortraitsGroup13_Gfx

.include "data/options_screen/oam/sound_digits.inc"
.include "data/options_screen/oam/hand_cursor.inc"
.include "data/options_screen/oam/selection_arrow.inc"
.include "data/options_screen/oam/button.inc"
.include "data/options_screen/oam/sound_select_arrows.inc"
.include "data/options_screen/oam/torchic.inc"

.2byte 0

gButtonInfoTable:: @ 0x086BB910
	.2byte A_BUTTON, 0x4
    .byte ST_OAM_SQUARE, 0, 8, 0       @ SPRITE_SIZE_8x8

    .2byte B_BUTTON, 0x5
    .byte ST_OAM_SQUARE, 0, 8, 0       @ SPRITE_SIZE_8x8

	.2byte SELECT_BUTTON, 0xE
    .byte ST_OAM_H_RECTANGLE, 1, 32, 0 @ SPRITE_SIZE_32x8

	.2byte START_BUTTON, 0xA
    .byte ST_OAM_H_RECTANGLE, 1, 32, 0 @ SPRITE_SIZE_32x8

	.2byte DPAD_RIGHT, 0x13
    .byte ST_OAM_SQUARE, 0, 8, 0       @ SPRITE_SIZE_8x8

	.2byte DPAD_LEFT, 0x15
    .byte ST_OAM_SQUARE, 0, 8, 0       @ SPRITE_SIZE_8x8

	.2byte DPAD_UP, 0x12
    .byte ST_OAM_SQUARE, 0, 8, 0       @ SPRITE_SIZE_8x8

	.2byte DPAD_DOWN, 0x14
    .byte ST_OAM_SQUARE, 0, 8, 0       @ SPRITE_SIZE_8x8

	.2byte R_BUTTON, 0x8
    .byte ST_OAM_H_RECTANGLE, 0, 16, 0 @ SPRITE_SIZE_16x8

    .2byte L_BUTTON, 0x6
    .byte ST_OAM_H_RECTANGLE, 0, 16, 0 @ SPRITE_SIZE_16x8

	.2byte 0x0, 0x2A
    .byte ST_OAM_SQUARE, 0, 8, 0       @ SPRITE_SIZE_8x8

gOptionsCursorPositionTable:: @ 0x086BB968
	.2byte 16, 32
	.2byte 16, 44
	.2byte 24, 84
	.2byte 24, 96
	.2byte 24, 108
	.2byte 24, 120
	.2byte 24, 132
	.2byte 80, 84
	.2byte 80, 96
	.2byte 80, 108
	.2byte 80, 120
	.2byte 80, 132
	.2byte 80, 148
	.2byte 128, 32
	.2byte 128, 44
	.2byte 0, 0

gOptionsBGMSelectorYPositions:: @ 0x086BB9A8
	.2byte 0x0054, 0x0060, 0x006c, 0x0078, 0x0084, 0x00

gButtonAnimData:: @ 0x086BB9B4
@ 14 x {u8 tileId; s16 frameDuration;} -- 4 bytes each, byte 1 is padding.
	.byte 1, 0
	.2byte 2
	.byte 3, 0
	.2byte 1
	.byte 4, 0
	.2byte 2
	.byte 3, 0
	.2byte 1
	.byte 2, 0
	.2byte 2
	.byte 3, 0
	.2byte 1
	.byte 4, 0
	.2byte 2
	.byte 3, 0
	.2byte 1
	.byte 2, 0
	.2byte 2
	.byte 3, 0
	.2byte 1
	.byte 4, 0
	.2byte 2
	.byte 3, 0
	.2byte 1
	.byte 1, 0
	.2byte 30
	.byte 0, 0
	.2byte 2

gOptionsSpriteSets:: @ 0x086BB9EC
    .4byte gOptionsHandCursorSpriteSet
    .4byte gOptionsSoundDigitSpriteSet
    .4byte gOptionsSoundDigitSpriteSet
    .4byte gOptionsSoundDigitSpriteSet
    .4byte gOptionsSoundDigitSpriteSet
    .4byte gOptionsSoundDigitSpriteSet
    .4byte gOptionsSoundDigitSpriteSet
    .4byte gOptionsSoundSelectionArrow0SpriteSet @ Paired with one in slot 27
    .4byte gOptionsSettingSelectionArrowSpriteSet
    .4byte gOptionsGbaButtonIconSpriteSet
    .4byte gOptionsGbaButtonIconSpriteSet
    .4byte gOptionsGbaButtonIconSpriteSet
    .4byte gOptionsGbaButtonIconSpriteSet
    .4byte gOptionsGbaButtonIconSpriteSet
    .4byte gOptionsGbaButtonIconSpriteSet
    .4byte gOptionsGbaButtonIconSpriteSet
    .4byte gOptionsGbaButtonIconSpriteSet
    .4byte gOptionsGbaButtonIconSpriteSet
    .4byte gOptionsGbaButtonIconSpriteSet
    .4byte gOptionsGbaButtonIconSpriteSet
    .4byte gOptionsGbaButtonIconSpriteSet
    .4byte gOptionsGbaButtonIconSpriteSet
    .4byte gOptionsGbaButtonIconSpriteSet
    .4byte gOptionsGbaButtonIconSpriteSet
    .4byte gOptionsGbaButtonIconSpriteSet
    .4byte gOptionsGbaButtonIconSpriteSet
    .4byte gOptionsGbaButtonIconSpriteSet
    .4byte gOptionsSoundSelectionArrow1SpriteSet @ Paired with one in slot 7
    .4byte gOptionsButtonEditPressButtonTextSpriteSet
    .4byte gOptionsSettingSelectionArrowSpriteSet
    .4byte gOptionsTorchicEntitySpriteSet
    .4byte gOptionsTorchicNoteBubbleSpriteSet

gSaveFileSignature:: @ 0x086BBA6C
	.ascii "POKEPINAGB"
    .space 0x2

    .4byte gPackedOamDup_gOptionsSoundDigitSpriteSet
    .4byte gPackedOamDup_gOptionsSoundDigitSpriteSet_Plus1
    .4byte gPackedOamDup_gOptionsSoundDigitSpriteSet_Plus2
    .4byte gPackedOamDup_gOptionsSoundDigitSpriteSet_Plus3
    .4byte gPackedOamDup_gOptionsSoundDigitSpriteSet_Plus4
    .4byte gPackedOamDup_gOptionsSoundDigitSpriteSet_Plus5
    .4byte gPackedOamDup_gOptionsSoundDigitSpriteSet_Plus6
    .4byte gPackedOamDup_gOptionsSoundDigitSpriteSet_Plus7
    .4byte gPackedOamDup_gOptionsSoundDigitSpriteSet_Plus8
    .4byte gPackedOamDup_gOptionsSoundDigitSpriteSet_Plus9
    .4byte gPackedOamDup_gOptionsHandCursorSpriteSet
    .4byte gPackedOamDup_gOptionsHandCursorSpriteSet_Plus1
    .4byte gPackedOamDup_gOptionsSettingSelectionArrowSpriteSet
    .4byte gPackedOamDup_gOptionsSettingSelectionArrowSpriteSet_Plus1
    .4byte gPackedOamDup_gOptionsSettingSelectionArrowSpriteSet_Plus2
    .4byte gPackedOamDup_gOptionsSettingSelectionArrowSpriteSet_Plus3
    .4byte gPackedOamDup_gOptionsSettingSelectionArrowSpriteSet_Plus4
    .4byte gPackedOamDup_gOptionsSettingSelectionArrowSpriteSet_Plus5
    .4byte gPackedOamDup_gOptionsSettingSelectionArrowSpriteSet_Plus6
    .4byte gPackedOamDup_gOptionsSettingSelectionArrowSpriteSet_Plus7
    .4byte gPackedOamDup_gOptionsSettingSelectionArrowSpriteSet_Plus8
    .4byte gPackedOamDup_gOptionsSettingSelectionArrowSpriteSet_Plus9
    .4byte gPackedOamDup_gOptionsSettingSelectionArrowSpriteSet_Plus10
    .4byte gPackedOamDup_gOptionsButtonEditPressButtonTextSpriteSet
    .4byte gPackedOamDup_gOptionsGbaButtonIconSpriteSet
    .4byte gPackedOamDup_gOptionsSoundSelectionArrow0SpriteSet
    .4byte gPackedOamDup_gOptionsSoundSelectionArrow1SpriteSet
    .4byte gPackedOamDup_gOptionsSoundSelectionArrow1SpriteSet_Plus1
    .4byte gPackedOamDup_gOptionsTorchicEntitySpriteSet
    .4byte gPackedOamDup_gOptionsTorchicEntitySpriteSet_Plus1
    .4byte gPackedOamDup_gOptionsTorchicEntitySpriteSet_Plus2
    .4byte gPackedOamDup_gOptionsTorchicEntitySpriteSet_Plus3
    .4byte gPackedOamDup_gOptionsTorchicEntitySpriteSet_Plus4
    .4byte gPackedOamDup_gOptionsTorchicNoteBubbleSpriteSet
    .4byte gPackedOamDup_gOptionsTorchicNoteBubbleSpriteSet_Plus1

.include "data/options_screen/oam/sound_digits_packed_dup.inc"
.include "data/options_screen/oam/hand_cursor_packed_dup.inc"
.include "data/options_screen/oam/selection_arrow_packed_dup.inc"
.include "data/options_screen/oam/button_packed_dup.inc"
.include "data/options_screen/oam/sound_select_arrows_packed_dup.inc"
.include "data/options_screen/oam/torchic_packed_dup.inc"

.include "data/unused/oam/unk_086bbc4c.inc"


gUnusedRomTail:: @ 0x086BBD28
@ 680 bytes that nothing in the ROM points at -- verified by scanning every
@ 4-byte-aligned word for a pointer into this range. It holds stale pointer
@ tables (some targeting addresses past the 0x6BBFD0 rom end) and a second copy
@ of the POKEPINAGB save signature that lives for real at gSaveFileSignature.
    .incbin "data/unused_rom_tail.bin"

.align 2

@ rom end 0x6BBFD0

