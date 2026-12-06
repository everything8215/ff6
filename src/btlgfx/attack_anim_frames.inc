.list off
.ifndef ATTACK_ANIM_FRAMES_INC
ATTACK_ANIM_FRAMES_INC = 1

.global AttackAnimFrames, AttackAnimFramesPtrs

.scope ATTACK_ANIM_FRAMES

        PTR_OFFSET := AttackAnimFrames
        ITEM_SIZE = 0

.endscope

.endif
.list on
