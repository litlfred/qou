import QOU.Transcendental.MassTheory.WhiteheadVolumeCatalan.VolL5a1Eq4Catalan

/-!
# `WhiteheadVolumeCatalan`, step 2 of 7: `vol_L5a1_eq_half_vol_B3`

Split from `QOU.Transcendental.MassTheory.WhiteheadVolumeCatalan` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadVolumeCatalan.lean`.

Archimedean step: T1 vol_L5a1_eq_half_vol_B3
-/

namespace QOU.Archimedean.WhiteheadVolume
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.ConstantOffOnePoint

open Real

/-- **Exact half-Borromean relation**: `Vol(L5a1) = Vol(𝓑₃) / 2`.

    The Whitehead complement is one regular ideal octahedron; the Borromean
    complement is two.  Both volumes are `catalan_G` multiples, so the
    relation is an exact algebraic identity (`4G = 8G / 2`), proved
    sorry-free — no numerical approximation. -/
theorem vol_L5a1_eq_half_vol_B3 : vol_L5a1 = vol_B3 / 2 := by
  rw [vol_L5a1_eq_4_catalan, vol_B3_eq_8_catalan]; ring

end QOU.Archimedean.WhiteheadVolume
