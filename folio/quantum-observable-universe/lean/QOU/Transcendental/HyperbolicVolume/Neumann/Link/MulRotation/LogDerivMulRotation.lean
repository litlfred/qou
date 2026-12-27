import QOU.Transcendental.HyperbolicVolume.Neumann.DivMixedField
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.AxisAngle
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.MulRotation.StarMulCircle

/-!
# `logDeriv_mul_rotation`

The logarithmic derivative.

Archimedean step: T1 logDeriv_mul_rotation
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

/-- `ε` is differentiable at `y`, with the logarithmic derivative `i/2 φ`. -/
def HasHalfAngle (ε : (Fin 3 → ℝ) → Circle) (y : Fin 3 → ℝ) (φ : Fin 3 → ℝ) : Prop :=
  DifferentiableAt ℝ (fun y => (ε y : ℂ)) y ∧ ∀ k, fderiv ℝ (fun y => (ε y : ℂ)) y (Pi.single k 1) = Complex.I / 2 * φ k * ε y

/-- **The logarithmic derivative.** -/
theorem logDeriv_mul_rotation {β : (Fin 3 → ℝ) → SL2C} {ε : (Fin 3 → ℝ) → Circle} {y : Fin 3 → ℝ} {φ : Fin 3 → ℝ}
    (hβ : ∀ i j, DifferentiableAt ℝ (fun q => β q i j) y) (hε : HasHalfAngle ε y φ) (k : Fin 3) :
    logDeriv (fun q => β q * rotation (ε q)) y k =
      ![logDeriv β y k 0 + Complex.I / 2 * φ k, star (ε y : ℂ) ^ 2 * logDeriv β y k 1, (ε y : ℂ) ^ 2 * logDeriv β y k 2] := by
  have h1 := hε.1.hasFDerivAt
  have h1' : HasFDerivAt (fun q => star (ε q : ℂ)) (Complex.conjCLE.toContinuousLinearMap.comp (fderiv ℝ (fun y => (ε y : ℂ)) y)) y :=
    Complex.conjCLE.toContinuousLinearMap.hasFDerivAt.comp y h1
  have h2 : ∀ i, partialDeriv (fun q => β q * rotation (ε q)) y k i 0 = partialDeriv β y k i 0 * ε y + β y i 0 * (Complex.I / 2 * φ k * ε y) := fun i => by
    have h3 : HasFDerivAt (fun q => (β q * rotation (ε q)) i 0) _ y := ((hβ i 0).hasFDerivAt.mul h1).congr_of_eventuallyEq
      (Eventually.of_forall fun q => (mul_rotation_entry _ _ i).1)
    rw [partialDeriv, h3.fderiv]
    simp only [ContinuousLinearMap.add_apply, ContinuousLinearMap.smul_apply, smul_eq_mul, hε.2 k, partialDeriv]
    ring
  have h2' : ∀ i, partialDeriv (fun q => β q * rotation (ε q)) y k i 1 =
      partialDeriv β y k i 1 * star (ε y : ℂ) - β y i 1 * (Complex.I / 2 * φ k * star (ε y : ℂ)) := fun i => by
    have h3 : HasFDerivAt (fun q => (β q * rotation (ε q)) i 1) _ y := ((hβ i 1).hasFDerivAt.mul h1').congr_of_eventuallyEq
      (Eventually.of_forall fun q => (mul_rotation_entry _ _ i).2)
    rw [partialDeriv, h3.fderiv]
    simp only [ContinuousLinearMap.add_apply, ContinuousLinearMap.smul_apply, smul_eq_mul, partialDeriv, ContinuousLinearMap.comp_apply, hε.2 k]
    simp
    rw [show (starRingEnd ℂ) (2 : ℂ) = 2 from map_ofNat _ 2]
    ring
  have hs := star_mul_circle (ε y)
  have hdet : β y 0 0 * β y 1 1 - β y 0 1 * β y 1 0 = 1 := sl_det (β y)
  have e0 := fun i => (mul_rotation_entry (β y) (ε y) i).1
  have e1 := fun i => (mul_rotation_entry (β y) (ε y) i).2
  funext m
  fin_cases m
  · show formH _ _ = formH _ _ + _
    simp only [formH, h2, e1]
    linear_combination (β y 1 1 * partialDeriv β y k 0 0 - β y 0 1 * partialDeriv β y k 1 0 + Complex.I / 2 * φ k) * hs +
      Complex.I / 2 * φ k * (star (ε y : ℂ) * ε y) * hdet
  · show formE _ _ = _ * formE _ _
    simp only [formE, h2', e1]
    ring
  · show formF _ _ = _ * formF _ _
    simp only [formF, h2, e0]
    ring

end QOU.HyperbolicVolume.Neumann
