import Mathlib.Analysis.Meromorphic.Order
import Mathlib.Analysis.Complex.RemovableSingularity

/-!
# A simple zero has order one

Archimedean step: T1 order_eq_one_of_deriv_ne_zero
-/

set_option autoImplicit false

namespace MathlibExt.QDiffSummation

theorem order_eq_one_of_deriv_ne_zero {f : ℂ → ℂ} {x : ℂ} {s : Set ℂ} (hs : IsOpen s) (hx : x ∈ s)
    (hf : DifferentiableOn ℂ f s) (h0 : f x = 0) (h1 : deriv f x ≠ 0) :
    meromorphicOrderAt f x = 1 := by
  have hs' := hs.mem_nhds hx
  refine (meromorphicOrderAt_eq_int_iff (n := 1) (hf.analyticAt hs').meromorphicAt).2
    ⟨dslope f x, ((Complex.differentiableOn_dslope hs').2 hf).analyticAt hs', ?_, ?_⟩
  · rwa [dslope_same]
  · refine Filter.Eventually.of_forall fun z => ?_
    rw [zpow_one, sub_smul_dslope, h0, sub_zero]

end MathlibExt.QDiffSummation
