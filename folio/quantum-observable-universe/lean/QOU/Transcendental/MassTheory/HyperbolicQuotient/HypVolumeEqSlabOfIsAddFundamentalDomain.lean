import QOU.Transcendental.MassTheory.HyperbolicQuotient.IsAddFundamentalDomainSlab
import QOU.Transcendental.MassTheory.HyperbolicVolumeMeasure
import QOU.Transcendental.MassTheory.HyperbolicVolumeMeasure.IntegralIoiHemisphereStrictMono
import QOU.Core.HorizontalTranslationGroup
import Mathlib.MeasureTheory.Group.FundamentalDomain

/-!
# `HyperbolicQuotient`, step 3 of 3: `hypVolume_eq_slab_of_isAddFundamentalDomain`

Split from `QOU.Transcendental.MassTheory.HyperbolicQuotient` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hypVolume_eq_slab_of_isAddFundamentalDomain
-/


namespace QOU.Archimedean.HyperbolicQuotient

open MeasureTheory Set
open QOU.Archimedean.HyperbolicVolume
variable (Γ : AddSubgroup (Fin 3 → ℝ))


/-- **The volume of `H³ / latticeE₀` is well defined and computed by the slab.**

Instantiates §4 at the fundamental domain of §6: any other fundamental domain for this
lattice carries the same hyperbolic volume. Nothing here is assumed — the invariance
came from `hypDensity`, and the domain was exhibited. -/
theorem hypVolume_eq_slab_of_isAddFundamentalDomain
    {D : Set (Fin 3 → ℝ)} (hD : IsAddFundamentalDomain (latticeE₀ : AddSubgroup (Fin 3 → ℝ)) D hypVolume) :
    hypVolume D = hypVolume slab :=
  hypVolume_eq_of_isAddFundamentalDomain (latticeE₀ : AddSubgroup (Fin 3 → ℝ)) hD isAddFundamentalDomain_slab


end QOU.Archimedean.HyperbolicQuotient
