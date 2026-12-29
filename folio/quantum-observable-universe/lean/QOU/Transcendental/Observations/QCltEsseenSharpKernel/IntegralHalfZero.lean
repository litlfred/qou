import QOU.Transcendental.Observations.QCltEsseenSharpKernel.IntegralHalf

/-!
# `QCltEsseenSharpKernel`, step 3 of 13: `integral_half_zero`

Split from `QOU.Transcendental.Observations.QCltEsseenSharpKernel` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 integral_half_zero
-/

namespace QOU.Observations.QCltEsseenSharpKernel

open MeasureTheory Real Complex Set
open scoped FourierTransform
variable {T : ℝ}

theorem integral_half_zero (hT : 0 < T) :
    ∫ t in (0 : ℝ)..T, ((1 - t / T : ℝ) : ℂ) = T / 2 := by
  rw [intervalIntegral.integral_ofReal]
  have h : ∀ t ∈ uIcc 0 T, HasDerivAt (fun s : ℝ => s - s ^ 2 / (2 * T)) (1 - t / T) t := by
    intro t _
    convert ((hasDerivAt_id t).sub ((hasDerivAt_pow 2 t).div_const (2 * T))) using 1
    (try (funext y; first | rfl | (simp only [Function.comp_def, Pi.div_apply, Pi.sub_apply, Pi.add_apply, Pi.mul_apply, Pi.neg_apply, id]; done) | (simp [Function.comp_def]; done) | (simp [Function.comp_def]; ring)))
    field_simp; ring
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt h
    (by apply Continuous.intervalIntegrable; fun_prop)]
  push_cast
  field_simp
  ring

end QOU.Observations.QCltEsseenSharpKernel
