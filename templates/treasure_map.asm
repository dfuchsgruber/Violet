@ Treasure Hunter
.include "overworld_script.s"
.include "callstds.s"
.include "treasure_map.s"
.include "flags.s"
.include "ordinals.s"
.include "vars.s"

:
    lock
    faceplayer
    checkflag (FLAG_TREASURE_MAP_BASE + X)
    gotoif EQUAL treasure_hunter_done
    trainerbattlecont 0x1 Y 0x0 str_treasure_hunter_0_challange str_treasure_hunter_0_defeat cont
cont:
    loadpointer 0 str_treasure_hunter_0_after
    callstd MSG_FACE
    give_treasure_map treasure_map_idx=X give_type=TREASURE_MAP_OBTAIN
    release
    end
treasure_hunter_done:
    loadpointer 0 str_treasure_hunter_0_done
    callstd MSG_KEEPOPEN
    release
    end

@ Treasure Map Find
:
    give_treasure_map treasure_map_idx=X give_type=TREASURE_MAP_FIND
    hidesprite LASTTALKED
    release
    end