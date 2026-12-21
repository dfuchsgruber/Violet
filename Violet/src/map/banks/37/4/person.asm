.include "overworld_script.s"
.include "callstds.s"

.global ow_script_clouds_pyramid_person_0

ow_script_clouds_pyramid_person_0:
    loadpointer 0 str_0
    callstd MSG_FACE
    end

.ifdef LANG_GER
str_0:
    .autostring 34 2 "Diese Pyramide ist die Grabstätte eines antiken Königs.\pDie Überlieferung besagt, dass er in einem großen Kampf unterlegen ist und fortan hier auf Rache gegen die Königin aussinnt, die ihn einst besiegt hatte.\pOb er wohl über die Jahrhunderte seinen Frieden gefunden hat?"
.elseif LANG_EN
str_0:
    .autostring 34 2 "This pyramid is the tomb of an ancient king.\pThe legend says that he was defeated in a great battle and has been seeking revenge against the queen who defeated him.\pHas he found peace after all these centuries?"
.endif