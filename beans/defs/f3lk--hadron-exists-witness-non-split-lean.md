---
# f3lk
$schema: bean/1.0.0
title: 'Lean: the witness of prop:hadron-exists (closure of sigma_1^{-2}) is non-split'
status: todo
type: task
priority: normal
tags:
    - lean-formalisation
    - hadron
    - fix22-2026-12-26
created_at: 2026-12-26T12:00:00Z
updated_at: 2026-12-26T12:00:00Z
---

Tracks the Lean formalisation of rem:hadron-exists-non-split
(folio/quantum-observable-universe/knots-particles-confinement/hadron-exists-non-split.md).

The re-review of 2026-12-26 (r3) failed prop:hadron-exists on the sentence
"The two constituents have linking number -1, so the link is non-split": neither the
narrative proof nor QOU.HadronExists.hadron_exists_stable proves it. Fix f3
(branch claude/fix22-f3-2026-12-26) moved the sentence to the remark (owner standing
rule 2026-12-11, case 3) with the classical argument.

To formalise:
1. the linking number of the closure of sigma_1^{-2} is -1 (the combinatorial count
   QOU.LinkCarrier.linking of the braid closure gives -2 over ordered pairs; this part is small);
2. a split PL link (MathlibExt SplitSphere.Split of linkInSphere) has linking number 0, and the
   combinatorial braid count agrees with the geometric linking number of closureLink
   (the substantial part);
3. hence the closure is not split, and hopfHadron is a hadron in the sense of def:hadron.
Once done, the non-split clause can return to the statement of prop:hadron-exists.
