import QOU.Transcendental.MathlibExt.SmoothingAdjoint
import QOU.Transcendental.MathlibExt.InvariantWeights

/-!
# The Lie algebra action on smoothed vectors, step 1 of 3: `continuous_lieHom_apply`

The overview is in `QOU.Transcendental.MathlibExt.SmoothingDerivative`.

Archimedean step: T3 `SmoothVectors.continuous_lieHom_apply`
-/

namespace MathlibExt.SmoothVectors

open Set Function MeasureTheory Filter EquivariantDecomposition
open scoped ContDiff Topology InnerProductSpace

variable {A H : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [NormedAddCommGroup H]
  [InnerProductSpace ℝ H] {π : Aˣ →* (H →L[ℝ] H)}

/-- The Lie algebra action on the orbit of a smooth vector is continuous. -/
theorem continuous_lieHom_apply (x : A) (v : smoothVectors π) :
    Continuous fun g : Aˣ => (lieHom π x (restrict π g v) : H) := by
  have h (g : Aˣ) : (lieHom π x (restrict π g v) : H) = fderiv ℝ (orbit π v.1) g (x * g) := by
    have h₁ : x = conj g (↑g⁻¹ * x * g) := by
      change x = g * (↑g⁻¹ * x * g) * ↑g⁻¹
      rw [mul_assoc (↑g⁻¹ : A), Units.mul_inv_cancel_left, Units.mul_inv_cancel_right]
    conv_lhs => rw [h₁, lieHom_conj_apply]
    change π g (fderiv ℝ (orbit π v.1) 1 _) = _
    rw [← fderiv_orbit_mul v.2, mul_assoc (↑g⁻¹ : A), Units.mul_inv_cancel_left]
  refine Continuous.congr ?_ fun g => (h g).symm
  have h₂ : ContinuousOn (fun y : A => fderiv ℝ (orbit π v.1) y (x * y)) {y | IsUnit y} :=
    (contDiffOn_fderiv_orbit v.2).continuousOn.clm_apply
      (continuous_const.mul continuous_id).continuousOn
  exact h₂.comp_continuous Units.continuous_val fun g => g.isUnit

end MathlibExt.SmoothVectors
