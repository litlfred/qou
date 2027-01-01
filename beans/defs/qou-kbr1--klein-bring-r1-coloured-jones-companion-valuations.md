---
# qou-kbr1
$schema: bean/1.0.0
title: 'klein-bring rank-3 slopes: r = 1 realisation by a z-graded coloured-Jones A-polynomial companion is unproved (moved to the scope remark)'
status: completed
type: task
priority: normal
tags:
    - restale-fix-2026-12-18
    - eightfold-way
created_at: 2026-12-18T17:00:00Z
updated_at: 2026-12-22T11:20:24Z
parent: b9cj
targets:
    - 'thm:klein-bring-rational-j-disjointness-and-rank3-qdiff-slopes'
    - 'rem:klein-bring-rational-j-disjointness-and-rank3-qdiff-slopes-scope'
---

`thm:klein-bring-rational-j-disjointness-and-rank3-qdiff-slopes` item 3 used to say the palindromic valuation profile `(0, -r, -r, 0)` is realised at `r = 1` by the `z`-graded coloured-Jones `A`-polynomial companion, citing `garoufalidis-le-2005`. No companion was written down, no coefficient valuation was computed, and the locator was not checked. Fix branch `claude/fix14-f4-2026-12-18` (owner tap "Fix all 14 (standing rule)", 2026-12-18) moved that sentence to `rem:klein-bring-rational-j-disjointness-and-rank3-qdiff-slopes-scope` and proved the `r = 2` and `r = 4` realisations in Lean (`gluonCompanion3_laurent_valuations`, `fig8Companion3_laurent_valuations`).

To close: write the rank-3 companion of an explicit coloured-Jones recurrence (figure-eight, Garoufalidis–Lê q-holonomic recurrence, with a verified locator), compute its coefficient lowest-order profile with `HasLowestQOrder`, and either prove it is `(0, -1, -1, 0)` or record that it is not.

## 2026-12-19 — Finish flavour mass PRs thread

Result (scope-(a) negative): the Garoufalidis–Lê rank-3 companion of the figure-eight coloured-Jones recurrence (Geom. Topol. 9 (2005), §6.2, verified: annihilates J_n for n=4..12, J_2 = Jones(4_1)) has monic lowest-q-order profile (1,-3,-2,0) at generic z, not (0,-1,-1,0); at z=q^n it is (-1, 3-2n, 2-2n, 0). No q^{an²+bn} gauge makes it palindromic (gauge invariant v0−3(v1−v2) = 4 ≠ 0). Not excluded: (q;q)_n gauges, other normalisations, other knots.
Branch claude/kbr1-fig8-companion-valuations-2026-12-19, commit 73039233ba: probe computations/eightfold/fig8_coloured_jones_companion_valuations_probe.py (PASS), Lean QOU/EightfoldWay/Fig8ColouredJonesCompanionValuations.lean (sorry-free), audit docs/audits/2026-12-19-fig8-coloured-jones-companion-valuations.md. Math PR waits on an owner card. Keep open until the PR merges and the scope-remark wording is decided.

_2027-01-01T20:30:00Z_ — Claimed by the QOU project thread "5₂ Kashaev: algebraic route and horn split" (b9cj drain, knot/volume/q-series lane; Carl 2027-01-01 "drain open conjectures milestons"). Settling under the owner relabelling rule of 2027-01-01 (#22398).

## 2027-01-01T21:00:00Z — settle verdict (thread "5₂ Kashaev: algebraic route and horn split", b9cj knot/q-series lane; main 0745b2f493e)
**Settled mathematically (negative), waiting on a math-PR card.** The result on branch `claude/kbr1-fig8-companion-valuations-2026-12-19` (73039233ba; Lean sorry-free, probe PASS, audit) still stands. It has no PR, and main does not have it. The Garoufalidis–Lê rank-3 companion for 4₁ has lowest-q-order profile (1, −3, −2, 0), not (0, −1, −1, 0), and no q^{an²+bn} gauge makes it palindromic. The block side is already done (the sentence moved to a remark on 2026-12-18). Remaining: Carl's card to open the math PR, rebased onto main (Lean 4.35).

## 2027-01-01T19:41Z — completed: PR #22541 merged (Lean + probe + audit on main).
