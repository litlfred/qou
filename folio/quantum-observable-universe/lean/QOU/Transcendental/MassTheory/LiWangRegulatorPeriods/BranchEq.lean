import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.EqZeroOfExpEqOne

/-!
# `LiWangRegulatorPeriods`, step 3 of 51: `branch_eq`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T2 branch_eq
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Filter Topology Complex
open QOU.MathlibExt

/-- A continuous logarithm is the principal branch of the ratio. -/
theorem branch_eq {X : Type*} [TopologicalSpace X] {B f : X → ℂ} {y : X} (hB : ContinuousAt B y)
    (hf : ContinuousAt f y) (h : ∀ᶠ x in 𝓝 y, exp (B x) = f x) :
    ∀ᶠ x in 𝓝 y, B x = B y + log (f x / f y) := by
  have h0 : f y ≠ 0 := by rw [← h.self_of_nhds]; exact exp_ne_zero _
  have hr : ContinuousAt (fun x => f x / f y) y := hf.div_const _
  have hl : ContinuousAt (fun x => B x - (B y + log (f x / f y))) y := by
    refine hB.sub (continuousAt_const.add (hr.clog ?_))
    rw [div_self h0]; exact one_mem_slitPlane
  have h2 : ∀ᶠ x in 𝓝 y, ‖B x - (B y + log (f x / f y))‖ < 2 * Real.pi := by
    refine hl.norm.eventually_lt continuousAt_const ?_
    simp only [div_self h0, log_one, add_zero, sub_self, norm_zero]; positivity
  filter_upwards [h, h2] with x h1 h2
  have h3 : f x ≠ 0 := by rw [← h1]; exact exp_ne_zero _
  refine sub_eq_zero.1 (eq_zero_of_exp_eq_one ?_ h2)
  rw [exp_sub, exp_add, h1, h.self_of_nhds, exp_log (div_ne_zero h3 h0), mul_div_cancel₀ _ h0, div_self h3]

end QOU.MassTheory.LiWangRegulatorPeriods
