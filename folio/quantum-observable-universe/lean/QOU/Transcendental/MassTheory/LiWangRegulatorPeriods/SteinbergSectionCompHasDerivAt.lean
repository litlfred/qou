import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.SteinbergSectionHasDerivAt

/-!
# `LiWangRegulatorPeriods`, step 12 of 51: `steinbergSection_comp_hasDerivAt`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T3 steinbergSection_comp_hasDerivAt
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Filter Topology Complex
open scoped TensorProduct

/-- The flat section along a function `F` with a continuous logarithm `B` of `1 - F`. -/
theorem steinbergSection_comp_hasDerivAt {F B : ℂ → ℂ} {w F' : ℂ} (h0 : F w ≠ 0) (hF : HasDerivAt F F' w)
    (hB : ContinuousAt B w)
    (h : ∀ᶠ x in 𝓝 w, exp (B x) = 1 - F x) :
    HasDerivAt (fun x => steinbergSection (F x) (B x)) (steinbergSection (F w) (B w) * (-(B w * (F' / F w))
        / (2 * Real.pi * I))) w := by
  have hy := h.self_of_nhds
  have h1 : 1 - F w ≠ 0 := by rw [← hy]; exact exp_ne_zero _
  have hb := branch_eq hB (continuousAt_const.sub hF.continuousAt) h
  have hl : ContinuousAt (fun z => B w + log ((1 - z) / (1 - F w))) (F w) :=
    continuousAt_const.add (((continuousAt_const.sub continuousAt_id).div_const _).clog
      (by (try simp only [Pi.sub_apply, id]); rw [div_self h1]; exact one_mem_slitPlane))
  have hv : B w + log ((1 - F w) / (1 - F w)) = B w := by rw [div_self h1, log_one, add_zero]
  have he : ∀ᶠ z in 𝓝 (F w), exp (B w + log ((1 - z) / (1 - F w))) = 1 - z := by
    filter_upwards [isOpen_ne.mem_nhds (sub_ne_zero.1 h1).symm] with z hz
    rw [exp_add, exp_log (div_ne_zero (sub_ne_zero.2 (Ne.symm hz)) h1), hy, mul_div_cancel₀ _ h1]
  have d := (steinbergSection_hasDerivAt h0 hl he).comp w hF
  beta_reduce at d
  rw [hv] at d
  refine (d.congr_of_eventuallyEq ?_).congr_deriv ?_
  · filter_upwards [hb] with x hx
    simp only [Function.comp, Pi.sub_apply] at hx ⊢; rw [hx]
  · have := two_pi_I_ne; field_simp

end QOU.MassTheory.LiWangRegulatorPeriods
