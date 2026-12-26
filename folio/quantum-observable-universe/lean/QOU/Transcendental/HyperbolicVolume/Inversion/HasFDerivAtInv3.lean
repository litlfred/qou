import QOU.Transcendental.HyperbolicVolume.Inversion.Inv3Eq

set_option autoImplicit false

/-!
# The inversion of H³: `hasFDerivAt_inv3`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Inversion`.

Archimedean step: T3 `hasFDerivAt_inv3`
-/

open MeasureTheory Set

namespace QOU.HyperbolicVolume

/-- The derivative of the inversion, in Euclidean coordinates. -/
noncomputable def invD (p : ℂ × ℝ) : E3 →L[ℝ] E3 :=
  (1 / dist (toE3 p) 0) ^ 2 • ((ℝ ∙ (toE3 p - 0))ᗮ.reflection : E3 →L[ℝ] E3)

theorem hasFDerivAt_inv3 {p : ℂ × ℝ} (hp : p ≠ 0) :
    HasFDerivAt inv3 ((toE3.symm : E3 →L[ℝ] ℂ × ℝ) ∘L invD p ∘L (toE3 : ℂ × ℝ →L[ℝ] E3)) p := by
  have hx : toE3 p ≠ 0 := fun h => hp (toE3.injective (by rw [h, map_zero]))
  have e : inv3 = fun q => toE3.symm (EuclideanGeometry.inversion 0 1 (toE3 q)) := funext inv3_eq
  rw [e]
  exact toE3.symm.hasFDerivAt.comp p
    ((EuclideanGeometry.hasFDerivAt_inversion (c := (0 : E3)) (R := 1) hx).comp p
      toE3.hasFDerivAt)

end QOU.HyperbolicVolume
