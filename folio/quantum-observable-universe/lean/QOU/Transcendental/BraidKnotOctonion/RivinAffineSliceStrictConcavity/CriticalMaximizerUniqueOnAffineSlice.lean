import QOU.Transcendental.BraidKnotOctonion.RivinAffineSliceStrictConcavity.StrictMaxOfLineDerivZeroOnAffineSlice
import QOU.Transcendental.BraidKnotOctonion.RivinAffineSliceStrictConcavity

/-!
# `RivinAffineSliceStrictConcavity`, step 3 of 17: `critical_maximizer_unique_on_affine_slice`

Split from `QOU.Transcendental.BraidKnotOctonion.RivinAffineSliceStrictConcavity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 critical_maximizer_unique_on_affine_slice
-/

set_option autoImplicit false

namespace QOU.Transcendental.BraidKnotOctonion.RivinAffineSlice

open Real Set QOU.MathlibExt QOU.Knot.Rivin
open scoped BigOperators

variable {E : Type*} [AddCommGroup E] [Module ℝ E]

/-- Corollary: an affine-slice critical point `p ∈ U ∩ A` of a strictly concave `F` is a global
maximizer (`∀ z ∈ U ∩ A, F z ≤ F p`) and the unique such maximizer on `U ∩ A`. -/
theorem critical_maximizer_unique_on_affine_slice {U : Set E} {A : AffineSubspace ℝ E}
    {F : E → ℝ} (hstrict : StrictConcaveOn ℝ (U ∩ (A : Set E)) F)
    {p : E} (hp : p ∈ U ∩ (A : Set E))
    (hcrit : ∀ v ∈ A.direction, v ≠ 0 → p + v ∈ U ∩ (A : Set E) →
      HasDerivAt (fun t : ℝ => F (p + t • v)) 0 0) :
    (∀ z ∈ U ∩ (A : Set E), F z ≤ F p) ∧
      ∀ q ∈ U ∩ (A : Set E), (∀ z ∈ U ∩ (A : Set E), F z ≤ F q) → q = p := by
  have hp_max : ∀ z ∈ U ∩ (A : Set E), F z ≤ F p := by
    intro z hz
    rcases eq_or_ne z p with rfl | hne
    · exact le_rfl
    · exact (strict_max_of_line_deriv_zero_on_affine_slice hstrict hp hcrit hz hne).le
  exact ⟨hp_max, fun q hqA hq_max =>
    unique_maximizer_on_affine_slice hstrict hqA hq_max hp hp_max⟩

end QOU.Transcendental.BraidKnotOctonion.RivinAffineSlice
