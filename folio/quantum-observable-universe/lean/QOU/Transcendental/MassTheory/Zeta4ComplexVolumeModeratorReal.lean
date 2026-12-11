import QOU.Transcendental.MassTheory.Zeta4ComplexVolumeModeratorReal.SinhZeta4Rotation

/-
  `Complex.cosh` / `Complex.sinh` form of the `ζ₄` moderator, split out of
  `QOU.MassTheory.Zeta4ComplexVolumeModerator`: the rotation `η ↦ η + iπ/2`
  is the `exp` label of multiplication by `ζ₄` on `G_m`.  Same namespace,
  original names kept.

The earlier steps of this file are a chain of modules under `Zeta4ComplexVolumeModeratorReal/`, one
archimedean step each (issue #12834).

Archimedean step: T1 cosh_zeta4_rotation_sub_eq_zero
-/

namespace QOU.Mass.Zeta4ComplexVolumeModerator

/-- Subtracting the rotated hyperbolic sine term from the shifted hyperbolic cosine cancels to zero (`qou-f8rr`). -/
theorem cosh_zeta4_rotation_sub_eq_zero (z : ℂ) :
    Complex.cosh (z + (↑(Real.pi / 2) : ℂ) * Complex.I) - Complex.I * Complex.sinh z = 0 := by
  rw [cosh_zeta4_rotation z, sub_self]

end QOU.Mass.Zeta4ComplexVolumeModerator
