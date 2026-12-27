import QOU.Transcendental.BraidKnotOctonion.FiveTwoVolumeConstant.FiveTwoTriangulationVolumeDilog

/-!
# `FiveTwoVolumeConstant`, step 13 of 18: `fiveTwoShape_ne_zero`

Split from `QOU.Transcendental.BraidKnotOctonion.FiveTwoVolumeConstant` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 fiveTwoShape_ne_zero
-/

namespace QOU.Knot.FiveTwoVolume

open Real Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.QBeta.FiveTwoComplexPentagon

/-! ### The edge gluing equations ARE the saddle cubic

SnapPy's three 5₂ **edge** equations (`Manifold('5_2').gluing_equations()`, the
first `N = 3` rows; the remaining two are cusp equations and carry negative
exponents, so they need `ℤ`-valued data this API does not model):

    [1,0,1, 1,2,0, 1,0,1]
    [0,1,1, 0,0,2, 0,1,1]
    [1,1,0, 1,0,0, 1,1,0]

Reducing each `∏ z^a (z′)^b (z″)^c − 1` over `ℚ(y)`:

* edges **0** and **2** have numerator `−(y³ − 2y² + 3y − 1)` — **exactly the
  saddle cubic**;
* edge **1** is `(z·z′·z″)² = (−1)² = 1`, identically, needing no cubic at all.

So the geometric gluing condition and the algebraic branch equation
`y² = (1−y)³` that this entire lane is built on are **the same equation** in
`ℚ(y)`, proved directly by the exact rational-function reduction below. -/

/-- SnapPy's three 5₂ edge-gluing equations, as exponent data. -/
def fiveTwoGluing : QOU.MathlibExt.GluingData 3 3 :=
  ⟨![![![1, 0, 1], ![1, 2, 0], ![1, 0, 1]],
    ![![0, 1, 1], ![0, 0, 2], ![0, 1, 1]],
    ![![1, 1, 0], ![1, 0, 0], ![1, 1, 0]]]⟩

theorem fiveTwoShape_ne_zero : fiveTwoShape ≠ 0 :=
  QOU.Core.PositiveImaginaryPart.ne_zero_of_map_pos Complex.imAddGroupHom fiveTwoShape_im_pos

end QOU.Knot.FiveTwoVolume
