---
# qou-d8mv
title: Fix the semisimplicity hypothesis 'q not a root of unity' to 'q^(2k) − 1 a unit' across the Hecke files
status: in-progress
type: task
created_at: 2026-12-28T17:00:35Z
updated_at: 2026-12-28T17:00:35Z
parent: qou-5vkl
---

Found by qou-56m5 (PR 21313). quantum-observable-universe-exists.lean takes 'q is not a root of unity' as enough for semisimplicity over a ring; over a ring, q^(2k) − 1 must be a unit. Five Lean files carry outdated comments: SkeinObservationBridge, QIntegerFactorial, HeckeH3Characters, HeckeH3BlockRep and HeckeH3Wedderburn. Check every statement, not just the comments, against isSemisimpleRing_hecke_iff_schur, and correct the hypotheses where needed. If a statement changes, it is a math PR and needs an owner card.

## 2026-12-28 17:01Z claimed
Claimed by 'Prove Bloch group and Borel regulator results' (session_01Qmmkt9PdEQ9PEGgumienYD).
