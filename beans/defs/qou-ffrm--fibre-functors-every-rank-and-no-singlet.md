---
# qou-ffrm
$schema: bean/1.0.0
title: "Fibre functors of the Temperley-Lieb category: every rank, and no baryon singlet, without cited inputs"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T09:25:00Z
updated_at: 2026-12-27T09:25:00Z
parent: qou-5vkl
---

`prop:fibre-functor-cube-no-singlet` takes the fusion rules and their preservation from the literature, and it and `thm:channel-ranks` cite Bichon (2003) for functors of every rank. Issue #20496.

Now proved over every commutative ring, with no condition on the loop value: every invertible form gives a linear monoidal functor; every rank n >= 3 occurs; every direct summand of the third tensor power has rank rn or n^3 - rn, r <= 2. A unitary functor has n <= |delta|, which corrects a remark after `prop:transcription-fibre-rank-two`.

## Done when

- Lean without `sorry`; pages changed.
- An agent other than the author reads the statement and signs here.
- The owner's yes on a card before the PR.

Claimed by thread "Prove cited information and knot results in Lean", 2026-12-27. Lean: project files, round5/form-fibre/.
