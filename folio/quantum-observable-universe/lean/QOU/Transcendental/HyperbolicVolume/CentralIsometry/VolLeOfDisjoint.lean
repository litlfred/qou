import QOU.Transcendental.HyperbolicVolume.Isometry.VolImageIsometry
import QOU.Transcendental.MathlibExt.FundamentalSet.MeasureLeOfDisjointImages

/-!
# Groups with a common commuting isometry: `vol_le_of_disjoint`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.HyperbolicVolume.CentralIsometry`.

Archimedean step: T3 `vol_le_of_disjoint`
-/

set_option autoImplicit false

open MeasureTheory Set
open QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-- A set that is disjoint from its translates by a countable group of isometries is no larger than a set that meets
every orbit. -/
theorem vol_le_of_disjoint {D : Subgroup (IsometryEquiv H3 H3)} [Countable D] {S F : Set H3} (hS : MeasurableSet S)
    (hF : MeasurableSet F) (hc : ∀ p, ∃ f ∈ D, f p ∈ F) (hd : ∀ f ∈ D, f ≠ 1 → ∀ p ∈ S, f p ∉ S) :
    H3.vol S ≤ H3.vol F := by
  refine MathlibExt.FundamentalSet.measure_le_of_disjoint_images (f := fun f : D => ⇑(f : H3 ≃ᵢ H3))
    (fun f => (f : H3 ≃ᵢ H3).toHomeomorph.measurableEmbedding)
    (fun f A => vol_image_isometry (f : H3 ≃ᵢ H3).isometry A) hS hF
    (fun p _ => by obtain ⟨f, hf, h⟩ := hc p; exact ⟨⟨f, hf⟩, h⟩) ?_
  intro f f' hff
  refine Set.disjoint_left.2 ?_
  rintro _ ⟨p, hp, rfl⟩ ⟨p', hp', h⟩
  refine hd _ (D.mul_mem (D.inv_mem f.2) f'.2) (fun h1 => hff ?_) p' hp' ?_
  · exact Subtype.ext (inv_mul_eq_one.1 h1)
  · have h2 : ((f : H3 ≃ᵢ H3)⁻¹ * f') p' = p := by
      change (f : H3 ≃ᵢ H3).symm ((f' : H3 ≃ᵢ H3) p') = p
      exact (congrArg _ h).trans ((f : H3 ≃ᵢ H3).symm_apply_apply p)
    rw [h2]; exact hp

end QOU.HyperbolicVolume
