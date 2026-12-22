
.include "specials.s"
.include "unown_messages.s"

.macro print_unown_message_by_header bank:req map_idx:req
setvar 0x8004 UNOWN_MESSAGE_BY_HEADER
setvar 0x8005 \bank
setvar 0x8006 \map_idx
special SPECIAL_UNOWN_MESSAGE_PRINT
waitstate
special SPECIAL_UNOWN_MESSAGE_REMOVE
.endm