/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannHurwitzHolomorphic.GenusFormula
import MathlibExt.SixBranchPoints

set_option autoImplicit false

/-!
# Covers of degree four of a surface of genus zero by a surface of genus four

`degree_four_cover`: let `π : X → Y` be a holomorphic map of degree `4` from a compact Riemann surface of genus `4` to one of genus `0`. The
ramification over a point `y` is `R y = ∑ (e_x - 1) = 4 - #π⁻¹(y)`, and `R y` is `1, 2` or `3` at a branch point. The total is `14`, so
there are between `5` and `14` branch points. For six branch points the numbers of points with `R = 1, 2, 3` are `(0, 4, 2)`, `(1, 2, 3)` or
`(2, 0, 4)`.

*Proof.* The formula of Riemann and Hurwitz gives `6 = 4 · (-2) + ∑ R y`. The rest is counting: `b ≤ 14 ≤ 3 b`, and for `b = 6` the
equations `n₁ + n₂ + n₃ = 6` and `n₁ + 2 n₂ + 3 n₃ = 14` have three solutions in natural numbers. ∎

Archimedean step: T3 `degree_four_cover`
-/

namespace MathlibExt.RiemannHurwitzHolomorphic

open Set Topology Manifold ContDiff
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

theorem degree_four_cover {X Y : CompactRiemannSurface} (hX : genus X = 4) (hY : genus Y = 0) {π : X.X → Y.X}
    (hπ : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) π) (hd : ∀ y, ∑ᶠ x ∈ π ⁻¹' {y}, mult π x = 4) :
    ∃ (B : Finset Y.X) (R : Y.X → ℕ), (∀ y, y ∈ B ↔ ∃ x, π x = y ∧ mult π x ≠ 1) ∧ (∀ x, 1 ≤ mult π x) ∧
      (∀ y, R y = ∑ᶠ x ∈ π ⁻¹' {y}, (mult π x - 1) ∧ (π ⁻¹' {y}).Finite ∧ R y + (π ⁻¹' {y}).ncard = 4) ∧
      (∀ y ∈ B, 1 ≤ R y ∧ R y ≤ 3) ∧ ∑ y ∈ B, R y = 14 ∧ 5 ≤ B.card ∧ B.card ≤ 14 ∧
      (B.card = 6 → ((B.filter fun y => R y = 1).card, (B.filter fun y => R y = 2).card, (B.filter fun y => R y = 3).card) ∈
        ({(0, 4, 2), (1, 2, 3), (2, 0, 4)} : Finset (ℕ × ℕ × ℕ))) := by
  obtain ⟨x₀⟩ : Nonempty X.X := inferInstance
  have hne : ∃ a b, π a ≠ π b := by
    by_contra hc
    push_neg at hc
    -- the multiplicities of a constant map are zero
    have h0 : ∀ x, mult π x = 0 := fun x => by
      have : coord π x = 0 := funext fun z => sub_eq_zero.2 (by rw [hc ((chartAt ℂ x).symm z) x])
      rw [mult, this]
      have h : analyticOrderAt (0 : ℂ → ℂ) (chartAt ℂ x x) = ⊤ := analyticOrderAt_eq_top.2 (Filter.Eventually.of_forall fun z => rfl)
      rw [analyticOrderNatAt, h, ENat.toNat_top]
    have := hd (π x₀)
    simp [h0] at this
  obtain ⟨d, h1, h2, h3, h4, h5⟩ := genus_formula hπ hne
  obtain rfl : d = 4 := (h2 (π x₀)).2.symm.trans (hd _)
  have h6 : ∑ᶠ x, (mult π x - 1) = 14 := by
    rw [hX, hY] at h5
    push_cast at h5
    omega
  let S := h4.toFinset
  have hS : ∀ x, x ∈ S ↔ mult π x ≠ 1 := fun x => by
    rw [Set.Finite.mem_toFinset, Function.mem_support]
    have := h3 x
    omega
  have hR : ∀ y, (∑ x ∈ (h2 y).1.toFinset, (mult π x - 1)) + (π ⁻¹' {y}).ncard = 4 := fun y => by
    rw [Set.ncard_eq_toFinset_card _ (h2 y).1, Finset.card_eq_sum_ones, ← Finset.sum_add_distrib]
    refine Eq.trans ?_ ((finsum_mem_eq_finite_toFinset_sum _ (h2 y).1).symm.trans (h2 y).2)
    exact Finset.sum_congr rfl fun x _ => Nat.sub_add_cancel (Nat.pos_of_ne_zero (h3 x))
  let B := (h4.image π).toFinset
  have hB : ∀ y, y ∈ B ↔ ∃ x, π x = y ∧ mult π x ≠ 1 := fun y => by
    simp only [B, Set.Finite.mem_toFinset, Set.mem_image, ← hS, S, and_comm]
  have hB1 : ∀ y ∈ B, 1 ≤ ∑ x ∈ (h2 y).1.toFinset, (mult π x - 1) ∧ ∑ x ∈ (h2 y).1.toFinset, (mult π x - 1) ≤ 3 := fun y hy => by
    obtain ⟨x, rfl, hx⟩ := (hB y).1 hy
    have hm : x ∈ (h2 (π x)).1.toFinset := (Set.Finite.mem_toFinset _).2 rfl
    refine ⟨le_trans ?_ (Finset.single_le_sum (f := fun x => mult π x - 1) (fun _ _ => Nat.zero_le _) hm), ?_⟩
    · have := h3 x
      show 1 ≤ mult π x - 1
      omega
    · have h7 : 0 < (π ⁻¹' {π x}).ncard := (Set.ncard_pos (h2 _).1).2 ⟨x, rfl⟩
      have := hR (π x)
      omega
  have h14 : ∑ y ∈ B, ∑ x ∈ (h2 y).1.toFinset, (mult π x - 1) = 14 := by
    refine Eq.trans (Finset.sum_congr rfl fun y _ => (finsum_mem_eq_finite_toFinset_sum _ (h2 y).1).symm) ?_
    rw [← h6, ← finsum_mem_univ fun x => mult π x - 1, ← finsum_mem_coe_finset, ← finsum_mem_biUnion
      (fun y _ y' _ hy => Set.disjoint_left.2 fun x hx hx' => hy (hx.symm.trans hx')) B.finite_toSet fun y _ => (h2 y).1]
    refine finsum_mem_inter_support_eq' _ _ _ fun x hx => iff_of_true ?_ (Set.mem_univ x)
    have h7 : π x ∈ B := (hB _).2 ⟨x, rfl, (hS x).1 ((Set.Finite.mem_toFinset _).2 hx)⟩
    exact Set.mem_biUnion h7 rfl
  refine ⟨B, fun y => ∑ x ∈ (h2 y).1.toFinset, (mult π x - 1), hB, fun x => Nat.pos_of_ne_zero (h3 x), fun y =>
    ⟨(finsum_mem_eq_finite_toFinset_sum _ (h2 y).1).symm, (h2 y).1, hR y⟩, hB1, h14, ?_, ?_, fun h6 => ?_⟩
  · have := Finset.sum_le_card_nsmul _ _ 3 fun y hy => (hB1 y hy).2
    rw [h14, smul_eq_mul] at this
    omega
  · have := Finset.card_nsmul_le_sum _ _ 1 fun y hy => (hB1 y hy).1
    rwa [h14, smul_eq_mul, mul_one] at this
  · exact MathlibExt.SixBranchPoints.six_branch_points _ _ hB1 h14 h6

end MathlibExt.RiemannHurwitzHolomorphic
