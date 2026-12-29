import QOU.Transcendental.SimplexGluing.Flip
import QOU.Transcendental.SimplexGluing.Restrict
import QOU.Core.SimplexGluingFlip

/-!
# SimplexGluing: one more tetrahedron, glued on along two adjacent free faces

`c` is a collar of the boundary of a glued space: `Z × [-1, 0]` is a closed subspace, open from inside, and
its top `s = 0` consists of the points of the free faces.

* `Glue.Flip.exists_homeomorph`: when a tetrahedron is glued on along two adjacent free faces, the new space
  is homeomorphic to the old one, and `h⁻¹ ∘ c` is a collar of its boundary, which consists of the points of
  the new free faces. Points of the free faces that stay free keep their place in `Z`, and a point of the new
  faces takes the place of the point under it.

So the step can be repeated.

Archimedean step: T3 `Glue.Flip.exists_homeomorph`
-/

set_option autoImplicit false

open Topology Set

namespace QOU.Core.SimplexGluing.Glue

open Point

/-- **One more tetrahedron does not change the space.** -/
theorem Flip.exists_homeomorph {T T' Z : Type*} [Finite T] [TopologicalSpace Z]
    {G : Glue T' (Fin 4)} {ι : T → T'} {F : Set (T × Fin 4)} {n : T'} {α : Equiv.Perm (Fin 4)}
    {t₂ t₃ : T} {ρ₂ ρ₃ : Equiv.Perm (Fin 4)} (h : Flip ℝ G ι F n α t₂ t₃ ρ₂ ρ₃)
    (hF : IsSurface ℝ (G.comap ι) F)
    {c : {x : Z × ℝ // -1 ≤ x.2 ∧ x.2 ≤ 0} → Space (G.comap ι) ℝ 2} (hc : IsClosedEmbedding c)
    (ho : IsOpen (c '' {x | -1 < x.1.2})) {b : Z → Space (G.comap ι) ℝ 2}
    (hb : ∀ z, b z = c ⟨(z, 0), by norm_num, le_rfl⟩)
    (hbF : ∀ x, x ∈ range b ↔ ∃ t f p, (t, f) ∈ F ∧ p.coord f = 0 ∧ x = pt (G.comap ι) t p) :
    ∃ e : Space G ℝ 2 ≃ Space (G.comap ι) ℝ 2, Continuous e ∧ Continuous e.symm ∧
      (∀ x, x ∈ range (e.symm ∘ b) ↔ ∃ t f p, (t, f) ∈ flipFaces ι F n α t₂ t₃ ρ₂ ρ₃ ∧
        p.coord f = 0 ∧ x = pt G t p) ∧
      (∀ t f p, (t, f) ∈ F → (t, f) ≠ (t₂, ρ₂ (α 2)) → (t, f) ≠ (t₃, ρ₃ (α 3)) → p.coord f = 0 →
        e (pt G (ι t) p) = pt (G.comap ι) t p) ∧
      ∀ p p' : Point (Fin 4) ℝ 2, (p.coord (α 0) = 0 ∨ p.coord (α 1) = 0) →
        p.coord (α 1) + p.coord (α 2) = p'.coord (α 1) + p'.coord (α 2) →
        p.coord (α 1) + p.coord (α 3) = p'.coord (α 1) + p'.coord (α 3) →
          (p'.coord (α 2) = 0 → e (pt G n p) = pt (G.comap ι) t₂ (p'.map ρ₂)) ∧
          (p'.coord (α 3) = 0 → e (pt G n p) = pt (G.comap ι) t₃ (p'.map ρ₃)) := by
  have heq := fun s t q p => (isOpen_nbhdSet (G := G) (R := ℝ) (c := 2)).1 s t q p
  obtain ⟨i, ⟨i1, i2, i3⟩, hip⟩ := exists_closed_map_comap (c := 2) G ι h.rel.1
  have hi : IsClosedEmbedding i := .of_continuous_injective_isClosedMap i1 i2 i3
  have : Finite T' := Finite.of_surjective (fun x : Option T => x.elim n ι) fun t => by
    rcases h.all t with ⟨s, hs⟩ | hs
    · exact ⟨some s, hs⟩
    · exact ⟨none, hs.symm⟩
  have hF' : F.Finite := toFinite F
  -- Coordinates numbered by `α`.
  have hco : ∀ i, Continuous fun p : Point (Fin 4) ℝ 2 => p.coord i := fun i =>
    (continuous_apply i).comp continuous_induced_dom
  have hmap : ∀ σ : Equiv.Perm (Fin 4), Continuous fun p : Point (Fin 4) ℝ 2 => p.map σ := fun σ =>
    continuous_induced_rng.2 (continuous_pi fun i => hco (σ.symm i))
  have hinv : ∀ (τ : Equiv.Perm (Fin 4)) (p : Point (Fin 4) ℝ 2), (p.map τ).map τ⁻¹ = p :=
    fun τ p => Point.ext (funext fun i => congrArg p.coord (τ.symm_apply_apply i))
  have hinv' : ∀ (τ : Equiv.Perm (Fin 4)) (p : Point (Fin 4) ℝ 2), (p.map τ⁻¹).map τ = p :=
    fun τ p => Point.ext (funext fun i => congrArg p.coord (τ.apply_symm_apply i))
  have hmin : ∀ (p : Point (Fin 4) ℝ 2) (i j : Fin 4), min (p.coord i) (p.coord j) = 0 ↔
      p.coord i = 0 ∨ p.coord j = 0 := by
    intro p i j
    constructor
    · intro h
      rcases min_choice (p.coord i) (p.coord j) with e | e
      · exact .inl (e.symm.trans h)
      · exact .inr (e.symm.trans h)
    · rintro (h | h)
      · rw [h]; exact min_eq_left (p.nonneg j)
      · rw [h]; exact min_eq_right (p.nonneg i)
  have hmin' : ∀ (p : Point (Fin 4) ℝ 2) (i j : Fin 4), 0 < min (p.coord i) (p.coord j) ↔
      p.coord i ≠ 0 ∧ p.coord j ≠ 0 := by
    intro p i j
    rw [← not_or, ← hmin p i j]
    exact ⟨fun h => h.ne', fun h => (le_min (p.nonneg i) (p.nonneg j)).lt_of_ne' h⟩
  let t : Point (Fin 4) ℝ 2 → Space G ℝ 2 := fun p => pt G n (p.map α)
  have hα : ∀ (p : Point (Fin 4) ℝ 2) j, (p.map α).coord (α j) = p.coord j := fun p j => map_coord _ _ _
  -- The points on the bottom of `n`, seen without `n`.
  have hbot : ∀ p : Point (Fin 4) ℝ 2,
      (p.coord 2 = 0 → t p = i (pt (G.comap ι) t₂ ((p.map α).map ρ₂))) ∧
      (p.coord 3 = 0 → t p = i (pt (G.comap ι) t₃ ((p.map α).map ρ₃))) := fun p =>
    ⟨fun h2 => ((heq _ _ _ _).2 (h.step₂ ((hα p 2).trans h2))).trans (hip _ _).symm,
      fun h3 => ((heq _ _ _ _).2 (h.step₃ ((hα p 3).trans h3))).trans (hip _ _).symm⟩
  have hinner := fun (p : Point (Fin 4) ℝ 2) (h2 : min (p.coord 2) (p.coord 3) = 0)
      (h0 : 0 < min (p.coord 0) (p.coord 1)) =>
    h.inner hF (p := p.map α) (by rw [hα, hα]; exact (hmin p 2 3).1 h2)
      (by rw [hα]; exact ((hmin' p 0 1).1 h0).1) (by rw [hα]; exact ((hmin' p 0 1).1 h0).2)
  -- The boundary points not under the inside of the square.
  have hout : ∀ z, (∃ p, min (p.coord 2) (p.coord 3) = 0 ∧ 0 < min (p.coord 0) (p.coord 1) ∧
      i (b z) = t p) ↔ ¬((∃ x ∈ F \ {(t₂, ρ₂ (α 2)), (t₃, ρ₃ (α 3))}, ∃ p : Point (Fin 4) ℝ 2,
        p.coord x.2 = 0 ∧ pt (G.comap ι) x.1 p = b z) ∨
      ∃ p, min (p.coord 2) (p.coord 3) = 0 ∧ min (p.coord 0) (p.coord 1) = 0 ∧ t p = i (b z)) := by
    intro z
    constructor
    · rintro ⟨p, h2, h0, hp⟩ (⟨⟨s, f⟩, ⟨hs, hs'⟩, q, hq, hz⟩ | ⟨q, hq2, hq0, hz⟩)
      · rw [← hz, hip] at hp
        rcases (hinner p h2 h0).1 (s, f, q) hs hq ((heq _ _ _ _).1 hp.symm) with ⟨e, -⟩ | ⟨e, -⟩
        · exact hs' (.inl (congrArg (fun x : T × Fin 4 × Point (Fin 4) ℝ 2 => (x.1, x.2.1)) e))
        · exact hs' (.inr (congrArg (fun x : T × Fin 4 × Point (Fin 4) ℝ 2 => (x.1, x.2.1)) e))
      · have := (hinner p h2 h0).2 (q.map α) (by rw [hα, hα]; exact (hmin q 2 3).1 hq2)
          ((heq _ _ _ _).1 (hp.symm.trans hz.symm))
        rw [← hα p 0, ← hα p 1, this, hα, hα, hq0] at h0
        exact lt_irrefl _ h0
    · intro hn
      obtain ⟨s, f, q, hs, hq, hz⟩ := (hbF (b z)).1 ⟨z, rfl⟩
      have fin : ∀ p, min (p.coord 2) (p.coord 3) = 0 → i (b z) = t p →
          ∃ p, min (p.coord 2) (p.coord 3) = 0 ∧ 0 < min (p.coord 0) (p.coord 1) ∧
            i (b z) = t p := fun p h2 hp =>
        ⟨p, h2, (le_min (p.nonneg 0) (p.nonneg 1)).lt_of_ne' fun h0 =>
          hn (.inr ⟨p, h2, h0, hp.symm⟩), hp⟩
      by_cases e2 : (s, f) = (t₂, ρ₂ (α 2))
      · obtain ⟨rfl, rfl⟩ := Prod.mk.inj e2
        have h2 : ((q.map ρ₂⁻¹).map α⁻¹).coord 2 = 0 := hq
        refine fin ((q.map ρ₂⁻¹).map α⁻¹) ((hmin _ _ _).2 (.inl h2)) ?_
        rw [(hbot _).1 h2, hz, hinv', hinv']
      by_cases e3 : (s, f) = (t₃, ρ₃ (α 3))
      · obtain ⟨rfl, rfl⟩ := Prod.mk.inj e3
        have h3 : ((q.map ρ₃⁻¹).map α⁻¹).coord 3 = 0 := hq
        refine fin ((q.map ρ₃⁻¹).map α⁻¹) ((hmin _ _ _).2 (.inr h3)) ?_
        rw [(hbot _).2 h3, hz, hinv', hinv']
      · exact absurd (.inl ⟨(s, f), ⟨hs, fun e => e.elim e2 e3⟩, q, hq, hz.symm⟩) hn
  have cb : Continuous b := by
    rw [show b = _ from funext hb]
    exact hc.continuous.comp ((continuous_id.prodMk continuous_const).subtype_mk _)
  have ct : Continuous t := (isClosedMap_pt G n).1.comp (hmap α)
  have tc : IsClosedMap t := (isClosedMap_pt G n).2.1.comp
    (Homeomorph.mk (X := Point (Fin 4) ℝ 2) (Y := Point (Fin 4) ℝ 2)
      ⟨fun p => p.map α, fun p => p.map α⁻¹, hinv α, hinv' α⟩ (hmap _) (hmap _)).isClosedMap
  refine Exists.elim (exists_flip (b := fun z => i (b z)) hc ho hi
    (fun z => congrArg i (hb z)) ct tc (fun w => ?_) (fun w => ?_) (fun p hp => ?_)
    (fun p y hy => ?_) (fun p p' hp h0 => ?_) (fun p p' hp h2 h2' h0 => ?_) ?_) ?_
  · refine ((isClosedMap_pt G n).2.2 w).preimage (f := fun p : Point (Fin 4) ℝ 2 => p.map α) ?_
    exact fun p _ q _ e => by rw [← hinv α p, ← hinv α q]; exact congrArg (fun x => x.map α⁻¹) e
  · obtain ⟨⟨s, p⟩, rfl⟩ := Quot.exists_rep w
    rcases h.all s with ⟨s, rfl⟩ | rfl
    · exact .inl ⟨pt (G.comap ι) s p, hip s p⟩
    · exact .inr ⟨p.map α⁻¹, congrArg (pt G _) (hinv' α p)⟩
  · rcases (hmin p 2 3).1 hp with h2 | h3
    · obtain ⟨z, hz⟩ := (hbF (pt (G.comap ι) t₂ ((p.map α).map ρ₂))).2
        ⟨_, _, _, h.mem₂, by rw [map_coord, hα]; exact h2, rfl⟩
      exact ⟨z, (congrArg i hz).trans ((hbot p).1 h2).symm⟩
    · obtain ⟨z, hz⟩ := (hbF (pt (G.comap ι) t₃ ((p.map α).map ρ₃))).2
        ⟨_, _, _, h.mem₃, by rw [map_coord, hα]; exact h3, rfl⟩
      exact ⟨z, (congrArg i hz).trans ((hbot p).2 h3).symm⟩
  · obtain ⟨⟨s, q⟩, rfl⟩ := Quot.exists_rep y
    refine (hmin p 2 3).2 ?_
    have := h.rel.2.1 (p.map α) (s, q) ((heq _ _ _ _).1 (hy.symm.trans (hip s q)))
    rwa [hα, hα] at this
  · have := h.rel.2.2 _ _ ((heq _ _ _ _).1 hp)
    rw [hα, hα] at this
    have := this.resolve_right (not_or.2 ((hmin' p 2 3).1 h0))
    rw [← hinv α p, ← hinv α p', this]
  · have := (hinner p h2 h0).2 (p'.map α) (by rw [hα, hα]; exact (hmin p' 2 3).1 h2')
      ((heq _ _ _ _).1 hp)
    rw [← hinv α p, ← hinv α p', this]
  · simp_rw [hout]
    refine IsClosed.isOpen_compl (s := {z | _}) (self := ?_)
    refine IsClosed.union ?_ ?_
    · have e : {z | ∃ x ∈ F \ {(t₂, ρ₂ (α 2)), (t₃, ρ₃ (α 3))}, ∃ p : Point (Fin 4) ℝ 2,
          p.coord x.2 = 0 ∧ pt (G.comap ι) x.1 p = b z} =
          ⋃ x ∈ F \ {(t₂, ρ₂ (α 2)), (t₃, ρ₃ (α 3))},
            b ⁻¹' (pt (G.comap ι) x.1 '' {p | p.coord x.2 = 0}) := by
        ext z; simp only [mem_iUnion₂, exists_prop]; rfl
      change IsClosed {z | _}
      refine (congrArg IsClosed e).mpr ?_
      exact (hF'.subset diff_subset).isClosed_biUnion fun x _ => ((isClosedMap_pt _ _).2.1 _
        (isClosed_eq (hco _) continuous_const)).preimage cb
    · have e : {z | ∃ p, min (p.coord 2) (p.coord 3) = 0 ∧ min (p.coord 0) (p.coord 1) = 0 ∧
          t p = i (b z)} = (fun z => i (b z)) ⁻¹' (t '' {p | min (p.coord 2) (p.coord 3) = 0 ∧
            min (p.coord 0) (p.coord 1) = 0}) := by
        ext z
        exact ⟨fun ⟨p, h1, h2, h3⟩ => ⟨p, ⟨h1, h2⟩, h3⟩, fun ⟨p, ⟨h1, h2⟩, h3⟩ => ⟨p, h1, h2, h3⟩⟩
      refine (congrArg IsClosed e).mpr ?_
      exact (tc _ ((isClosed_eq ((hco 2).min (hco 3)) continuous_const).inter
        (isClosed_eq ((hco 0).min (hco 1)) continuous_const))).preimage (hi.continuous.comp cb)
  rintro e ⟨a1, a2, -, a4, a5⟩
  -- What the homeomorphism does on the boundary.
  have old : ∀ t f p, (t, f) ∈ F → (t, f) ≠ (t₂, ρ₂ (α 2)) → (t, f) ≠ (t₃, ρ₃ (α 3)) →
      p.coord f = 0 → e (pt G (ι t) p) = pt (G.comap ι) t p := by
    intro s f p hs h2 h3 hp
    obtain ⟨z, hz⟩ := (hbF (pt (G.comap ι) s p)).2 ⟨s, f, p, hs, hp, rfl⟩
    have := a5 z fun q hq hq0 hbq => (hout z).1 ⟨q, hq, hq0, hbq⟩
      (.inl ⟨(s, f), ⟨hs, fun e => e.elim h2 h3⟩, p, hp, hz.symm⟩)
    (try dsimp only at this)
    rwa [← hb, hz, hip] at this
  have top : ∀ p p' : Point (Fin 4) ℝ 2, (p.coord (α 0) = 0 ∨ p.coord (α 1) = 0) →
      p.coord (α 1) + p.coord (α 2) = p'.coord (α 1) + p'.coord (α 2) →
      p.coord (α 1) + p.coord (α 3) = p'.coord (α 1) + p'.coord (α 3) →
        (p'.coord (α 2) = 0 → e (pt G n p) = pt (G.comap ι) t₂ (p'.map ρ₂)) ∧
        (p'.coord (α 3) = 0 → e (pt G n p) = pt (G.comap ι) t₃ (p'.map ρ₃)) := by
    intro p p' h0 h1 h1'
    have main : ∀ x, (∃ t f q, (t, f) ∈ F ∧ q.coord f = 0 ∧ x = pt (G.comap ι) t q) →
        (p'.coord (α 2) = 0 ∨ p'.coord (α 3) = 0) → i x = t (p'.map α⁻¹) → e (pt G n p) = x := by
      intro x hx hp' hix
      obtain ⟨z, rfl⟩ := (hbF x).2 hx
      have := a4 (p.map α⁻¹) (p'.map α⁻¹) z ((hmin _ _ _).2 h0) ((hmin _ _ _).2 hp') h1 h1' hix
      rw [← hb] at this
      rwa [show t (p.map α⁻¹) = pt G n p from congrArg (pt G n) (hinv' α p)] at this
    refine ⟨fun h2 => ?_, fun h3 => ?_⟩
    · refine main _ ⟨_, _, _, h.mem₂, (map_coord _ _ _).trans h2, rfl⟩ (.inl h2) ?_
      rw [(hbot (p'.map α⁻¹)).1 h2, hinv']
    · refine main _ ⟨_, _, _, h.mem₃, (map_coord _ _ _).trans h3, rfl⟩ (.inr h3) ?_
      rw [(hbot (p'.map α⁻¹)).2 h3, hinv']
  -- Over and under every point of `n` there is one on the top and one on the bottom.
  have above : ∀ p : Point (Fin 4) ℝ 2,
      (∃ q : Point (Fin 4) ℝ 2, (q.coord (α 2) = 0 ∨ q.coord (α 3) = 0) ∧
        p.coord (α 1) + p.coord (α 2) = q.coord (α 1) + q.coord (α 2) ∧
        p.coord (α 1) + p.coord (α 3) = q.coord (α 1) + q.coord (α 3)) ∧
      ∃ q : Point (Fin 4) ℝ 2, (q.coord (α 0) = 0 ∨ q.coord (α 1) = 0) ∧
        q.coord (α 1) + q.coord (α 2) = p.coord (α 1) + p.coord (α 2) ∧
        q.coord (α 1) + q.coord (α 3) = p.coord (α 1) + p.coord (α 3) := by
    obtain ⟨f, -, -, -, f2⟩ := exists_tetrahedron_cell
    have hH0 : ∀ v : Square, 0 ≤ TetrahedronLayer.height v.1.1 v.1.2 := fun v =>
      le_min (le_min v.2.1.1 v.2.2.1.1) (sub_nonneg.2 (max_le v.2.1.2 v.2.2.1.2))
    intro p
    have hv := (f2 (p.map α⁻¹)).1
    generalize (f.symm (p.map α⁻¹)).1.1 = v at hv
    have h1 := f2 (f ⟨(v, 0), le_rfl, hH0 v⟩)
    have h2 := f2 (f ⟨(v, _), hH0 v, le_rfl⟩)
    rw [f.symm_apply_apply] at h1 h2
    generalize f ⟨(v, 0), le_rfl, hH0 v⟩ = q at h1
    generalize f ⟨(v, _), hH0 v, le_rfl⟩ = r at h2
    have e1 := hv.symm.trans h1.1
    have e2 := h2.1.symm.trans hv
    refine ⟨⟨q.map α, ?_, ?_, ?_⟩, r.map α, ?_, ?_, ?_⟩
    · rw [hα, hα]; exact (hmin q 2 3).1 h1.2.symm
    · rw [hα, hα]; exact congrArg Prod.fst e1
    · rw [hα, hα]; exact congrArg Prod.snd e1
    · rw [hα, hα]
      refine (hmin r 0 1).1 ?_
      rw [← (TetrahedronLayer.point_coords r.nonneg r.sum_eq).2.2.2, ← h2.2, sub_eq_zero]
      exact (congrArg (fun x : ℝ × ℝ => TetrahedronLayer.height x.1 x.2) h2.1).symm
    · rw [hα, hα]; exact congrArg Prod.fst e2
    · rw [hα, hα]; exact congrArg Prod.snd e2
  refine ⟨e, a1, a2, fun x => ⟨?_, ?_⟩, old, top⟩
  · rintro ⟨z, rfl⟩
    -- A point of `n` that lies over the boundary point `b z`.
    have new : ∀ p q : Point (Fin 4) ℝ 2, (q.coord (α 0) = 0 ∨ q.coord (α 1) = 0) →
        q.coord (α 1) + q.coord (α 2) = (p.map α).coord (α 1) + (p.map α).coord (α 2) →
        q.coord (α 1) + q.coord (α 3) = (p.map α).coord (α 1) + (p.map α).coord (α 3) →
        min (p.coord 2) (p.coord 3) = 0 → i (b z) = t p →
        ∃ t f p, (t, f) ∈ flipFaces ι F n α t₂ t₃ ρ₂ ρ₃ ∧ p.coord f = 0 ∧
          (e.symm ∘ b) z = pt G t p := by
      intro p q hq h1 h2 hp hbz
      have hz : (e.symm ∘ b) z = pt G n q := by
        rw [Function.comp_apply, Equiv.symm_apply_eq]
        rcases (hmin p 2 3).1 hp with hp | hp
        · rw [(top q (p.map α) hq h1 h2).1 ((hα p 2).trans hp)]
          exact hi.injective (hbz.trans ((hbot p).1 hp))
        · rw [(top q (p.map α) hq h1 h2).2 ((hα p 3).trans hp)]
          exact hi.injective (hbz.trans ((hbot p).2 hp))
      rcases hq with hq | hq
      · exact ⟨n, α 0, q, .inr ⟨rfl, .inl rfl⟩, hq, hz⟩
      · exact ⟨n, α 1, q, .inr ⟨rfl, .inr rfl⟩, hq, hz⟩
    by_cases hz : ∃ p, min (p.coord 2) (p.coord 3) = 0 ∧ 0 < min (p.coord 0) (p.coord 1) ∧
        i (b z) = t p
    · obtain ⟨p, hp, -, hbz⟩ := hz
      obtain ⟨-, q, hq, h1, h2⟩ := above (p.map α)
      exact new p q hq h1 h2 hp hbz
    · rcases not_not.1 (fun hn => hz ((hout z).2 hn)) with
        ⟨⟨s, f⟩, ⟨hs, hs'⟩, p, hp, hbz⟩ | ⟨p, hp, hp0, hbz⟩
      · refine ⟨ι s, f, p, .inl ⟨s, rfl, hs, fun h => hs' (.inl h), fun h => hs' (.inr h)⟩, hp, ?_⟩
        rw [Function.comp_apply, Equiv.symm_apply_eq,
          old s f p hs (fun h => hs' (.inl h)) (fun h => hs' (.inr h)) hp]
        exact hbz.symm
      · exact new p (p.map α) (by rw [hα, hα]; exact (hmin p 0 1).1 hp0) rfl rfl hp hbz.symm
  · rintro ⟨s, f, p, hs, hp, rfl⟩
    have : e (pt G s p) ∈ range b := by
      rcases hs with ⟨s, rfl, hs, h2, h3⟩ | ⟨h1, hf⟩
      · rw [old s f p hs h2 h3 hp]
        exact (hbF _).2 ⟨s, f, p, hs, hp, rfl⟩
      · dsimp only at h1 hf
        subst h1
        obtain ⟨⟨q, hq, h1, h2⟩, -⟩ := above p
        have hp' : p.coord (α 0) = 0 ∨ p.coord (α 1) = 0 := 
          hf.imp (fun h : f = α 0 => h ▸ hp) fun h : f = α 1 => h ▸ hp
        rcases hq with hq | hq
        · rw [(top p q hp' h1 h2).1 hq]
          exact (hbF _).2 ⟨_, _, _, h.mem₂, (map_coord _ _ _).trans hq, rfl⟩
        · rw [(top p q hp' h1 h2).2 hq]
          exact (hbF _).2 ⟨_, _, _, h.mem₃, (map_coord _ _ _).trans hq, rfl⟩
    obtain ⟨z, hz⟩ := this
    exact ⟨z, by rw [Function.comp_apply, hz, e.symm_apply_apply]⟩

end QOU.Core.SimplexGluing.Glue
