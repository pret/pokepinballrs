gGroudonEntitySpriteSet:: @ 0x086BA6CA
.2byte 19 @ Only 17 items make sense... item 18 has abnormal format, 19 runs into the next addressed memory block (actually used that way)
    packed_sprite_oaml x=0x1, y=0x11, priority=0x1, spriteSize=SPRITE_SIZE_16x8, tileNum=0x1D1, paletteNum=PAL_IX_15
    packed_sprite_oaml x=0x1, y=0x19, priority=0x1, spriteSize=SPRITE_SIZE_16x16, tileNum=0x1D3, paletteNum=PAL_IX_15
    packed_sprite_oaml x=0x17, y=0x11, hFlip=0x1, priority=0x1, spriteSize=SPRITE_SIZE_16x8, tileNum=0x1D1, paletteNum=PAL_IX_15
    packed_sprite_oaml x=0x17, y=0x19, hFlip=0x1, priority=0x1, spriteSize=SPRITE_SIZE_16x16, tileNum=0x1D3, paletteNum=PAL_IX_15
    packed_sprite_oaml x=-0x3, y=0x21, priority=0x1, spriteSize=SPRITE_SIZE_16x8, tileNum=0x1B9, paletteNum=PAL_IX_15
    packed_sprite_oaml x=-0x3, y=0x29, priority=0x1, spriteSize=SPRITE_SIZE_16x16, tileNum=0x1BB, paletteNum=PAL_IX_15
    packed_sprite_oaml x=0x1B, y=0x21, hFlip=0x1, priority=0x1, spriteSize=SPRITE_SIZE_16x8, tileNum=0x1B9, paletteNum=PAL_IX_15
    packed_sprite_oaml x=0x1B, y=0x29, hFlip=0x1, priority=0x1, spriteSize=SPRITE_SIZE_16x16, tileNum=0x1BB, paletteNum=PAL_IX_15
    packed_sprite_oaml x=0xC, y=-0x3, priority=0x1, spriteSize=SPRITE_SIZE_16x8, tileNum=0x19D, paletteNum=PAL_IX_15
    packed_sprite_oaml x=0x4, y=0x5, priority=0x1, spriteSize=SPRITE_SIZE_32x16, tileNum=0x19F, paletteNum=PAL_IX_15
    packed_sprite_oaml x=0xC, y=0x15, priority=0x1, spriteSize=SPRITE_SIZE_16x8, tileNum=0x1A7, paletteNum=PAL_IX_15
    packed_sprite_oaml x=0x4, y=0xB, priority=0x1, spriteSize=SPRITE_SIZE_16x32, tileNum=0x1A9, paletteNum=PAL_IX_15
    packed_sprite_oaml x=0x4, y=0x2B, priority=0x1, spriteSize=SPRITE_SIZE_16x8, tileNum=0x1B1, paletteNum=PAL_IX_15
    packed_sprite_oaml x=0x14, y=0xB, hFlip=0x1, priority=0x1, spriteSize=SPRITE_SIZE_16x32, tileNum=0x1A9, paletteNum=PAL_IX_15
    packed_sprite_oaml x=0x14, y=0x2B, hFlip=0x1, priority=0x1, spriteSize=SPRITE_SIZE_16x8, tileNum=0x1B1, paletteNum=PAL_IX_15
    packed_sprite_oaml x=0x0, y=0x0, priority=0x1, spriteSize=SPRITE_SIZE_8x8, tileNum=0x19C, paletteNum=PAL_IX_4
    packed_sprite_oaml x=-0x64, y=0x0, matrixNum=0x2, spriteSize=SPRITE_SIZE_16x16, tileNum=0x0, paletteNum=PAL_IX_0
@ List ends early. See note above.

    .2byte 0x459C, 0x0, 0x0, 0x459C

@	.incbin "baserom.gba", 0x6BA6Ca, 0x92
