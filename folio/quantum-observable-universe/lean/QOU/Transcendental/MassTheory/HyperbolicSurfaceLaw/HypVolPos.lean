import QOU.Transcendental.MassTheory.HyperbolicSurfaceLaw
import QOU.Transcendental.MassTheory.CoordinationBulkCriterion
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Tactic

/-!
# `HyperbolicSurfaceLaw`, step 2 of 14: `hypVol_pos`

Split from `QOU.Transcendental.MassTheory.HyperbolicSurfaceLaw` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hypVol_pos
-/

set_option autoImplicit false


namespace QOU.Mass.HyperbolicSurfaceLaw

open Real Filter QOU.Mass.CoordinationBulkCriterion

theorem hypVol_pos {R : ℝ} (hR : 0 < R) : 0 < hypVol R := by
  unfold hypVol
  have h : 2 * R < sinh (2 * R) := self_lt_sinh_iff.mpr (by linarith)
  have hπ := Real.pi_pos
  have : 0 < sinh (2 * R) - 2 * R := by linarith
  positivity


end QOU.Mass.HyperbolicSurfaceLaw
