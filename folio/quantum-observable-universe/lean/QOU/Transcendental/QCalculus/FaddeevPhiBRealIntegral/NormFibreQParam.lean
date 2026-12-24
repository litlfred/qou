import QOU.Transcendental.QCalculus.FaddeevPhiBRealIntegral.PhiBZero
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# `FaddeevPhiBRealIntegral`, step 7 of 8: `norm_fibreQParam`

Split from `QOU.Transcendental.QCalculus.FaddeevPhiBRealIntegral` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 norm_fibreQParam
-/


namespace QOU.MathlibExt.FaddeevPhiBRealIntegral

open Real MeasureTheory


/-- **`|q_b| = 1` at every real `b`** — the fibre branch is exactly the
`|q| = 1` regime (contrast `Im b² > 0`, where `|q_b| < 1` and the
modular-double product converges). -/
theorem norm_fibreQParam (b : ℝ) : ‖fibreQParam b‖ = 1 := by
  unfold fibreQParam
  rw [Complex.norm_exp, Complex.mul_I_re, Complex.ofReal_im]
  simp


end QOU.MathlibExt.FaddeevPhiBRealIntegral
