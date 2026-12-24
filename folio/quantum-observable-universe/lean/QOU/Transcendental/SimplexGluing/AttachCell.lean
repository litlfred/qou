import QOU.Transcendental.SimplexGluing.Attach
import Mathlib.Topology.Maps.Proper.Basic

/-!
# SimplexGluing: attaching a cell that is a pinched layer over part of the boundary

`Y` is a space with a collar `c` of its boundary `Z`. A cell, the layer `0 ≤ s ≤ H v` over a space `Q`, is
glued to the boundary along `s = 0` by a map `q : Q → Z`. The map `q` may identify points of `Q` where the
cell has height `0`, as when two sides of a square are the same edge of the boundary surface.

* `exists_attach_cell`: the result is homeomorphic to `Y`. The top `(v, H v)` of the cell goes to the
  boundary point `q v`, and boundary points not under the inside of the cell stay where they are.

Archimedean step: T3 `exists_attach_cell`
-/

set_option autoImplicit false

open Topology Set

namespace QOU.Core.SimplexGluing

/-- **Attaching a cell along its bottom does not change the space.** -/
theorem exists_attach_cell {W Y Z Q : Type*} [TopologicalSpace W] [TopologicalSpace Y]
    [TopologicalSpace Z] [TopologicalSpace Q] {H : Q → ℝ} (hH : Continuous H) (hH0 : ∀ v, 0 ≤ H v)
    {q : Q → Z} (hq : IsProperMap q) (hqq : ∀ v v', q v = q v' → v = v' ∨ (H v = 0 ∧ H v' = 0))
    (hqo : IsOpen (q '' {v | 0 < H v}))
    {c : {x : Z × ℝ // -1 ≤ x.2 ∧ x.2 ≤ 0} → Y} (hc : IsClosedEmbedding c)
    (ho : IsOpen (c '' {x | -1 < x.1.2})) {i : Y → W} (hi : IsClosedEmbedding i)
    {t : {x : Q × ℝ // 0 ≤ x.2 ∧ x.2 ≤ H x.1} → W} (ht : Continuous t) (htc : IsClosedMap t)
    (hW : ∀ w, w ∈ range i ∨ w ∈ range t)
    (htt : ∀ x x', t x = t x' ↔ q x.1.1 = q x'.1.1 ∧ x.1.2 = x'.1.2)
    (hit : ∀ y x, i y = t x ↔ x.1.2 = 0 ∧ y = c ⟨(q x.1.1, 0), by norm_num, le_rfl⟩) :
    ∃ h : W ≃ Y, Continuous h ∧ Continuous h.symm ∧ (∀ y, y ∉ range c → h (i y) = y) ∧
      (∀ v, h (t ⟨(v, H v), hH0 v, le_rfl⟩) = c ⟨(q v, 0), by norm_num, le_rfl⟩) ∧
        ∀ z, z ∉ q '' {v | 0 < H v} → h (i (c ⟨(z, 0), by norm_num, le_rfl⟩)) =
          c ⟨(z, 0), by norm_num, le_rfl⟩ := by
  -- The height over a point of `Z`.
  have hm : ∀ z, ∃ r : ℝ, (∀ v, q v = z → r = H v) ∧ (z ∉ q '' {v | 0 < H v} → r = 0) := by
    intro z
    by_cases h : z ∈ q '' {v | 0 < H v}
    · obtain ⟨v, hv, rfl⟩ := h
      refine ⟨H v, fun v' h' => ?_, fun h => absurd ⟨v, hv, rfl⟩ h⟩
      rcases hqq _ _ h' with e | e
      · rw [e]
      · rw [e.1, e.2]
    · refine ⟨0, fun v hv => ?_, fun _ => rfl⟩
      exact ((hH0 v).eq_or_lt).resolve_right fun h' => h ⟨v, h', hv⟩
  choose m hm1 hm2 using hm
  have hm0 : ∀ z, 0 ≤ m z := fun z => by
    by_cases h : z ∈ q '' {v | 0 < H v}
    · obtain ⟨v, hv, rfl⟩ := h; rw [hm1 _ v rfl]; exact hH0 v
    · rw [hm2 z h]
  have cm : Continuous m := by
    refine continuous_iff_isClosed.2 fun C hC => ?_
    have e : m ⁻¹' C = q '' (H ⁻¹' C) ∪ ((q '' {v | 0 < H v})ᶜ ∩ {_z | (0 : ℝ) ∈ C}) := by
      ext z
      constructor
      · intro h
        by_cases h' : z ∈ q '' {v | 0 < H v}
        · obtain ⟨v, -, rfl⟩ := h'
          exact .inl ⟨v, by rw [mem_preimage, ← hm1 _ v rfl]; exact h, rfl⟩
        · exact .inr ⟨h', by change (0 : ℝ) ∈ C; rw [← hm2 z h']; exact h⟩
      · rintro (⟨v, hv, rfl⟩ | ⟨h1, h2⟩)
        · rw [mem_preimage, hm1 _ v rfl]; exact hv
        · rw [mem_preimage, hm2 z h1]; exact h2
    rw [e]
    exact (hq.isClosedMap _ (hC.preimage hH)).union (hqo.isClosed_compl.inter isClosed_const)
  -- The cell as a layer over `Z`.
  let π : {x : Q × ℝ // 0 ≤ x.2 ∧ x.2 ≤ H x.1} → {x : Z × ℝ // 0 ≤ x.2 ∧ x.2 ≤ m x.1} :=
    fun x => ⟨(q x.1.1, x.1.2), x.2.1, x.2.2.trans_eq (hm1 _ _ rfl).symm⟩
  have cπ : Continuous π := Continuous.subtype_mk
    ((hq.continuous.comp (continuous_fst.comp continuous_subtype_val)).prodMk
      (continuous_snd.comp continuous_subtype_val)) _
  have hcl : IsClosed {x : Q × ℝ | 0 ≤ x.2 ∧ x.2 ≤ H x.1} :=
    (isClosed_le continuous_const continuous_snd).inter
      (isClosed_le continuous_snd (hH.comp continuous_fst))
  have πc : IsClosedMap π := by
    intro S hS
    have h1 : IsClosed (Prod.map q (id : ℝ → ℝ) '' (Subtype.val '' S)) :=
      (hq.prodMap isProperMap_id).isClosedMap _ (hcl.isClosedEmbedding_subtypeVal.isClosedMap _ hS)
    have h2 : π '' S = Subtype.val ⁻¹' (Prod.map q (id : ℝ → ℝ) '' (Subtype.val '' S)) := by
      ext x
      constructor
      · rintro ⟨y, hy, rfl⟩; exact ⟨_, ⟨y, hy, rfl⟩, rfl⟩
      · rintro ⟨_, ⟨y, hy, rfl⟩, h⟩; exact ⟨y, hy, Subtype.ext h⟩
    rw [h2]
    exact h1.preimage continuous_subtype_val
  have hoff : ∀ x : {x : Z × ℝ // 0 ≤ x.2 ∧ x.2 ≤ m x.1}, x ∉ range π → x.1.2 = 0 := by
    intro x hx
    by_cases h : x.1.1 ∈ q '' {v | 0 < H v}
    · obtain ⟨v, -, hv⟩ := h
      exact absurd ⟨⟨(v, x.1.2), x.2.1, x.2.2.trans_eq (hm1 _ v hv)⟩,
        Subtype.ext (Prod.ext hv rfl)⟩ hx
    · exact le_antisymm (x.2.2.trans_eq (hm2 _ h)) x.2.1
  let b : Z → W := fun z => i (c ⟨(z, 0), by norm_num, le_rfl⟩)
  have cb : Continuous b := hi.continuous.comp (hc.continuous.comp
    ((continuous_id.prodMk continuous_const).subtype_mk _))
  have hl : ∀ x : {x : Z × ℝ // 0 ≤ x.2 ∧ x.2 ≤ m x.1}, ∃ w, (∀ y, π y = x → w = t y) ∧
      (x.1.2 = 0 → w = b x.1.1) := by
    intro x
    by_cases h : x ∈ range π
    · obtain ⟨y, rfl⟩ := h
      refine ⟨t y, fun y' hy' => (htt _ _).2 ?_, fun h0 => ((hit _ y).2 ⟨h0, rfl⟩).symm⟩
      have := congrArg Subtype.val hy'
      exact ⟨(congrArg Prod.fst this).symm, (congrArg Prod.snd this).symm⟩
    · exact ⟨b x.1.1, fun y hy => absurd ⟨y, hy⟩ h, fun _ => rfl⟩
  choose l hl1 hl2 using hl
  have h0c : IsClosed {x : {x : Z × ℝ // 0 ≤ x.2 ∧ x.2 ≤ m x.1} | x.1.2 = 0} :=
    isClosed_eq (continuous_snd.comp continuous_subtype_val) continuous_const
  have cl : Continuous l := by
    refine continuous_iff_isClosed.2 fun C hC => ?_
    have e : l ⁻¹' C = π '' (t ⁻¹' C) ∪ ({x | x.1.2 = 0} ∩ (fun x => b x.1.1) ⁻¹' C) := by
      ext x
      constructor
      · intro h
        by_cases h' : x ∈ range π
        · obtain ⟨y, rfl⟩ := h'
          exact .inl ⟨y, by rw [mem_preimage, ← hl1 _ y rfl]; exact h, rfl⟩
        · exact .inr ⟨hoff x h', by rw [mem_preimage, ← hl2 x (hoff x h')]; exact h⟩
      · rintro (⟨y, hy, rfl⟩ | ⟨h1, h2⟩)
        · rw [mem_preimage, hl1 _ y rfl]; exact hy
        · rw [mem_preimage, hl2 x h1]; exact h2
    rw [e]
    exact (πc _ (hC.preimage ht)).union
      (h0c.inter (hC.preimage (cb.comp (continuous_fst.comp continuous_subtype_val))))
  have lc : IsClosedMap l := by
    intro S hS
    have e : l '' S = t '' (π ⁻¹' S) ∪
        i '' (c '' {x | ∃ y ∈ S, y.1.2 = 0 ∧ x.1 = (y.1.1, (0 : ℝ))}) := by
      ext w
      constructor
      · rintro ⟨x, hx, rfl⟩
        by_cases h' : x ∈ range π
        · obtain ⟨y, rfl⟩ := h'
          exact .inl ⟨y, hx, (hl1 _ y rfl).symm⟩
        · exact .inr ⟨_, ⟨_, ⟨x, hx, hoff x h', rfl⟩, rfl⟩, (hl2 x (hoff x h')).symm⟩
      · rintro (⟨y, hy, rfl⟩ | ⟨_, ⟨x, ⟨y, hy, h0, hxy⟩, rfl⟩, rfl⟩)
        · exact ⟨_, hy, hl1 _ y rfl⟩
        · exact ⟨y, hy, (hl2 y h0).trans (congrArg (fun a => i (c a)) (Subtype.ext hxy.symm))⟩
    rw [e]
    refine (htc _ (hS.preimage cπ)).union (hi.isClosedMap _ (hc.isClosedMap _ ?_))
    have : {x : {x : Z × ℝ // -1 ≤ x.2 ∧ x.2 ≤ 0} |
        ∃ y ∈ S, y.1.2 = 0 ∧ x.1 = (y.1.1, (0 : ℝ))} = {x | x.1.2 = 0} ∩
          (fun x => (⟨(x.1.1, 0), le_rfl, hm0 _⟩ : {x : Z × ℝ // 0 ≤ x.2 ∧ x.2 ≤ m x.1})) ⁻¹' S := by
      ext x
      constructor
      · rintro ⟨y, hy, h0, hx⟩
        refine ⟨congrArg Prod.snd hx, ?_⟩
        have : y = ⟨(x.1.1, 0), le_rfl, hm0 _⟩ :=
          Subtype.ext (Prod.ext (congrArg Prod.fst hx).symm h0)
        rw [mem_preimage, ← this]; exact hy
      · rintro ⟨h0, hx⟩
        exact ⟨_, hx, rfl, Prod.ext rfl h0⟩
    rw [this]
    exact (isClosed_eq (continuous_snd.comp continuous_subtype_val) continuous_const).inter
      (hS.preimage (((continuous_fst.comp continuous_subtype_val).prodMk
        continuous_const).subtype_mk _))
  have bi : ∀ z z', b z = b z' → z = z' := fun z z' h =>
    congrArg (fun x => x.1.1) (hc.injective (hi.injective h))
  have li : Function.Injective l := by
    have key : ∀ y x', x' ∉ range π → l (π y) = l x' → π y = x' := fun y x' h' h => by
      rw [hl1 _ y rfl, hl2 x' (hoff x' h')] at h
      obtain ⟨h1, h2⟩ := (hit _ y).1 h.symm
      have := congrArg (fun x => x.1.1) (hc.injective h2)
      exact Subtype.ext (Prod.ext this.symm (h1.trans (hoff x' h').symm))
    intro x x' h
    by_cases hx : x ∈ range π <;> by_cases hx' : x' ∈ range π
    · obtain ⟨y, rfl⟩ := hx
      obtain ⟨y', rfl⟩ := hx'
      rw [hl1 _ y rfl, hl1 _ y' rfl] at h
      obtain ⟨h1, h2⟩ := (htt _ _).1 h
      exact Subtype.ext (Prod.ext h1 h2)
    · obtain ⟨y, rfl⟩ := hx
      exact key y x' hx' h
    · obtain ⟨y', rfl⟩ := hx'
      exact (key y' x hx h.symm).symm
    · rw [hl2 x (hoff x hx), hl2 x' (hoff x' hx')] at h
      exact Subtype.ext (Prod.ext (bi _ _ h) ((hoff x hx).trans (hoff x' hx').symm))
  obtain ⟨h, h1, h2, h3, h4⟩ := exists_attach cm hm0 hc ho hi
    (IsClosedEmbedding.of_continuous_injective_isClosedMap cl li lc)
    (fun w => (hW w).imp_right fun ⟨x, hx⟩ => ⟨π x, (hl1 _ x rfl).trans hx⟩) (fun y x => by
      by_cases hx : x ∈ range π
      · obtain ⟨z, rfl⟩ := hx
        rw [hl1 _ z rfl]; exact hit y z
      · have h0 := hoff x hx
        rw [hl2 x h0]
        exact ⟨fun h => ⟨h0, hi.injective h⟩, fun h => congrArg i h.2⟩)
  refine ⟨h, h1, h2, h3, fun v => ?_, fun z hz => ?_⟩
  · rw [← h4 (q v)]
    refine congrArg h (hl1 _ _ ?_).symm
    exact Subtype.ext (Prod.ext rfl (hm1 _ v rfl).symm)
  · exact (congrArg h (hl2 ⟨(z, m z), hm0 z, le_rfl⟩ (hm2 z hz)).symm).trans (h4 z)

end QOU.Core.SimplexGluing
