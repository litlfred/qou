/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import MathlibExt.AngleStructure.AngleForm
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Data.ZMod.Defs
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# The angles of a triangle increase with the logarithms of its sides

Let `a` and `b` be the angles of two Euclidean triangles. By the law of sines `log sin a_i` is the
logarithm of the `i`-th side, up to one constant for each triangle. If `a ≠ b` then

`∑ (a_i - b_i) (log sin a_i - log sin b_i) > 0`.

Move from `b` to `a` on a line, with velocity `d = a - b`, `∑ d_i = 0`. The derivative of
`∑ d_i log sin θ_i` is `∑ d_i² cot θ_i`. This quadratic form is positive definite on `∑ d_i = 0`
(`angleForm_definite`).

Archimedean step: T3 triangle_monotone (the mean value theorem).
-/

set_option autoImplicit false

namespace MathlibExt.AngleStructure

/-- For two triples of positive angles with sum `π`: if `∑ (a_i - b_i)(log sin a_i - log sin b_i) ≤ 0`
then the triples are equal. -/
theorem triangle_monotone {a b : ZMod 3 → ℝ} (ha : ∀ i, 0 < a i) (hb : ∀ i, 0 < b i)
    (hsa : ∑ i, a i = Real.pi) (hsb : ∑ i, b i = Real.pi)
    (h : ∑ i, (a i - b i) * (Real.log (Real.sin (a i)) - Real.log (Real.sin (b i))) ≤ 0) : a = b := by
  have h3 : ∀ g : ZMod 3 → ℝ, ∑ i, g i = g 0 + g 1 + g 2 := fun g => Fin.sum_univ_three _
  rw [h3] at hsa hsb h
  obtain ⟨d, hd⟩ : ∃ d : ZMod 3 → ℝ, d = fun i => a i - b i := ⟨_, rfl⟩
  let θ : ZMod 3 → ℝ → ℝ := fun i t => b i + t * d i
  have hθpos : ∀ i, ∀ t ∈ Set.Icc (0 : ℝ) 1, 0 < θ i t := fun i t ht => by
    have h1 : θ i t = (1 - t) * b i + t * a i := by simp only [θ, hd]; ring
    rw [h1]
    rcases ht.1.eq_or_lt with h0 | h0
    · rw [← h0]; simpa using hb i
    · have := mul_nonneg (sub_nonneg.mpr ht.2) (hb i).le
      have := mul_pos h0 (ha i)
      linarith
  have hsum : ∀ t, θ 0 t + θ 1 t + θ 2 t = Real.pi := fun t => by
    simp only [θ, hd]
    linear_combination (1 - t) * hsb + t * hsa
  have hsin : ∀ i, ∀ t ∈ Set.Icc (0 : ℝ) 1, 0 < Real.sin (θ i t) := fun i t ht => by
    refine Real.sin_pos_of_pos_of_lt_pi (hθpos i t ht) ?_
    have h0 := hθpos 0 t ht
    have h1 := hθpos 1 t ht
    have h2 := hθpos 2 t ht
    have h4 := hsum t
    have hi : ∀ i : ZMod 3, i = 0 ∨ i = 1 ∨ i = 2 := by decide
    rcases hi i with rfl | rfl | rfl <;> linarith
  let g : ℝ → ℝ := fun t => d 0 * Real.log (Real.sin (θ 0 t)) + d 1 * Real.log (Real.sin (θ 1 t))
    + d 2 * Real.log (Real.sin (θ 2 t))
  let g' : ℝ → ℝ := fun t => d 0 * (Real.cos (θ 0 t) * d 0 / Real.sin (θ 0 t))
    + d 1 * (Real.cos (θ 1 t) * d 1 / Real.sin (θ 1 t))
    + d 2 * (Real.cos (θ 2 t) * d 2 / Real.sin (θ 2 t))
  have hder : ∀ t ∈ Set.Icc (0 : ℝ) 1, HasDerivAt g (g' t) t := fun t ht => by
    have h1 : ∀ i, HasDerivAt (fun t => d i * Real.log (Real.sin (θ i t)))
        (d i * (Real.cos (θ i t) * d i / Real.sin (θ i t))) t := fun i => by
      have h2 : HasDerivAt (θ i) (d i) t :=
        (((hasDerivAt_id t).mul_const (d i)).const_add (b i)).congr_deriv (one_mul _)
      exact (h2.sin.log (hsin i t ht).ne').const_mul (d i)
    exact ((h1 0).add (h1 1)).add (h1 2)
  obtain ⟨t, ht, hmvt⟩ := exists_hasDerivAt_eq_slope g g' one_pos
    (fun t ht => (hder t ht).continuousAt.continuousWithinAt)
    fun t ht => hder t (Set.Ioo_subset_Icc_self ht)
  have htc := Set.Ioo_subset_Icc_self ht
  have hg : g 1 - g 0 ≤ 0 := by
    have e1 : ∀ i, θ i 1 = a i := fun i => by simp only [θ, hd]; ring
    have e0 : ∀ i, θ i 0 = b i := fun i => by simp only [θ]; ring
    simp only [g, e1, e0, hd]
    linarith
  rw [sub_zero, div_one] at hmvt
  -- the quadratic form
  have hs0 := hsin 0 t htc
  have hs1 := hsin 1 t htc
  have hs2 := hsin 2 t htc
  have hd2 : d 2 = -(d 0 + d 1) := by simp only [hd]; linarith
  have hθ2 : θ 2 t = Real.pi - (θ 0 t + θ 1 t) := by linarith [hsum t]
  have es : Real.sin (θ 2 t) = Real.sin (θ 0 t) * Real.cos (θ 1 t)
      + Real.cos (θ 0 t) * Real.sin (θ 1 t) := by rw [hθ2, Real.sin_pi_sub, Real.sin_add]
  have ec : Real.cos (θ 2 t) = Real.sin (θ 0 t) * Real.sin (θ 1 t)
      - Real.cos (θ 0 t) * Real.cos (θ 1 t) := by rw [hθ2, Real.cos_pi_sub, Real.cos_add]; ring
  have hle : d 0 ^ 2 * (Real.cos (θ 0 t) * Real.sin (θ 1 t) * Real.sin (θ 2 t))
      + d 1 ^ 2 * (Real.cos (θ 1 t) * Real.sin (θ 0 t) * Real.sin (θ 2 t))
      + (d 0 + d 1) ^ 2 * (Real.cos (θ 2 t) * Real.sin (θ 0 t) * Real.sin (θ 1 t)) ≤ 0 := by
    have h1 : d 0 ^ 2 * (Real.cos (θ 0 t) * Real.sin (θ 1 t) * Real.sin (θ 2 t))
        + d 1 ^ 2 * (Real.cos (θ 1 t) * Real.sin (θ 0 t) * Real.sin (θ 2 t))
        + (d 0 + d 1) ^ 2 * (Real.cos (θ 2 t) * Real.sin (θ 0 t) * Real.sin (θ 1 t))
        = g' t * (Real.sin (θ 0 t) * Real.sin (θ 1 t) * Real.sin (θ 2 t)) := by
      simp only [g', hd2]
      clear_value θ
      field_simp
    rw [h1, hmvt]
    exact mul_nonpos_of_nonpos_of_nonneg hg (mul_pos (mul_pos hs0 hs1) hs2).le
  obtain ⟨h00, h11⟩ := angleForm_definite hs0 hs1 hs2 es ec hle
  have h22 : d 2 = 0 := by rw [hd2, h00, h11, add_zero, neg_zero]
  funext i
  have hi : ∀ i : ZMod 3, i = 0 ∨ i = 1 ∨ i = 2 := by decide
  have hdi : d i = 0 := by rcases hi i with rfl | rfl | rfl <;> assumption
  rw [hd] at hdi
  exact sub_eq_zero.mp hdi

end MathlibExt.AngleStructure
