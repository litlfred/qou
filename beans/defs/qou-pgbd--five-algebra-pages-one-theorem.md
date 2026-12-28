---
# qou-pgbd
$schema: bean/1.0.0
title: "One Lean theorem stating every item: five algebra pages"
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T22:22:00Z
updated_at: 2026-12-28T01:04:00Z
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue #21042. Pages chen-signature-group-like, frobenius-comultiplication-nakayama (with the cited comultiplication of the Frobenius pairing proved as part 5), jackson-q-calculus-geometric-grid, hecke-algebra-of-flags, tangent-cosimplicial-group.

## Done when
- [x] Each page has one Lean theorem that states all of its items; the cited laws are proved. Head 4ebd4b3479845f4405da92bcc0d6dda38445a7c6.
- [x] Second reading (signed 2026-12-27); owner card; merged.

## Second reading, 2026-12-27 (thread "Prove cited formal-group results in Lean")

Read at 4ebd4b3479: **signed.** All five theorems and what they import from this repository were compiled from source; they use only propext, Classical.choice, Quot.sound.

**frobenius-comultiplication-nakayama.** Part 5 and its proof are right. The counit laws are the two dual-basis identities, the second one at 1. The second module law expands f_i a by the first identity and sums over i by the second; the twist relation is not used. The exchange of names (Lean `F.f` is e on the page, `F.e` is f) agrees with `dual_left`, `dual_right`, with deltaFrob and with the dual bases of part 4.

**The other four**: every item has its conjunct with the hypotheses of the page. chen-signature-group-like: also the number of shuffles; the piecewise linear signature is taken for every list of segments, so the order of the Chen product does not matter. jackson-q-calculus-geometric-grid: the product rules are stated without the unit hypothesis, which is stronger; t₀ and r − 1 units make every denominator of part 1 a unit. hecke-algebra-of-flags: positions are numbered from 0 in Lean and from 1 on the page; finitely many flags is assumed instead of a finite lattice, which is weaker. tangent-cosimplicial-group: r and ν are given on points, which with the identity point gives the formulas of the page.
- 2026-12-27: signed by the second reader at 4ebd4b3479. PR #21052.

Merged as PR #21052 on 2026-12-28.
