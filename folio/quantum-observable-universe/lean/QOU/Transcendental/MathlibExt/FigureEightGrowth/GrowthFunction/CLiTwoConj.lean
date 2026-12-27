import QOU.Transcendental.MathlibExt.FigureEightGrowth.QPochAsymptotics
import QOU.Transcendental.QCalculus.ComplexDilogarithmOnCut.CLiTwoOne
import QOU.Transcendental.QCalculus.ComplexDilogarithmDeriv.HasDerivAtCLiTwoExtPrime
import QOU.Transcendental.QCalculus.ComplexDilogarithm.CLiTwoExtEqCLiTwo
import QOU.Transcendental.QCalculus.ComplexDilogarithmBoundary.ContinuousOnCLiTwoClosedBall
import Mathlib.Analysis.Calculus.LHopital

/-!
# The growth function on the imaginary axis: `cLiTwo_conj`

A step of `GrowthFunction`.

Archimedean step: T3 cLiTwo_conj
-/

set_option autoImplicit false

open Complex Filter Topology Set
open QOU.MathlibExt (cLiTwo cLiTwoExt cLiTwoExt_eq_cLiTwo cLiTwo_one hasDerivAt_cLiTwoExt'
  continuousOn_cLiTwo_closedBall)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

theorem cLiTwo_conj (x : ℂ) : cLiTwo (conj x) = conj (cLiTwo x) := by
  unfold cLiTwo
  rw [Complex.conj_tsum]
  refine tsum_congr fun k => ?_
  simp

end MathlibExt.FigureEightGrowth
