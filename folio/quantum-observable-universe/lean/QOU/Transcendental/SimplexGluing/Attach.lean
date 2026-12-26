import QOU.Transcendental.SimplexGluing.Absorb

/-!
# SimplexGluing: attaching a pinched layer to a space with a collared boundary

`Y` is a space with a collar `c : Z × [-1, 0] → Y` of its boundary `s = 0`. A space `W` is made from `Y` by
gluing on the pinched layer `0 ≤ s ≤ m z` along `s = 0`.

* `exists_attach`: `W` is homeomorphic to `Y`. Outside the collar nothing moves, and the top `(z, m z)` of
  the layer goes to the boundary point `(z, 0)` of `Y`.

So layers can be attached one after the other: the new boundary has a collar again, namely `h⁻¹ ∘ c`.

Archimedean step: T3 `exists_attach`
-/

set_option autoImplicit false

open Topology Set

namespace QOU.Core.SimplexGluing

/-- **Attaching a pinched layer does not change the space.** -/
theorem exists_attach {W Y Z : Type*} [TopologicalSpace W] [TopologicalSpace Y] [TopologicalSpace Z]
    {m : Z → ℝ} (hm : Continuous m) (hm0 : ∀ z, 0 ≤ m z)
    {c : {x : Z × ℝ // -1 ≤ x.2 ∧ x.2 ≤ 0} → Y} (hc : IsClosedEmbedding c)
    (ho : IsOpen (c '' {x | -1 < x.1.2})) {i : Y → W} (hi : IsClosedEmbedding i)
    {l : {x : Z × ℝ // 0 ≤ x.2 ∧ x.2 ≤ m x.1} → W} (hl : IsClosedEmbedding l)
    (hW : ∀ w, w ∈ range i ∨ w ∈ range l)
    (hil : ∀ y x, i y = l x ↔ x.1.2 = 0 ∧ y = c ⟨(x.1.1, 0), by norm_num, le_rfl⟩) :
    ∃ h : W ≃ Y, Continuous h ∧ Continuous h.symm ∧ (∀ y, y ∉ range c → h (i y) = y) ∧
      ∀ z, h (l ⟨(z, m z), hm0 z, le_rfl⟩) = c ⟨(z, 0), by norm_num, le_rfl⟩ := by
  -- The collar and the layer together.
  have hj : ∀ x : {x : Z × ℝ // -1 ≤ x.2 ∧ x.2 ≤ m x.1}, ∃ w,
      (∀ h : x.1.2 ≤ 0, w = i (c ⟨x.1, x.2.1, h⟩)) ∧ ∀ h : 0 ≤ x.1.2, w = l ⟨x.1, h, x.2.2⟩ := by
    intro x
    rcases lt_trichotomy x.1.2 0 with h | h | h
    · exact ⟨i (c ⟨x.1, x.2.1, h.le⟩), fun _ => rfl, fun h' => absurd h' h.not_ge⟩
    · refine ⟨i (c ⟨x.1, x.2.1, h.le⟩), fun _ => rfl, fun h' => (hil _ _).2 ⟨h, congrArg c ?_⟩⟩
      exact Subtype.ext (Prod.ext rfl h)
    · exact ⟨l ⟨x.1, h.le, x.2.2⟩, fun h' => absurd h' h.not_ge, fun _ => rfl⟩
  choose j hj1 hj2 using hj
  have hs : Continuous fun x : {x : Z × ℝ // -1 ≤ x.2 ∧ x.2 ≤ m x.1} => x.1.2 :=
    continuous_snd.comp continuous_subtype_val
  have cj : Continuous j := by
    rw [← continuousOn_univ, show (univ : Set {x : Z × ℝ // -1 ≤ x.2 ∧ x.2 ≤ m x.1}) =
      {x | x.1.2 ≤ 0} ∪ {x | 0 ≤ x.1.2} from (Set.ext fun x => ⟨fun _ => le_total x.1.2 0, fun _ => trivial⟩)]
    refine ContinuousOn.union_of_isClosed ?_ ?_ (isClosed_le hs continuous_const)
      (isClosed_le continuous_const hs)
    · rw [continuousOn_iff_continuous_restrict]
      exact ((hi.continuous.comp hc.continuous).comp
        ((continuous_subtype_val.comp continuous_subtype_val).subtype_mk
          fun x => ⟨x.1.2.1, x.2⟩)).congr fun x => (hj1 x.1 x.2).symm
    · rw [continuousOn_iff_continuous_restrict]
      exact (hl.continuous.comp ((continuous_subtype_val.comp continuous_subtype_val).subtype_mk
        fun x => ⟨x.2, x.1.2.2⟩)).congr fun x => (hj2 x.1 x.2).symm
  have jinj : Function.Injective j := by
    have key : ∀ x y, x.1.2 ≤ 0 → 0 ≤ y.1.2 → j x = j y → x = y := fun x y hx hy h => by
      rw [hj1 x hx, hj2 y hy] at h
      obtain ⟨h1, h2⟩ := (hil _ _).1 h
      have h3 := congrArg Subtype.val (hc.injective h2)
      exact Subtype.ext (h3.trans (Prod.ext rfl h1.symm))
    intro x y h
    rcases le_total x.1.2 0 with hx | hx <;> rcases le_total y.1.2 0 with hy | hy
    · rw [hj1 x hx, hj1 y hy] at h
      exact Subtype.ext (congrArg Subtype.val (hc.injective (hi.injective h)) :)
    · exact key x y hx hy h
    · exact (key y x hy hx h.symm).symm
    · rw [hj2 x hx, hj2 y hy] at h
      exact Subtype.ext (congrArg Subtype.val (hl.injective h) :)
  have jcl : IsClosedMap j := by
    intro S hS
    have e : j '' S = i '' (c '' {x | ∃ h,
          (⟨x.1, x.2.1, h⟩ : {x : Z × ℝ // -1 ≤ x.2 ∧ x.2 ≤ m x.1}) ∈ S}) ∪
        l '' {x | ∃ h, (⟨x.1, h, x.2.2⟩ : {x : Z × ℝ // -1 ≤ x.2 ∧ x.2 ≤ m x.1}) ∈ S} := by
      ext w
      constructor
      · rintro ⟨x, hx, rfl⟩
        rcases le_total x.1.2 0 with h | h
        · exact .inl ⟨_, ⟨⟨x.1, x.2.1, h⟩, ⟨x.2.2, hx⟩, rfl⟩, (hj1 x h).symm⟩
        · exact .inr ⟨⟨x.1, h, x.2.2⟩, ⟨x.2.1, hx⟩, (hj2 x h).symm⟩
      · rintro (⟨_, ⟨x, ⟨h, hx⟩, rfl⟩, rfl⟩ | ⟨x, ⟨h, hx⟩, rfl⟩)
        · exact ⟨_, hx, hj1 _ x.2.2⟩
        · exact ⟨_, hx, hj2 _ x.2.1⟩
    rw [e]
    refine IsClosed.union (hi.isClosedMap _ (hc.isClosedMap _ ?_)) (hl.isClosedMap _ ?_)
    · have : {x : {x : Z × ℝ // -1 ≤ x.2 ∧ x.2 ≤ 0} |
          ∃ h, (⟨x.1, x.2.1, h⟩ : {x : Z × ℝ // -1 ≤ x.2 ∧ x.2 ≤ m x.1}) ∈ S} =
          (fun x => ⟨x.1, x.2.1, x.2.2.trans (hm0 _)⟩) ⁻¹' S :=
        Set.ext fun x => ⟨fun ⟨_, h⟩ => h, fun h => ⟨x.2.2.trans (hm0 _), h⟩⟩
      rw [this]
      exact hS.preimage (continuous_subtype_val.subtype_mk _)
    · have : {x : {x : Z × ℝ // 0 ≤ x.2 ∧ x.2 ≤ m x.1} |
          ∃ h, (⟨x.1, h, x.2.2⟩ : {x : Z × ℝ // -1 ≤ x.2 ∧ x.2 ≤ m x.1}) ∈ S} =
          (fun x => ⟨x.1, by linarith [x.2.1], x.2.2⟩) ⁻¹' S :=
        Set.ext fun x => ⟨fun ⟨_, h⟩ => h, fun h => ⟨by linarith [x.2.1], h⟩⟩
      rw [this]
      exact hS.preimage (continuous_subtype_val.subtype_mk _)
  have jo : IsOpen (j '' {x | -1 < x.1.2}) := by
    have e : (j '' {x | -1 < x.1.2})ᶜ = i '' (c '' {x | -1 < x.1.2})ᶜ := by
      ext w
      constructor
      · intro hw
        rcases hW w with ⟨y, rfl⟩ | ⟨x, rfl⟩
        · refine ⟨y, fun ⟨x, hx, hxy⟩ => hw ?_, rfl⟩
          exact ⟨⟨x.1, x.2.1, x.2.2.trans (hm0 _)⟩, hx, by rw [hj1 _ x.2.2, ← hxy]⟩
        · exact absurd ⟨⟨x.1, by linarith [x.2.1], x.2.2⟩, by
            change -1 < x.1.2; linarith [x.2.1], hj2 _ x.2.1⟩ hw
      · rintro ⟨y, hy, rfl⟩ ⟨x, hx, hxy⟩
        rcases le_total x.1.2 0 with h | h
        · rw [hj1 x h] at hxy
          exact hy ⟨_, hx, hi.injective hxy⟩
        · rw [hj2 x h] at hxy
          obtain ⟨-, h2⟩ := (hil _ _).1 hxy.symm
          exact hy ⟨_, by change (-1 : ℝ) < 0; norm_num, h2.symm⟩
    rw [← isClosed_compl_iff, e]
    exact hi.isClosedMap _ ho.isClosed_compl
  obtain ⟨h, h1, h2, h3, h4⟩ := exists_absorb hm hm0
    (IsClosedEmbedding.of_continuous_injective_isClosedMap cj jinj jcl) jo
  -- What is left of `W` is `Y`.
  have hA : ∀ w : {w : W // ∀ x, j x = w → x.1.2 ≤ 0}, w.1 ∈ range i := fun ⟨w, hw⟩ => by
    rcases hW w with h | ⟨x, rfl⟩
    · exact h
    · have hx := hw ⟨x.1, by linarith [x.2.1], x.2.2⟩ (hj2 _ x.2.1)
      exact ⟨_, (hil _ x).2 ⟨le_antisymm hx x.2.1, rfl⟩⟩
  have hB : ∀ y x, j x = i y → x.1.2 ≤ 0 := fun y x hx => by
    by_contra hn
    rw [hj2 x (not_le.1 hn).le] at hx
    exact hn ((hil _ _).1 hx.symm).1.le
  let e := hi.isEmbedding.toHomeomorph
  let k : {w : W // ∀ x, j x = w → x.1.2 ≤ 0} ≃ Y :=
    { toFun := fun w => e.symm ⟨w.1, hA w⟩
      invFun := fun y => ⟨i y, hB y⟩
      left_inv := fun w => Subtype.ext (congrArg (fun z => z.1) (e.apply_symm_apply ⟨w.1, hA w⟩) :)
      right_inv := fun y => e.symm_apply_apply y }
  have hk : ∀ w y, w.1 = i y → k w = y := fun w y hw =>
    (congrArg k (Subtype.ext hw : w = k.symm y)).trans (k.apply_symm_apply y)
  refine ⟨h.trans k, (e.symm.continuous.comp (continuous_subtype_val.subtype_mk _)).comp h1,
    h2.comp (hi.continuous.subtype_mk _), fun y hy => hk _ _ (h3 _ ?_), fun z => hk _ _ ?_⟩
  · rintro ⟨x, hx⟩
    rw [hj1 x (hB y x hx)] at hx
    exact hy ⟨_, hi.injective hx⟩
  · rw [show l ⟨(z, m z), hm0 z, le_rfl⟩ = j ⟨(z, m z), by dsimp only; linarith [hm0 z], le_rfl⟩ from
      (hj2 ⟨(z, m z), by dsimp only; linarith [hm0 z], le_rfl⟩ (hm0 z)).symm, h4 z]
    exact hj1 _ le_rfl

end QOU.Core.SimplexGluing
