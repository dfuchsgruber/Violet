.include "overworld_script.s"
.include "callstds.s"

.global ow_script_desert_clouds_trainer_0
.global ow_script_desert_clouds_trainer_1

ow_script_desert_clouds_trainer_0:
    trainerbattlestd 0 0x21A 0 str_trainer0_challange str_trainer0_defeat
    loadpointer 0 str_trainer0_after
    callstd MSG_FACE
    end
ow_script_desert_clouds_trainer_1:
    trainerbattlestd 0 0x21B 0 str_trainer1_challange str_trainer1_defeat
    loadpointer 0 str_trainer1_after
    callstd MSG_FACE
    end

.ifdef LANG_GER
str_trainer0_challange:
    .autostring 34 2 "Diese Ruinen sind wirklich faszinierend.\pDas ermutigt den Kampfgeist ungemein!"
str_trainer0_defeat:
    .autostring 34 2 "Faszinierend, wie du mich besiegt hast."
str_trainer0_after:
    .autostring 34 2 "Ich hab mich wohl vom Anblick dieser Ruinen ablenken lassen, und so konntest du mich besiegen."
str_trainer1_challange:
    .autostring 34 2 "Hier pulsiert regelrecht eine AuraDOTS\pDam, dam dam!\pDer Rhythmus des Kampfes!"
str_trainer1_defeat:
    .autostring 34 2 "Bum, dam, bum!\pDer Rhythmus der Niederlage!"
str_trainer1_after:
    .autostring 34 2 "Spürst du die pulsierende Aura auch?\pHat sie dich auch in ihren Bann gezogen?"
.elseif LANG_EN
str_trainer0_challange:
    .autostring 34 2 "These ruins are really fascinating.\pThat encourages the fighting spirit immensely!"
str_trainer0_defeat:
    .autostring 34 2 "Fascinating how you defeated me."
str_trainer0_after:
    .autostring 34 2 "I must have been distracted by the sight of these ruins, and so you were able to defeat me."
str_trainer1_challange:
    .autostring 34 2 "There is a pulsating aura hereDOTS\pDam, dam dam!\pThe rhythm of the fight!"
str_trainer1_defeat:
    .autostring 34 2 "Bum, dam, bum!\pThe rhythm of defeat!"
str_trainer1_after:
    .autostring 34 2 "Do you feel the pulsating aura too?\pDid it also captivate you?"
.endif
