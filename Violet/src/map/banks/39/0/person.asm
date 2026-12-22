.include "overworld_script.s"
.include "callstds.s"
.include "vars.s"
.include "items.s"
.include "ordinals.s"

.global ow_script_desert_clouds_gear
.global ow_script_desert_clouds_person_0
.global ow_script_desert_clouds_person_1
.global ow_script_desert_clouds_person_2

ow_script_desert_clouds_gear:
    copyvarifnotzero 0x8000 ITEM_GELBES_ZAHNRAD
    copyvarifnotzero 0x8001 1
    callstd ITEM_OBTAIN
    compare LASTRESULT 0x0
    gotoif EQUAL ow_script_no_room_for_giveitem
    hidesprite LASTTALKED
    loadpointer 0 str_return_gear_to_sonnaufeld
    callstd MSG_KEEPOPEN
    releaseall
    end

ow_script_desert_clouds_person_0:
    loadpointer 0 str_0
    callstd MSG_FACE
    end
ow_script_desert_clouds_person_1:
    loadpointer 0 str_1
    callstd MSG_FACE
    end
ow_script_desert_clouds_person_2:
    loadpointer 0 str_2
    callstd MSG_FACE
    end


.ifdef LANG_GER
str_0:
    .autostring 34 2 "Pah, pah!\nDieser verdammte Sandsturm macht mich verrückt.\pMan kann die Hand vor Augen nicht sehen!"
str_1:
    .autostring 34 2 "Ich habe gehört, dass hier irgendwo ein antiker Herrscher begraben liegen soll.\pDas ist doch aufregend, oder?"
str_2:
    .autostring 34 2 "Unter uns ist eine riesige Wüste!\pDa wirbelt der Wind den ganzen Sand hier oben auf.\pIch muss schnellstens hier wegDOTS"
.elseif LANG_EN
str_0:
    .autostring 34 2 "Pah, pah!\nThis damn sandstorm is driving me crazy.\pYou can't see your hand in front of your eyes!"
str_1:
    .autostring 34 2 "I heard that somewhere around here an ancient ruler is supposed to be buried.\pThat's exciting, isn't it?"
str_2:
    .autostring 34 2 "Beneath us is a huge desert!\pThe wind whirls up all the sand up here.\pI must get away from here as quickly as possibleDOTS"
.endif
