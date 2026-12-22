import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.Defs
import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.HasDerivAtExpneg
import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.HasStrictDerivAtLhsLog
import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.LhsLogDerivPos
import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.StrictMonoOnLhsLog
import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.OneSubExpnegPos
import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.IsPowerCurveLhsLogEq
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.Deriv

/-! Step of `QOU.Transcendental.MathlibExt.TwoPowerCurveArea`: `IsPowerCurve.hasDerivAt`. -/

namespace TwoPowerCurve

open Filter Set Real MeasureTheory
open scoped Topology
open _root_.QPochhammer

/-- The curve is differentiable, by the inverse function theorem. -/
theorem IsPowerCurve.hasDerivAt {n : ℝ} (hn : 1 < n) {b : ℝ → ℝ} (h : IsPowerCurve n b) {a : ℝ}
    (ha : 0 < a) :
    HasDerivAt b ((n / (1 + exp (-(n * b a))) - 1 / (1 + exp (-b a)))⁻¹
      * (n * exp (-(n * a)) / (1 - exp (-(n * a))) - exp (-a) / (1 - exp (-a)))) a := by
  have hb := (h a ha).1
  have hne := (lhsLog_deriv_pos hn hb.le).ne'
  have hs := hasStrictDerivAt_lhsLog n (b a)
  set ψ := hs.localInverse (lhsLog n) _ (b a) hne with hψ
  have hψd : HasDerivAt ψ (n / (1 + exp (-(n * b a))) - 1 / (1 + exp (-b a)))⁻¹
      (lhsLog n (b a)) := (hs.to_localInverse hne).hasDerivAt
  have hψ0 : ψ (lhsLog n (b a)) = b a :=
    HasStrictFDerivAt.localInverse_apply_image _
  have hright : ∀ᶠ s in 𝓝 (lhsLog n (b a)), lhsLog n (ψ s) = s :=
    HasStrictFDerivAt.eventually_right_inverse _
  set r : ℝ → ℝ := fun a => Real.log (1 - exp (-(n * a))) - Real.log (1 - exp (-a)) with hr
  have hra : r a = lhsLog n (b a) := (h.lhsLog_eq hn ha).symm
  have h1 := one_sub_expneg_pos ha
  have h2 := one_sub_expneg_pos (mul_pos (zero_lt_one.trans hn) ha)
  have hrd : HasDerivAt r (n * exp (-(n * a)) / (1 - exp (-(n * a))) - exp (-a) / (1 - exp (-a)))
      a := by
    have d1 : HasDerivAt (fun a : ℝ => 1 - exp (-(n * a))) (n * exp (-(n * a))) a := by
      have := ((((hasDerivAt_id a).const_mul n).neg).exp).const_sub 1
      simpa [mul_comm] using this
    have d2 : HasDerivAt (fun a : ℝ => 1 - exp (-a)) (exp (-a)) a := by
      simpa using (hasDerivAt_expneg a).const_sub 1
    exact (d1.log h2.ne').sub (d2.log h1.ne')
  have hcomp : HasDerivAt (ψ ∘ r) _ a := HasDerivAt.comp a (hra ▸ hψd) hrd
  refine hcomp.congr_of_eventuallyEq ?_
  have hψpos : ∀ᶠ s in 𝓝 (lhsLog n (b a)), 0 < ψ s :=
    hψd.continuousAt.eventually_const_lt (by rw [hψ0]; exact hb)
  have hrc : Tendsto r (𝓝 a) (𝓝 (lhsLog n (b a))) := hra ▸ hrd.continuousAt.tendsto
  filter_upwards [hrc.eventually hright, hrc.eventually hψpos, lt_mem_nhds ha] with x hx1 hx2 hx3
  exact (strictMonoOn_lhsLog hn).injOn (h x hx3).1.le hx2.le
    ((h.lhsLog_eq hn hx3).trans hx1.symm)

end TwoPowerCurve
