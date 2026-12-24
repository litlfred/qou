import QOU.Transcendental.MathlibExt.SurfaceStokes.Transport
import Mathlib.Analysis.ODE.Gronwall

/-!
# A growth bound for parallel transport

`‖U t‖ ≤ ‖1‖ exp M` when `‖X‖ ≤ M`, from Grönwall's inequality.

Step of `QOU.Transcendental.MathlibExt.SurfaceStokes`; bean qou-6ers.

Archimedean step: T3 IsTransport.norm_le
-/

set_option autoImplicit false

namespace SurfaceStokes

open Set Filter Topology

variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A]

local notation "I" => Icc (0 : ℝ) 1

/-- Growth bound, uniform in the coefficient. -/
theorem IsTransport.norm_le {X U : ℝ → A} (h : IsTransport X U) {M : ℝ}
    (hX : ∀ t ∈ I, ‖X t‖ ≤ M) : ∀ t ∈ I, ‖U t‖ ≤ ‖(1 : A)‖ * Real.exp M := by
  intro t ht
  have hM : 0 ≤ M := (norm_nonneg _).trans (hX t ht)
  have := norm_le_gronwallBound_of_norm_deriv_right_le (f := U) (f' := fun t => U t * X t)
    (δ := ‖(1 : A)‖) (K := M) (ε := 0) (a := 0) (b := 1) h.continuousOn
    (fun t ht => (h.2 t (Ico_subset_Icc_self ht)).mono_of_mem_nhdsWithin
      (Icc_mem_nhdsGE_of_mem ht)) (by rw [h.1])
    (fun t ht => by
      rw [add_zero, mul_comm]
      exact (norm_mul_le _ _).trans
        (mul_le_mul_of_nonneg_left (hX t (Ico_subset_Icc_self ht)) (norm_nonneg _))) t ht
  rw [gronwallBound_ε0, sub_zero] at this
  exact this.trans (mul_le_mul_of_nonneg_left
    (Real.exp_le_exp.2 (mul_le_of_le_one_right hM ht.2)) (norm_nonneg _))

end SurfaceStokes
