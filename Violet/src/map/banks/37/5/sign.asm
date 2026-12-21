.include "overworld_script.s"
.include "callstds.s"

.global ow_script_clouds_pyramid_tomb_sign

ow_script_clouds_pyramid_tomb_sign:
    loadpointer 0 str_0
    callstd MSG_SIGN
    end

.ifdef LANG_GER
str_0:
    .autostring 34 2 "Hier ruht der große Monarch Hores, dessen Sonne nie untergeht.\pMöge sein Geist ewig jugendlich die Welt erhellen und seine Güte durch alle finstere Herrschaft brechen, auf jetzt und für alle Zeiten."
.elseif LANG_EN
str_0:
    .autostring 34 2 "Here rests the great monarch Hores, whose sun never sets.\pMay his spirit eternally illuminate the world with youth and may his benevolence break through all dark reigns, now and forever."
.endif