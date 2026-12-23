---
# qou-lrbl
$schema: bean/1.0.0
title: 'Library rows that lag behind their Lean proofs, and the helicity bound of DeTurck-Gluck on S3 and H3'
status: completed
type: task
priority: normal
tags:
    - lean-formalisation
    - cited-result
created_at: 2026-12-23T04:44:03Z
updated_at: 2026-12-23T07:56:03Z
parent: qou-fpjy
---

On main, 25 rows of `library/*/candidates.json` said unformalized or stated while a Lean docstring cited them as proved.

## Done when
Each row states what Lean proves and what it does not, after reading the Lean statement against the source.

2026-12-23: branch `claude/library-rows-behind-lean-2026-12-23` (thread "Clear stalled milestone items, part 1",
https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE).
- DeTurck-Gluck Theorem 7: the helicity bound on S3 and H3 was missing; proved (`abs_helicity_le_S3`, `abs_helicity_le_H3`).
- 8 rows set to proved-here, 9 to stated with the missing part named.
- Left to the threads that hold them: Kohno 1.2.8, Bost-Connes 5 and 8, Springer 2.1, Khesin 2.5, GGM 9, Reyes-Carocca 2, Drinfeld A.

2026-12-23: branch claude/library-rows-behind-lean-2026-12-23 at 6dea3714be. DeTurck-Gluck Theorem 7 proved on S^3 and H^3 (abs_helicity_le_S3, abs_helicity_le_H3; standard axioms). 17 library rows corrected: 8 proved-here, 9 stated with the missing part named. 14 ratchets 0, KG check passes. Owner card out for open and merge. Session https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE

2026-12-23: PR #18052 merged (38e8fba6cd5d), issue #18043 closed.
