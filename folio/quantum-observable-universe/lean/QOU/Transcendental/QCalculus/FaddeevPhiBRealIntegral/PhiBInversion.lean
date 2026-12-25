import QOU.Transcendental.QCalculus.FaddeevPhiBRealIntegral.NormPhiB
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# `FaddeevPhiBRealIntegral`, step 5 of 8: `phiB_inversion`

Split from `QOU.Transcendental.QCalculus.FaddeevPhiBRealIntegral` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 phiB_inversion
-/


namespace QOU.MathlibExt.FaddeevPhiBRealIntegral

open Real MeasureTheory


/-- **Inversion relation** `Φ_b(z)·Φ_b(−z) = exp(i(πz² + π(b²+b⁻²)/12))` —
    the odd `J` cancels between the two factors. -/
theorem phiB_inversion (b z : ℝ) :
    phiB b z * phiB b (-z)
      = Complex.exp (Complex.ofReal (π * z ^ 2 + π * (b ^ 2 + b⁻¹ ^ 2) / 12)
          * Complex.I) := by
  unfold phiB phase
  rw [← Complex.exp_add, J_odd]
  congr 1
  push_cast
  ring


end QOU.MathlibExt.FaddeevPhiBRealIntegral
