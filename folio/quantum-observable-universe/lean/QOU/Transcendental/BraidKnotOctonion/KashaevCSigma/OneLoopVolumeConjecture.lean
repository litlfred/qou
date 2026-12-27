import QOU.Transcendental.BraidKnotOctonion.KashaevCSigma.NormOneLoopFigureEight
import QOU.Transcendental.BraidKnotOctonion.KashaevConstant.TendstoKashaevConstant

/-!
# The volume conjecture of the figure-eight knot to one loop

The Kashaev invariant of the figure-eight knot satisfies

  `⟨4₁⟩_N ∼ (2 |τ|)^{-1/2} · N^{3/2} · e^{N Vol / 2π}`,

where `τ` is the 1-loop invariant of Dimofte and Garoufalidis, computed from the gluing equations.
The left side is a finite sum over `N`-th roots of unity and the right side comes from an ideal
triangulation. Every triangulation that 2–3 and 0–2 moves join to the one by two tetrahedra, and
every choice in the definition of `τ`, gives this value.

-- Ref: [dimofte-garoufalidis-2013] arXiv:1202.6268, §§2.6 and 3.1.
-- Ref: [andersen-hansen2006] https://doi.org/10.1142/S0218216506004555

Archimedean step: T3 tendsto_kashaev_oneLoop
-/

namespace QOU.Knot.FigureEightVolume

open Real Filter Topology OneLoop OneLoopTorsion

/-- **The leading constant of the Kashaev invariant of `4₁` is `(2 |τ|)^{-1/2}`.** -/
theorem tendsto_kashaev_oneLoop {w : ℂˣ} (hw : (w : ℂ) * w - w + 1 = 0) {S : CuspedSolution ℂ}
    (h : Relation.EqvGen CuspedSolution.Move (figSolution hw) S) (c : Choice S.tri)
    (hc : c.loop = S.loop) :
    Tendsto (fun N : ℕ => kashaev N / ((N : ℝ) * √N * exp ((N : ℝ) * VOL_4_1 / (2 * π))))
      atTop (𝓝 (√(2 * ‖oneLoop S.tri S.shape c‖))⁻¹) := by
  rw [norm_oneLoop_figureEight hw h c hc, abs_cot_saddle_div_two, mul_div_cancel₀ _ two_ne_zero,
    ← one_div, one_div_sqrt_sqrt_three]
  exact tendsto_kashaev_constant

end QOU.Knot.FigureEightVolume
