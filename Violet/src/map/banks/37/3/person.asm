.include "overworld_script.s"
.include "callstds.s"
.include "flags.s"
.include "items.s"
.include "vars.s"
.include "ordinals.s"

.global ow_script_desert_village_clouds_person_0_gift
.global ow_script_desert_village_clouds_person_1

ow_script_desert_village_clouds_person_0_gift:
    lock
    faceplayer
    checkflag FLAG_DESERT_VILLAGE_CLOUDS_ITEM_2
    gotoif EQUAL after_receiving_gift
    loadpointer 0x0 str_intro_gift
    callstd MSG_KEEPOPEN
    copyvarifnotzero 0x8000 ITEM_MASSEBALL
    copyvarifnotzero 0x8001 5
    callstd ITEM_OBTAIN
    lock
    faceplayer
    compare LASTRESULT 0x0
    gotoif EQUAL ow_script_no_room_for_giveitem
    loadpointer 0x0 str_after_receiving_gift
    callstd MSG_KEEPOPEN
    closeonkeypress
    release
    setflag FLAG_DESERT_VILLAGE_CLOUDS_ITEM_2
    end

after_receiving_gift:
    loadpointer 0x0 str_later_receiving_gift
    callstd MSG_FACE
    end

ow_script_desert_village_clouds_person_1:
    loadpointer 0 str_1
    callstd MSG_FACE
    end

.ifdef LANG_GER
str_intro_gift:
    .autostring 34 2 "Hier oben zieht einen die Schwerkraft nicht so stark nach untenDOTS\pDafür habe ich sehr schwere Pokébälle für dich.\pHier, nimm ein paar.\pVorsicht, schwer!"
str_after_receiving_gift:
    .autostring 34 2 "Diese Pokébälle sind wirklich schwerDOTS\pDa ist es eine ganz schöne Anstrengung, sie zu werfenDOTS"
str_later_receiving_gift:
    .autostring 34 2 "Meine Arme sind ganz müde vom Werfen dieser schweren Pokébälle."
str_1:
    .autostring 34 2 "Ich muss mir die Augen zukneifenDOTS\pWie kann der Sandsturm denn selbst hier oben noch so stark sein?"
.elseif LANG_EN
str_intro_gift:
    .autostring 34 2 "Up here, gravity doesn't pull you down as muchDOTS\pSo I have some very heavy Poké Balls for you.\pHere, take some.\pBe careful, they're heavy!"
str_after_receiving_gift:
    .autostring 34 2 "These Poké Balls are really heavyDOTS\pIt's quite a workout to throw themDOTS"
str_later_receiving_gift:
    .autostring 34 2 "My arms are really tired from throwing these heavy Poké Balls."
str_1:
    .autostring 34 2 "I have to squint my eyesDOTS\pHow can the sandstorm still be so strong up here?"
.endif

    
    