import Mathlib.Tactic
import QOU.Transcendental.MassTheory.ComplexVolumeZeta4Partner
import QOU.Core.QbetaFmapPowerClassPrune

/-!
# `QbetaFmapPowerClassPrune`, step 1 of 3: `exp_isEigen`

Split from `QOU.Transcendental.MassTheory.QbetaFmapPowerClassPrune` so that each module carries one archimedean step
(issue #12834). The file's overview is in `QbetaFmapPowerClassPrune.lean`.

Archimedean step: T1 exp_isEigen
-/

namespace QOU.Mass.QbetaFmapPowerClassPrune

variable {X : Type*} {R : Type*} [CommRing R]

open QOU.Mass.ComplexVolumeZeta4Partner

/-- `Complex.exp` is a `zeta4Rot`-eigenfunction with eigenvalue `i` (repackaging
`exp_zeta4_eigen`). -/
theorem exp_isEigen : IsEigen zeta4Rot Complex.I Complex.exp := fun z => exp_zeta4_eigen z

end QOU.Mass.QbetaFmapPowerClassPrune
