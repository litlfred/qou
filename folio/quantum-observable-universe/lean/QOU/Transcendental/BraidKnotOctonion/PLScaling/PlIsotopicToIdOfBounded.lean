import QOU.Transcendental.BraidKnotOctonion.PLScaling.IsPLAlexTrackOfBounded
import QOU.Transcendental.BraidKnotOctonion.PLAlexander
import QOU.Transcendental.BraidKnotOctonion.PLLipschitzPiecewise
import Mathlib.Data.Fintype.Pigeonhole

/-!
# `PLScaling`, step 5 of 9: `plIsotopicToId_of_bounded`

Split from `QOU.Transcendental.BraidKnotOctonion.PLScaling` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 plIsotopicToId_of_bounded
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set Filter Topology
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
section main

/-- **A homeomorphism, PL and at bounded distance from the identity, is PL isotopic to the
identity** (finite dimension). -/
theorem plIsotopicToId_of_bounded [FiniteDimensional ℝ E] (h : E ≃ₜ E) (hPL : IsPL ℝ h) {B : ℝ}
    (hb : ∀ x, ‖h x - x‖ ≤ B) : PLIsotopicToId h := by
  have hPLs : IsPL ℝ h.symm :=
    IsPL.of_leftInverse hPL (fun x => h.symm_apply_apply x) (fun y => h.apply_symm_apply y)
  have hbs : ∀ y, ‖h.symm y - y‖ ≤ B := fun y => by
    have := hb (h.symm y)
    rwa [h.apply_symm_apply, norm_sub_rev] at this
  exact PLIsotopicToId.of_alexTrack h (isPL_alexTrack_of_bounded hPL hb)
    (isPL_alexTrack_of_bounded hPLs hbs)
end main
end QOU.MathlibExt.PL
