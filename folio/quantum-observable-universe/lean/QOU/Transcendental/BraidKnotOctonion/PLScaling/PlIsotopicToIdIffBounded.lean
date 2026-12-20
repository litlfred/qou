import QOU.Transcendental.BraidKnotOctonion.PLScaling.PLIsotopicToIdExistsBound
import QOU.Transcendental.BraidKnotOctonion.PLAlexander
import QOU.Transcendental.BraidKnotOctonion.PLLipschitzPiecewise
import Mathlib.Data.Fintype.Pigeonhole

/-!
# `PLScaling`, step 7 of 9: `plIsotopicToId_iff_bounded`

Split from `QOU.Transcendental.BraidKnotOctonion.PLScaling` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 plIsotopicToId_iff_bounded
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set Filter Topology
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
section main

/-- **PL isotopy to the identity is bounded displacement** (finite dimension). -/
theorem plIsotopicToId_iff_bounded [FiniteDimensional ℝ E] (h : E ≃ₜ E) (hPL : IsPL ℝ h) :
    PLIsotopicToId h ↔ ∃ B, ∀ x, ‖h x - x‖ ≤ B :=
  ⟨PLIsotopicToId.exists_bound, fun ⟨_, hb⟩ => plIsotopicToId_of_bounded h hPL hb⟩
end main
end QOU.MathlibExt.PL
