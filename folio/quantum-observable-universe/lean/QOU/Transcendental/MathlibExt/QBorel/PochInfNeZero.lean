/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import QOU.Transcendental.MathlibExt.QEulerSeries

/-!
# The zeros of the infinite q-Pochhammer product

Archimedean step: T2 pochInf_ne_zero_of_forall
-/

set_option autoImplicit false

namespace MathlibExt.QBorel

open Filter Topology Finset MathlibExt.QEulerSeries QOU.Core.QGammaTower QOU.Core.QRothe

/-- `(z; q)_∞ ≠ 0` unless `z q^n = 1` for some `n ≥ 0`. -/
theorem pochInf_ne_zero_of_forall {q z : ℂ} (hq : ‖q‖ < 1) (h : ∀ n : ℕ, z * q ^ n ≠ 1) :
    pochInf q z ≠ 0 := by
  have h1 : ∀ N : ℕ, pochInf q (z * q ^ N) ≠ 0 → pochInf q z ≠ 0 := fun N => by
    induction N with
    | zero => simp
    | succ N ih =>
      refine fun h2 => ih ?_
      rw [pochInf_shift hq, mul_assoc, ← pow_succ]
      exact mul_ne_zero (sub_ne_zero.mpr (h N).symm) h2
  have h2 : Tendsto (fun N : ℕ => ‖z * q ^ N‖) atTop (𝓝 0) := by
    simpa using ((tendsto_pow_atTop_nhds_zero_of_norm_lt_one hq).const_mul z).norm
  obtain ⟨N, hN⟩ := (h2.eventually (gt_mem_nhds one_pos)).exists
  exact h1 N (pochInf_ne_zero hq hN)

end MathlibExt.QBorel
