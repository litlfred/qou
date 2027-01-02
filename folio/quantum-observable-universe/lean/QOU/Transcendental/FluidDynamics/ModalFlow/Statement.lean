/-
Copyright (c) 2027 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.FluidDynamics.ModalFlow.Unique

/-!
# Flows of finitely many modes, in one statement

Archimedean step: T3 `modal_flow` (the all-time bound and uniqueness together)
-/

set_option autoImplicit false

namespace QOU.FluidDynamics.ModalFlow

open Finset ModalEstimates

variable {ι : Type*} [AddCommGroup ι] [DecidableEq ι]

/-- **Advection bound, all-time enstrophy bound and uniqueness** for flows of finitely many
modes. -/
theorem modal_flow {F : Finset ι} {c : ι → ι → ℝ} {w : ι → ℝ} (hc : ∀ m k, |c m k| ≤ |w k|) :
    (∀ v : ι → ℝ, (∀ k ∉ F, v k = 0) →
      ∑ m ∈ F, bil F c v v m ^ 2 ≤ (∑ k ∈ F, (1 + w k ^ 2)⁻¹)
        * (∑ k ∈ F, v k ^ 2 + ∑ k ∈ F, (w k * v k) ^ 2) * ∑ k ∈ F, (w k * v k) ^ 2) ∧
    (∀ (ν S : ℝ) (v : ℝ → ι → ℝ), 0 < ν → ∑ k ∈ F, (1 + w k ^ 2)⁻¹ ≤ S → IsFlow F c w ν v →
      (∀ t, 0 ≤ t → ∑ m ∈ F, v t m * bil F c (v t) (v t) m = 0) → ∀ t, 0 ≤ t →
      ∑ k ∈ F, (w k * v t k) ^ 2
        ≤ max (∑ k ∈ F, (w k * v 0 k) ^ 2) ((∑ k ∈ F, v 0 k ^ 2) / (2 * ν)) *
          Real.exp (S * (∑ k ∈ F, v 0 k ^ 2) / (2 * ν)
            + S * (∑ k ∈ F, v 0 k ^ 2) / (4 * ν ^ 2))) ∧
    ∀ (ν : ℝ) (u v : ℝ → ι → ℝ), 0 < ν → IsFlow F c w ν u → IsFlow F c w ν v →
      (∀ t, 0 ≤ t → ∑ m ∈ F, u t m * bil F c (u t) (u t) m = 0) →
      (∀ t, 0 ≤ t → ∑ m ∈ F, v t m * bil F c (v t) (v t) m = 0) →
      u 0 = v 0 → ∀ t, 0 ≤ t → u t = v t :=
  ⟨fun _ hv => advection_le (fun _ => inv_mul_cancel₀ (by positivity)) hv
      fun m _ => abs_bil_le hc _ _ m,
    fun _ _ _ hν hS hv hE _ ht => flow_enstrophy_le hν hc hS hv hE ht,
    fun _ _ _ hν hu hv hEu hEv h0 _ ht => flow_unique hν hc hu hv hEu hEv h0 ht⟩

end QOU.FluidDynamics.ModalFlow
