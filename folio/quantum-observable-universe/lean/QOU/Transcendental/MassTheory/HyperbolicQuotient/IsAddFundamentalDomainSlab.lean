import QOU.Transcendental.MassTheory.HyperbolicQuotient
import QOU.Transcendental.MassTheory.HyperbolicVolumeMeasure
import QOU.Transcendental.MassTheory.HyperbolicVolumeMeasure.IntegralIoiHemisphereStrictMono
import QOU.Core.HorizontalTranslationGroup
import Mathlib.MeasureTheory.Group.FundamentalDomain

/-!
# `HyperbolicQuotient`, step 2 of 3: `isAddFundamentalDomain_slab`

Split from `QOU.Transcendental.MassTheory.HyperbolicQuotient` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 isAddFundamentalDomain_slab
-/


namespace QOU.Archimedean.HyperbolicQuotient

open MeasureTheory Set
open QOU.Archimedean.HyperbolicVolume
variable (Γ : AddSubgroup (Fin 3 → ℝ))


/-- **The slab is a fundamental domain for the rank-1 lattice.**

Existence and uniqueness of the representative are the two halves of `Int.fract`: the
translate landing in the slab is `-⌊x 0⌋`, and two integers whose difference is less
than `1` in absolute value are equal. -/
theorem isAddFundamentalDomain_slab :
    IsAddFundamentalDomain (latticeE₀ : AddSubgroup (Fin 3 → ℝ)) slab hypVolume := by
  refine IsAddFundamentalDomain.mk' measurableSet_slab.nullMeasurableSet ?_
  intro x
  -- the first coordinate of `g +ᵥ x`, for `g` the integer multiple `n • e₀`
  have coord : ∀ n : ℤ, (ofInt (R := ℝ) n +ᵥ x) 0 = (n : ℝ) + x 0 := by
    intro n
    rw [vadd_def, Pi.add_apply, coe_ofInt, zsmul_e₀_apply_zero]
  refine ⟨ofInt (R := ℝ) (-⌊x 0⌋), ?_, ?_⟩
  · -- existence: `-⌊x 0⌋ + x 0` is the fractional part, which lies in `[0, 1)`
    simp only [slab, Set.mem_setOf_eq, coord, Int.cast_neg]
    constructor
    · have := Int.floor_le (x 0); linarith
    · have := Int.lt_floor_add_one (x 0); linarith
  · -- uniqueness: the slab condition pins `⌊x 0⌋`, via `Int.floor_eq_iff`
    rintro g hg
    obtain ⟨m, hm⟩ := exists_zsmul_of_mem_latticeE₀ g
    have hgx : (g +ᵥ x) 0 = (m : ℝ) + x 0 := by
      rw [vadd_def, Pi.add_apply, hm, zsmul_e₀_apply_zero]
    simp only [slab, Set.mem_setOf_eq, hgx, Set.mem_Ico] at hg
    have hfloor : ⌊x 0⌋ = -m := by
      rw [Int.floor_eq_iff]
      constructor
      · push_cast; linarith [hg.1]
      · push_cast; linarith [hg.2]
    apply Subtype.ext
    rw [hm, coe_ofInt, hfloor, neg_neg]


end QOU.Archimedean.HyperbolicQuotient
