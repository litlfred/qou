import QOU.Transcendental.BraidKnotOctonion.PLScaling.PlIsotopicToIdIffBounded
import QOU.Transcendental.BraidKnotOctonion.PLAlexander
import QOU.Transcendental.BraidKnotOctonion.PLLipschitzPiecewise
import Mathlib.Data.Fintype.Pigeonhole

/-!
# `PLScaling`, step 8 of 9: `not_plIsotopicToId_two_smul`

Split from `QOU.Transcendental.BraidKnotOctonion.PLScaling` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 not_plIsotopicToId_two_smul
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set Filter Topology
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
section main

/-- **`x ↦ 2 • x` is not PL isotopic to the identity** (finite dimension). -/
theorem not_plIsotopicToId_two_smul [FiniteDimensional ℝ E] [Nontrivial E] :
    ¬ PLIsotopicToId (Homeomorph.smulOfNeZero (2 : ℝ) two_ne_zero : E ≃ₜ E) := by
  intro hh
  obtain ⟨B, hB⟩ := hh.exists_bound
  obtain ⟨v, hv⟩ := exists_ne (0 : E)
  have hvpos : 0 < ‖v‖ := norm_pos_iff.mpr hv
  set c : ℝ := (|B| + 1) / ‖v‖
  have hc : 0 < c := by positivity
  have := hB (c • v)
  simp only [Homeomorph.smulOfNeZero_apply, smul_smul] at this
  rw [show (2 : ℝ) * c = c + c by ring, add_smul, add_sub_cancel_right, norm_smul,
    Real.norm_of_nonneg hc.le, div_mul_cancel₀ _ hvpos.ne'] at this
  linarith [le_abs_self B]
end main
end QOU.MathlibExt.PL
