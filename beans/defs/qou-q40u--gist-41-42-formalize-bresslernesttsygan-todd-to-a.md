---
# qou-q40u
$schema: bean/1.0.0
title: 'Gist §4.1 & §4.2: Formalize Bressler–Nest–Tsygan Todd-to-A-hat half-density carrier bridge and add Luck–Schick / Menasco references'
status: completed
type: task
priority: normal
tags:
    - qbeta
    - knot-theory
    - lean
created_at: 2026-12-08T14:04:43Z
updated_at: 2026-12-22T13:34:20Z
parent: qou-o9iw
---

From Gist `35e9fe5c41880fc549b66e553a6bc00b` §4.1 & §4.2. (1) Formalize over `[CommRing R]` / formal power series the Bressler–Nest–Tsygan (`bressler-nest-tsygan2002a`) half-density polarization twist `e^{-lambda/2} Td(lambda) = A_hat(lambda)` connecting causal forward Reeb resolvents `(1 - q^{-1})^{-1}` to the `star`-symmetric Weyl-balanced `q^{1/2} - q^{-1/2}` decay carrier (`WeylBalancedFiniteQDilogScale` in `NineStrandConditionalDischarge.lean`). (2) Verify and add `luck-schick1999` (`10.1007/s000390050095`) and `menasco1984` (`10.1016/0040-9383(84)90023-5`) alongside `garoufalidis-zagier2023`.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: math: gist formalisation. Verdict: open; math, goes on theme card G. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## 2026-12-19 — part (1) proved (`QOU/Core/ToddAhatHalfDensity.lean`, local commit e4dec5fd1, held until PR 15878 merges)
Ring level: s(1 − s⁻²) = s − s⁻¹ for a unit s = q^{1/2} (`halfDensity_resolvent`), so
q^{−1/2}(1 − q^{−1})^{−1} = (q^{1/2} − q^{−1/2})^{−1} (`halfDensity_inverse`). Power series over any
ℚ-algebra: e^{−X/2}·Td = Â with Td, Â the inverses of (1 − e^{−X})/X and (e^{X/2} − e^{−X/2})/X
(`exp_neg_half_mul_todd`). Sorry-free, standard axioms. Does not touch or discharge the open class
WeylBalancedFiniteQDilogScale. Part (2): luck-schick1999 and menasco1984 are already in folio/references/.

## 2026-12-22T13:34Z thread "Drain the exposition backlog lane"

## 2026-12-22 closed (exposition lane), checked on main b1a81f4928
PR #15878 merged 2026-12-21. Part 1 is on main: QOU/Core/ToddAhatHalfDensity.lean, `halfDensity_inverse` (line 52) and `exp_neg_half_mul_todd : expS A (-1 / 2) * todd A = ahat A` (line 139). Part 2: folio/references/luck-schick1999.json and menasco1984.json exist. The open class WeylBalancedFiniteQDilogScale is a separate matter and is not claimed.
