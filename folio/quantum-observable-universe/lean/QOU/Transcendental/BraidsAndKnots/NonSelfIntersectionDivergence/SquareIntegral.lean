import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic

/-!
# Logarithmic lower bound for the comparison integral

Archimedean step: log_le_square_integral (the integral over the square, evaluated by a logarithm)
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots

open MeasureTheory Set Filter

/-- The comparison integral: over the square `[0, ρ]²`, the integral of
`k / (ε + C (s² + t²))` is at least `(k / 4C) · log ((ε + 2Cρ²) / ε)`. -/
theorem log_le_square_integral {k C ρ ε : ℝ} (hk : 0 < k) (hC : 0 < C)
    (hρ : 0 < ρ) (hε : 0 < ε) :
    k / (4 * C) * Real.log ((ε + 2 * C * ρ ^ 2) / ε) ≤
      ∫ p in Icc 0 ρ ×ˢ Icc 0 ρ, k / (ε + C * (p.1 ^ 2 + p.2 ^ 2)) := by
  have hpos : ∀ s t : ℝ, 0 < ε + C * (s ^ 2 + t ^ 2) := fun s t => by positivity
  have hcont : Continuous fun p : ℝ × ℝ => k / (ε + C * (p.1 ^ 2 + p.2 ^ 2)) :=
    continuous_const.div (by fun_prop) fun p => (hpos _ _).ne'
  have hint : IntegrableOn (fun p : ℝ × ℝ => k / (ε + C * (p.1 ^ 2 + p.2 ^ 2)))
      (Icc 0 ρ ×ˢ Icc 0 ρ) (volume.prod volume) :=
    hcont.continuousOn.integrableOn_compact (isCompact_Icc.prod isCompact_Icc)
  rw [Measure.volume_eq_prod, setIntegral_prod _ hint]
  have hden : ∀ s : ℝ, 0 < ε + 2 * C * s ^ 2 := fun s => by positivity
  have hcs : Continuous fun s : ℝ => k * s / (ε + 2 * C * s ^ 2) :=
    (by fun_prop : Continuous fun s : ℝ => k * s).div (by fun_prop) fun s => (hden s).ne'
  -- the outer integral, evaluated
  have houter : ∫ s in Icc 0 ρ, k * s / (ε + 2 * C * s ^ 2) =
      k / (4 * C) * Real.log ((ε + 2 * C * ρ ^ 2) / ε) := by
    rw [integral_Icc_eq_integral_Ioc, ← intervalIntegral.integral_of_le hρ.le]
    have hd : ∀ s ∈ uIcc 0 ρ,
        HasDerivAt (fun s : ℝ => k / (4 * C) * Real.log (ε + 2 * C * s ^ 2))
          (k * s / (ε + 2 * C * s ^ 2)) s := fun s _ => by
      have h1 : HasDerivAt (fun s : ℝ => ε + 2 * C * s ^ 2) (2 * C * (2 * s)) s := by
        simpa using ((hasDerivAt_pow 2 s).const_mul (2 * C)).const_add ε
      convert (h1.log (hden s).ne').const_mul (k / (4 * C)) using 1
      have := (hden s).ne'
      field_simp
      ring
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hd (hcs.intervalIntegrable _ _),
      Real.log_div (hden ρ).ne' hε.ne']
    simp [mul_sub]
  rw [← houter]
  have hint' := hint
  rw [IntegrableOn, ← Measure.prod_restrict] at hint'
  refine setIntegral_mono_on (hcs.continuousOn.integrableOn_compact isCompact_Icc)
    (Integrable.integral_prod_left hint') measurableSet_Icc fun s hs => ?_
  -- the inner integral, bounded below on `[0, s]`
  have hci : Continuous fun t : ℝ => k / (ε + C * (s ^ 2 + t ^ 2)) :=
    continuous_const.div (by fun_prop) fun t => (hpos _ _).ne'
  calc k * s / (ε + 2 * C * s ^ 2) = ∫ _ in Icc 0 s, k / (ε + 2 * C * s ^ 2) := by
        simp [hs.1]; ring
    _ ≤ ∫ t in Icc 0 s, k / (ε + C * (s ^ 2 + t ^ 2)) := by
        refine setIntegral_mono_on (by simp) (hci.continuousOn.integrableOn_compact isCompact_Icc)
          measurableSet_Icc fun t ht => ?_
        have : t ^ 2 ≤ s ^ 2 := pow_le_pow_left₀ ht.1 ht.2 2
        exact div_le_div_of_nonneg_left hk.le (hpos _ _) (by nlinarith)
    _ ≤ ∫ t in Icc 0 ρ, k / (ε + C * (s ^ 2 + t ^ 2)) :=
        setIntegral_mono_set (hci.continuousOn.integrableOn_compact isCompact_Icc)
          (Eventually.of_forall fun t => (div_pos hk (hpos _ _)).le)
          (Icc_subset_Icc_right hs.2).eventuallyLE

end QOU.BraidsAndKnots
