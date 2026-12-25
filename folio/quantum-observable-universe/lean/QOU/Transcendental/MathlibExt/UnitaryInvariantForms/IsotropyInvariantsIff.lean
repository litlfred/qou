import Mathlib.Analysis.Calculus.Deriv.Prod
import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.Analysis.SpecialFunctions.Exponential
import QOU.Transcendental.MathlibExt.HermitianSquares

/-!
# Unitary invariant alternating forms, step 1 of 5: `isotropyInvariants_iff`

The overview is in `QOU.Transcendental.MathlibExt.UnitaryInvariantForms`.

Archimedean step: T3 `HermitianSquares.isotropyInvariants_iff`
-/

namespace MathlibExt.HermitianSquares

open Set SmoothForms

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A] [CompleteSpace A] {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F] {n : ℕ}

theorem isotropyInvariants_iff (α : Herm A [⋀^Fin n]→L[ℝ] F) :
    α ∈ (action A).isotropyInvariants (1 : Aˣ →* (F →L[ℝ] F)) n 1 ↔
      ∀ u : Aˣ, (u : A) * star (u : A) = 1 →
        ∀ v, α (fun i => sandwich (u : A) (star (u : A)) (v i)) = α v := by
  have h (u : Aˣ) (v : Fin n → Herm A) : (action A).transport (1 : Aˣ →* (F →L[ℝ] F)) u⁻¹ 1 α v =
      α (fun i => sandwich (u : A) (star (u : A)) (v i)) := by
    unfold SmoothAction.transport
    rw [show fderiv ℝ ((action A).act (u⁻¹)⁻¹) 1 = sandwich (u : A) (star (u : A)) from by
      rw [inv_inv]; exact ContinuousLinearMap.fderiv _]
    rfl
  constructor
  · intro hα u hu v
    have hu' : (action A).act u⁻¹ 1 = 1 := by
      have h₁ := (action A).act_inv_act u (x := 1) one_mem_squares
      rwa [(action_one_iff u).2 hu] at h₁
    rw [← h, hα u⁻¹ hu']
  · intro hα k hk
    have hk' : (action A).act k⁻¹ 1 = 1 := by
      have h₁ := (action A).act_inv_act k (x := 1) one_mem_squares
      rwa [hk] at h₁
    ext v
    have h₁ := h k⁻¹ v
    rw [inv_inv] at h₁
    rw [h₁]
    exact hα k⁻¹ ((action_one_iff _).1 hk') v

end MathlibExt.HermitianSquares
