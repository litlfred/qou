import QOU.Transcendental.BraidKnotOctonion.KeystoneLRAmplitudeReal.ColoredModulusPhiNode
import BraidKnotOctonion.KeystoneLRModulusFold
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# `KeystoneLRAmplitudeReal`, step 10 of 11: `phi_node_is_qi_two`

Split from `QOU.Transcendental.BraidKnotOctonion.KeystoneLRAmplitudeReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 phi_node_is_qi_two
-/

namespace QOU.BraidKnot.KeystoneLRAmplitudeReal
open Real

/-- The `φ`-node quantum dimension is the companion's Chebyshev fold value
`qi φ 2 = φ`: the `((1+√5)/2)` in `colored_modulus_phi_node` is exactly the
mark-2 quantum integer at the first fold. -/
theorem phi_node_is_qi_two :
    KeystoneLRModulusFold.qi ((1 + Real.sqrt 5) / 2) 2 = (1 + Real.sqrt 5) / 2 :=
  KeystoneLRModulusFold.qi_two _

end QOU.BraidKnot.KeystoneLRAmplitudeReal
