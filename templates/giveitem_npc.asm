.include "overworld_script.s"
.include "callstds.s"
.include "flags.s"
.include "items.s"
.include "vars.s"
.include "ordinals.s"

:
    lock
    faceplayer
    checkflag XXX
    gotoif EQUAL after_receiving_gift
    loadpointer 0x0 str_intro_gift
    callstd MSG_KEEPOPEN
    copyvarifnotzero 0x8000 YYY
    copyvarifnotzero 0x8001 1
    callstd ITEM_OBTAIN
    lock
    faceplayer
    compare LASTRESULT 0x0
    gotoif EQUAL ow_script_no_room_for_giveitem
    loadpointer 0x0 str_after_receiving_gift
    callstd MSG_KEEPOPEN
    closeonkeypress
    release
    setflag XXX
    end

after_receiving_gift:
    loadpointer 0x0 str_after_receiving_powder
    callstd MSG_FACE
    end