import QOU.Transcendental.BraidKnotOctonion.EulerMaclaurinFirst.IntegralSubLinear
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import QOU.Core.KashaevLevelProduct

/-!
# `EulerMaclaurinFirst`, step 3 of 5: `cell_defect_bracket`

Split from `QOU.Transcendental.BraidKnotOctonion.EulerMaclaurinFirst` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cell_defect_bracket
-/


namespace QOU.Knot

open Real MeasureTheory


/-- **First Euler–Maclaurin correction, per cell.**  For `f` with antitone
    derivative on the cell `[a, a+h]`, the right-endpoint defect is bracketed
    by `h²/2` times the endpoint derivatives. -/
theorem cell_defect_bracket {f f' : ℝ → ℝ} {a h : ℝ} (hh : 0 < h)
    (hderiv : ∀ x ∈ Set.Icc a (a + h), HasDerivAt f (f' x) x)
    (hanti : AntitoneOn f' (Set.Icc a (a + h))) :
    h ^ 2 / 2 * f' (a + h) ≤ (∫ u in a..(a + h), (f (a + h) - f u))
      ∧ (∫ u in a..(a + h), (f (a + h) - f u)) ≤ h ^ 2 / 2 * f' a := by
  have hab : a ≤ a + h := by linarith
  have hcont : ContinuousOn f (Set.Icc a (a + h)) := fun x hx =>
    ((hderiv x hx).continuousAt).continuousWithinAt
  have hc1 : IntervalIntegrable (fun _ : ℝ => f (a + h)) volume a (a + h) :=
    intervalIntegrable_const
  have hfint : IntervalIntegrable f volume a (a + h) := by
    rw [intervalIntegrable_iff_integrableOn_Icc_of_le hab]
    exact hcont.integrableOn_Icc
  have hint : IntervalIntegrable (fun u => f (a + h) - f u) volume a (a + h) :=
    hc1.sub hfint
  have hc2 : IntervalIntegrable (fun _ : ℝ => a + h) volume a (a + h) :=
    intervalIntegrable_const
  have hlin : IntervalIntegrable (fun u : ℝ => a + h - u) volume a (a + h) :=
    hc2.sub intervalIntegral.intervalIntegrable_id
  constructor
  · -- lower: replace f′ ξ by the right-endpoint value f′ (a+h)
    have hmono := intervalIntegral.integral_mono_on hab
      (hlin.const_mul (f' (a + h))) hint (fun u hu => by
        have h1 := (sub_bracket_of_antitoneOn_deriv hderiv hanti hu.1 hu.2).1
        rw [mul_comm (f' (a + h)) (a + h - u)]
        exact h1)
    rw [intervalIntegral.integral_const_mul, integral_sub_linear,
      mul_comm (f' (a + h)) (h ^ 2 / 2)] at hmono
    exact hmono
  · -- upper: f′ u ≤ f′ a pointwise, then the same integral
    have hptwise : ∀ u ∈ Set.Icc a (a + h),
        f (a + h) - f u ≤ (a + h - u) * f' a := by
      intro u hu
      have h1 := (sub_bracket_of_antitoneOn_deriv hderiv hanti hu.1 hu.2).2
      have h2 : f' u ≤ f' a := hanti ⟨le_rfl, hab⟩ hu hu.1
      nlinarith [h1, h2, sub_nonneg.mpr hu.2]
    have hmono := intervalIntegral.integral_mono_on hab hint
      (hlin.mul_const (f' a)) hptwise
    rwa [intervalIntegral.integral_mul_const, integral_sub_linear] at hmono


end QOU.Knot
