import QOU.BraidsAndKnots.ColouredJonesConnectedSum
import QOU.Transcendental.BraidKnotOctonion.BorromeanBraidVolume
import QOU.Transcendental.BraidKnotOctonion.FigureEightBraidVolume
import QOU.Transcendental.BraidKnotOctonion.FiveTwoBraidVolume
import QOU.Transcendental.BraidsAndKnots.TorusKnotKashaev

/-!
# Connected sums of the figure-eight knot, the knot `5₂`, the Borromean rings and torus knots

`VolumeSum L v`: the link `L` is built by connected sums from the unknot, the figure-eight knot, the knot `5₂`, the Borromean
rings and torus knots, and `v` is the sum of the volumes `2 Cl₂(π/3)`, `VOL_5_2`, `8 Cl₂(π/2)` and `0` of the summands.

Archimedean step: none.
-/

set_option autoImplicit false

namespace QOU.LinkCarrier.KashaevJones

open QOU.MathlibExt.PL QOU.MathlibExt.PL.GeomBraid PolygonalLink QOU.Knot.FigureEightVolume
  QOU.Mass.QuantumSl2.Alg QOU.Mass.QuantumSl2.FigureEightClosure MathlibExt.TorusJones QOU.MassTheory.CrewPartialTheta

/-- **`L` is a connected sum of figure-eight knots, knots `5₂`, Borromean rings, torus knots and unknots, and `v` is the sum of the volumes of
the summands.** -/
inductive VolumeSum : linkTypes.carrier → ℝ → Prop
  | unknot : VolumeSum (linkTypes.close ⟨0, 1⟩) 0
  | figureEight : VolumeSum (linkTypes.close ⟨2, (libraryEquiv 2).symm figureEightBraid⟩) (2 * ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3))
  | fiveTwo : VolumeSum (linkTypes.close ⟨2, (libraryEquiv 2).symm fiveTwoBraid⟩) QOU.Knot.FiveTwoVolume.VOL_5_2
  | borromean : VolumeSum (linkTypes.close ⟨2, (libraryEquiv 2).symm borromeanBraid⟩) (8 * ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 2))
  | torus {s t n m : ℕ} : Good s t → (n + 1 = s ∧ m = t ∨ n + 1 = t ∧ m = s) →
      VolumeSum (linkTypes.close ⟨n, (libraryEquiv n).symm (torusBraid n m)⟩) 0
  | sum {L L₁ L₂ : PolygonalLink ℝ (Fin 3 → ℝ)} (h0 : 0 < L.k) (h1 : 0 < L₁.k) (h2 : 0 < L₂.k) {v₁ v₂ : ℝ} :
      IsConnectedSum L L₁ L₂ → VolumeSum ⟨⟦L₁⟧, h1⟩ v₁ → VolumeSum ⟨⟦L₂⟧, h2⟩ v₂ → VolumeSum ⟨⟦L⟧, h0⟩ (v₁ + v₂)

end QOU.LinkCarrier.KashaevJones
