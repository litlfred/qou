import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.ConeSign
import QOU.Core.HyperbolicVolume.Det4Perm

/-!
# Signed cones: symmetry and scaling: `coneSign_eq_zero`

A step of `ConeSymmetry.lean`.

Archimedean step: T3 coneSign_eq_zero
-/

set_option autoImplicit false

open MeasureTheory Set QOU.FluidDynamics

namespace QOU.HyperbolicVolume

theorem coneSign_eq_zero {X : Fin 4 → ℝ × ℂ × ℝ} (h : det4 X = 0) (p : H3) :
    coneSign X p = 0 := by rw [coneSign, h, sign_zero]; simp

end QOU.HyperbolicVolume
