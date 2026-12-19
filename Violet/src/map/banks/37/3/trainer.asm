.include "overworld_script.s"
.include "callstds.s"
.include "treasure_map.s"
.include "flags.s"
.include "ordinals.s"
.include "vars.s"

.global ow_script_desert_village_clouds_treasure_hunter


ow_script_desert_village_clouds_treasure_hunter:
    lock
    faceplayer
    checkflag (FLAG_TREASURE_MAP_BASE + 0)
    gotoif EQUAL treasure_hunter_done
    trainerbattlecont 0x1 0x218 0x0 str_treasure_hunter_0_challange str_treasure_hunter_0_defeat cont
cont:
    loadpointer 0 str_treasure_hunter_0_after
    callstd MSG_FACE
    give_treasure_map treasure_map_idx=0 give_type=TREASURE_MAP_OBTAIN
    release
    end
treasure_hunter_done:
    loadpointer 0 str_treasure_hunter_0_done
    callstd MSG_KEEPOPEN
    release
    end

.ifdef LANG_GER
str_treasure_hunter_0_challange:
    .autostring 34 2 "Bei diesem Sandsturm kann man nichts findenDOTS\pAber meine Schatzkarte zeigt ganz klarDOTS\pHey, warte mal, wieso erzähl ich dir das überhaupt?"
str_treasure_hunter_0_defeat:
    .autostring 34 2 "Du hast mich besiegtDOTS\pWillst du etwa meine Schatzkarte?"
str_treasure_hunter_0_after:
    .autostring 34 2 "GrrDOTS\pDu hast mich besiegtDOTS\pHier, nimm meine SchatzkarteDOTS"
str_treasure_hunter_0_done:
    .autostring 34 2 "Du hast mich schon besiegtDOTS\pIch hab dir meine Schatzkarte schon gegebenDOTS\pWas willst du denn noch von mir?"
.elseif LANG_EN
str_treasure_hunter_0_challange:
    .autostring 34 2 "With this sandstorm, you can't find anythingDOTS\pBut my treasure map clearly showsDOTS\pHey, wait a minute, why am I even telling you this?"
str_treasure_hunter_0_defeat:
    .autostring 34 2 "You defeated meDOTS\pDo you want my treasure map?"
str_treasure_hunter_0_after:
    .autostring 34 2 "GrrDOTS\pYou defeated meDOTS\pHere, take my treasure mapDOTS"
str_treasure_hunter_0_done:
    .autostring 34 2 "You already defeated meDOTS\pI already gave you my treasure mapDOTS\pWhat else do you want from me?"  
.endif