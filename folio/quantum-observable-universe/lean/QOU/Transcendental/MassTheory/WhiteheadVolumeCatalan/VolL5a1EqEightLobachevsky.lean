import QOU.Transcendental.MassTheory.WhiteheadVolumeCatalan.VolL5a1EqHalfVolB3

/-!
# `WhiteheadVolumeCatalan`, step 3 of 7: `vol_L5a1_eq_eight_lobachevsky`

Split from `QOU.Transcendental.MassTheory.WhiteheadVolumeCatalan` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadVolumeCatalan.lean`.

Archimedean step: T1 vol_L5a1_eq_eight_lobachevsky
-/

namespace QOU.Archimedean.WhiteheadVolume
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.ConstantOffOnePoint

open Real

/-- **Octahedral (Lobachevsky) form**: `Vol(L5a1) = 8·Λ(π/4)`.

    A single regular ideal octahedron has volume `8·Λ(π/4)`; combined with
    the Lobachevsky–Catalan identity `Λ(π/4) = G/2` this is `4G`. -/
theorem vol_L5a1_eq_eight_lobachevsky :
    vol_L5a1 = 8 * lobachevsky (π / 4) := by
  rw [vol_L5a1_eq_4_catalan, lobachevsky_pi_div_four_eq_half_catalan]; ring

end QOU.Archimedean.WhiteheadVolume
