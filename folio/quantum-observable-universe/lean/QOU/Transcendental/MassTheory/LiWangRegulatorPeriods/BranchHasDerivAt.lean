import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.BranchEq

/-!
# `LiWangRegulatorPeriods`, step 4 of 51: `branch_hasDerivAt`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T3 branch_hasDerivAt
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Filter Topology Complex
open QOU.MathlibExt

/-- The derivative of a continuous logarithm of `f` is `f'/f`. -/
theorem branch_hasDerivAt {B f : ℂ → ℂ} {y f' : ℂ} (hB : ContinuousAt B y) (hf : HasDerivAt f f' y)
    (h : ∀ᶠ x in 𝓝 y, exp (B x) = f x) : HasDerivAt B (f' / f y) y := by
  have h0 : f y ≠ 0 := by rw [← h.self_of_nhds]; exact exp_ne_zero _
  have h1 : HasDerivAt (fun x => B y + log (f x / f y)) (f' / f y / (f y / f y)) y :=
    ((hf.div_const _).clog (by rw [div_self h0]; exact one_mem_slitPlane)).const_add _
  rw [div_self h0, div_one] at h1
  exact h1.congr_of_eventuallyEq (branch_eq hB hf.continuousAt h)

end QOU.MassTheory.LiWangRegulatorPeriods
