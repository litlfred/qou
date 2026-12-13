---
# qou-7lyl
title: 'GAP: Lean proof that the HOMFLY trace degree equals word length on every homogeneous braid (MFW sharpness)'
status: todo
type: task
created_at: 2026-12-13T20:19:55Z
updated_at: 2026-12-13T20:19:55Z
---

Owner 2026-12-13 adopted def:crossing-energy with sinh channel d(beta) = max deg_z P + n - 1 (card 'Adopt, citing MFW'), then said 'lean prove'. Proved in Lean (PR 14190): every particle word by kernel decide (QOU/StandardModel/CrossingEnergyTraceDegree.lean) and d(sigma0^m) = m for all m (TwoStrandLadderTraceDegree.lean). OPEN: the general statements (1) d <= p+m for every word (Morton 1986, Franks-Williams 1987) and (2) equality on homogeneous words (Cromwell 1989; Franks-Williams). Next honest step: formalise the Ocneanu trace on H_n generically, then the leading z-coefficient argument for positive (then homogeneous) words. Not needed for any number in the paper; citation stands meanwhile.
