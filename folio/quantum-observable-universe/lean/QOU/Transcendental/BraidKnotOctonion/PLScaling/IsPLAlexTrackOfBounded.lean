import QOU.Transcendental.BraidKnotOctonion.PLScaling.ConeMapEqSelfOfBounded
import QOU.Transcendental.BraidKnotOctonion.PLAlexander
import QOU.Transcendental.BraidKnotOctonion.PLLipschitzPiecewise
import Mathlib.Data.Fintype.Pigeonhole

/-!
# `PLScaling`, step 4 of 9: `isPL_alexTrack_of_bounded`

Split from `QOU.Transcendental.BraidKnotOctonion.PLScaling` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 isPL_alexTrack_of_bounded
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set Filter Topology
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
section main

/-- **The Alexander track of a PL map at bounded distance from the identity is PL.** -/
theorem isPL_alexTrack_of_bounded [FiniteDimensional ℝ E] {f : E → E} (hf : IsPL ℝ f) {B : ℝ}
    (hb : ∀ x, ‖f x - x‖ ≤ B) :
    IsPL ℝ fun p : ℝ × E => alexFun f (clamp01 p.1 : ℝ) p.2 := by
  obtain ⟨ι, _, κ, _, φ, r, A, hcov, hfA⟩ := hf.exists_pres
  obtain ⟨C, -, hC⟩ := hf.exists_lipschitz
  have hT := isPL_scalTrack A hcov hfA hC
  convert hT using 1
  funext p
  by_cases hs : (clamp01 p.1 : ℝ) = 0
  · rw [hs, alexFun_zero, scalFun_zero, coneMap_eq_self_of_bounded A hcov hfA hb]
  · rw [alexFun_of_ne _ hs, scalFun_of_ne _ _ hs]
end main
end QOU.MathlibExt.PL
