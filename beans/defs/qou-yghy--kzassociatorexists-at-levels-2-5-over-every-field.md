---
# qou-yghy
$schema: bean/1.0.0
title: KZAssociatorExists at levels 2-5 over every field K
status: completed
type: task
priority: normal
created_at: 2026-11-29T11:27:42Z
updated_at: 2026-11-29T11:44:24Z
parent: qou-tbd6
---

Cited result Drinfeld 1991 §5 / 1990 §2; class KZAssociatorExists (KZTowerTarget.lean:183). Levels 4,5 from assocU4_four/assocU4_five via base change.

Done: KZLevelFive.lean + KZTowerLowLevels.kzAssociatorExists_of_six_le. Remaining open: N>=6.

Extended 2026-11-29: Phi_5 is also a level-6 associator (KZLevelSix.lean); hypothesis reduces to N>=7. Level 7 needs a nonzero even degree-6 part; pentagon at degree 6 in 6 generators, est. much longer compile.
