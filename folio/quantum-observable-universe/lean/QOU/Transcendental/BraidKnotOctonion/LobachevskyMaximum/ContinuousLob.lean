import QOU.Transcendental.BraidKnotOctonion.IdealTetrahedronVolumeConcavity
import QOU.Transcendental.BraidKnotOctonion.IdealTetrahedronVolumeConcavity.VolChartMaximiserUnique
import QOU.Transcendental.BraidKnotOctonion.Clausen

/-!
# `LobachevskyMaximum`, step 1 of 17: `continuous_Lob`

Split from `QOU.Transcendental.BraidKnotOctonion.LobachevskyMaximum` so that each module carries one archimedean step
(issue #12834). The file's overview is in `LobachevskyMaximum.lean`.

Archimedean step: T1 continuous_Lob
-/

namespace IdealTetrahedronConcavity

open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller Set

/-! ### Mathlib-gap fills for `Λ` -/

/-- **`Λ` is continuous**, inherited from `Cl₂`. -/
theorem continuous_Lob : Continuous Lob := by
  unfold Lob
  exact (QOU.Knot.continuous_Cl_2.comp (continuous_const.mul continuous_id)).div_const 2

end IdealTetrahedronConcavity
