#include "map/tileset.h"

extern const u16 gfx_tileset_animation_clouds_pyramid_torchTiles[];

static const tileset_animation animations[] = {
    {.cycle = 4, .speed = 16, .start_tile = 0x2f2, .num_tiles = 2, .gfx = gfx_tileset_animation_clouds_pyramid_torchTiles},
};

static const tileset_animation_header animations_header = {
    ARRAY_COUNT(animations), animations
};

void tileset_clouds_pyramid_inside_anim(u16 clk){
    generic_tileset_anim_proceed_all(&animations_header, clk);
}

void tileset_clouds_pyramid_inside_anim_init(){
    tileset_anim_clk0_cycle = generic_tileset_anim_get_clk(&animations_header);
    tileset_anim_0 = tileset_clouds_pyramid_inside_anim;
}
