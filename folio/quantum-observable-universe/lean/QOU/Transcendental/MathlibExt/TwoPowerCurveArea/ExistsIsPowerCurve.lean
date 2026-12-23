import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.Defs
import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.OneSubExpnegPos

/-! Step of `QOU.Transcendental.MathlibExt.TwoPowerCurveArea`: `exists_isPowerCurve`. -/

namespace TwoPowerCurve

open Filter Set Real MeasureTheory
open scoped Topology
open _root_.QPochhammer

/-- The curve exists. -/
theorem exists_isPowerCurve {n : ℝ} (hn : 1 < n) : ∃ b, IsPowerCurve n b := by
  suffices ∀ a : ℝ, 0 < a → ∃ b : ℝ, 0 < b ∧
      (1 + exp (n * b)) * (1 - exp (-a)) = (1 - exp (-(n * a))) * (1 + exp b) by
    choose! b hb using this
    exact ⟨b, hb⟩
  intro a ha
  have hn0 : 0 < n := zero_lt_one.trans hn
  have h1 := one_sub_expneg_pos ha
  have hT := exp_pos (-(n * a))
  have hlt : exp (-(n * a)) < exp (-a) := by rw [exp_lt_exp]; nlinarith
  set f : ℝ → ℝ := fun b => (1 + exp (n * b)) * (1 - exp (-a)) - (1 - exp (-(n * a))) * (1 + exp b)
    with hf
  have hfc : Continuous f := by fun_prop
  have hf0 : f 0 < 0 := by simp only [hf, mul_zero, exp_zero]; linarith
  have hfT : Tendsto f atTop atTop := by
    have e1 : Tendsto (fun b : ℝ => exp ((n - 1) * b)) atTop atTop :=
      tendsto_exp_atTop.comp (tendsto_id.const_mul_atTop (by linarith))
    have e2 : ∀ᶠ b : ℝ in atTop, 3 / (1 - exp (-a)) ≤ exp ((n - 1) * b) :=
      e1.eventually_ge_atTop _
    refine tendsto_atTop_mono' _ ?_ tendsto_exp_atTop
    filter_upwards [e2, eventually_ge_atTop 0] with b hb hb0
    rw [div_le_iff₀ h1] at hb
    have h4 : 1 ≤ exp b := Real.one_le_exp hb0
    have e : exp (n * b) = exp b * exp ((n - 1) * b) := by rw [← exp_add]; ring_nf
    have : 3 * exp b ≤ exp (n * b) * (1 - exp (-a)) := by rw [e]; nlinarith
    simp only [hf]
    nlinarith
  obtain ⟨B, hB⟩ := ((hfT.eventually_gt_atTop 0).and (eventually_gt_atTop 0)).exists
  obtain ⟨c, hc, hc0⟩ := intermediate_value_Ioo hB.2.le hfc.continuousOn ⟨hf0, hB.1⟩
  exact ⟨c, hc.1, sub_eq_zero.mp hc0⟩

end TwoPowerCurve
