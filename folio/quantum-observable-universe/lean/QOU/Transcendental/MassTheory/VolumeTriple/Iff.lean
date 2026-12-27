import QOU.Transcendental.MassTheory.VolumeIndependenceAudit.NotBorelZagierQOU
import QOU.Transcendental.MassTheory.VolumeTriple.ExistsShapeRoot

/-!
# One statement for the three knot volumes

The conjecture on algebraic independence and the conjectures on linear independence and
irrationality used two different ways to write the same three numbers. This module shows that the
first conjecture is the algebraic independence of the three numbers of the other two.

Archimedean step: T3 volumeTriple_iff
-/

namespace QOU.Transcendental.VolumeTriple

open QOU.Archimedean ClausenFunctionMathlibFiller BlochWignerLobachevsky

/-- **`VolumeTripleAlgebraicallyIndependent` is the algebraic independence of
`volFigureEightSeries`, `volFiveTwoBloch`, `volBorromeanSeries`.** -/
theorem volumeTriple_iff : VolumeTripleAlgebraicallyIndependent ↔ AlgebraicIndependent ℚ
    ![Volumes.volFigureEightSeries, Volumes.volFiveTwoBloch, Volumes.volBorromeanSeries] := by
  have h₁ : 2 * Cl_2 (Real.pi / 3) = Volumes.volFigureEightSeries := by
    simp only [Volumes.volFigureEightSeries, Volumes.clausenPiThird, Cl_2]
    first | rfl | (congr 1; refine tsum_congr fun k => ?_; congr 2; ring)
  have h₃ : 8 * catalan_G = Volumes.volBorromeanSeries := by
    simp only [Volumes.volBorromeanSeries, Volumes.catalanConstant, catalan_G]
  unfold VolumeTripleAlgebraicallyIndependent
  constructor
  · intro h
    obtain ⟨z, hz, hz', e⟩ := exists_volFiveTwoBloch_eq
    have := h z hz hz'
    rwa [h₁, h₃, ← e] at this
  · intro h z hz hz'
    rwa [h₁, h₃, ← volFiveTwoBloch_eq hz hz']

end QOU.Transcendental.VolumeTriple
