---
# qou-l6k7
$schema: bean/1.0.0
title: 'Gist §2.1: Formalize discrete congruence Noether ladder via two-sided Groebner idealizers over [CommRing R]'
status: completed
type: task
priority: normal
tags:
    - noether
    - groebner
    - lean
created_at: 2026-12-08T14:04:39Z
updated_at: 2026-12-27T10:55:00Z
parent: qou-o9iw
---

From Gist `35e9fe5c41880fc549b66e553a6bc00b` §2.1. Generalize Hattori–Takesue (1991, DOI `10.1016/0167-2789(91)90130-2`) and Boykett (`arXiv:nlin/0312003`) discrete congruence conservation laws to non-commutative algebra towers over `[CommRing R]`: prove the idealizer quotient `N(I_L; T) = {J in A : T J - J T in I_L} / I_L` is a subalgebra closed under products and Lie brackets, admits natural emergent-invariant maps across ideal inclusions `I_{L-1} subseteq I_L`, and recovers dual-number `R_0[eps]/(eps^2)` derivation Noether conservation.

## 2026-12-15 — literature check (PR #14568)
The DOI given above for Hattori-Takesue, 10.1016/0167-2789(91)90130-2, resolves on Crossref to a different paper (Cenys, Lasiene, Pyragas, Physica D 52, 332-337). The correct citation is Physica D 49 (1991) 295-322, added as `hattori-takesue1991` without a DOI. `boykett2003` was added too.

## 2026-12-19 proved (thread "Close Lean backing gaps and formalise gists")

`QOU/Core/IdealizerNoetherLadder.lean` (local commit 4aac05fdbb; PR after #15878 merges). Over any ring `A` (not necessarily commutative), `T ∈ A`, two-sided ideal `I`:
- `idealizer I T = {J : TJ − JT ∈ I}` is a `Subring` (closed under products); `commutator_mem` (closed under brackets); `le_idealizer` (contains I).
- `mem_idealizer_iff_commute`: J ∈ N(I;T) iff [J] commutes with [T] in `A ⧸ I` (ring congruence quotient), so N(I;T)/I is the centraliser of [T] in A/I.
- `idealizer_mono`: I ≤ I' ⇒ N(I;T) ≤ N(I';T), the emergent-invariant maps across the ladder; `mem_idealizer_bot`: at ⊥ it is the commutant.
- `dual_commute_iff`: in first-order pairs a + εb (ε² = 0), exact conservation is [t₀,j₀] = 0 plus the first-order Noether condition [t₀,j₁] + [t₁,j₀] = 0.
lean-direct exit 0; axioms ⊆ {propext, Quot.sound}. Not done: the dual-number pairs are a bare multiplication, not linked to a `DualNumber` ring instance with ideal (ε) inside the idealizer API (would need T3 Module tokens). Stays open until merged.

## 2026-12-26 — PR #19589 opened (issue #19588)
Idealizer ladder rebased onto main caaea93255 as 3ca38ededa; strangler, nonexact-compute and KG checks clean; handed to the merge steward. The DualNumber link stays open.

## 2026-12-27 — completed (thread "Close Lean backing gaps and formalise gists")
PR #20040 merged 2026-12-26: `dualNumber_mul_eq` and `dualNumber_commute_iff` identify the first-order pairs with Mathlib's `DualNumber A`, closing the open DualNumber item. With #19589 (idealizer ladder) merged, every item in this bean is on main. No conjecture involved.
