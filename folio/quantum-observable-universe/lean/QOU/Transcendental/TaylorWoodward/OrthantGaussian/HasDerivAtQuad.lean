/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.OrthantGaussian.HasDerivAtInsertNth

set_option autoImplicit false

/-!
# Gaussian integrals over the positive orthant: `hasDerivAt_quad`
-/

namespace MathlibExt.OrthantGaussian

open MeasureTheory Set Filter Topology

noncomputable section

variable {n : ℕ} {C : Fin n → Fin n → ℝ} {s : Fin n → ℝ}

section parts

variable {C : Fin (n + 1) → Fin (n + 1) → ℝ} {k : Fin (n + 1)}

theorem hasDerivAt_quad (h : Unital C) (k : Fin (n + 1)) (y : Fin n → ℝ) (t : ℝ) :
    HasDerivAt (fun t : ℝ => quad C (k.insertNth t y)) (2 * ∑ i, C k i * (k.insertNth t y : Fin (n + 1) → ℝ) i) t := by
  set u : Fin (n + 1) → ℝ := k.insertNth t y with hu
  have d : HasDerivAt (fun t : ℝ => quad C (k.insertNth t y))
      (∑ i, ∑ j, C i j * ((if i = k then 1 else 0) * u j + u i * (if j = k then 1 else 0))) t := by
    unfold quad
    refine HasDerivAt.fun_sum fun i _ => HasDerivAt.fun_sum fun j _ => ?_
    exact ((hasDerivAt_insertNth k i y t).mul (hasDerivAt_insertNth k j y t)).const_mul _
  refine d.congr_deriv ?_
  simp only [mul_add, Finset.sum_add_distrib]
  have e1 : ∑ i, ∑ j, C i j * ((if i = k then 1 else 0) * u j) = ∑ i, C k i * u i := by
    rw [Finset.sum_eq_single k (fun i _ hi => by simp [hi]) (by simp)]; simp
  have e2 : ∑ i, ∑ j, C i j * (u i * (if j = k then 1 else 0)) = ∑ i, C k i * u i := by
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [Finset.sum_eq_single k (fun j _ hj => by simp [hj]) (by simp), h.symm i k]; simp
  rw [e1, e2]; ring

end parts

end

end MathlibExt.OrthantGaussian
