import QOU.Transcendental.HeckeTemperleyLieb.KZHolonomy.BraidRep
import QOU.Transcendental.MathlibExt.KZHolonomy.KZForm.KzFormOfIsFlatOn

/-!
# The coefficient of the transport equation along the segment to `p_σ` is continuous

Archimedean step: T3 `continuousOn_radial_basePt` (continuity of the connection form).
-/

set_option autoImplicit false

open Set

namespace KZHolonomy

variable {m : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]

theorem continuousOn_radial_basePt {Ω : Fin (m + 1) → Fin (m + 1) → A} (κ : ℂ)
    (hΩ : General.FourT Ω) (σ : Equiv.Perm (Fin (m + 1))) :
    ContinuousOn (radialX (kzFormOf Ω κ) (kzCenter (m + 1)) (basePt σ)) (Icc 0 1) :=
  continuousOn_radialX fun _ ht => ((kzFormOf_isFlatOn hΩ κ).hasFDerivAt _
    (kzRegion_subset_injective _ (seg_mem_of_starConvex (starConvex_kzRegion (m + 1))
      (basePt_mem σ) ht))).continuousAt

end KZHolonomy
