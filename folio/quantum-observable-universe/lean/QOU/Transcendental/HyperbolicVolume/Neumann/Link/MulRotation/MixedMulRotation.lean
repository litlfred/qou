import QOU.Transcendental.HyperbolicVolume.Neumann.DivMixedField
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.AxisAngle
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.MulRotation.LogDerivMulRotation

/-!
# `mixed_mul_rotation`

The mixed form of `β · rotation ε` and `g · rotation ε`.

Archimedean step: T1 mixed_mul_rotation
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

/-- The mixed form of `β · rotation ε` and `g · rotation ε`. -/
theorem mixed_mul_rotation {β g : (Fin 3 → ℝ) → SL2C} {ε : (Fin 3 → ℝ) → Circle} {y : Fin 3 → ℝ} {φ : Fin 3 → ℝ}
    (hβ : ∀ i j, DifferentiableAt ℝ (fun q => β q i j) y) (hg : ∀ i j, DifferentiableAt ℝ (fun q => g q i j) y) (hε : HasHalfAngle ε y φ)
    (k l : Fin 3) : mixed (fun q => β q * rotation (ε q)) (fun q => g q * rotation (ε q)) k l y = mixed β g k l y +
      Complex.I * (φ l * (logDeriv β y k 0 - logDeriv g y k 0) - φ k * (logDeriv β y l 0 - logDeriv g y l 0)) := by
  have hs := star_mul_circle (ε y)
  have hs2 : star (ε y : ℂ) ^ 2 * (ε y : ℂ) ^ 2 = 1 := by rw [← mul_pow, hs, one_pow]
  simp only [mixed, logDeriv_mul_rotation hβ hε, logDeriv_mul_rotation hg hε, tr, vec_zero, vec_one, vec_two]
  linear_combination (logDeriv β y k 1 * logDeriv g y l 2 + logDeriv β y k 2 * logDeriv g y l 1 - logDeriv β y l 1 * logDeriv g y k 2 -
    logDeriv β y l 2 * logDeriv g y k 1) * hs2

end QOU.HyperbolicVolume.Neumann
