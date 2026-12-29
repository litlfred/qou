import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.Homeomorph.Lemmas

/-!
# SimplexGluing: an isotopy of the boundary extends over the collar

* `exists_extend_isotopy`: let `Φ` be an isotopy of `Z` from the identity: homeomorphisms `Φ s` for
  `-1 ≤ s ≤ 0`, continuous in `(z, s)` together with their inverses, with `Φ (-1) = id`. Then a space with a
  collar `c` of its boundary `Z` has a homeomorphism that is `Φ 0` on the boundary and does not move
  anything outside the collar.

So the identification of the boundary with `Z` matters only up to isotopy.

Archimedean step: T3 `exists_extend_isotopy`
-/

set_option autoImplicit false

open Topology Set

namespace QOU.Core.SimplexGluing

/-- **An isotopy of the boundary extends over the collar.** -/
theorem exists_extend_isotopy {Y Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z]
    {c : {x : Z × ℝ // -1 ≤ x.2 ∧ x.2 ≤ 0} → Y} (hc : IsClosedEmbedding c)
    (ho : IsOpen (c '' {x | -1 < x.1.2})) (Φ : ℝ → Z ≃ Z) (h1 : Φ (-1) = Equiv.refl Z)
    (hΦ : Continuous fun x : Z × ℝ => Φ x.2 x.1) (hΦ' : Continuous fun x : Z × ℝ => (Φ x.2).symm x.1) :
    ∃ h : Y ≃ Y, Continuous h ∧ Continuous h.symm ∧ (∀ y, y ∉ range c → h y = y) ∧
      ∀ x, h (c x) = c ⟨(Φ x.1.2 x.1.1, x.1.2), x.2⟩ := by
  -- One direction, for any such family.
  have key : ∀ Ψ : ℝ → Z ≃ Z, Ψ (-1) = Equiv.refl Z → Continuous (fun x : Z × ℝ => Ψ x.2 x.1) →
      ∃ H : Y → Y, Continuous H ∧ (∀ y, y ∉ range c → H y = y) ∧
        ∀ x, H (c x) = c ⟨(Ψ x.1.2 x.1.1, x.1.2), x.2⟩ := by
    intro Ψ hΨ1 hΨ
    have hH : ∀ y, ∃ v, (y ∉ range c → v = y) ∧
        ∀ x, c x = y → v = c ⟨(Ψ x.1.2 x.1.1, x.1.2), x.2⟩ := fun y => by
      by_cases hy : y ∈ range c
      · obtain ⟨x, rfl⟩ := hy
        exact ⟨_, fun h => absurd ⟨x, rfl⟩ h, fun x' hx' => by rw [hc.injective hx']⟩
      · exact ⟨y, fun _ => rfl, fun x hx => absurd ⟨x, hx⟩ hy⟩
    choose H hH1 hH2 using hH
    refine ⟨H, ?_, hH1, fun x => hH2 _ x rfl⟩
    rw [← continuousOn_univ, show (univ : Set Y) = range c ∪ (c '' {x | -1 < x.1.2})ᶜ from
      (eq_univ_of_forall fun y => by
        by_cases h : y ∈ c '' {x | -1 < x.1.2}
        · exact .inl (image_subset_range _ _ h)
        · exact .inr h).symm]
    refine ContinuousOn.union_of_isClosed ?_ (continuousOn_id.congr fun y hy => ?_)
      hc.isClosed_range ho.isClosed_compl
    · rw [continuousOn_iff_continuous_restrict]
      let e := hc.isEmbedding.toHomeomorph
      have : (range c).domRestrict H =
          (fun x => c ⟨(Ψ x.1.2 x.1.1, x.1.2), x.2⟩) ∘ e.symm := by
        funext y
        obtain ⟨x, rfl⟩ := e.surjective y
        rw [Function.comp_apply, e.symm_apply_apply]
        exact hH2 _ x rfl
      rw [this]
      exact (hc.continuous.comp (((hΨ.comp continuous_subtype_val).prodMk
        (continuous_snd.comp continuous_subtype_val)).subtype_mk _)).comp e.symm.continuous
    · by_cases h : y ∈ range c
      · obtain ⟨x, rfl⟩ := h
        have hx : x.1.2 = -1 := le_antisymm (not_lt.1 fun h => hy ⟨x, h, rfl⟩) x.2.1
        rw [hH2 _ x rfl, id]
        refine congrArg c (Subtype.ext (Prod.ext ?_ rfl))
        change Ψ x.1.2 x.1.1 = x.1.1
        rw [hx, hΨ1]; rfl
      · exact hH1 y h
  obtain ⟨H, a1, a2, a3⟩ := key Φ h1 hΦ
  obtain ⟨K, b1, b2, b3⟩ := key (fun s => (Φ s).symm) (by change (Φ (-1)).symm = _; rw [h1]; rfl) hΦ'
  refine ⟨⟨H, K, fun y => ?_, fun y => ?_⟩, a1, b1, a2, a3⟩
  · by_cases h : y ∈ range c
    · obtain ⟨x, rfl⟩ := h
      rw [a3, b3]
      exact congrArg c (Subtype.ext (Prod.ext ((Φ _).symm_apply_apply _) rfl))
    · rw [a2 y h, b2 y h]
  · by_cases h : y ∈ range c
    · obtain ⟨x, rfl⟩ := h
      rw [b3, a3]
      exact congrArg c (Subtype.ext (Prod.ext ((Φ _).apply_symm_apply _) rfl))
    · rw [b2 y h, a2 y h]

end QOU.Core.SimplexGluing
