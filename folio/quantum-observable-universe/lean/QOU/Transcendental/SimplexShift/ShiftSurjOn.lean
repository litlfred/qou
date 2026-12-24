/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.SimplexShift.ShiftMem
import QOU.Transcendental.SimplexShift.ShiftSurjective
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# Shifts of a simplex: a shift is onto

The overview is in `QOU.Transcendental.SimplexShift`.

Archimedean step: T3 `shift_surjOn`
-/

set_option autoImplicit false

namespace QOU.Archimedean.SimplexShift

open Finset

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- **The shift by an antisymmetric matrix is onto**: on the open face that contains the point, use
`shift_surjective`. -/
theorem shift_surjOn (S : ι → ι → ℝ) (hS : ∀ u v, S v u = -S u v) :
    Set.SurjOn (shift S) (stdSimplex ℝ ι) (stdSimplex ℝ ι) := by
  intro q hq
  let K : Finset ι := univ.filter fun v => q v ≠ 0
  have hK : ∀ v, v ∈ K ↔ q v ≠ 0 := fun v => by simp [K]
  have hne : Nonempty K := by
    by_contra hcon
    have h1 : ∑ v, q v = 0 := sum_eq_zero fun v _ => by
      by_contra hv; exact hcon ⟨⟨v, (hK v).2 hv⟩⟩
    rw [hq.2] at h1
    exact one_ne_zero h1
  obtain ⟨y, hy⟩ := shift_surjective (fun u v : K => S u v) (fun u v => hS u v) fun v => Real.log (q v)
  have hZ : 0 < ∑ u, Real.exp (y u) := sum_pos (fun u _ => Real.exp_pos (y u)) univ_nonempty
  let p : ι → ℝ := fun v => if h : v ∈ K then softmax y ⟨v, h⟩ else 0
  have hsum : ∀ f : ι → ℝ, ∑ v, f v * p v = ∑ v : K, f v * softmax y v := by
    intro f
    rw [← sum_subset (subset_univ K) fun v _ hv => by simp only [p, dif_neg hv, mul_zero], ← sum_attach K]
    exact sum_congr rfl fun v _ => by simp only [p, dif_pos v.2]
  have hp : p ∈ stdSimplex ℝ ι := by
    refine ⟨fun v => ?_, ?_⟩
    · by_cases h : v ∈ K
      · simp only [p, dif_pos h]; exact div_nonneg (Real.exp_pos _).le hZ.le
      · simp only [p, dif_neg h]; exact le_rfl
    · have h1 := hsum fun _ => 1
      simp only [one_mul] at h1
      rw [h1]; simp only [softmax]; rw [← sum_div, div_self hZ.ne']
  refine ⟨p, hp, ?_⟩
  have h1 : ∀ v, p v * factor S p v = q v * (∑ u, Real.exp (y u))⁻¹ := by
    intro v
    by_cases h : v ∈ K
    · have h2 := congrFun hy ⟨v, h⟩
      simp only at h2
      have hqv : 0 < q v := lt_of_le_of_ne (hq.1 v) (Ne.symm ((hK v).1 h))
      rw [factor, hsum fun u => S v u]
      simp only [p, dif_pos h]
      rw [softmax, div_mul_eq_mul_div, ← Real.exp_add, h2, Real.exp_log hqv, div_eq_mul_inv]
    · have h2 : q v = 0 := by by_contra hv; exact h ((hK v).2 hv)
      simp only [p, dif_neg h, h2, zero_mul]
  funext v
  rw [shift, h1]
  simp only [h1]
  rw [← sum_mul, hq.2, one_mul, mul_div_assoc, div_self (inv_pos.2 hZ).ne', mul_one]

end QOU.Archimedean.SimplexShift
