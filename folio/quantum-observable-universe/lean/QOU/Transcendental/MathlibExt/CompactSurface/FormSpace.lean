import QOU.Transcendental.MathlibExt.CompactSurface.FormSpace.QuotMapFormOf

/-!
# Holomorphic 1-forms as functions with bounded poles

`genus_eq_finrank`: the genus, defined as the dimension of the space of holomorphic 1-forms, is the
dimension of the space of the functions `h` for which `h dF` has no poles.

Archimedean step: T3 genus_eq_finrank
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace CompactSurface

variable {X : CompactRiemannSurface}

/-- **Holomorphic forms are the products `h dF` without poles.** -/
theorem genus_eq_finrank {F : Mero X.X} (hF : F ∉ Set.range (algebraMap ℂ (Mero X.X))) :
    genus X = Module.finrank ℂ (dSpace F) := by
  refine (LinearEquiv.ofBijective ((quotMap F).codRestrict (dSpace F) (quotMap_mem hF))
    ⟨fun a b hab => quotMap_injective hF (congrArg Subtype.val hab), fun h => ?_⟩).finrank_eq
  obtain ⟨g, hg⟩ := mk_surjective h.1
  have hh : mk g ∈ dSpace F := by rw [hg]; exact h.2
  exact ⟨⟨formOf F g, formOf_mem hF hh⟩, Subtype.ext ((quotMap_formOf hF hh).trans hg)⟩

end CompactSurface
