import QOU.Transcendental.VolumeConjecture.Statement

/-!
# The volume conjecture depends only on the link type and on the volume

* Equivalent polygonal links have homeomorphic complements in `S³`.
* `volumeConjectureFor_iff`: if a link `L'` equivalent to `L` has a complement of the hyperbolic volume `v`, then the volume conjecture for `L` says that the
  growth rate of `L'` is `v`. So one hyperbolic structure is enough, on any representative.

Archimedean step: T3 `volumeConjectureFor_iff`
-/

set_option autoImplicit false

namespace QOU.VolumeConjecture

open Set QOU.HyperbolicVolume QOU.LinkCarrier.KashaevJones QOU.MathlibExt.PL QOU.MathlibExt.PL.GeomBraid Filter
open _root_.MathlibExt.SphereChart

/-- **One hyperbolic structure on the complement of an equivalent link decides the volume.** -/
theorem volumeConjectureFor_iff {L L' : PolygonalLink ℝ (Fin 3 → ℝ)} (h : DeltaEquiv L L') (hL : 0 < L.k) (hL' : 0 < L'.k) {v : ℝ}
    (hv : HasHyperbolicVolume (linkCompl L') v) :
    Nonempty (linkCompl L ≃ₜ linkCompl L') ∧ HasHyperbolicVolume (linkCompl L) v ∧
      (VolumeConjectureFor L hL ↔ Tendsto (jonesGrowth ⟨⟦L'⟧, hL'⟩) atTop (nhds v)) := by
  obtain ⟨I⟩ := h.ambientIsotopic
  obtain ⟨Φ, hΦ⟩ := exists_extension (I.H 1)
  have im : ∀ y, y ∈ linkInSphere L ↔ Φ y ∈ linkInSphere L' := fun y => by
    have e : Φ '' linkInSphere L = linkInSphere L' := by
      rw [linkInSphere, linkInSphere, ← AmbientIsotopy.image_carrier I, image_image, image_image]
      exact image_congr fun x _ => hΦ x
    rw [← e, Φ.injective.mem_set_image]
  let e : linkCompl L ≃ₜ linkCompl L' := Φ.subtype fun y => not_congr (im y)
  have hv' : HasHyperbolicVolume (linkCompl L) v := by
    obtain ⟨Γ, p, free, cov, surj, orb, T⟩ := hv
    exact ⟨Γ, (e.symm : C(linkCompl L', linkCompl L)).comp p, free, e.symm.comp_isCoveringMap cov, e.symm.surjective.comp surj,
      fun y y' => e.symm.injective.eq_iff.trans (orb y y'), T⟩
  have c : (⟨⟦L⟧, hL⟩ : linkTypes.carrier) = ⟨⟦L'⟧, hL'⟩ := Subtype.ext (Quotient.sound h)
  refine ⟨⟨e⟩, hv', fun H => c ▸ H v hv', fun H w hw => ?_⟩
  rw [hw.eq_of_homeomorph hv' (.refl _), c]
  exact H

end QOU.VolumeConjecture
