/-
Copyright (c) 2027 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Analysis.Calculus.Deriv.Pow
import QOU.FluidDynamics.ModalAdvectionDifference
import QOU.Transcendental.FluidDynamics.EnstrophyGronwall.EnstrophyLeAllTime

/-!
# A flow of finitely many modes has bounded enstrophy for all time

Archimedean step: T3 `flow_enstrophy_le` (integration of the energy and enstrophy inequalities)
-/

set_option autoImplicit false

namespace QOU.FluidDynamics.ModalFlow

open Finset ModalEstimates

variable {ι : Type*} [AddCommGroup ι]

/-- A flow of the modes in `F`: `v_m' = -B(v)_m - ν w_m² v_m`, and no mode outside `F`. -/
structure IsFlow (F : Finset ι) (c : ι → ι → ℝ) (w : ι → ℝ) (ν : ℝ) (v : ℝ → ι → ℝ) : Prop where
  supp : ∀ t, 0 ≤ t → ∀ k ∉ F, v t k = 0
  deriv : ∀ t, 0 ≤ t → ∀ m ∈ F,
    HasDerivAt (fun s => v s m) (-bil F c (v t) (v t) m - ν * (w m ^ 2 * v t m)) t

/-- **The enstrophy of a flow is bounded for all time**, if the advection does no work on the
velocity. The bound depends on the number of modes only through `S ≥ ∑ 1 / (1 + w_k²)`. -/
theorem flow_enstrophy_le [DecidableEq ι] {F : Finset ι} {c : ι → ι → ℝ} {w : ι → ℝ} {ν S : ℝ}
    {v : ℝ → ι → ℝ} (hν : 0 < ν) (hc : ∀ m k, |c m k| ≤ |w k|)
    (hS : ∑ k ∈ F, (1 + w k ^ 2)⁻¹ ≤ S) (hv : IsFlow F c w ν v)
    (hE : ∀ t, 0 ≤ t → ∑ m ∈ F, v t m * bil F c (v t) (v t) m = 0) {t : ℝ} (ht : 0 ≤ t) :
    ∑ k ∈ F, (w k * v t k) ^ 2
      ≤ max (∑ k ∈ F, (w k * v 0 k) ^ 2) ((∑ k ∈ F, v 0 k ^ 2) / (2 * ν)) *
        Real.exp (S * (∑ k ∈ F, v 0 k ^ 2) / (2 * ν)
          + S * (∑ k ∈ F, v 0 k ^ 2) / (4 * ν ^ 2)) := by
  have hS0 : 0 ≤ S := le_trans (sum_nonneg fun k _ => by positivity) hS
  refine EnstrophyGronwall.enstrophy_le_all_time (E := fun t => ∑ k ∈ F, v t k ^ 2)
    (Ω := fun t => ∑ k ∈ F, (w k * v t k) ^ 2)
    (E' := fun t => ∑ m ∈ F, 2 * v t m * (-bil F c (v t) (v t) m - ν * (w m ^ 2 * v t m)))
    (Ω' := fun t => ∑ m ∈ F, 2 * (w m ^ 2 * v t m)
      * (-bil F c (v t) (v t) m - ν * (w m ^ 2 * v t m))) hν hS0
    (fun _ _ => sum_nonneg fun _ _ => sq_nonneg _) (fun _ _ => sum_nonneg fun _ _ => sq_nonneg _)
    (fun t ht => ?_) (fun t ht => ?_) (fun t ht => ?_) (fun t ht => ?_) ht
  · refine HasDerivAt.fun_sum fun m hm => ?_
    simpa using (hv.deriv t ht m hm).fun_pow 2
  · refine HasDerivAt.fun_sum fun m hm => ?_
    convert ((hv.deriv t ht m hm).const_mul (w m)).fun_pow 2 using 1
    push_cast; ring
  · refine le_of_eq ?_
    have e : ∑ m ∈ F, 2 * v t m * (-bil F c (v t) (v t) m - ν * (w m ^ 2 * v t m))
        = -2 * ∑ m ∈ F, v t m * bil F c (v t) (v t) m
          - 2 * ν * ∑ m ∈ F, (w m * v t m) ^ 2 := by
      simp only [mul_sum, ← sum_sub_distrib]; exact sum_congr rfl fun m _ => by ring
    rw [e, hE t ht]; ring
  · have h := enstrophy_rate_le (F := F) (w := w) (i := fun k => (1 + w k ^ 2)⁻¹) (v := v t)
      (B := bil F c (v t) (v t)) (ν := ν) (μ := (2 * ν)⁻¹) (by positivity)
      (mul_inv_cancel₀ (by positivity)) (fun k => inv_mul_cancel₀ (by positivity))
      (hv.supp t ht) (fun m _ => abs_bil_le hc _ _ m)
    refine h.trans ?_
    have hE0 : 0 ≤ ∑ k ∈ F, v t k ^ 2 := sum_nonneg fun _ _ => sq_nonneg _
    have hO0 : 0 ≤ ∑ k ∈ F, (w k * v t k) ^ 2 := sum_nonneg fun _ _ => sq_nonneg _
    rw [div_eq_inv_mul]
    gcongr

end QOU.FluidDynamics.ModalFlow
