import BraidKnotOctonion.Topology.OneLoop.FigureEightInvariant
import QOU.Transcendental.BraidKnotOctonion.KashaevCSigma.AbsCotSaddleDivTwo

/-!
# `hτ`: the 1-loop invariant of the figure-eight knot is half the Hessian at the saddle

The saddle of the Kashaev sum of the figure-eight knot is at `θ = 5π/6`, and `|cot θ|` is the
absolute value of the second derivative there. The 1-loop invariant `τ` comes from the gluing
equations of an ideal triangulation. We prove `|τ| = |cot (5π/6)| / 2` for every triangulation that
2–3 and 0–2 moves join to the one by two tetrahedra, for every choice in the definition of `τ`, and
for both complex roots `w` of `w² - w + 1`.

This is the hypothesis `hτ` of `OneLoopPrefactorInvariance`; `hc` is `cSigma_sq_mul_abs_cot`.

-- Ref: [dimofte-garoufalidis-2013] arXiv:1202.6268, §§2.6 and 3.1.

Archimedean step: T3 norm_oneLoop_figureEight
-/

namespace QOU.Knot.FigureEightVolume

open Real OneLoop OneLoopTorsion

/-- **`hτ`, proved**: `|τ| = |cot (5π/6)| / 2` for the figure-eight knot. -/
theorem norm_oneLoop_figureEight {w : ℂˣ} (hw : (w : ℂ) * w - w + 1 = 0) {S : CuspedSolution ℂ}
    (h : Relation.EqvGen CuspedSolution.Move (figSolution hw) S) (c : Choice S.tri)
    (hc : c.loop = S.loop) :
    ‖oneLoop S.tri S.shape c‖ = |cos (5 * π / 6) / sin (5 * π / 6)| / 2 := by
  have e := congrArg norm (CuspedSolution.four_mul_oneLoop_sq_of_fig hw h c hc)
  rw [norm_mul, norm_pow, norm_neg] at e
  norm_num at e
  have h3 : (3 : ℝ) = (‖oneLoop S.tri S.shape c‖ * 2) ^ 2 := by linarith
  rw [abs_cot_saddle_div_two, eq_div_iff two_ne_zero, h3, Real.sqrt_sq (by positivity)]

end QOU.Knot.FigureEightVolume
