import QOU.Transcendental.MassTheory.BorromeanVolumeCatalan
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.NormNum

/-!
# `WhiteheadVolumeCatalan`, step 1 of 7: `vol_L5a1_eq_4_catalan`

Split from `QOU.Transcendental.MassTheory.WhiteheadVolumeCatalan` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadVolumeCatalan.lean`.

Archimedean step: T1 vol_L5a1_eq_4_catalan
-/

namespace QOU.Archimedean.WhiteheadVolume
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.ConstantOffOnePoint

open Real

/-- Hyperbolic volume of the Whitehead link complement `L5a1`, as the exact
    symbolic value `4 · G` (one regular ideal octahedron).

    -- Ref: [wielenberg1978] the Whitehead complement is a single regular
            ideal octahedron; [adams1985hyperbolic] octahedron volume = 4G. -/
noncomputable def vol_L5a1 : ℝ := 4 * catalan_G

/-- `Vol(L5a1) = 4·G` — definitional. -/
theorem vol_L5a1_eq_4_catalan : vol_L5a1 = 4 * catalan_G := rfl

end QOU.Archimedean.WhiteheadVolume
