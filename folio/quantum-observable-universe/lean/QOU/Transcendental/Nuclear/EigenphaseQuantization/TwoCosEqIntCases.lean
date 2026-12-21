import QOU.Transcendental.Nuclear.EigenphaseQuantization.CosRungLtOfBaseShortLadder
import QOU.Transcendental.Nuclear.EigenphaseQuantization

/-!
# `EigenphaseQuantization`, step 3 of 6: `two_cos_eq_int_cases`

Split from `QOU.Transcendental.Nuclear.EigenphaseQuantization` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 two_cos_eq_int_cases
-/

set_option autoImplicit false

namespace QOU.QBeta.EigenphaseQuantization

open Real

/-- **Quantization of a `q`-uniform braid-image eigenphase on `V_(2,1)`.**

A character of the braid image lies in `ℤ[q,q⁻¹]`; if it is additionally bounded
on `(0,∞)` it is a constant integer, and on the two-dimensional irrep the bound
is `2`.  So `2 cos α` is an integer in `[-2,2]`, leaving five possible cosines. -/
theorem two_cos_eq_int_cases {α : ℝ} {c : ℤ}
    (h : 2 * Real.cos α = (c : ℝ)) :
    Real.cos α = -1 ∨ Real.cos α = -1/2 ∨ Real.cos α = 0
      ∨ Real.cos α = 1/2 ∨ Real.cos α = 1 := by
  have hlo : (-2 : ℝ) ≤ (c : ℝ) := by
    have := Real.neg_one_le_cos α; linarith
  have hhi : ((c : ℝ)) ≤ 2 := by
    have := Real.cos_le_one α; linarith
  have hlo' : (-2 : ℤ) ≤ c := by exact_mod_cast hlo
  have hhi' : c ≤ 2 := by exact_mod_cast hhi
  interval_cases c <;> push_cast at h <;>
    first
      | (left; linarith)
      | (right; left; linarith)
      | (right; right; left; linarith)
      | (right; right; right; left; linarith)
      | (right; right; right; right; linarith)

end QOU.QBeta.EigenphaseQuantization
