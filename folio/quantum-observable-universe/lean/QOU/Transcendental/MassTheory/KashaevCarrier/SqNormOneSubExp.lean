/-
# `‖1 - e^{iθ}‖² = 2 - 2cosθ`

Archimedean step: T3 `sq_norm_one_sub_exp`.
Part of the 4₁ Kashaev carrier thread (2026-12-06); see
`docs/audits/2026-12-06-kashaev-4_1-explained-and-proved.md`. No measured value enters.
-/
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import QOU.Transcendental.MassTheory.KashaevCarrier.Defs

namespace QOU.Transcendental.MassTheory.KashaevCarrier

open Filter Topology Finset

theorem sq_norm_one_sub_exp (θ : ℝ) :
    ‖1 - Complex.exp (θ * Complex.I)‖ ^ 2 = 2 - 2 * Real.cos θ := by
  rw [Complex.sq_norm, Complex.normSq_apply]
  simp only [Complex.sub_re, Complex.one_re, Complex.sub_im, Complex.one_im,
    Complex.exp_ofReal_mul_I_re, Complex.exp_ofReal_mul_I_im]
  nlinarith [Real.sin_sq_add_cos_sq θ]

end QOU.Transcendental.MassTheory.KashaevCarrier
