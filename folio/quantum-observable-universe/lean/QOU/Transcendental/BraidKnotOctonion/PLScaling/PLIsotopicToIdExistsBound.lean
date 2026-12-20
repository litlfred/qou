import QOU.Transcendental.BraidKnotOctonion.PLScaling.PlIsotopicToIdOfBounded
import QOU.Transcendental.BraidKnotOctonion.PLAlexander
import QOU.Transcendental.BraidKnotOctonion.PLLipschitzPiecewise
import Mathlib.Data.Fintype.Pigeonhole

/-!
# `PLScaling`, step 6 of 9: `PLIsotopicToId.exists_bound`

Split from `QOU.Transcendental.BraidKnotOctonion.PLScaling` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 PLIsotopicToId.exists_bound
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set Filter Topology
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
section main

/-- **A homeomorphism PL isotopic to the identity is at bounded distance from it** (finite
dimension). -/
theorem PLIsotopicToId.exists_bound [FiniteDimensional ℝ E] {h : E ≃ₜ E} (hh : PLIsotopicToId h) :
    ∃ B, ∀ x, ‖h x - x‖ ≤ B := by
  obtain ⟨I⟩ := hh
  obtain ⟨C, -, hC⟩ := I.isPL.exists_lipschitz
  refine ⟨C, fun x => ?_⟩
  have h1 : clamp01 1 = 1 := Subtype.ext (clamp01_of_one_le le_rfl)
  have h0 : clamp01 0 = 0 := Subtype.ext clamp01_zero
  have := hC ((0 : ℝ), x) ((1 : ℝ), x)
  simp only [h1, h0, I.start, I.finish] at this
  have hn : ‖((1 : ℝ), x) - ((0 : ℝ), x)‖ = 1 := by simp
  rwa [hn, mul_one] at this
end main
end QOU.MathlibExt.PL
