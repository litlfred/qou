import QOU.Transcendental.SimplexGluing.AttachTetrahedron

/-!
# SimplexGluing: a flip of the boundary does not change the space

The same as `exists_attach_tetrahedron`, stated without the map from the square to the boundary: a tetrahedron
is mapped to `W` by `t`, its faces opposite `2` and `3` lie in the boundary of `Y ⊆ W`, and nothing else of it
meets `Y`.

* `exists_flip`: `W` is homeomorphic to `Y`. A point of the faces opposite `0` and `1` goes to the boundary
  point under it. Boundary points not under the inside of the square stay where they are.

Archimedean step: T3 `exists_flip`
-/

set_option autoImplicit false

open Topology Set

namespace QOU.Core.SimplexGluing

open TetrahedronLayer

/-- **A flip of the boundary does not change the space.** -/
theorem exists_flip {W Y Z : Type*} [TopologicalSpace W] [TopologicalSpace Y] [TopologicalSpace Z]
    {c : {x : Z × ℝ // -1 ≤ x.2 ∧ x.2 ≤ 0} → Y} (hc : IsClosedEmbedding c)
    (ho : IsOpen (c '' {x | -1 < x.1.2})) {i : Y → W} (hi : IsClosedEmbedding i)
    {b : Z → W} (hb : ∀ z, b z = i (c ⟨(z, 0), by norm_num, le_rfl⟩))
    {t : Point (Fin 4) ℝ 2 → W} (ht : Continuous t) (htc : IsClosedMap t)
    (htf : ∀ w, (t ⁻¹' {w}).Finite) (hW : ∀ w, w ∈ range i ∨ w ∈ range t)
    (h1 : ∀ p, min (p.coord 2) (p.coord 3) = 0 → ∃ z, b z = t p)
    (h2 : ∀ p y, i y = t p → min (p.coord 2) (p.coord 3) = 0)
    (h3 : ∀ p p', t p = t p' → 0 < min (p.coord 2) (p.coord 3) → p = p')
    (h4 : ∀ p p', t p = t p' → min (p.coord 2) (p.coord 3) = 0 → min (p'.coord 2) (p'.coord 3) = 0 →
      0 < min (p.coord 0) (p.coord 1) → p = p')
    (h5 : IsOpen {z | ∃ p, min (p.coord 2) (p.coord 3) = 0 ∧ 0 < min (p.coord 0) (p.coord 1) ∧
      b z = t p}) :
    ∃ h : W ≃ Y, Continuous h ∧ Continuous h.symm ∧ (∀ y, y ∉ range c → h (i y) = y) ∧
      (∀ p p' z, min (p.coord 0) (p.coord 1) = 0 → min (p'.coord 2) (p'.coord 3) = 0 →
        p.coord 1 + p.coord 2 = p'.coord 1 + p'.coord 2 →
        p.coord 1 + p.coord 3 = p'.coord 1 + p'.coord 3 → b z = t p' →
          h (t p) = c ⟨(z, 0), by norm_num, le_rfl⟩) ∧
        ∀ z, (∀ p, min (p.coord 2) (p.coord 3) = 0 → 0 < min (p.coord 0) (p.coord 1) → b z ≠ t p) →
          h (b z) = c ⟨(z, 0), by norm_num, le_rfl⟩ := by
  obtain ⟨f, hf, hf', hf1, hf2⟩ := exists_tetrahedron_cell
  have hH0 : ∀ v : Square, 0 ≤ height v.1.1 v.1.2 := fun v =>
    le_min (le_min v.2.1.1 v.2.2.1.1) (sub_nonneg.2 (max_le v.2.1.2 v.2.2.1.2))
  -- The bottom of the tetrahedron over the square.
  let e : Square → {x : Square × ℝ // 0 ≤ x.2 ∧ x.2 ≤ height x.1.1.1 x.1.1.2} :=
    fun v => ⟨(v, 0), le_rfl, hH0 v⟩
  have he : IsClosedEmbedding e := by
    refine ⟨Function.LeftInverse.isEmbedding (f := fun x => x.1.1) (fun _ => rfl)
      (continuous_fst.comp continuous_subtype_val)
      ((continuous_id.prodMk continuous_const).subtype_mk _), ?_⟩
    have : range e = {x | x.1.2 = 0} := Set.ext fun x =>
      ⟨fun ⟨_, h⟩ => h ▸ rfl, fun h => ⟨x.1.1, Subtype.ext (Prod.ext rfl (Eq.symm h))⟩⟩
    rw [this]
    exact isClosed_eq (continuous_snd.comp continuous_subtype_val) continuous_const
  let β : Square → Point (Fin 4) ℝ 2 := fun v => f (e v)
  have cβ : Continuous β := hf.comp he.continuous
  have βc : IsClosedMap β := (Homeomorph.mk f hf hf').isClosedMap.comp he.isClosedMap
  have βi : Function.Injective β := f.injective.comp he.injective
  have βs : ∀ v, v.1 = ((β v).coord 1 + (β v).coord 2, (β v).coord 1 + (β v).coord 3) ∧
      min ((β v).coord 2) ((β v).coord 3) = 0 := fun v => by
    have := hf2 (β v)
    rw [f.symm_apply_apply] at this
    exact ⟨this.1, this.2.symm⟩
  have key : ∀ p : Point (Fin 4) ℝ 2, ∀ v : Square,
      v.1 = (p.coord 1 + p.coord 2, p.coord 1 + p.coord 3) →
      height v.1.1 v.1.2 = min (p.coord 0) (p.coord 1) + min (p.coord 2) (p.coord 3) ∧
        (min (p.coord 2) (p.coord 3) = 0 → p = β v) := fun p v hv => by
    have h := (point_coords p.nonneg p.sum_eq).2.2.2
    refine ⟨by rw [hv]; exact (sub_eq_iff_eq_add.1 h), fun h0 => ?_⟩
    refine (f.symm_apply_eq.1 (Subtype.ext (Prod.ext (Subtype.ext ?_) ?_)))
    · exact (hf2 p).1.trans hv.symm
    · exact (hf2 p).2.trans h0
  -- Where the bottom goes.
  choose q hq using fun v => h1 (β v) (βs v).2
  have hbe : IsClosedEmbedding b := by
    have h0 : IsClosedEmbedding fun z : Z =>
        (⟨(z, 0), by norm_num, le_rfl⟩ : {x : Z × ℝ // -1 ≤ x.2 ∧ x.2 ≤ 0}) := by
      refine ⟨Function.LeftInverse.isEmbedding (f := fun x => x.1.1) (fun _ => rfl)
        (continuous_fst.comp continuous_subtype_val)
        ((continuous_id.prodMk continuous_const).subtype_mk _), ?_⟩
      have : range (fun z : Z => (⟨(z, 0), by norm_num, le_rfl⟩ :
          {x : Z × ℝ // -1 ≤ x.2 ∧ x.2 ≤ 0})) = {x | x.1.2 = 0} := Set.ext fun x =>
        ⟨fun ⟨_, h⟩ => h ▸ rfl, fun h => ⟨x.1.1, Subtype.ext (Prod.ext rfl (Eq.symm h))⟩⟩
      rw [this]
      exact isClosed_eq (continuous_snd.comp continuous_subtype_val) continuous_const
    have := hi.comp (hc.comp h0)
    rwa [show b = _ from funext hb]
  have qp : IsProperMap q := by
    refine isProperMap_iff_isClosedMap_and_compact_fibers.2 ⟨?_, fun S hS => ?_, fun z => ?_⟩
    · rw [hbe.isInducing.continuous_iff, show b ∘ q = t ∘ β from funext hq]
      exact ht.comp cβ
    · have : q '' S = b ⁻¹' (t '' (β '' S)) := by
        ext z
        constructor
        · rintro ⟨v, hv, rfl⟩; exact ⟨_, ⟨v, hv, rfl⟩, (hq v).symm⟩
        · rintro ⟨_, ⟨v, hv, rfl⟩, h⟩; exact ⟨v, hv, hbe.injective ((hq v).trans h)⟩
      rw [this]
      exact (htc _ (βc _ hS)).preimage hbe.continuous
    · refine (((htf (b z)).preimage βi.injOn).subset fun v hv => ?_).isCompact
      change t (β v) = b z
      rw [← hq v]; exact congrArg b hv
  have hpos : ∀ v, 0 < height v.1.1 v.1.2 ↔ 0 < min ((β v).coord 0) ((β v).coord 1) := fun v => by
    rw [(key _ _ (βs v).1).1, (βs v).2, add_zero]
  have hqv : ∀ v v', q v = q v' → t (β v) = t (β v') := fun v v' h => by rw [← hq v, ← hq v', h]
  have hS : q '' {v | 0 < height v.1.1 v.1.2} = {z | ∃ p, min (p.coord 2) (p.coord 3) = 0 ∧
      0 < min (p.coord 0) (p.coord 1) ∧ b z = t p} := by
    ext z
    constructor
    · rintro ⟨v, hv, rfl⟩
      exact ⟨β v, (βs v).2, (hpos v).1 hv, hq v⟩
    · rintro ⟨p, hp, hp', h⟩
      have hv := (hf2 p).1
      have e' := (key p _ hv).2 hp
      refine ⟨_, (hpos _).2 (e' ▸ hp'), hbe.injective ?_⟩
      rw [hq, ← e', h]
  have hqq : ∀ v v', q v = q v' →
      v = v' ∨ (height v.1.1 v.1.2 = 0 ∧ height v'.1.1 v'.1.2 = 0) := by
    intro v v' h
    -- `q` is injective on the inside.
    by_cases h0 : 0 < height v.1.1 v.1.2
    · exact .inl (βi (h4 _ _ (hqv _ _ h) (βs v).2 (βs v').2 ((hpos v).1 h0)))
    · by_cases h0' : 0 < height v'.1.1 v'.1.2
      · exact .inl (βi (h4 _ _ (hqv _ _ h).symm (βs v').2 (βs v).2 ((hpos v').1 h0'))).symm
      · exact .inr ⟨le_antisymm (not_lt.1 h0) (hH0 _), le_antisymm (not_lt.1 h0') (hH0 _)⟩
  have htt : ∀ p p' v v', v.1 = (p.coord 1 + p.coord 2, p.coord 1 + p.coord 3) →
      v'.1 = (p'.coord 1 + p'.coord 2, p'.coord 1 + p'.coord 3) →
      (t p = t p' ↔ q v = q v' ∧
        min (p.coord 2) (p.coord 3) = min (p'.coord 2) (p'.coord 3)) := by
    intro p p' v v' hv hv'
    -- When two points of the tetrahedron are glued.
    have n0 : ∀ p : Point (Fin 4) ℝ 2, 0 ≤ min (p.coord 2) (p.coord 3) := fun p =>
      le_min (p.nonneg 2) (p.nonneg 3)
    constructor
    · intro h
      rcases (n0 p).eq_or_lt with hp | hp
      · obtain ⟨z, hz⟩ := h1 p hp.symm
        have hp' := h2 p' _ ((hb z).symm.trans (hz.trans h))
        refine ⟨hbe.injective ?_, hp.symm.trans hp'.symm⟩
        rw [hq, hq, ← (key p v hv).2 hp.symm, ← (key p' v' hv').2 hp', h]
      · have := h3 p p' h hp
        subst this
        exact ⟨congrArg q (Subtype.ext (hv.trans hv'.symm)), rfl⟩
    · rintro ⟨h, hs⟩
      rcases (n0 p).eq_or_lt with hp | hp
      · rw [(key p v hv).2 hp.symm, (key p' v' hv').2 (hs.symm.trans hp.symm)]
        exact hqv _ _ h
      · have hh : 0 < height v.1.1 v.1.2 := by
          rw [(key p v hv).1]
          exact add_pos_of_nonneg_of_pos (le_min (p.nonneg 0) (p.nonneg 1)) hp
        have hvv : v = v' := by
          have hh' : 0 < height v'.1.1 v'.1.2 := by
            rw [(key p' v' hv').1, ← hs]
            exact add_pos_of_nonneg_of_pos (le_min (p'.nonneg 0) (p'.nonneg 1)) hp
          exact βi (h4 _ _ (hqv _ _ h) (βs v).2 (βs v').2 ((hpos v).1 hh))
        subst hvv
        refine congrArg t (Point.ext ?_)
        have e1 := hv.symm.trans hv'
        rw [← (point_coords p.nonneg p.sum_eq).1, ← (point_coords p'.nonneg p'.sum_eq).1, hs]
        exact congrArg₂ (fun x y => point x y _) (congrArg Prod.fst e1) (congrArg Prod.snd e1)
  have hit : ∀ y p v, v.1 = (p.coord 1 + p.coord 2, p.coord 1 + p.coord 3) →
      (i y = t p ↔ min (p.coord 2) (p.coord 3) = 0 ∧
        y = c ⟨(q v, 0), by norm_num, le_rfl⟩) := by
    intro y p v hv
    constructor
    · intro h
      have hp := h2 p y h
      refine ⟨hp, hi.injective ?_⟩
      rw [h, ← hb, hq, ← (key p v hv).2 hp]
    · rintro ⟨hp, rfl⟩
      rw [← hb, hq, ← (key p v hv).2 hp]
  obtain ⟨h, a1, a2, a3, a4, a5⟩ := exists_attach_tetrahedron (q := q) qp hqq (by rw [hS]; exact h5)
    hc ho hi ht htc hW htt hit
  refine ⟨h, a1, a2, a3, fun p p' z h0 h0' e1 e2 hz => ?_, fun z hz => ?_⟩
  · have hv := (hf2 p').1
    have hv' : (f.symm p').1.1.1 = (p.coord 1 + p.coord 2, p.coord 1 + p.coord 3) := by
      rw [hv, e1, e2]
    rw [a4 p _ hv' h0]
    have : q (f.symm p').1.1 = z := hbe.injective (by rw [hq, ← (key p' _ hv).2 h0', hz])
    rw [this]
  · rw [hb]
    refine a5 z ?_
    rw [hS]
    rintro ⟨p, hp, hp', h⟩
    exact hz p hp hp' h

end QOU.Core.SimplexGluing
