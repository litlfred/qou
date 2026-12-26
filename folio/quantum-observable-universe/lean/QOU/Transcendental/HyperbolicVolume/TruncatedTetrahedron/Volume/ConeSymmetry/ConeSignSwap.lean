import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.ConeSymmetry.ConePerm

/-!
# Signed cones: symmetry and scaling: `coneSign_swap`

A step of `ConeSymmetry.lean`.

Archimedean step: T3 coneSign_swap
-/

set_option autoImplicit false

open MeasureTheory Set QOU.FluidDynamics

namespace QOU.HyperbolicVolume

theorem coneSign_swap (X : Fin 4 → ℝ × ℂ × ℝ) {i j : Fin 4} (hij : i ≠ j) (p : H3) :
    coneSign (X ∘ Equiv.swap i j) p = -coneSign X p := by
  rw [coneSign, coneSign, cone_perm, det4_perm, Equiv.Perm.sign_swap hij]
  simp [Left.sign_neg]

end QOU.HyperbolicVolume
