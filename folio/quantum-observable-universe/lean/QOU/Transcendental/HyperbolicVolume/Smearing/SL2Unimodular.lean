import QOU.Core.HyperbolicVolume.SL2Characters
import QOU.Transcendental.HyperbolicVolume.Smearing.SL2Topology
import QOU.Transcendental.MathlibExt.Smearing.Unimodular

/-!
# `SL₂(ℂ)` is unimodular

Archimedean step: T3 isMulRightInvariant_SL2

Left Haar measure on `SL₂(ℂ)` is right invariant, as `SL₂(ℂ)` has no characters.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume

open MeasureTheory Measure

/-- **`SL₂(ℂ)` is unimodular.** -/
theorem isMulRightInvariant_SL2 (μ : MeasureTheory.Measure SL2) [IsHaarMeasure μ] [InnerRegular μ] :
    μ.IsMulRightInvariant :=
  MathlibExt.Smearing.isMulRightInvariant_of_forall_hom (fun χ g => map_SLtwo_eq_one (Units.mk0 2 two_ne_zero)
    (isUnit_iff_ne_zero.2 (by norm_num)) χ g) μ

end QOU.HyperbolicVolume
