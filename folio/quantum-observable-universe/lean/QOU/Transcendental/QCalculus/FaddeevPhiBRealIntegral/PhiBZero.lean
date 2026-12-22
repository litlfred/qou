import QOU.Transcendental.QCalculus.FaddeevPhiBRealIntegral.PhiBInversion
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# `FaddeevPhiBRealIntegral`, step 6 of 8: `phiB_zero`

Split from `QOU.Transcendental.QCalculus.FaddeevPhiBRealIntegral` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 phiB_zero
-/


namespace QOU.MathlibExt.FaddeevPhiBRealIntegral

open Real MeasureTheory


/-- **Zero-argument value** `Φ_b(0) = exp(i·π(b²+b⁻²)/24)`. -/
theorem phiB_zero (b : ℝ) :
    phiB b 0 = Complex.exp (Complex.ofReal (π * (b ^ 2 + b⁻¹ ^ 2) / 24)
      * Complex.I) := by
  unfold phiB phase
  rw [J_zero]
  congr 1
  push_cast
  ring

/-! ## The fibre branch is the `|q| = 1` regime, and `Φ_b` is σ-unitary there

At real `b` the modular parameter `q_b = e^{iπb²}` sits ON the unit circle —
the fibre / root-of-unity regime where the modular-double product diverges
(`QOU.MathlibExt.PhiBProd` covers only `Im b² > 0`, where `|q_b| < 1`) and the
real integral above is the construction.  The defined `phiB` is a genuine
phase there: `Φ_b · conj(Φ_b) = 1`.  This is the archimedean instance of the
σ-unitarity hypothesis of `prop:phi-b-unitary-bar-odd` (σ = complex
conjugation): by that proposition's rigidity clause, any such phase with
`Φ² ≠ 1` carries a nontrivial bar-odd part — the fibre-branch `Φ_b` is an
intrinsically **bar-odd** carrier. -/

/-- The fibre modular parameter `q_b = e^{iπb²}` at real `b`. -/
noncomputable def fibreQParam (b : ℝ) : ℂ :=
  Complex.exp (Complex.ofReal (π * b ^ 2) * Complex.I)


end QOU.MathlibExt.FaddeevPhiBRealIntegral
