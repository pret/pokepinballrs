#include "constants/species.h"
#include "constants/evo_method.h"
#include "types.h"

#define IX_NO_SPRITE 0



const struct PokemonSpecies gSpeciesInfo[NUM_SPECIES] = {
    [SPECIES_TREECKO] = {
        .speciesIdRS = 277,
        .nameJapanese = __("キモリ　　"),
        .name = "TREECKO   ",
        .catchSpriteIndex = 0,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_GROVYLE
    },
    [SPECIES_GROVYLE] = {
        .speciesIdRS = 278,
        .nameJapanese = __("ジュプトル"),
        .name = "GROVYLE   ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_SCEPTILE
    },
    [SPECIES_SCEPTILE] = {
        .speciesIdRS = 279,
        .nameJapanese = __("ジュカイン"),
        .name = "SCEPTILE  ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_TORCHIC] = {
        .speciesIdRS = 280,
        .nameJapanese = __("アチャモ　"),
        .name = "TORCHIC   ",
        .catchSpriteIndex = 1,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_COMBUSKEN
    },
    [SPECIES_COMBUSKEN] = {
        .speciesIdRS = 281,
        .nameJapanese = __("ワカシャモ"),
        .name = "COMBUSKEN ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_BLAZIKEN
    },
    [SPECIES_BLAZIKEN] = {
        .speciesIdRS = 282,
        .nameJapanese = __("バシャーモ"),
        .name = "BLAZIKEN  ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_MUDKIP] = {
        .speciesIdRS = 283,
        .nameJapanese = __("ミズゴロウ"),
        .name = "MUDKIP    ",
        .catchSpriteIndex = 2,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_MARSHTOMP
    },
    [SPECIES_MARSHTOMP] = {
        .speciesIdRS = 284,
        .nameJapanese = __("ヌマクロー"),
        .name = "MARSHTOMP ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_SWAMPERT
    },
    [SPECIES_SWAMPERT] = {
        .speciesIdRS = 285,
        .nameJapanese = __("ラグラージ"),
        .name = "SWAMPERT  ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_POOCHYENA] = {
        .speciesIdRS = 286,
        .nameJapanese = __("ポチエナ　"),
        .name = "POOCHYENA ",
        .catchSpriteIndex = 3,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_MIGHTYENA
    },
    [SPECIES_MIGHTYENA] = {
        .speciesIdRS = 287,
        .nameJapanese = __("グラエナ　"),
        .name = "MIGHTYENA ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_ZIGZAGOON] = {
        .speciesIdRS = 288,
        .nameJapanese = __("ジグザグマ"),
        .name = "ZIGZAGOON ",
        .catchSpriteIndex = 4,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_LINOONE
    },
    [SPECIES_LINOONE] = {
        .speciesIdRS = 289,
        .nameJapanese = __("マッスグマ"),
        .name = "LINOONE   ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_WURMPLE] = {
        .speciesIdRS = 290,
        .nameJapanese = __("ケムッソ　"),
        .name = "WURMPLE   ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = 0,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_SPLIT,
        .evolutionTarget = SPECIES_SILCOON
    },
    [SPECIES_SILCOON] = {
        .speciesIdRS = 291,
        .nameJapanese = __("カラサリス"),
        .name = "SILCOON   ",
        .catchSpriteIndex = 5,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_BEAUTIFLY
    },
    [SPECIES_BEAUTIFLY] = {
        .speciesIdRS = 292,
        .nameJapanese = __("アゲハント"),
        .name = "BEAUTIFLY ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_CASCOON] = {
        .speciesIdRS = 293,
        .nameJapanese = __("マユルド　"),
        .name = "CASCOON   ",
        .catchSpriteIndex = 6,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_DUSTOX
    },
    [SPECIES_DUSTOX] = {
        .speciesIdRS = 294,
        .nameJapanese = __("ドクケイル"),
        .name = "DUSTOX    ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_LOTAD] = {
        .speciesIdRS = 295,
        .nameJapanese = __("ハスボー　"),
        .name = "LOTAD     ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = 1,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_LOMBRE
    },
    [SPECIES_LOMBRE] = {
        .speciesIdRS = 296,
        .nameJapanese = __("ハスブレロ"),
        .name = "LOMBRE    ",
        .catchSpriteIndex = 7,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_WATER_STONE,
        .evolutionTarget = SPECIES_LUDICOLO
    },
    [SPECIES_LUDICOLO] = {
        .speciesIdRS = 297,
        .nameJapanese = __("ルンパッパ"),
        .name = "LUDICOLO  ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_SEEDOT] = {
        .speciesIdRS = 298,
        .nameJapanese = __("タネボー　"),
        .name = "SEEDOT    ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = 2,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_NUZLEAF
    },
    [SPECIES_NUZLEAF] = {
        .speciesIdRS = 299,
        .nameJapanese = __("コノハナ　"),
        .name = "NUZLEAF   ",
        .catchSpriteIndex = 8,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_LEAF_STONE,
        .evolutionTarget = SPECIES_SHIFTRY
    },
    [SPECIES_SHIFTRY] = {
        .speciesIdRS = 300,
        .nameJapanese = __("ダーテング"),
        .name = "SHIFTRY   ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_TAILLOW] = {
        .speciesIdRS = 304,
        .nameJapanese = __("スバメ　　"),
        .name = "TAILLOW   ",
        .catchSpriteIndex = 9,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_SWELLOW
    },
    [SPECIES_SWELLOW] = {
        .speciesIdRS = 305,
        .nameJapanese = __("オオスバメ"),
        .name = "SWELLOW   ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_WINGULL] = {
        .speciesIdRS = 309,
        .nameJapanese = __("キャモメ　"),
        .name = "WINGULL   ",
        .catchSpriteIndex = 10,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_PELIPPER
    },
    [SPECIES_PELIPPER] = {
        .speciesIdRS = 310,
        .nameJapanese = __("ペリッパー"),
        .name = "PELIPPER  ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_RALTS] = {
        .speciesIdRS = 392,
        .nameJapanese = __("ラルトス　"),
        .name = "RALTS     ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = 3,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_KIRLIA
    },
    [SPECIES_KIRLIA] = {
        .speciesIdRS = 393,
        .nameJapanese = __("キルリア　"),
        .name = "KIRLIA    ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_GARDEVOIR
    },
    [SPECIES_GARDEVOIR] = {
        .speciesIdRS = 394,
        .nameJapanese = __("サーナイト"),
        .name = "GARDEVOIR ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_SURSKIT] = {
        .speciesIdRS = 311,
        .nameJapanese = __("アメタマ　"),
        .name = "SURSKIT   ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = 4,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_MASQUERAIN
    },
    [SPECIES_MASQUERAIN] = {
        .speciesIdRS = 312,
        .nameJapanese = __("アメモース"),
        .name = "MASQUERAIN",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_SHROOMISH] = {
        .speciesIdRS = 306,
        .nameJapanese = __("キノココ　"),
        .name = "SHROOMISH ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = 5,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_BRELOOM
    },
    [SPECIES_BRELOOM] = {
        .speciesIdRS = 307,
        .nameJapanese = __("キノガッサ"),
        .name = "BRELOOM   ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_SLAKOTH] = {
        .speciesIdRS = 364,
        .nameJapanese = __("ナマケロ　"),
        .name = "SLAKOTH   ",
        .catchSpriteIndex = 11,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_VIGOROTH
    },
    [SPECIES_VIGOROTH] = {
        .speciesIdRS = 365,
        .nameJapanese = __("ヤルキモノ"),
        .name = "VIGOROTH  ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_SLAKING
    },
    [SPECIES_SLAKING] = {
        .speciesIdRS = 366,
        .nameJapanese = __("ケッキング"),
        .name = "SLAKING   ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_ABRA] = {
        .speciesIdRS = 63,
        .nameJapanese = __("ケーシィ　"),
        .name = "ABRA      ",
        .catchSpriteIndex = 12,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_KADABRA
    },
    [SPECIES_KADABRA] = {
        .speciesIdRS = 64,
        .nameJapanese = __("ユンゲラー"),
        .name = "KADABRA   ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_TRADE,
        .evolutionTarget = SPECIES_ALAKAZAM
    },
    [SPECIES_ALAKAZAM] = {
        .speciesIdRS = 65,
        .nameJapanese = __("フーディン"),
        .name = "ALAKAZAM  ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_NINCADA] = {
        .speciesIdRS = 301,
        .nameJapanese = __("ツチニン　"),
        .name = "NINCADA   ",
        .catchSpriteIndex = 13,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_NINJASK
    },
    [SPECIES_NINJASK] = {
        .speciesIdRS = 302,
        .nameJapanese = __("テッカニン"),
        .name = "NINJASK   ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_SHEDINJA] = {
        .speciesIdRS = 303,
        .nameJapanese = __("ヌケニン　"),
        .name = "SHEDINJA  ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_WHISMUR] = {
        .speciesIdRS = 370,
        .nameJapanese = __("ゴニョニョ"),
        .name = "WHISMUR   ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = 6,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_LOUDRED
    },
    [SPECIES_LOUDRED] = {
        .speciesIdRS = 371,
        .nameJapanese = __("ドゴーム　"),
        .name = "LOUDRED   ",
        .catchSpriteIndex = 14,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_EXPLOUD
    },
    [SPECIES_EXPLOUD] = {
        .speciesIdRS = 372,
        .nameJapanese = __("バクオング"),
        .name = "EXPLOUD   ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_MAKUHITA] = {
        .speciesIdRS = 335,
        .nameJapanese = __("マクノシタ"),
        .name = "MAKUHITA  ",
        .catchSpriteIndex = 15,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_HARIYAMA
    },
    [SPECIES_HARIYAMA] = {
        .speciesIdRS = 336,
        .nameJapanese = __("ハリテヤマ"),
        .name = "HARIYAMA  ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_GOLDEEN] = {
        .speciesIdRS = 118,
        .nameJapanese = __("トサキント"),
        .name = "GOLDEEN   ",
        .catchSpriteIndex = 16,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_SEAKING
    },
    [SPECIES_SEAKING] = {
        .speciesIdRS = 119,
        .nameJapanese = __("アズマオウ"),
        .name = "SEAKING   ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_MAGIKARP] = {
        .speciesIdRS = 129,
        .nameJapanese = __("コイキング"),
        .name = "MAGIKARP  ",
        .catchSpriteIndex = 17,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_GYARADOS
    },
    [SPECIES_GYARADOS] = {
        .speciesIdRS = 130,
        .nameJapanese = __("ギャラドス"),
        .name = "GYARADOS  ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_AZURILL] = {
        .speciesIdRS = 350,
        .nameJapanese = __("ルリリ　　"),
        .name = "AZURILL   ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = 7,
        .hatchWalk3FrameCycleFlag = TRUE,
        .evolutionMethod = EVO_TYPE_FRIENDSHIP,
        .evolutionTarget = SPECIES_MARILL
    },
    [SPECIES_MARILL] = {
        .speciesIdRS = 183,
        .nameJapanese = __("マリル　　"),
        .name = "MARILL    ",
        .catchSpriteIndex = 18,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_AZUMARILL
    },
    [SPECIES_AZUMARILL] = {
        .speciesIdRS = 184,
        .nameJapanese = __("マリルリ　"),
        .name = "AZUMARILL ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_GEODUDE] = {
        .speciesIdRS = 74,
        .nameJapanese = __("イシツブテ"),
        .name = "GEODUDE   ",
        .catchSpriteIndex = 19,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_GRAVELER
    },
    [SPECIES_GRAVELER] = {
        .speciesIdRS = 75,
        .nameJapanese = __("ゴローン　"),
        .name = "GRAVELER  ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_TRADE,
        .evolutionTarget = SPECIES_GOLEM
    },
    [SPECIES_GOLEM] = {
        .speciesIdRS = 76,
        .nameJapanese = __("ゴローニャ"),
        .name = "GOLEM     ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_NOSEPASS] = {
        .speciesIdRS = 320,
        .nameJapanese = __("ノズパス　"),
        .name = "NOSEPASS  ",
        .catchSpriteIndex = 20,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_SKITTY] = {
        .speciesIdRS = 315,
        .nameJapanese = __("エネコ　　"),
        .name = "SKITTY    ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = 8,
        .hatchWalk3FrameCycleFlag = TRUE,
        .evolutionMethod = EVO_TYPE_MOON_STONE,
        .evolutionTarget = SPECIES_DELCATTY
    },
    [SPECIES_DELCATTY] = {
        .speciesIdRS = 316,
        .nameJapanese = __("エネコロロ"),
        .name = "DELCATTY  ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_ZUBAT] = {
        .speciesIdRS = 41,
        .nameJapanese = __("ズバット　"),
        .name = "ZUBAT     ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = 9,
        .hatchWalk3FrameCycleFlag = TRUE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_GOLBAT
    },
    [SPECIES_GOLBAT] = {
        .speciesIdRS = 42,
        .nameJapanese = __("ゴルバット"),
        .name = "GOLBAT    ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_FRIENDSHIP,
        .evolutionTarget = SPECIES_CROBAT
    },
    [SPECIES_CROBAT] = {
        .speciesIdRS = 169,
        .nameJapanese = __("クロバット"),
        .name = "CROBAT    ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_TENTACOOL] = {
        .speciesIdRS = 72,
        .nameJapanese = __("メノクラゲ"),
        .name = "TENTACOOL ",
        .catchSpriteIndex = 21,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_TENTACRUEL
    },
    [SPECIES_TENTACRUEL] = {
        .speciesIdRS = 73,
        .nameJapanese = __("ドククラゲ"),
        .name = "TENTACRUEL",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_SABLEYE] = {
        .speciesIdRS = 322,
        .nameJapanese = __("ヤミラミ　"),
        .name = "SABLEYE   ",
        .catchSpriteIndex = 22,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_MAWILE] = {
        .speciesIdRS = 355,
        .nameJapanese = __("クチート　"),
        .name = "MAWILE    ",
        .catchSpriteIndex = 23,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_ARON] = {
        .speciesIdRS = 382,
        .nameJapanese = __("ココドラ　"),
        .name = "ARON      ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = 10,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_LAIRON
    },
    [SPECIES_LAIRON] = {
        .speciesIdRS = 383,
        .nameJapanese = __("コドラ　　"),
        .name = "LAIRON    ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_AGGRON
    },
    [SPECIES_AGGRON] = {
        .speciesIdRS = 384,
        .nameJapanese = __("ボスゴドラ"),
        .name = "AGGRON    ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_MACHOP] = {
        .speciesIdRS = 66,
        .nameJapanese = __("ワンリキー"),
        .name = "MACHOP    ",
        .catchSpriteIndex = 24,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_MACHOKE
    },
    [SPECIES_MACHOKE] = {
        .speciesIdRS = 67,
        .nameJapanese = __("ゴーリキー"),
        .name = "MACHOKE   ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_TRADE,
        .evolutionTarget = SPECIES_MACHAMP
    },
    [SPECIES_MACHAMP] = {
        .speciesIdRS = 68,
        .nameJapanese = __("カイリキー"),
        .name = "MACHAMP   ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_MEDITITE] = {
        .speciesIdRS = 356,
        .nameJapanese = __("アサナン　"),
        .name = "MEDITITE  ",
        .catchSpriteIndex = 25,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_MEDICHAM
    },
    [SPECIES_MEDICHAM] = {
        .speciesIdRS = 357,
        .nameJapanese = __("チャーレム"),
        .name = "MEDICHAM  ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_ELECTRIKE] = {
        .speciesIdRS = 337,
        .nameJapanese = __("ラクライ　"),
        .name = "ELECTRIKE ",
        .catchSpriteIndex = 26,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_MANECTRIC
    },
    [SPECIES_MANECTRIC] = {
        .speciesIdRS = 338,
        .nameJapanese = __("ライボルト"),
        .name = "MANECTRIC ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_PLUSLE] = {
        .speciesIdRS = 353,
        .nameJapanese = __("プラスル　"),
        .name = "PLUSLE    ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = 11,
        .hatchWalk3FrameCycleFlag = TRUE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_MINUN] = {
        .speciesIdRS = 354,
        .nameJapanese = __("マイナン　"),
        .name = "MINUN     ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = 12,
        .hatchWalk3FrameCycleFlag = TRUE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_MAGNEMITE] = {
        .speciesIdRS = 81,
        .nameJapanese = __("コイル　　"),
        .name = "MAGNEMITE ",
        .catchSpriteIndex = 27,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_MAGNETON
    },
    [SPECIES_MAGNETON] = {
        .speciesIdRS = 82,
        .nameJapanese = __("レアコイル"),
        .name = "MAGNETON  ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_VOLTORB] = {
        .speciesIdRS = 100,
        .nameJapanese = __("ビリリダマ"),
        .name = "VOLTORB   ",
        .catchSpriteIndex = 28,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_ELECTRODE
    },
    [SPECIES_ELECTRODE] = {
        .speciesIdRS = 101,
        .nameJapanese = __("マルマイン"),
        .name = "ELECTRODE ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_VOLBEAT] = {
        .speciesIdRS = 386,
        .nameJapanese = __("バルビート"),
        .name = "VOLBEAT   ",
        .catchSpriteIndex = 29,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_ILLUMISE] = {
        .speciesIdRS = 387,
        .nameJapanese = __("イルミーゼ"),
        .name = "ILLUMISE  ",
        .catchSpriteIndex = 30,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_ODDISH] = {
        .speciesIdRS = 43,
        .nameJapanese = __("ナゾノクサ"),
        .name = "ODDISH    ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = 13,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_GLOOM
    },
    [SPECIES_GLOOM] = {
        .speciesIdRS = 44,
        .nameJapanese = __("クサイハナ"),
        .name = "GLOOM     ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_SPLIT,
        .evolutionTarget = SPECIES_VILEPLUME
    },
    [SPECIES_VILEPLUME] = {
        .speciesIdRS = 45,
        .nameJapanese = __("ラフレシア"),
        .name = "VILEPLUME ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_BELLOSSOM] = {
        .speciesIdRS = 182,
        .nameJapanese = __("キレイハナ"),
        .name = "BELLOSSOM ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_DODUO] = {
        .speciesIdRS = 84,
        .nameJapanese = __("ドードー　"),
        .name = "DODUO     ",
        .catchSpriteIndex = 31,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_DODRIO
    },
    [SPECIES_DODRIO] = {
        .speciesIdRS = 85,
        .nameJapanese = __("ドードリオ"),
        .name = "DODRIO    ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_ROSELIA] = {
        .speciesIdRS = 363,
        .nameJapanese = __("ロゼリア　"),
        .name = "ROSELIA   ",
        .catchSpriteIndex = 32,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_GULPIN] = {
        .speciesIdRS = 367,
        .nameJapanese = __("ゴクリン　"),
        .name = "GULPIN    ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = 14,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_SWALOT
    },
    [SPECIES_SWALOT] = {
        .speciesIdRS = 368,
        .nameJapanese = __("マルノーム"),
        .name = "SWALOT    ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_CARVANHA] = {
        .speciesIdRS = 330,
        .nameJapanese = __("キバニア　"),
        .name = "CARVANHA  ",
        .catchSpriteIndex = 33,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_SHARPEDO
    },
    [SPECIES_SHARPEDO] = {
        .speciesIdRS = 331,
        .nameJapanese = __("サメハダー"),
        .name = "SHARPEDO  ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_WAILMER] = {
        .speciesIdRS = 313,
        .nameJapanese = __("ホエルコ　"),
        .name = "WAILMER   ",
        .catchSpriteIndex = 34,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_WAILORD
    },
    [SPECIES_WAILORD] = {
        .speciesIdRS = 314,
        .nameJapanese = __("ホエルオー"),
        .name = "WAILORD   ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_NUMEL] = {
        .speciesIdRS = 339,
        .nameJapanese = __("ドンメル　"),
        .name = "NUMEL     ",
        .catchSpriteIndex = 35,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_CAMERUPT
    },
    [SPECIES_CAMERUPT] = {
        .speciesIdRS = 340,
        .nameJapanese = __("バクーダ　"),
        .name = "CAMERUPT  ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_SLUGMA] = {
        .speciesIdRS = 218,
        .nameJapanese = __("マグマッグ"),
        .name = "SLUGMA    ",
        .catchSpriteIndex = 36,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_MAGCARGO
    },
    [SPECIES_MAGCARGO] = {
        .speciesIdRS = 219,
        .nameJapanese = __("マグカルゴ"),
        .name = "MAGCARGO  ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_TORKOAL] = {
        .speciesIdRS = 321,
        .nameJapanese = __("コータス　"),
        .name = "TORKOAL   ",
        .catchSpriteIndex = 37,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_GRIMER] = {
        .speciesIdRS = 88,
        .nameJapanese = __("ベトベター"),
        .name = "GRIMER    ",
        .catchSpriteIndex = 38,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_MUK
    },
    [SPECIES_MUK] = {
        .speciesIdRS = 89,
        .nameJapanese = __("ベトベトン"),
        .name = "MUK       ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_KOFFING] = {
        .speciesIdRS = 109,
        .nameJapanese = __("ドガース　"),
        .name = "KOFFING   ",
        .catchSpriteIndex = 39,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_WEEZING
    },
    [SPECIES_WEEZING] = {
        .speciesIdRS = 110,
        .nameJapanese = __("マタドガス"),
        .name = "WEEZING   ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_SPOINK] = {
        .speciesIdRS = 351,
        .nameJapanese = __("バネブー　"),
        .name = "SPOINK    ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = 15,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_GRUMPIG
    },
    [SPECIES_GRUMPIG] = {
        .speciesIdRS = 352,
        .nameJapanese = __("ブーピッグ"),
        .name = "GRUMPIG   ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_SANDSHREW] = {
        .speciesIdRS = 27,
        .nameJapanese = __("サンド　　"),
        .name = "SANDSHREW ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = 16,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_SANDSLASH
    },
    [SPECIES_SANDSLASH] = {
        .speciesIdRS = 28,
        .nameJapanese = __("サンドパン"),
        .name = "SANDSLASH ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_SPINDA] = {
        .speciesIdRS = 308,
        .nameJapanese = __("パッチール"),
        .name = "SPINDA    ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = 17,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_SKARMORY] = {
        .speciesIdRS = 227,
        .nameJapanese = __("エアームド"),
        .name = "SKARMORY  ",
        .catchSpriteIndex = 40,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_TRAPINCH] = {
        .speciesIdRS = 332,
        .nameJapanese = __("ナックラー"),
        .name = "TRAPINCH  ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = 18,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_VIBRAVA
    },
    [SPECIES_VIBRAVA] = {
        .speciesIdRS = 333,
        .nameJapanese = __("ビブラーバ"),
        .name = "VIBRAVA   ",
        .catchSpriteIndex = 41,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_FLYGON
    },
    [SPECIES_FLYGON] = {
        .speciesIdRS = 334,
        .nameJapanese = __("フライゴン"),
        .name = "FLYGON    ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_CACNEA] = {
        .speciesIdRS = 344,
        .nameJapanese = __("サボネア　"),
        .name = "CACNEA    ",
        .catchSpriteIndex = 42,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_CACTURNE
    },
    [SPECIES_CACTURNE] = {
        .speciesIdRS = 345,
        .nameJapanese = __("ノクタス　"),
        .name = "CACTURNE  ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_SWABLU] = {
        .speciesIdRS = 358,
        .nameJapanese = __("チルット　"),
        .name = "SWABLU    ",
        .catchSpriteIndex = 43,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_ALTARIA
    },
    [SPECIES_ALTARIA] = {
        .speciesIdRS = 359,
        .nameJapanese = __("チルタリス"),
        .name = "ALTARIA   ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_ZANGOOSE] = {
        .speciesIdRS = 380,
        .nameJapanese = __("ザングース"),
        .name = "ZANGOOSE  ",
        .catchSpriteIndex = 44,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_SEVIPER] = {
        .speciesIdRS = 379,
        .nameJapanese = __("ハブネーク"),
        .name = "SEVIPER   ",
        .catchSpriteIndex = 45,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_LUNATONE] = {
        .speciesIdRS = 348,
        .nameJapanese = __("ルナトーン"),
        .name = "LUNATONE  ",
        .catchSpriteIndex = 46,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_SOLROCK] = {
        .speciesIdRS = 349,
        .nameJapanese = __("ソルロック"),
        .name = "SOLROCK   ",
        .catchSpriteIndex = 47,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_BARBOACH] = {
        .speciesIdRS = 323,
        .nameJapanese = __("ドジョッチ"),
        .name = "BARBOACH  ",
        .catchSpriteIndex = 48,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_WHISCASH
    },
    [SPECIES_WHISCASH] = {
        .speciesIdRS = 324,
        .nameJapanese = __("ナマズン　"),
        .name = "WHISCASH  ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_CORPHISH] = {
        .speciesIdRS = 326,
        .nameJapanese = __("ヘイガニ　"),
        .name = "CORPHISH  ",
        .catchSpriteIndex = 49,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_CRAWDAUNT
    },
    [SPECIES_CRAWDAUNT] = {
        .speciesIdRS = 327,
        .nameJapanese = __("シザリガー"),
        .name = "CRAWDAUNT ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_BALTOY] = {
        .speciesIdRS = 318,
        .nameJapanese = __("ヤジロン　"),
        .name = "BALTOY    ",
        .catchSpriteIndex = 50,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_CLAYDOL
    },
    [SPECIES_CLAYDOL] = {
        .speciesIdRS = 319,
        .nameJapanese = __("ネンドール"),
        .name = "CLAYDOL   ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_LILEEP] = {
        .speciesIdRS = 388,
        .nameJapanese = __("リリーラ　"),
        .name = "LILEEP    ",
        .catchSpriteIndex = 51,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_CRADILY
    },
    [SPECIES_CRADILY] = {
        .speciesIdRS = 389,
        .nameJapanese = __("ユレイドル"),
        .name = "CRADILY   ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_ANORITH] = {
        .speciesIdRS = 390,
        .nameJapanese = __("アノプス　"),
        .name = "ANORITH   ",
        .catchSpriteIndex = 52,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_ARMALDO
    },
    [SPECIES_ARMALDO] = {
        .speciesIdRS = 391,
        .nameJapanese = __("アーマルド"),
        .name = "ARMALDO   ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_IGGLYBUFF] = {
        .speciesIdRS = 174,
        .nameJapanese = __("ププリン　"),
        .name = "IGGLYBUFF ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = 19,
        .hatchWalk3FrameCycleFlag = TRUE,
        .evolutionMethod = EVO_TYPE_FRIENDSHIP,
        .evolutionTarget = SPECIES_JIGGLYPUFF
    },
    [SPECIES_JIGGLYPUFF] = {
        .speciesIdRS = 39,
        .nameJapanese = __("プリン　　"),
        .name = "JIGGLYPUFF",
        .catchSpriteIndex = 53,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_MOON_STONE,
        .evolutionTarget = SPECIES_WIGGLYTUFF
    },
    [SPECIES_WIGGLYTUFF] = {
        .speciesIdRS = 40,
        .nameJapanese = __("プクリン　"),
        .name = "WIGGLYTUFF",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_FEEBAS] = {
        .speciesIdRS = 328,
        .nameJapanese = __("ヒンバス　"),
        .name = "FEEBAS    ",
        .catchSpriteIndex = 54,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_BEAUTY,
        .evolutionTarget = SPECIES_MILOTIC
    },
    [SPECIES_MILOTIC] = {
        .speciesIdRS = 329,
        .nameJapanese = __("ミロカロス"),
        .name = "MILOTIC   ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_CASTFORM] = {
        .speciesIdRS = 385,
        .nameJapanese = __("ポワルン　"),
        .name = "CASTFORM  ",
        .catchSpriteIndex = 55,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_STARYU] = {
        .speciesIdRS = 120,
        .nameJapanese = __("ヒトデマン"),
        .name = "STARYU    ",
        .catchSpriteIndex = 56,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_WATER_STONE,
        .evolutionTarget = SPECIES_STARMIE
    },
    [SPECIES_STARMIE] = {
        .speciesIdRS = 121,
        .nameJapanese = __("スターミー"),
        .name = "STARMIE   ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_KECLEON] = {
        .speciesIdRS = 317,
        .nameJapanese = __("カクレオン"),
        .name = "KECLEON   ",
        .catchSpriteIndex = 57,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_SHUPPET] = {
        .speciesIdRS = 377,
        .nameJapanese = __("カゲボウズ"),
        .name = "SHUPPET   ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = 20,
        .hatchWalk3FrameCycleFlag = TRUE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_BANETTE
    },
    [SPECIES_BANETTE] = {
        .speciesIdRS = 378,
        .nameJapanese = __("ジュペッタ"),
        .name = "BANETTE   ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_DUSKULL] = {
        .speciesIdRS = 361,
        .nameJapanese = __("ヨマワル　"),
        .name = "DUSKULL   ",
        .catchSpriteIndex = 58,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_DUSCLOPS
    },
    [SPECIES_DUSCLOPS] = {
        .speciesIdRS = 362,
        .nameJapanese = __("サマヨール"),
        .name = "DUSCLOPS  ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_TROPIUS] = {
        .speciesIdRS = 369,
        .nameJapanese = __("トロピウス"),
        .name = "TROPIUS   ",
        .catchSpriteIndex = 59,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_CHIMECHO] = {
        .speciesIdRS = 411,
        .nameJapanese = __("チリーン　"),
        .name = "CHIMECHO  ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = 21,
        .hatchWalk3FrameCycleFlag = TRUE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_ABSOL] = {
        .speciesIdRS = 376,
        .nameJapanese = __("アブソル　"),
        .name = "ABSOL     ",
        .catchSpriteIndex = 60,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_VULPIX] = {
        .speciesIdRS = 37,
        .nameJapanese = __("ロコン　　"),
        .name = "VULPIX    ",
        .catchSpriteIndex = 61,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_FIRE_STONE,
        .evolutionTarget = SPECIES_NINETALES
    },
    [SPECIES_NINETALES] = {
        .speciesIdRS = 38,
        .nameJapanese = __("キュウコン"),
        .name = "NINETALES ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_PICHU] = {
        .speciesIdRS = 172,
        .nameJapanese = __("ピチュー　"),
        .name = "PICHU     ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = 22,
        .hatchWalk3FrameCycleFlag = TRUE,
        .evolutionMethod = EVO_TYPE_FRIENDSHIP,
        .evolutionTarget = SPECIES_PIKACHU
    },
    [SPECIES_PIKACHU] = {
        .speciesIdRS = 25,
        .nameJapanese = __("ピカチュウ"),
        .name = "PIKACHU   ",
        .catchSpriteIndex = 62,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_THUNDER_STONE,
        .evolutionTarget = SPECIES_RAICHU
    },
    [SPECIES_RAICHU] = {
        .speciesIdRS = 26,
        .nameJapanese = __("ライチュウ"),
        .name = "RAICHU    ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_PSYDUCK] = {
        .speciesIdRS = 54,
        .nameJapanese = __("コダック　"),
        .name = "PSYDUCK   ",
        .catchSpriteIndex = 63,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_GOLDUCK
    },
    [SPECIES_GOLDUCK] = {
        .speciesIdRS = 55,
        .nameJapanese = __("ゴルダック"),
        .name = "GOLDUCK   ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_WYNAUT] = {
        .speciesIdRS = 360,
        .nameJapanese = __("ソーナノ　"),
        .name = "WYNAUT    ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = 23,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_WOBBUFFET
    },
    [SPECIES_WOBBUFFET] = {
        .speciesIdRS = 202,
        .nameJapanese = __("ソーナンス"),
        .name = "WOBBUFFET ",
        .catchSpriteIndex = 64,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_NATU] = {
        .speciesIdRS = 177,
        .nameJapanese = __("ネイティ　"),
        .name = "NATU      ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = 24,
        .hatchWalk3FrameCycleFlag = TRUE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_XATU
    },
    [SPECIES_XATU] = {
        .speciesIdRS = 178,
        .nameJapanese = __("ネイティオ"),
        .name = "XATU      ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_GIRAFARIG] = {
        .speciesIdRS = 203,
        .nameJapanese = __("キリンリキ"),
        .name = "GIRAFARIG ",
        .catchSpriteIndex = 65,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_PHANPY] = {
        .speciesIdRS = 231,
        .nameJapanese = __("ゴマゾウ　"),
        .name = "PHANPY    ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = 25,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_DONPHAN
    },
    [SPECIES_DONPHAN] = {
        .speciesIdRS = 232,
        .nameJapanese = __("ドンファン"),
        .name = "DONPHAN   ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_PINSIR] = {
        .speciesIdRS = 127,
        .nameJapanese = __("カイロス　"),
        .name = "PINSIR    ",
        .catchSpriteIndex = 66,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_HERACROSS] = {
        .speciesIdRS = 214,
        .nameJapanese = __("ヘラクロス"),
        .name = "HERACROSS ",
        .catchSpriteIndex = 67,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_RHYHORN] = {
        .speciesIdRS = 111,
        .nameJapanese = __("サイホーン"),
        .name = "RHYHORN   ",
        .catchSpriteIndex = 68,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_RHYDON
    },
    [SPECIES_RHYDON] = {
        .speciesIdRS = 112,
        .nameJapanese = __("サイドン　"),
        .name = "RHYDON    ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_SNORUNT] = {
        .speciesIdRS = 346,
        .nameJapanese = __("ユキワラシ"),
        .name = "SNORUNT   ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = 26,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_GLALIE
    },
    [SPECIES_GLALIE] = {
        .speciesIdRS = 347,
        .nameJapanese = __("オニゴーリ"),
        .name = "GLALIE    ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_SPHEAL] = {
        .speciesIdRS = 341,
        .nameJapanese = __("タマザラシ"),
        .name = "SPHEAL    ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = 27,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_SEALEO
    },
    [SPECIES_SEALEO] = {
        .speciesIdRS = 342,
        .nameJapanese = __("トドグラー"),
        .name = "SEALEO    ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_WALREIN
    },
    [SPECIES_WALREIN] = {
        .speciesIdRS = 343,
        .nameJapanese = __("トドゼルガ"),
        .name = "WALREIN   ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_CLAMPERL] = {
        .speciesIdRS = 373,
        .nameJapanese = __("パールル　"),
        .name = "CLAMPERL  ",
        .catchSpriteIndex = 69,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_SPLIT,
        .evolutionTarget = SPECIES_HUNTAIL
    },
    [SPECIES_HUNTAIL] = {
        .speciesIdRS = 374,
        .nameJapanese = __("ハンテール"),
        .name = "HUNTAIL   ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_GOREBYSS] = {
        .speciesIdRS = 375,
        .nameJapanese = __("サクラビス"),
        .name = "GOREBYSS  ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_RELICANTH] = {
        .speciesIdRS = 381,
        .nameJapanese = __("ジーランス"),
        .name = "RELICANTH ",
        .catchSpriteIndex = 70,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_CORSOLA] = {
        .speciesIdRS = 222,
        .nameJapanese = __("サニーゴ　"),
        .name = "CORSOLA   ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = 28,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_CHINCHOU] = {
        .speciesIdRS = 170,
        .nameJapanese = __("チョンチー"),
        .name = "CHINCHOU  ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = 29,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_LANTURN
    },
    [SPECIES_LANTURN] = {
        .speciesIdRS = 171,
        .nameJapanese = __("ランターン"),
        .name = "LANTURN   ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_LUVDISC] = {
        .speciesIdRS = 325,
        .nameJapanese = __("ラブカス　"),
        .name = "LUVDISC   ",
        .catchSpriteIndex = 71,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_HORSEA] = {
        .speciesIdRS = 116,
        .nameJapanese = __("タッツー　"),
        .name = "HORSEA    ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = 30,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_SEADRA
    },
    [SPECIES_SEADRA] = {
        .speciesIdRS = 117,
        .nameJapanese = __("シードラ　"),
        .name = "SEADRA    ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_TRADE,
        .evolutionTarget = SPECIES_KINGDRA
    },
    [SPECIES_KINGDRA] = {
        .speciesIdRS = 230,
        .nameJapanese = __("キングドラ"),
        .name = "KINGDRA   ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_BAGON] = {
        .speciesIdRS = 395,
        .nameJapanese = __("タツベイ　"),
        .name = "BAGON     ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = 31,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_SHELGON
    },
    [SPECIES_SHELGON] = {
        .speciesIdRS = 396,
        .nameJapanese = __("コモルー　"),
        .name = "SHELGON   ",
        .catchSpriteIndex = 72,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_SALAMENCE
    },
    [SPECIES_SALAMENCE] = {
        .speciesIdRS = 397,
        .nameJapanese = __("ボーマンダ"),
        .name = "SALAMENCE ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_BELDUM] = {
        .speciesIdRS = 398,
        .nameJapanese = __("ダンバル　"),
        .name = "BELDUM    ",
        .catchSpriteIndex = 73,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_METANG
    },
    [SPECIES_METANG] = {
        .speciesIdRS = 399,
        .nameJapanese = __("メタング　"),
        .name = "METANG    ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_XP,
        .evolutionTarget = SPECIES_METAGROSS
    },
    [SPECIES_METAGROSS] = {
        .speciesIdRS = 400,
        .nameJapanese = __("メタグロス"),
        .name = "METAGROSS ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_REGIROCK] = {
        .speciesIdRS = 401,
        .nameJapanese = __("レジロック"),
        .name = "REGIROCK  ",
        .catchSpriteIndex = 74,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_REGICE] = {
        .speciesIdRS = 402,
        .nameJapanese = __("レジアイス"),
        .name = "REGICE    ",
        .catchSpriteIndex = 75,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_REGISTEEL] = {
        .speciesIdRS = 403,
        .nameJapanese = __("レジスチル"),
        .name = "REGISTEEL ",
        .catchSpriteIndex = 76,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_LATIAS] = {
        .speciesIdRS = 407,
        .nameJapanese = __("ラティアス"),
        .name = "LATIAS    ",
        .catchSpriteIndex = 77,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_LATIOS] = {
        .speciesIdRS = 408,
        .nameJapanese = __("ラティオス"),
        .name = "LATIOS    ",
        .catchSpriteIndex = 78,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_KYOGRE] = {
        .speciesIdRS = 404,
        .nameJapanese = __("カイオーガ"),
        .name = "KYOGRE    ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_GROUDON] = {
        .speciesIdRS = 405,
        .nameJapanese = __("グラードン"),
        .name = "GROUDON   ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_RAYQUAZA] = {
        .speciesIdRS = 406,
        .nameJapanese = __("レックウザ"),
        .name = "RAYQUAZA  ",
        .catchSpriteIndex = IX_NO_SPRITE,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_JIRACHI] = {
        .speciesIdRS = 409,
        .nameJapanese = __("ジラーチ　"),
        .name = "JIRACHI   ",
        .catchSpriteIndex = 79,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_CHIKORITA] = {
        .speciesIdRS = 152,
        .nameJapanese = __("チコリータ"),
        .name = "CHIKORITA ",
        .catchSpriteIndex = 80,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_CYNDAQUIL] = {
        .speciesIdRS = 155,
        .nameJapanese = __("ヒノアラシ"),
        .name = "CYNDAQUIL ",
        .catchSpriteIndex = 81,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_TOTODILE] = {
        .speciesIdRS = 158,
        .nameJapanese = __("ワニノコ　"),
        .name = "TOTODILE  ",
        .catchSpriteIndex = 82,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
    [SPECIES_AERODACTYL] = {
        .speciesIdRS = 142,
        .nameJapanese = __("プテラ　　"),
        .name = "AERODACTYL",
        .catchSpriteIndex = 83,
        .hatchSpriteIndex = IX_NO_SPRITE,
        .hatchWalk3FrameCycleFlag = FALSE,
        .evolutionMethod = EVO_TYPE_NONE,
        .evolutionTarget = SPECIES_NONE
    },
};
