import QOU.Transcendental.Nuclear.EigenphaseCarrierClassicalLimit
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-!
# `EigenphaseCarrierClassicalLimit`, step 2 of 4: `two_cos_two_pi_div_three`

Split from `QOU.Transcendental.Nuclear.EigenphaseCarrierClassicalLimit` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 two_cos_two_pi_div_three
-/

set_option autoImplicit false


namespace QOU.QBeta


/-- What `Δ_L` supplies instead: its classical eigenphase is exactly `2π/3`, and
`2 cos (2π/3) = −1` — the `S₃` three-cycle's character. -/
theorem two_cos_two_pi_div_three : 2 * Real.cos (2 * Real.pi / 3) = -1 := by
  have h : 2 * Real.pi / 3 = Real.pi - Real.pi / 3 := by ring
  rw [h, Real.cos_pi_sub, Real.cos_pi_div_three]
  norm_num


end QOU.QBeta
