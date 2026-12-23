import QOU.Transcendental.HyperbolicVolume.Cone.InvHImageIdealTet
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Volume

set_option autoImplicit false

/-!
# Ideal tetrahedra as cones: `vol_image_of_inverse`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Cone`.

Archimedean step: T3 `vol_image_of_inverse`
-/

open MeasureTheory Set Complex QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-- A map of `H³` with a measurable inverse, which preserves the volume of measurable sets,
preserves the (outer) volume of every set. -/
theorem vol_image_of_inverse {f g : H3 → H3} (hfg : Function.LeftInverse g f)
    (hgf : Function.RightInverse g f) (hf : Measurable f) (hg : Measurable g)
    (h : ∀ S, MeasurableSet S → H3.vol (f '' S) = H3.vol S) (S : Set H3) :
    H3.vol (f '' S) = H3.vol S := by
  let e : H3 ≃ᵐ H3 := ⟨⟨g, f, hgf, hfg⟩, hg, hf⟩
  have hmap : Measure.map e H3.vol = H3.vol := by
    ext T hT
    rw [e.map_apply]
    show H3.vol (g ⁻¹' T) = _
    rw [← image_eq_preimage_of_inverse hfg hgf, h T hT]
  rw [image_eq_preimage_of_inverse hfg hgf]
  have := e.map_apply (μ := H3.vol) S
  rw [hmap] at this
  exact this.symm

end QOU.HyperbolicVolume
