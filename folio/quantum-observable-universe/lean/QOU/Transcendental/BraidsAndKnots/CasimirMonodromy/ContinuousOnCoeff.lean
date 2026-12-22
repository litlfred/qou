import QOU.Transcendental.HeckeTemperleyLieb.KZHolonomy.BraidRep
import QOU.Transcendental.MathlibExt.KZHolonomy.KZForm.KzFormOfIsFlatOn

/-!
# The coefficient of the transport equation along a half-turn is continuous

Archimedean step: T3 `continuousOn_coeffOf` (continuity of the connection form along `γ_j`).
-/

set_option autoImplicit false

open Set

namespace KZHolonomy

variable {m : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]

theorem continuousOn_coeffOf {Ω : Fin (m + 1) → Fin (m + 1) → A} (κ : ℂ) (hΩ : General.FourT Ω)
    (j : Fin m) : ContinuousOn (fun t => kzFormOf Ω κ (genPath j t) (genPath' j t)) (Icc 0 1) :=
  continuousOn_transportCoeff
    (fun _ ht => ((kzFormOf_isFlatOn hΩ κ).hasFDerivAt _
      (kzRegion_subset_injective _ (genPath_mem j ht))).continuousAt)
    (fun t _ => (hasDerivAt_genPath j t).continuousAt.continuousWithinAt)
    (continuous_genPath' j).continuousOn

end KZHolonomy
