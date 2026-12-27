import QOU.Transcendental.MathlibExt.FigureEightGrowth.Kernel
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv
import Mathlib.Analysis.SpecialFunctions.Log.Summable
import QOU.Transcendental.QCalculus.ComplexDilogarithm.CLiTwoEqTsumCoeff

/-!
# Uniform asymptotics of the infinite product: `norm_exp_neg_lt`

A step of `QPochAsymptotics`.

Archimedean step: T3 norm_exp_neg_lt
-/

set_option autoImplicit false

open Complex Filter Topology
open MathlibExt.QPochhammerTheta (qPochInf)
open QOU.MathlibExt (cLiTwo cLiTwoCoeff)

namespace MathlibExt.FigureEightGrowth

theorem norm_exp_neg_lt {h : ℂ} (hh : 0 < h.re) : ‖exp (-h)‖ < 1 := by
  rw [norm_exp, neg_re, Real.exp_lt_one_iff]; linarith

end MathlibExt.FigureEightGrowth
