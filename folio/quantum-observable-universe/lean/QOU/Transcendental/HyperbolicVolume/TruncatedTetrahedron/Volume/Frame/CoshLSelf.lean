import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Frame.Defs

/-!
# A tetrahedron with given angles: `coshL_self`

A step of `Frame.lean`.

Archimedean step: T3 coshL_self
-/

set_option autoImplicit false

open QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

variable {x : Fin 6 → ℝ}

theorem coshL_self (h : ∀ i, gcof x i i < 0) (hD : gdet x < 0) (i : Fin 4) : coshL x i i = -1 := by
  have hN : vnorm x i * vnorm x i = gcof x i i * gdet x :=
    Real.mul_self_sqrt (mul_nonneg_of_nonpos_of_nonpos (h i).le hD.le)
  rw [coshL, hN, div_eq_iff (mul_pos_of_neg_of_neg (h i) hD).ne']; ring

end QOU.HyperbolicVolume.TruncatedTetrahedron
