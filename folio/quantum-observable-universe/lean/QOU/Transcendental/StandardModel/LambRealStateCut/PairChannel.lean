import QOU.Transcendental.StandardModel.LambRealStateCut.VertexAverage
import QOU.Transcendental.StandardModel.LambRealStateCut.SpanAverage
import QOU.Transcendental.StandardModel.LambRealStateCut.SpanDeriv

/-!
# The electron–positron channel in closed form

Archimedean step: T3 pairCut_eq

LaTeX label: `thm:lamb-real-state-cut`
-/

set_option autoImplicit false

open Complex intervalIntegral

namespace QOU.StandardModel.LambRealStateCut

theorem pairCut_eq {w : ℝ} (hw : 2 < w) :
    pairCut w = ((2 * (1 / w * ((8 - 2 * w ^ 2) * 2 * Real.arctan (pairMom w 1)
      + 2 * pairMom w 1 * (-8))) / w ^ 2 + deriv (spanClosed w) 1 : ℝ) : ℂ) := by
  obtain ⟨-, h1, h2⟩ := pairMom_one hw
  have hw0 : w ≠ 0 := by linarith
  have hd := (hasDerivAt_spanClosed hw)
  have hev : pairAverage spanNum w =ᶠ[nhds 1] fun M => ((spanClosed w M : ℝ) : ℂ) := by
    have c1 := (hasDerivAt_pairMom hw).continuousAt.eventually (lt_mem_nhds h1)
    filter_upwards [c1, lt_mem_nhds (zero_lt_one (α := ℝ))] with M hr hM
    exact pairAverage_span hw0 hM hr
  rw [pairCut, hev.deriv_eq, hd.ofReal_comp.deriv, hd.deriv,
    pairAverage_vertex hw0 one_pos h1,
    show 2 * pairMom w 1 / (1 + 1) = pairMom w 1 by ring]
  push_cast
  ring

end QOU.StandardModel.LambRealStateCut
