/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.ConnectedSum.Carry
import BraidKnotOctonion.Topology.PL.Schoenflies.Flow
import BraidKnotOctonion.Topology.PL.Schoenflies.HomeoDelta

set_option autoImplicit false

/-!
# A shift moves a link to a Δ-equivalent link

A shift (`IsShift`) is composed of steps `x ↦ x + v x` with a displacement `v` that shortens distances, and of such bijections seen
through a piecewise-linear homeomorphism `H`.

* `IsShift.deltaEquiv` — a link and its image under a shift are Δ-equivalent.

*Why:* in one step the edges move on straight lines through links (`deltaEquiv_step`). For a step seen through `H`, the image of the link
under `H` is moved, and `H⁻¹` carries the two Δ-equivalent links back to Δ-equivalent links (`DeltaEquiv.mapsLink`).
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink

variable {L K M N P : PolygonalLink ℝ (Fin 3 → ℝ)}

/-- **One step.** -/
theorem deltaEquiv_step {F v : (Fin 3 → ℝ) → Fin 3 → ℝ} {c : ℝ} (hF : ∀ x, F x = x + v x) (hc : 0 ≤ c) (hc1 : c < 1)
    (hv : ∀ x y, ‖v x - v y‖ ≤ c * ‖x - y‖) (h : MapsLink F L M) : DeltaEquiv L M := by
  obtain ⟨K, h1, h2⟩ := h
  refine h1.deltaEquiv.trans _ _ _ ?_
  have inj : ∀ θ : unitInterval, Function.Injective fun x => x + θ.1 • v x := fun θ => (bijective_add hc hc1 fun x y => by
    rw [← smul_sub, norm_smul, Real.norm_of_nonneg θ.2.1]
    exact (mul_le_of_le_one_left (norm_nonneg _) θ.2.2).trans (hv x y)).1
  have aff : ∀ θ : unitInterval, ∀ e ∈ K.dedges, AffOn (fun x => x + θ.1 • v x) (segment ℝ e.1 e.2) := fun θ e he => by
    obtain ⟨A, hA⟩ := h2.aff e he
    refine ⟨(1 - θ.1) • AffineMap.id ℝ _ + θ.1 • A, fun x hx => ?_⟩
    have h3 := hA hx
    rw [hF] at h3
    simp only [AffineMap.coe_add, AffineMap.coe_smul, Pi.add_apply, Pi.smul_apply, AffineMap.id_apply, ← h3]
    module
  refine EdgeSystem.deltaEquiv_of_straight (I := K.dedges) (fun θ e => e.1.1 + θ.1 • v e.1.1) (fun θ e => e.1.2 + θ.1 • v e.1.2)
    (fun e => ⟨_, _, fun _ => rfl⟩) (fun e => ⟨_, _, fun _ => rfl⟩) (fun θ => edgeSystem_map (inj θ) (aff θ)) ?_ ?_
  · rw [edgeSet_map (H := fun x => x + (0 : unitInterval).1 • v x)]
    simp
  · rw [edgeSet_map (H := fun x => x + (1 : unitInterval).1 • v x), h2.eq]
    refine image_congr fun e _ => ?_
    simp [Prod.map, hF]

/-- The points of the image. -/
lemma IsImage.carrier {H : (Fin 3 → ℝ) → Fin 3 → ℝ} (h : IsImage H L M) : M.carrier = H '' L.carrier := by
  have hs : ∀ e ∈ L.dedges, segment ℝ (H e.1) (H e.2) = H '' segment ℝ e.1 e.2 := fun e he => by
    obtain ⟨A, hA⟩ := h.aff e he
    rw [hA.image_eq, image_segment, hA (left_mem_segment ℝ _ _), hA (right_mem_segment ℝ _ _)]
  ext y
  rw [mem_carrier]
  constructor
  · rintro ⟨e, he, hy⟩
    rw [h.eq] at he
    obtain ⟨f, hf, rfl⟩ := he
    obtain ⟨x, hx, rfl⟩ := hs f hf ▸ hy
    exact ⟨x, mem_carrier.2 ⟨f, hf, hx⟩, rfl⟩
  · rintro ⟨x, hx, rfl⟩
    obtain ⟨e, he, hx⟩ := mem_carrier.1 hx
    refine ⟨Prod.map H H e, by rw [h.eq]; exact ⟨e, he, rfl⟩, ?_⟩
    rw [Prod.map_fst, Prod.map_snd, hs e he]; exact ⟨x, hx, rfl⟩

lemma IsImage.vset {H : (Fin 3 → ℝ) → Fin 3 → ℝ} (h : IsImage H L M) : vset M = H '' vset L := by
  unfold QOU.MathlibExt.PL.vset
  rw [h.eq, image_image, image_image]; rfl

/-- The image of the image. -/
lemma MapsLink.comp {F G : (Fin 3 → ℝ) → Fin 3 → ℝ} (hF : Function.Injective F) (h : MapsLink F L N) (h' : MapsLink G N P) :
    MapsLink (G ∘ F) L P := by
  obtain ⟨K, h1, h2⟩ := h
  obtain ⟨N₁, h3, h4⟩ := h'
  -- the subdivision of `N` comes from a subdivision of `K`
  have hsub : F ⁻¹' vset N₁ ⊆ K.carrier := fun x hx => by
    have h5 : F x ∈ N.carrier := h3.carrier_eq ▸ vset_subset_carrier N₁ hx
    rw [h2.carrier] at h5
    obtain ⟨y, hy, e⟩ := h5
    exact hF e ▸ hy
  obtain ⟨K₁, h5, h6⟩ := exists_cut_at ((vset_finite N₁).preimage hF.injOn) K hsub
  obtain ⟨N₂, h7⟩ := exists_image hF (h2.aff_sub h5)
  have h8 := h2.subdividedBy h5 h7
  have h9 : N₂.dedges = N₁.dedges := h8.unique h3 (by
    rw [h7.vset, h6, image_union, ← h2.vset, image_preimage_eq_inter_range]
    refine Subset.antisymm (union_subset h3.vset_subset inter_subset_left) fun y hy => ?_
    have h10 : y ∈ N.carrier := h3.carrier_eq ▸ vset_subset_carrier N₁ hy
    rw [h2.carrier] at h10
    exact Or.inr ⟨hy, image_subset_range _ _ h10⟩)
  refine ⟨K₁, h1.trans h5, fun e he => ?_, ?_⟩
  · obtain ⟨A, hA⟩ := h7.aff e he
    have he' : Prod.map F F e ∈ N₁.dedges := by rw [← h9, h7.eq]; exact ⟨e, he, rfl⟩
    obtain ⟨B, hB⟩ := h4.aff _ he'
    refine ⟨B.comp A, fun x hx => ?_⟩
    have h10 : A x ∈ segment ℝ (Prod.map F F e).1 (Prod.map F F e).2 := by
      rw [Prod.map_fst, Prod.map_snd, hA (left_mem_segment ℝ _ _), hA (right_mem_segment ℝ _ _), ← image_segment]; exact ⟨x, hx, rfl⟩
    rw [Function.comp_apply, hA hx, hB h10]; rfl
  · rw [h4.eq, ← h9, h7.eq, image_image]; rfl

/-- The inverse carries the image back. -/
lemma IsImage.symm {H : (Fin 3 → ℝ) ≃ (Fin 3 → ℝ)} (h : IsImage H L M) : IsImage H.symm M L := by
  refine ⟨fun e he => ?_, ?_⟩
  · rw [h.eq] at he
    obtain ⟨⟨a, b⟩, hab, rfl⟩ := he
    have hne : H b - H a ≠ 0 := sub_ne_zero.2 fun e => dedges_ne hab (H.injective e).symm
    obtain ⟨i, hi⟩ := Function.ne_iff.1 hne
    let ℓ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ := ((H b - H a) i)⁻¹ • LinearMap.proj i
    refine ⟨(ℓ.smulRight (b - a)).toAffineMap + AffineMap.const ℝ _ (a - ℓ (H a) • (b - a)), ?_⟩
    rintro _ ⟨α, β, h1, h2, h3, rfl⟩
    obtain rfl : α = 1 - β := by linarith
    have h4 : ℓ (H b) - ℓ (H a) = 1 := by rw [← map_sub]; exact inv_mul_cancel₀ hi
    simp only [Prod.map_fst, Prod.map_snd]
    rw [← (h.aff _ hab).comb h2 (by linarith), H.symm_apply_apply, (h.aff _ hab).comb h2 (by linarith)]
    simp only [AffineMap.coe_add, Pi.add_apply, LinearMap.coe_toAffineMap, LinearMap.smulRight_apply, AffineMap.const_apply, map_add,
      map_smul]
    rw [show ℓ (H b) = 1 + ℓ (H a) by linear_combination h4]
    module
  · rw [h.eq, image_image]
    refine Eq.symm ((image_congr fun e _ => ?_).trans (image_id _))
    exact Prod.ext (H.symm_apply_apply _) (H.symm_apply_apply _)

lemma IsShift.isPL {F : (Fin 3 → ℝ) ≃ (Fin 3 → ℝ)} (h : IsShift F) : IsPL ℝ F := by
  induction h with
  | refl => exact IsPL.id ℝ
  | step _ _ _ _ h => exact h
  | trans _ _ h1 h2 => exact h2.comp h1
  | conj _ hH h1 => exact hH.isPL_symm.comp (h1.comp hH.isPL)

/-- **A shift moves a link to a Δ-equivalent link.** -/
theorem IsShift.deltaEquiv {F : (Fin 3 → ℝ) ≃ (Fin 3 → ℝ)} (h : IsShift F) : ∀ {L M}, MapsLink F L M → DeltaEquiv L M := by
  induction h with
  | refl =>
    exact fun {L M} h => deltaEquiv_step (v := fun _ => 0) (c := 0) (fun x => by simp) le_rfl one_pos (fun x y => by simp) h
  | step F v c hF _ hc hc1 hv => exact fun {L M} h => deltaEquiv_step hF hc hc1 hv h
  | @trans F G hF hG ih1 ih2 =>
    intro L M h
    obtain ⟨N, h1⟩ := exists_mapsLink hF.isPL F.injective L
    obtain ⟨P, h2⟩ := exists_mapsLink hG.isPL G.injective N
    exact ((ih1 h1).trans _ _ _ (ih2 h2)).trans _ _ _ (mapsLink_unique (G.injective.comp F.injective) (h1.comp F.injective h2) h)
  | @conj F H hF hH ih =>
    intro L M h
    obtain ⟨N, h1⟩ := exists_mapsLink hH.isPL H.injective L
    obtain ⟨P, h2⟩ := exists_mapsLink hF.isPL F.injective N
    obtain ⟨Q, h3⟩ := exists_mapsLink hH.isPL_symm H.symm.injective P
    obtain ⟨K, h4, h5⟩ := id h1
    have h6 : DeltaEquiv K Q := (ih h2).mapsLink hH.isPL_symm H.symm.injective ⟨N, SeifertSurface.SubdividedBy.refl N, h5.symm⟩ h3
    exact (h4.deltaEquiv.trans _ _ _ h6).trans _ _ _ (mapsLink_unique (H.symm.injective.comp (F.injective.comp H.injective))
      ((h1.comp H.injective h2).comp (F.injective.comp H.injective) h3) h)

end QOU.MathlibExt.PL
