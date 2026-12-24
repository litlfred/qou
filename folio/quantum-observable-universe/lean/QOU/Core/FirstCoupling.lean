/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import QOU.Core.AmplitudeVariance

/-!
# The first coupling of the amplitude action: which vertices give `[2]/(8π)`

Bean `qou-amvo`. **Proposal, not a definition of the paper.** In `QOU.Core.AmplitudeVariance` the
two-loop conjecture asks `(N+2) u = H` with `H = [2]/(8π)`. Here `d` stands for `[2]` and `p` for `π`, and
`8 = b₁` is the number of harmonic one-forms on the genus-four surface.

* `total_coupling_iff`: with `N = b₁` the condition reads `p N (N+2) u = d`. The mode count cancels: it is
  the average over components in the definition of `α`. What is left is `d/p`.
* `contact_contraction`: a local vertex `¼ λ ∫ |A|⁴` on harmonic one-forms contracts at each point to
  `2 λ B²`, with `B` the sum of the squared lengths of the forms.
* `sq_sum_le_area`: `(∫ B)² ≤ Area · ∫ B²`, for finite weighted sums.
* `contact_not_universal`: no local vertex with one positive coupling gives `d/(π b₁)` at every genus.

The target `[2]/(8π)` is an assumed term of the formula and `u` is matched to it. Nothing here derives a coupling.
No measured value.
-/

set_option autoImplicit false

namespace QOU.Core.FirstCoupling

open Finset

/-- **The mode count cancels.** If `H = d/(N p)`, then `(N+2) u = H` says `p N (N+2) u = d`. -/
theorem total_coupling_iff {R : Type*} [CommRing R] {N u p d H : R}
    (hN : IsUnit (N * p)) (hH : N * p * H = d) :
    (N + 2) * u = H ↔ p * (N * (N + 2) * u) = d := by
  constructor
  · intro h
    linear_combination N * p * h + hH
  · intro h
    refine hN.mul_left_cancel ?_
    linear_combination h - hH

/-- **Contraction of a local quartic vertex.** Let `(xᵢ, yᵢ)` be the values at one point of an orthonormal
basis of harmonic one-forms. The Hodge star preserves the harmonic forms, so `∑ xᵢ² = ∑ yᵢ²` and
`∑ xᵢ yᵢ = 0`. The three pairings of `|A|⁴` then add up to `2 B²`, `B = ∑ (xᵢ² + yᵢ²)`. -/
theorem contact_contraction {R ι : Type*} [CommRing R] (s : Finset ι) (x y : ι → R)
    (hxy : ∑ i ∈ s, x i * y i = 0) (hsq : ∑ i ∈ s, x i ^ 2 = ∑ i ∈ s, y i ^ 2) :
    ∑ i ∈ s, ∑ k ∈ s, ((x i ^ 2 + y i ^ 2) * (x k ^ 2 + y k ^ 2) + 2 * (x i * x k + y i * y k) ^ 2) =
      2 * (∑ i ∈ s, (x i ^ 2 + y i ^ 2)) ^ 2 := by
  have h : ∑ i ∈ s, ∑ k ∈ s,
      ((x i ^ 2 + y i ^ 2) * (x k ^ 2 + y k ^ 2) + 2 * (x i * x k + y i * y k) ^ 2) =
      (∑ i ∈ s, (x i ^ 2 + y i ^ 2)) * (∑ k ∈ s, (x k ^ 2 + y k ^ 2))
        + 2 * ((∑ i ∈ s, x i ^ 2) * (∑ k ∈ s, x k ^ 2))
        + 4 * ((∑ i ∈ s, x i * y i) * (∑ k ∈ s, x k * y k))
        + 2 * ((∑ i ∈ s, y i ^ 2) * (∑ k ∈ s, y k ^ 2)) := by
    rw [sum_mul_sum, sum_mul_sum, sum_mul_sum, sum_mul_sum]
    simp only [mul_sum, ← sum_add_distrib]
    exact sum_congr rfl fun i _ => sum_congr rfl fun k _ => by ring
  rw [h, hxy, sum_add_distrib, hsq]
  ring

section Ordered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- `(∑ w B)² ≤ (∑ w) (∑ w B²)` for weights `w ≥ 0`: the finite form of `(∫ B)² ≤ Area · ∫ B²`. -/
theorem sq_sum_le_area {ι : Type*} (s : Finset ι) (w B : ι → R) (hw : ∀ i ∈ s, 0 ≤ w i) :
    (∑ i ∈ s, w i * B i) ^ 2 ≤ (∑ i ∈ s, w i) * ∑ i ∈ s, w i * B i ^ 2 :=
  sum_sq_le_sum_mul_sum_of_sq_eq_mul s hw (fun i hi => mul_nonneg (hw i hi) (sq_nonneg _))
    fun i _ => by ring

/-- **No universal local vertex.** At genus `g` a local vertex of strength `lam` gives the first coupling
`H = 2 lam I / (2g)`, `I = ∫ B²`, where `(2g)² ≤ Area · I` and `Area = 4 p (g − 1)`. If `H = d/(2 g p)`, then
`2 g lam < d`. So one `lam > 0` cannot serve every genus. -/
theorem contact_not_universal {p d lam I H g : R} (hl : 0 < lam) (hg : 1 < g)
    (hd : 0 < d) (harea : (2 * g) ^ 2 ≤ 4 * p * (g - 1) * I) (hvertex : 2 * g * H = 2 * lam * I)
    (hH : 2 * g * p * H = d) : 2 * g * lam < d := by
  have h₁ : d = 2 * lam * (p * I) := by linear_combination p * hvertex - hH
  have h₂ : 2 * lam * g ^ 2 ≤ (g - 1) * d := by
    have h := mul_le_mul_of_nonneg_left harea hl.le
    rw [h₁]
    linarith
  have hg0 : 0 < g := one_pos.trans hg
  refine lt_of_mul_lt_mul_left ?_ hg0.le
  linarith

end Ordered

end QOU.Core.FirstCoupling
