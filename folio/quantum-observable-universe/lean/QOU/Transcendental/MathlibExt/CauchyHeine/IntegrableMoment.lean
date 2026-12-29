import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.Analysis.SpecialFunctions.Exponential

/-!
# Moments of a weight with exponential decay

One step of the chain in `CauchyHeine.lean`.

If `‖w‖ e^{A ‖v‖}` is integrable, then so is `‖w‖ ‖v‖ⁿ e^{B ‖v‖}` for every `n` and every `B < A`.

Archimedean step: T3 integrable_moment
-/

set_option autoImplicit false

namespace Complex.CauchyHeine

open MeasureTheory

/-- **Every moment of an exponentially decaying weight is integrable.** -/
theorem integrable_moment {X : Type*} [MeasurableSpace X] {μ : Measure X} {w v : X → ℂ} {A B : ℝ}
    (hw : AEStronglyMeasurable w μ) (hv : AEStronglyMeasurable v μ)
    (h : Integrable (fun x => ‖w x‖ * Real.exp (A * ‖v x‖)) μ) (hB : B < A) (n : ℕ) :
    Integrable (fun x => ‖w x‖ * (‖v x‖ ^ n * Real.exp (B * ‖v x‖))) μ := by
  have hd : 0 < A - B := sub_pos.2 hB
  refine (h.const_mul (n.factorial / (A - B) ^ n)).mono'
    (hw.norm.mul ((hv.norm.pow n).mul (Real.continuous_exp.comp_aestronglyMeasurable
      (hv.norm.const_mul B)))) (Filter.Eventually.of_forall fun x => ?_)
  have h1 := Real.pow_div_factorial_le_exp ((A - B) * ‖v x‖) (by positivity) n
  have h2 : ‖v x‖ ^ n ≤ n.factorial / (A - B) ^ n * Real.exp ((A - B) * ‖v x‖) := by
    rw [mul_pow, div_le_iff₀ (by positivity)] at h1
    rw [div_mul_eq_mul_div, le_div_iff₀ (by positivity)]
    linarith
  have h3 : Real.exp (A * ‖v x‖) = Real.exp ((A - B) * ‖v x‖) * Real.exp (B * ‖v x‖) := by
    rw [← Real.exp_add]; ring_nf
  rw [Real.norm_of_nonneg (by positivity), h3]
  calc ‖w x‖ * (‖v x‖ ^ n * Real.exp (B * ‖v x‖))
      ≤ ‖w x‖ * (n.factorial / (A - B) ^ n * Real.exp ((A - B) * ‖v x‖) * Real.exp (B * ‖v x‖)) := by
        gcongr
    _ = _ := by ring

end Complex.CauchyHeine
