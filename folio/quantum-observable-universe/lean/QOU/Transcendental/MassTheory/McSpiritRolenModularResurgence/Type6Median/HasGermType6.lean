import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Type6Median.CoeffBorelType6

/-!
# The median sum of the Type-6 series: `hasGerm_type6`

A step of `Type6Median`.

Archimedean step: T2 hasGerm_type6
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory Asymptotics

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open MathlibExt.MedianSum MathlibExt.EisensteinHalf
open scoped Real

/-- The Borel transform, continued. -/
theorem hasGerm_type6 :
    HasGerm (borel 1 type6Series) fun u => 4 * I / π * kerSum dd aa (dk 1) u := by
  have h := hasGerm_poly_add_kerSum (K := 4 * I / π) (ψ := borel 1 type6Series) (ℓ := 1)
    (by simp [dd]) aa_ne (fun x hx => dk_small 1 hx) (analyticAt_dk_ball 1)
    (fun x hx => hasSum_dk 1 hx)
    hdd fun n _ => by rw [coeff_borel_type6, cc_eq]
  convert h using 2 with u
  simp [coeff_borel_type6, cc_eq, kk]

end QOU.MassTheory.McSpiritRolenModularResurgence
