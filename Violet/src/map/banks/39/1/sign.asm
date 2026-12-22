.include "overworld_script.s"
.include "callstds.s"
.include "vars.s"
.include "ordinals.s"

.global ow_script_desert_clouds_ruins_sign
.global ow_script_desert_clouds_ruins_sign_scripture

ow_script_desert_clouds_ruins_sign:
    loadpointer 0 str_0
    callstd MSG_SIGN
    end
ow_script_desert_clouds_ruins_sign_scripture:
    loadpointer 0 str_ask_scripture
    callstd MSG_YES_NO
    compare LASTRESULT 0
    gotoif EQUAL dont_show_scripture
    loadpointer 0 str_scripture
    callstd MSG_KEEPOPEN
dont_show_scripture:
    closeonkeypress
    end

.ifdef LANG_GER
str_0:
    .autostring 34 2 "QUOTE_STARTEs kämpften einst zwei um die Herrschaft dieses Königreichs.\pNoch lange, bevor der Krieg gegen jene ausbrach, die dieses Reich untergehen ließen.QUOTE_END"
str_ask_scripture:
    .autostring 34 2 "Dort scheint ein Text in einer antiken Sprache eingraviert zu sein.\pMöchtest du den Text lesen?"
str_scripture:
    .string "FONT_UNOWNDER SIEGERIN DES\nKAMPFES EIN\lMONUMENT DAS\lUEBERDAUERT.\lIHR TRIUMPH FUEHRT\lDIESE WELT\lZU IHRER GROESSE."
.elseif LANG_EN
str_0:
    .autostring 34 2 "QUOTE_STARTTwo fought for the rule of this kingdom.\pLong before the war broke out against those who caused this kingdom to perish.QUOTE_END"
str_ask_scripture:
    .autostring 34 2 "There seems to be a text engraved in an ancient language.\pDo you want to read the text?"
str_scripture:
    .string "FONT_UNOWNTO THE VICTOR\nOF THE BATTLE A\lMONUMENT THAT\lENDURES.\lHER TRIUMPH LEADS\lTHIS WORLD\lTO ITS GREATNESS."
.endif
