import QOU.Transcendental.SimplexGluing.Collar
import Mathlib.Topology.Homeomorph.Lemmas

/-!
# SimplexGluing: gluing on a pinched layer does not change the space

A closed part of a space `W` is a layer of heights `-1 ≤ s ≤ m z` over a space `Z`. The part `-1 ≤ s ≤ 0`
is a collar, and the part `0 ≤ s ≤ m z` has been glued on.

* `exists_absorb`: `W` is homeomorphic to what is left when the glued part `s > 0` is taken away. Outside the
  layer nothing moves, and the top `(z, m z)` of the layer goes to the top `(z, 0)` of the collar.

Archimedean step: T3 `exists_absorb`
-/

set_option autoImplicit false

open Topology Set

namespace QOU.Core.SimplexGluing

/-- **Gluing on a pinched layer does not change the space.** -/
theorem exists_absorb {W Z : Type*} [TopologicalSpace W] [TopologicalSpace Z] {m : Z → ℝ}
    (hm : Continuous m) (hm0 : ∀ z, 0 ≤ m z)
    {j : {x : Z × ℝ // -1 ≤ x.2 ∧ x.2 ≤ m x.1} → W} (hj : IsClosedEmbedding j)
    (ho : IsOpen (j '' {x | -1 < x.1.2})) :
    ∃ h : W ≃ {w : W // ∀ x, j x = w → x.1.2 ≤ 0}, Continuous h ∧ Continuous h.symm ∧
      (∀ w, w ∉ range j → (h w).1 = w) ∧
        ∀ z, (h (j ⟨(z, m z), by dsimp only; linarith [hm0 z], le_rfl⟩)).1 =
          j ⟨(z, 0), by norm_num, hm0 z⟩ := by
  obtain ⟨f, hf, hf', hf1, hf2, hf3⟩ := exists_collar_equiv hm (d := fun _ => 1) continuous_const hm0
    (fun _ => zero_le_one) fun _ h => absurd h one_ne_zero
  let ι : {x : Z × ℝ // -1 ≤ x.2 ∧ x.2 ≤ 0} → {x : Z × ℝ // -1 ≤ x.2 ∧ x.2 ≤ m x.1} :=
    fun x => ⟨x.1, x.2.1, x.2.2.trans (hm0 _)⟩
  have hι : Continuous ι := continuous_subtype_val.subtype_mk _
  -- Continuity on a closed image can be tested on the layer.
  have hon : ∀ (S : Set {x : Z × ℝ // -1 ≤ x.2 ∧ x.2 ≤ m x.1}) (H : W → W)
      (K : S → W), Continuous K → (∀ x : S, H (j x) = K x) → ContinuousOn H (j '' S) := by
    intro S H K hK hH
    have hS : IsEmbedding (S.restrict j) := hj.isEmbedding.comp IsEmbedding.subtypeVal
    have hr : range (S.restrict j) = j '' S := range_restrict j S
    rw [← hr, continuousOn_iff_continuous_restrict]
    have : (range (S.restrict j)).domRestrict H = K ∘ hS.toHomeomorph.symm := by
      funext w
      obtain ⟨x, rfl⟩ := hS.toHomeomorph.surjective w
      rw [Function.comp_apply, Homeomorph.symm_apply_apply]
      exact hH x
    rw [this]
    exact hK.comp hS.toHomeomorph.symm.continuous
  have hC : IsClosed (j '' {x | -1 < x.1.2})ᶜ := ho.isClosed_compl
  -- The two maps.
  have hH : ∀ w, ∃ v, (∀ x, j x = w → v = j (ι (f x))) ∧ (w ∉ range j → v = w) := fun w => by
    by_cases hw : w ∈ range j
    · obtain ⟨x, rfl⟩ := hw
      exact ⟨_, fun y hy => by rw [hj.injective hy], fun h => absurd ⟨x, rfl⟩ h⟩
    · exact ⟨w, fun x hx => absurd ⟨x, hx⟩ hw, fun _ => rfl⟩
  have hG : ∀ w, ∃ v, (∀ x, j (ι x) = w → v = j (f.symm x)) ∧ (w ∉ range j → v = w) := fun w => by
    by_cases hw : ∃ x, j (ι x) = w
    · obtain ⟨x, rfl⟩ := hw
      refine ⟨j (f.symm x), fun y hy => ?_, fun h => absurd ⟨_, rfl⟩ h⟩
      have : y = x := Subtype.ext (congrArg (fun z => z.1) (hj.injective hy) :)
      rw [this]
    · exact ⟨w, fun x hx => absurd ⟨x, hx⟩ hw, fun _ => rfl⟩
  choose H hH1 hH2 using hH
  choose G hG1 hG2 using hG
  have hbot : ∀ x, x.1.2 = -1 → ι (f x) = x := fun x hx =>
    Subtype.ext (Prod.ext (hf1 x) ((hf2 x hx).trans hx.symm))
  have hbot' : ∀ x, x.1.2 = -1 → f.symm x = ι x := fun x hx => by
    rw [Equiv.symm_apply_eq]
    exact Subtype.ext (congrArg Subtype.val (hbot (ι x) hx)).symm
  have hlow : ∀ x, j x ∈ (j '' {x | -1 < x.1.2})ᶜ → x.1.2 = -1 := fun x hx =>
    le_antisymm (not_lt.1 fun h => hx ⟨x, h, rfl⟩) x.2.1
  have cH : Continuous H := by
    rw [← continuousOn_univ, show (univ : Set W) = j '' univ ∪ (j '' {x | -1 < x.1.2})ᶜ from
      (eq_univ_of_forall fun w => by
        by_cases h : w ∈ j '' {x | -1 < x.1.2}
        · exact .inl (image_mono (subset_univ _) h)
        · exact .inr h).symm]
    refine ContinuousOn.union_of_isClosed (hon univ H (fun x => j (ι (f x)))
      (hj.continuous.comp (hι.comp (hf.comp continuous_subtype_val))) fun x => hH1 _ _ rfl)
      (continuousOn_id.congr fun w hw => ?_) (hj.isClosedMap _ isClosed_univ) hC
    by_cases h : w ∈ range j
    · obtain ⟨x, rfl⟩ := h
      rw [hH1 _ x rfl, hbot x (hlow x hw), id]
    · exact hH2 w h
  have hA : {w : W | ∀ x, j x = w → x.1.2 ≤ 0} =
      j '' {x | x.1.2 ≤ 0} ∪ (j '' {x | -1 < x.1.2})ᶜ := by
    ext w
    constructor
    · intro h
      by_cases hw : w ∈ range j
      · obtain ⟨x, rfl⟩ := hw; exact .inl ⟨x, h x rfl, rfl⟩
      · exact .inr fun ⟨x, _, hx⟩ => hw ⟨x, hx⟩
    · rintro (⟨x, hx, rfl⟩ | h) y hy
      · rw [hj.injective hy]; exact hx
      · subst hy; rw [hlow y h]; norm_num
  have cG : ContinuousOn G {w : W | ∀ x, j x = w → x.1.2 ≤ 0} := by
    rw [hA]
    refine ContinuousOn.union_of_isClosed
      (hon {x | x.1.2 ≤ 0} G (fun x => j (f.symm ⟨x.1.1, x.1.2.1, x.2⟩))
        (hj.continuous.comp (hf'.comp
          ((continuous_subtype_val.comp continuous_subtype_val).subtype_mk _)))
        fun x => hG1 _ ⟨x.1.1, x.1.2.1, x.2⟩ rfl)
      (continuousOn_id.congr fun w hw => ?_)
      (hj.isClosedMap _ (isClosed_le (continuous_snd.comp continuous_subtype_val)
        continuous_const)) hC
    by_cases h : w ∈ range j
    · obtain ⟨x, rfl⟩ := h
      have hx := hlow x hw
      rw [hG1 _ ⟨x.1, x.2.1, by rw [hx]; norm_num⟩ rfl, hbot' _ hx]; rfl
    · exact hG2 w h
  have hHA : ∀ w x, j x = H w → x.1.2 ≤ 0 := fun w x hx => by
    by_cases h : w ∈ range j
    · obtain ⟨y, rfl⟩ := h
      rw [hH1 _ y rfl] at hx
      rw [hj.injective hx]; exact (f y).2.2
    · rw [hH2 w h] at hx; exact absurd ⟨x, hx⟩ h
  have hGH : ∀ w, G (H w) = w := fun w => by
    by_cases h : w ∈ range j
    · obtain ⟨y, rfl⟩ := h
      rw [hH1 _ y rfl, hG1 _ (f y) rfl, f.symm_apply_apply]
    · rw [hH2 w h, hG2 w h]
  have hHG : ∀ w : {w : W // ∀ x, j x = w → x.1.2 ≤ 0}, H (G w) = w := fun ⟨w, hw⟩ => by
    by_cases h : w ∈ range j
    · obtain ⟨y, rfl⟩ := h
      rw [hG1 _ ⟨y.1, y.2.1, hw y rfl⟩ rfl, hH1 _ _ rfl, f.apply_symm_apply]
    · change H (G w) = w
      rw [hG2 w h, hH2 w h]
  refine ⟨⟨fun w => ⟨H w, hHA w⟩, fun w => G w, hGH, fun w => Subtype.ext (hHG w)⟩,
    cH.subtype_mk _, continuousOn_iff_continuous_restrict.1 cG, hH2, fun z => ?_⟩
  refine (hH1 _ _ rfl).trans (congrArg j ?_)
  exact Subtype.ext (Prod.ext (hf1 _) (hf3 _ rfl))

end QOU.Core.SimplexGluing
