import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.LogIntegral.IntegrableLogShift

/-!
# The integral of the logarithm of the factors: `intervalIntegrable_log_cosF`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `intervalIntegrable_log_cosF`
-/

set_option autoImplicit false

open Filter Topology Set MeasureTheory ClausenFunctionMathlibFiller
open BlochWignerLobachevsky (Cl_2_neg)

namespace MathlibExt.MurakamiYokota

theorem intervalIntegrable_log_cosF {b y : ℝ} (hb0 : b ≠ 0) (hb : |b| ≤ 1 / 10) (h0 : 0 ≤ y)
    (hy : y ≤ 11 / 2) : IntervalIntegrable (fun x => Real.log |cosF b x|) volume 0 y := by
  obtain ⟨C, hC, h⟩ := abs_log_cosF_le hb0 hb hy
  have hm : Measurable fun x => Real.log |cosF b x| := by unfold cosF; fun_prop
  refine ((intervalIntegrable_const (c := C)).add (integrable_log_shift 0 y |b|).abs).mono_fun'
    hm.aestronglyMeasurable ?_
  have : ∀ᵐ x : ℝ, x ≠ |b| := by simp [ae_iff, measure_singleton]
  filter_upwards [ae_restrict_mem measurableSet_uIoc, ae_restrict_of_ae this] with x hx hxb
  rw [uIoc_of_le h0] at hx
  have hp : 0 < |x - (|b|)| := abs_pos.2 (sub_ne_zero.2 hxb)
  exact h x ⟨hx.1.le, hx.2⟩ _ (by positivity) (by linarith)

end MathlibExt.MurakamiYokota
