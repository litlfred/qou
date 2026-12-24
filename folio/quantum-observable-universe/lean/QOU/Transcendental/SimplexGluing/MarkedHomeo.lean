import Mathlib.Topology.Maps.Proper.Basic
import QOU.Core.SurfaceGluing
import QOU.Transcendental.SimplexGluing.Space

/-!
# SimplexGluing: two triangulations with the same gluing differ by a homeomorphism

* `exists_marked_homeo`: let `μ` and `ν` be triangulations of `Z` and of `Y` by closed continuous maps, both glued by
  the closed surface `E`. Then a homeomorphism from `Z` to `Y` takes `μ` to `ν`.

Archimedean step: T3 `exists_marked_homeo`
-/

set_option autoImplicit false

open Set

namespace QOU.Core.SimplexGluing

open Point

universe u

/-- **Two triangulations with the same gluing differ by a homeomorphism.** -/
theorem exists_marked_homeo {S : Type*} {Z Y : Type u} [Finite S] [TopologicalSpace Z] [TopologicalSpace Y]
    {E : Glue S (Fin 3)}
    (hE : E.IsSurf) {μ : S → Point (Fin 3) ℝ 2 → Z} {ν : S → Point (Fin 3) ℝ 2 → Y} (mμ : IsMarked μ)
    (rμ : Respects ℝ E μ) (pμ : ∀ s, IsProperMap (μ s)) (mν : IsMarked ν) (rν : Respects ℝ E ν)
    (pν : ∀ s, IsProperMap (ν s)) : ∃ h : Z ≃ Y, Continuous h ∧ Continuous h.symm ∧ ∀ s a, h (μ s a) = ν s a := by
  -- One direction.
  have key : ∀ {Z Y : Type u} [TopologicalSpace Z] [TopologicalSpace Y] {μ : S → Point (Fin 3) ℝ 2 → Z}
      {ν : S → Point (Fin 3) ℝ 2 → Y}, IsMarked μ → Respects ℝ E μ → (∀ s, IsProperMap (μ s)) → Respects ℝ E ν →
      (∀ s, IsProperMap (ν s)) → ∃ h : Z → Y, Continuous h ∧ ∀ s a, h (μ s a) = ν s a := by
    intro Z Y _ _ μ ν mμ rμ pμ rν pν
    have ex : ∀ z, ∃ y, ∀ s a, μ s a = z → y = ν s a := fun z => by
      obtain ⟨s, a, rfl⟩ := mμ.surj z
      exact ⟨ν s a, fun s' a' e => rν.of_rel (hE.rel_of_eq mμ rμ e.symm)⟩
    choose h hh using ex
    have hh' : ∀ s a, h (μ s a) = ν s a := fun s a => hh _ s a rfl
    refine ⟨h, continuous_iff_isClosed.2 fun C hC => ?_, hh'⟩
    have : h ⁻¹' C = ⋃ s, μ s '' (ν s ⁻¹' C) := by
      ext z
      rw [mem_iUnion]
      constructor
      · intro hz
        obtain ⟨s, a, rfl⟩ := mμ.surj z
        exact ⟨s, a, by rw [mem_preimage, ← hh']; exact hz, rfl⟩
      · rintro ⟨s, a, ha, rfl⟩
        rw [mem_preimage, hh']; exact ha
    rw [this]
    exact isClosed_iUnion_of_finite fun s => (pμ s).isClosedMap _ (hC.preimage (pν s).continuous)
  obtain ⟨h, ch, hh⟩ := key mμ rμ pμ rν pν
  obtain ⟨k, ck, hk⟩ := key mν rν pν rμ pμ
  refine ⟨⟨h, k, fun z => ?_, fun y => ?_⟩, ch, ck, hh⟩
  · obtain ⟨s, a, rfl⟩ := mμ.surj z
    rw [hh, hk]
  · obtain ⟨s, a, rfl⟩ := mν.surj y
    rw [hk, hh]

end QOU.Core.SimplexGluing
