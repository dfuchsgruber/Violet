.include "overworld_script.s"
.include "callstds.s"
.include "unown_message.s"
.include "flags.s"
.include "ordinals.s"

.global ow_script_desert_clouds_ruins_entrance_sign

ow_script_desert_clouds_ruins_entrance_sign:
    checkflag FLAG_UNOWN_ENABLED
    gotoif NOT_EQUAL ow_script_unown_not_enabled
    lockall
    print_unown_message_by_header bank=39 map_idx=1
    releaseall
    end

.ifdef LANG_GER
str_0:
    .autostring 34 2 "Seltsam.\nAuf dem Schild steht gar nichts geschriebenDOTS"
.elseif LANG_EN
.endif
