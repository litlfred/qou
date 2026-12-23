import QOU.Transcendental.HyperbolicVolume.CyclicQuotient.MeasurableT

/-!
# Quotients of H³ by one Möbius map: `volPres_zpow`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.HyperbolicVolume.CyclicQuotient`.

Archimedean step: T3 `volPres_zpow`
-/

set_option autoImplicit false

open MeasureTheory Set
open QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-- The powers of a volume-preserving isometry preserve volume. -/
theorem volPres_zpow {k : H3 ≃ᵢ H3} (hk : ∀ A : Set H3, H3.vol (k '' A) = H3.vol A) (n : ℤ) :
    ∀ A : Set H3, H3.vol ((k ^ n) '' A) = H3.vol A := by
  have h1 : ∀ A : Set H3, H3.vol ((k⁻¹ : H3 ≃ᵢ H3) '' A) = H3.vol A := fun A => by
    rw [← hk ((k⁻¹ : H3 ≃ᵢ H3) '' A), image_image]
    congr 1
    convert image_id A using 2

    exact k.apply_symm_apply _
  induction n with
  | zero => intro A; congr 1; exact image_id A
  | succ n ih => intro A; rw [zpow_add_one, IsometryEquiv.coe_mul, image_comp, ih, hk]
  | pred n ih => intro A; rw [zpow_sub_one, IsometryEquiv.coe_mul, image_comp, ih, h1]

end QOU.HyperbolicVolume
