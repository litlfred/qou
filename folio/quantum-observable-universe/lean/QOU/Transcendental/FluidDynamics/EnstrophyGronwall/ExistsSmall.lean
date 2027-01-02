/-
Copyright (c) 2027 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Tactic

/-!
# In every window of length one the enstrophy is once small

Archimedean step: T3 `exists_small` (mean value theorem for the energy)
-/

set_option autoImplicit false

namespace QOU.FluidDynamics.EnstrophyGronwall

open Set

/-- In every window of length `1` the enstrophy takes a value `≤ E(0) / 2ν`. -/
theorem exists_small {E Ω E' : ℝ → ℝ} {ν s : ℝ} {M : ℝ} (hν : 0 < ν)
    (hE0 : 0 ≤ E (s + 1)) (hM : E s ≤ M)
    (hE : ∀ t ∈ Icc s (s + 1), HasDerivAt E (E' t) t)
    (hEle : ∀ t ∈ Icc s (s + 1), E' t ≤ -2 * ν * Ω t) :
    ∃ r ∈ Icc s (s + 1), Ω r ≤ M / (2 * ν) := by
  obtain ⟨r, hr, he⟩ := exists_hasDerivAt_eq_slope E E' (show s < s + 1 by linarith)
    (fun t ht => (hE t ht).continuousAt.continuousWithinAt)
    (fun t ht => hE t (Ioo_subset_Icc_self ht))
  have hr' := Ioo_subset_Icc_self hr
  refine ⟨r, hr', ?_⟩
  rw [le_div_iff₀ (by positivity)]
  have := hEle r hr'
  rw [add_sub_cancel_left, div_one] at he
  linarith

end QOU.FluidDynamics.EnstrophyGronwall
