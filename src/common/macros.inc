
; +----------------------------------------------------------------------------+
; |                                                                            |
; |                              FINAL FANTASY VI                              |
; |                                                                            |
; +----------------------------------------------------------------------------+
; | file: macros.inc                                                           |
; |                                                                            |
; | description: macro definitions                                             |
; |                                                                            |
; | created: 8/2/2022                                                          |
; +----------------------------------------------------------------------------+

.list off
.ifndef MACROS_INC
MACROS_INC = 1

.include "mac/array.mac"
.include "mac/bitlist.mac"
.include "mac/bitmask.mac"
.include "mac/cpu.mac"
.include "mac/fixed_block.mac"
.include "mac/hdma.mac"
.include "mac/longbranch.mac"
.include "mac/ram_var.mac"

.endif

.list on