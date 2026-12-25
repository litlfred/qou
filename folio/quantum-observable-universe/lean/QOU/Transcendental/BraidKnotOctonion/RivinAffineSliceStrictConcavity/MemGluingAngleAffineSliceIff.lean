import QOU.Transcendental.BraidKnotOctonion.RivinAffineSliceStrictConcavity.RegularStrictMaxIdealSimplexVolume
import QOU.Transcendental.BraidKnotOctonion.RivinAffineSliceStrictConcavity

/-!
# `RivinAffineSliceStrictConcavity`, step 9 of 17: `mem_gluingAngleAffineSlice_iff`

Split from `QOU.Transcendental.BraidKnotOctonion.RivinAffineSliceStrictConcavity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 mem_gluingAngleAffineSlice_iff
-/

set_option autoImplicit false

namespace QOU.Transcendental.BraidKnotOctonion.RivinAffineSlice

open Real Set QOU.MathlibExt QOU.Knot.Rivin
open scoped BigOperators

theorem mem_gluingAngleAffineSlice_iff {n e : ℕ} (G : GluingData n e)
    (θ : Fin n → Fin 3 → ℝ) :
    θ ∈ gluingAngleAffineSlice G ↔
      (∀ i : Fin n, θ i 0 + θ i 1 + θ i 2 = Real.pi) ∧
        (∀ k : Fin e, ∑ i : Fin n, ∑ j : Fin 3, (G.exp k i j : ℝ) * θ i j = 2 * Real.pi) := by
  rw [gluingAngleAffineSlice, AffineSubspace.mem_comap, AffineSubspace.mem_mk',
    Submodule.mem_bot, vsub_eq_zero_iff_eq]
  change gluingConstraintLinearMap G θ = gluingRhs n e ↔ _
  rw [Prod.ext_iff, funext_iff, funext_iff]
  rfl

end QOU.Transcendental.BraidKnotOctonion.RivinAffineSlice
