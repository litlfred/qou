import QOU.Transcendental.QCalculus.FaddeevPhiBRealIntegral.NormFibreQParam
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# `FaddeevPhiBRealIntegral`, step 8 of 8: `phiB_mul_conj`

Split from `QOU.Transcendental.QCalculus.FaddeevPhiBRealIntegral` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 phiB_mul_conj
-/


namespace QOU.MathlibExt.FaddeevPhiBRealIntegral

open Real MeasureTheory


/-- **σ-unitarity** `Φ_b(z) · conj(Φ_b(z)) = 1` — the ring-involution form of
`|Φ_b| = 1`, instantiating the σ-unitarity hypothesis of
`prop:phi-b-unitary-bar-odd` at σ = complex conjugation. -/
theorem phiB_mul_conj (b z : ℝ) :
    phiB b z * (starRingEnd ℂ) (phiB b z) = 1 := by
  unfold phiB
  rw [← Complex.exp_conj, ← Complex.exp_add]
  have h : (phase b z : ℂ) * Complex.I
      + (starRingEnd ℂ) ((phase b z : ℂ) * Complex.I) = 0 := by
    rw [map_mul, Complex.conj_ofReal, Complex.conj_I]
    ring
  rw [h, Complex.exp_zero]


end QOU.MathlibExt.FaddeevPhiBRealIntegral
