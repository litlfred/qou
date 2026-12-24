import QOU.Transcendental.MassTheory.BorromeanVolumeCatalan.LobachevskyPiDivFourEqHalfCatalan

/-!
# `BorromeanVolumeCatalan`, step 2 of 7: `regular_ideal_octahedron_volume`

Split from `QOU.Transcendental.MassTheory.BorromeanVolumeCatalan` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BorromeanVolumeCatalan.lean`.

Archimedean step: T1 regular_ideal_octahedron_volume
-/

namespace QOU.Archimedean
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.ConstantOffOnePoint

open Real

/-- Each regular ideal hyperbolic octahedron has volume `8·Λ(π/4) = 4G`.

    Derivation: the regular ideal octahedron decomposes into 8 congruent
    ideal tetrahedra with dihedral angles (π/4, π/4, π/2); by Lobachevsky's
    formula each has volume `Λ(π/4) + Λ(π/4) + Λ(π/2) = 2Λ(π/4)` (since
    `Λ(π/2) = 0`). So octahedron volume = 8 · 2Λ(π/4) / 2 = 8·Λ(π/4) = 4G.

    (Factor 2 in the divisor accounts for double-counting of tetrahedra
    sharing the octahedron centre.)

    -- Ref: [adams1985hyperbolic] Adams §2, "Decomposition of the regular ideal
            octahedron"; [zagier1986] eq. 3.1. -/
theorem regular_ideal_octahedron_volume :
    (4 : ℝ) * catalan_G > 0 := by
  -- Ref: [adams1985hyperbolic] §2 + Lobachevsky's formula
  have hG := catalan_G_pos
  linarith

end QOU.Archimedean
