---
# qou-elvg
$schema: bean/1.0.0
title: "One Lean theorem stating every item: five pages (invariant trace field, Garoufalidis-Wheeler, figure-eight Wronskian, Lambda-Sigma, infinitesimals)"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T04:16:00Z
updated_at: 2026-12-28T04:16:00Z
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue #21174. Pages shape-field-is-invariant-trace-field, garoufalidis-wheeler-modularity-on-generators, ggm-figure-eight-wronskian-all-indices, lambda-sigma-diquark-commutant-and-borromean-ratio, infinitesimal-relaxations-collapse.

## Done when
- [ ] Each page has one Lean theorem that states all of its items, over an ordered commutative ring where the statement allows it.
- [ ] Second reading (signed 2026-12-28 at 974dfd6c15, on two clauses); owner card; merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at 974dfd6c15: the six pages against their theorems, with the definitions used. The four files and the files that import them compile (except the index QOU.lean); axioms propext, Classical.choice, Quot.sound at most. Signed on two clauses. Proofs for both, compiled with the same axioms, are in the project files as second-readings/mirror-linear-trace-levels-and-finite-sums.lean.

**Clause 1: garside-amphichirality-and-strong-cp-vanishing.** Item 2 calls the mirror map an algebra isomorphism. The theorem states that it is multiplicative, bijective and right on the generators, but not that it is additive and R-linear (`mirrorIso_linear`). Items 3 and 4 use the traces of level 2 and 3 of item 2, while the theorem uses the separate definitions `ocneanuTrace2Cleared` and `ocneanuTrace3Cleared`. Please add that these are `ocneanuTraceLevelNCleared` at N = 2 and N = 3 (`trace_level_two_three`; N = 3 needs q q⁻¹ = 1).

**Clause 2: figure-eight-index-stokes-entry, item (b).** L_i is an infinite sum, and in Lean a sum with infinitely many non-zero terms is 0. The theorem states finiteness only for the sum in (a). Please add it for every L_i (`finite_support_L`, from `tt_fin`).

Checked closely, figure-eight-constant-from-index (c): with J(m,e) = Σ_c I(m−c, m+e−c) I(e−c, −c), the first sum is [t⁰] of Σ_e J(0,e), and in the second the exponent −1−e is the right one for [t⁰] of t Σ_e t^e J(1,e). Both sums over (e,c) are stated to be finite for every power of t. The values 1 and −1 and the four matrix entries in (d) agree with the page.
Triality, degree and block product: every item is stated, and the exponents agree.

**Clauses settled, read at e6a1bb023a.** The Garside theorem states that the mirror map is additive, R-linear and unital, and that the two explicit traces are those of level 2 and 3. The Stokes-entry theorem states that every L_i has finitely many terms for each power of q. Both files compile; axioms propext, Classical.choice, Quot.sound. No other page or Lean text of this work has changed since 974dfd6c15.
