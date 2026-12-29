import QOU.Transcendental.HyperbolicVolume.Neumann.DivMixedField
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.AxisAngle
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.MulRotation.MixedMulRotation

/-!
# The logarithmic derivative of a frame that turns around an axis

`β` is a smooth map to `SL(2, ℂ)` and `ε` is half of the angle around the first axis. The formulas compare `β · rotation ε` with `β`.

Archimedean step: T3 density_mul_rotation
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

/-- The density of `β · rotation ε`. -/
theorem density_mul_rotation {β : (Fin 3 → ℝ) → SL2C} {ε : (Fin 3 → ℝ) → Circle} {y : Fin 3 → ℝ} {φ : Fin 3 → ℝ}
    (hβ : ∀ i j, DifferentiableAt ℝ (fun q => β q i j) y) (hε : HasHalfAngle ε y φ) :
    density (fun q => β q * rotation (ε q)) y = density β y + Complex.I / 2 *
      (φ 0 * (logDeriv β y 1 1 * logDeriv β y 2 2 - logDeriv β y 1 2 * logDeriv β y 2 1) -
        φ 1 * (logDeriv β y 0 1 * logDeriv β y 2 2 - logDeriv β y 0 2 * logDeriv β y 2 1) +
          φ 2 * (logDeriv β y 0 1 * logDeriv β y 1 2 - logDeriv β y 0 2 * logDeriv β y 1 1)) := by
  have hs := star_mul_circle (ε y)
  have hs2 : star (ε y : ℂ) ^ 2 * (ε y : ℂ) ^ 2 = 1 := by rw [← mul_pow, hs, one_pow]
  rw [density_eq_tri, density_eq_tri]
  simp only [logDeriv_mul_rotation hβ hε, tri, vec_zero, vec_one, vec_two]
  linear_combination ((logDeriv β y 0 0 + Complex.I / 2 * φ 0) * (logDeriv β y 1 1 * logDeriv β y 2 2 - logDeriv β y 1 2 * logDeriv β y 2 1) -
    (logDeriv β y 1 0 + Complex.I / 2 * φ 1) * (logDeriv β y 0 1 * logDeriv β y 2 2 - logDeriv β y 0 2 * logDeriv β y 2 1) +
      (logDeriv β y 2 0 + Complex.I / 2 * φ 2) * (logDeriv β y 0 1 * logDeriv β y 1 2 - logDeriv β y 0 2 * logDeriv β y 1 1)) * hs2

end QOU.HyperbolicVolume.Neumann
