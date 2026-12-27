/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.CollarCut
import BraidKnotOctonion.Topology.PL.Seifert.PlaneCut

set_option autoImplicit false

/-!
# The second boundary of an annulus slides to a curve near the first one

`S` is a connected surface of Euler characteristic zero, `Q` the set of the vertices of a component of its boundary. The rungs at this
component form a cycle; the points at the level `ρ` on them are the vertices of a closed curve near the component.

* `LevelCut.frontier` : the boundary edges of the triangles at the component, other than the component itself, join consecutive rungs,
* `SeifertSurface.exists_collar` : **the rest of the boundary slides over the surface to the curve at the level `ρ`,** so the link has
  the type of the component together with this curve, in one of its two directions.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink Shelling

/-- A connected set is the only one with its boundary: a part whose boundary belongs to the boundary of the set is the set. -/
lemma Shelling.Conn.eq_of_bd_subset {V T : Type} [DecidableEq V] [DecidableEq T] {tri : T → Fin 3 → V} {X Y : Finset T} (hX : Conn tri X)
    (hcoh : Function.Injective fun x : T × Fin 3 => (tri x.1 x.2, tri x.1 (x.2 + 1))) (hY : Y ⊆ X) (h0 : Y.Nonempty) (h : bd tri Y ⊆ bd tri X) :
    Y = X := by
  refine hX.2 Y hY h0 fun u hu v hv huv => by_contra fun hvY => ?_
  obtain ⟨a, b, x, y, h1, h2⟩ := adj_iff.1 huv
  exact (mem_bd.1 (h (mem_bd.2 ⟨h1.edge hu, h2.not_mem hcoh hvY⟩))).2 (h2.edge hv)

namespace SeifertSurface

variable {K K' : PolygonalLink ℝ (Fin 3 → ℝ)} {S : SeifertSurface K} {S' : SeifertSurface K'}

namespace LevelCut

variable {Q : Finset S.V} {ρ : ℝ} {h : (Fin 3 → ℝ) → ℝ} (c : LevelCut S S' Q ρ h)

/-- A boundary edge of a set that contains all triangles at the component: if one end is on the component, it is a boundary edge of the
surface. -/
lemma bd_inner {Y : Finset S'.T} (hY : Rim.star S'.tri (c.inner S') ⊆ Y) {a b : S'.V} (hab : (a, b) ∈ bd S'.tri Y) (h1 : a ∈ c.inner S' ∨ b ∈ c.inner S') :
    (a, b) ∈ bd S'.tri Finset.univ ∧ a ∈ c.inner S' ∧ b ∈ c.inner S' := by
  obtain ⟨h2, h3⟩ := mem_bd.1 hab
  have h4 : (a, b) ∈ bd S'.tri Finset.univ := by
    obtain ⟨t, -, x, ht⟩ := exists_is h2
    refine mem_bd.2 ⟨ht.edge (Finset.mem_univ _), fun h5 => h3 ?_⟩
    obtain ⟨u, -, y, hu⟩ := exists_is h5
    refine hu.edge (hY (Rim.mem_star.2 ?_))
    obtain ⟨⟨k, hk⟩, ⟨l, hl⟩, -⟩ := hu.at
    exact h1.elim (fun h1 => ⟨l, hl ▸ h1⟩) fun h1 => ⟨k, hk ▸ h1⟩
  have h5 := c.edge_const (mem_bd_iff.1 h4)
  exact ⟨h4, h1.elim id h5.2, h1.elim h5.1 id⟩

/-- **The other boundary edges of the triangles at the component join consecutive rungs.** -/
theorem frontier {nx : Rung S.tri Q → Rung S.tri Q} (hnx : ∀ r, ∃ t y, Leads S.tri Q r (nx r) t y) {a b : S'.V}
    (hab : (a, b) ∈ bd S'.tri (Rim.star S'.tri (c.inner S'))) (ha : a ∉ c.inner S') :
    ∃ r, (S'.pos a, S'.pos b) = (S.rungPt ρ r, S.rungPt ρ (nx r)) ∨ (S'.pos a, S'.pos b) = (S.rungPt ρ (nx r), S.rungPt ρ r) := by
  have hb : b ∉ c.inner S' := fun hb => ha (c.bd_inner subset_rfl hab (Or.inr hb)).2.1
  obtain ⟨t, ht, x, h1⟩ := exists_is (mem_bd.1 hab).1
  -- the triangle is below the level
  have low : ∀ k, h (S'.pos (S'.tri t k)) ≤ ρ := by
    refine (c.side t).resolve_right fun h2 => ?_
    obtain ⟨k, hk⟩ := Rim.mem_star.1 ht
    have := h2 k
    rw [c.mem_inner_iff.1 hk] at this
    exact absurd c.pos (not_lt.2 this)
  have rung : ∀ {y}, y ∉ c.inner S' → (∃ k, S'.tri t k = y) → ∃ r : Rung S.tri Q, S'.pos y = S.rungPt ρ r := by
    rintro y hy ⟨k, rfl⟩
    refine (c.vertex _).resolve_left ?_
    rintro ⟨v, hv⟩
    have h2 := low k
    rw [hv, c.one v fun hvQ => hy (c.mem_inner.2 ⟨v, hvQ, hv⟩)] at h2
    exact absurd c.lt (not_lt.2 h2)
  obtain ⟨r, hr⟩ := rung ha h1.at.1
  obtain ⟨s, hs⟩ := rung hb h1.at.2.1
  have hne : r ≠ s := fun e => h1.ne S'.tri_injective (S'.pos_injective (hr.trans (e ▸ hs.symm)))
  obtain ⟨T, hT⟩ := c.ref.hl_subset t
  have mem : ∀ {y} {r : Rung S.tri Q}, (∃ k, S'.tri t k = y) → S'.pos y = S.rungPt ρ r → (∃ k, S.tri T k = r.1.1) ∧ ∃ k, S.tri T k = r.1.2 := by
    intro y r h2 h3
    obtain ⟨u, -, z, hu⟩ := exists_is r.2.2.2
    refine mem_tri_of_open (z := S'.pos y) hu.at.1 hu.at.2.1 (fun e => r.2.2.1 (e ▸ r.2.1)) ?_ (hT (pos_mem_hl.2 h2))
    rw [h3]
    exact ⟨1 - ρ, ρ, by linarith [c.lt], c.pos, by ring, by unfold rungPt pt; module⟩
  obtain ⟨m1, m2⟩ := mem h1.at.1 hr
  obtain ⟨m3, m4⟩ := mem h1.at.2.1 hs
  have next : ∀ {r s : Rung S.tri Q} {y}, Leads S.tri Q r s T y → s = nx r := by
    intro r s y h2
    obtain ⟨u, z, h3⟩ := hnx r
    obtain ⟨rfl, rfl⟩ := h2.1.unique S.coherent h3.1
    rcases h2.2 with ⟨g1, g2⟩ | ⟨g1, g2⟩ <;> rcases h3.2 with ⟨g3, g4⟩ | ⟨g3, g4⟩
    exacts [Subtype.ext (g2.trans g4.symm), absurd g1 g3, absurd g3 g1, Subtype.ext (g2.trans g4.symm)]
  rcases c.rimS.leads_of_two hne m1 m2 m3 m4 with ⟨y, h2⟩ | ⟨y, h2⟩
  · exact ⟨r, Or.inl (by rw [hr, hs, next h2])⟩
  · exact ⟨s, Or.inr (by rw [hr, hs, next h2])⟩

end LevelCut

/-- Points on different rungs are different. -/
lemma rungPt_injective {Q : Finset S.V} {ρ : ℝ} (h0 : 0 < ρ) (h1 : ρ < 1) : Function.Injective (S.rungPt (Q := Q) ρ) := by
  intro r s e
  have mo : ∀ r : Rung S.tri Q, S.rungPt ρ r ∈ openSegment ℝ (S.pos r.1.1) (S.pos r.1.2) := fun r =>
    ⟨1 - ρ, ρ, by linarith, h0, by ring, by unfold rungPt pt; module⟩
  have ne : ∀ r : Rung S.tri Q, r.1.1 ≠ r.1.2 := fun r e => r.2.2.1 (e ▸ r.2.1)
  obtain ⟨t, -, x, ht⟩ := exists_is r.2.2.2
  obtain ⟨u, -, y, hu⟩ := exists_is s.2.2.2
  have im : ∀ {t v}, (∃ k, S.tri t k = v) → v ∈ Finset.univ.image (S.tri t) := by simp
  obtain ⟨h2, h3⟩ := isBaryOn_pair (pos := S.pos) (im ht.at.1) (im ht.at.2.1) (r := 1 - ρ) (s := ρ) (by linarith) h0.le (by ring)
  obtain ⟨h4, h5⟩ := isBaryOn_pair (pos := S.pos) (im hu.at.1) (im hu.at.2.1) (r := 1 - ρ) (s := ρ) (by linarith) h0.le (by ring)
  have h6 := S.meets t u _ _ h2 h4 (by
    rw [h3, h5]
    have : ∀ r : Rung S.tri Q, (1 - ρ) • S.pos r.1.1 + ρ • S.pos r.1.2 = S.rungPt ρ r := fun r => by unfold rungPt pt; module
    rw [this, this, e])
  have sup : ∀ r s : Rung S.tri Q, (Pi.single r.1.1 (1 - ρ) + Pi.single r.1.2 ρ : S.V → ℝ) = Pi.single s.1.1 (1 - ρ) + Pi.single s.1.2 ρ →
      ∀ v, (v = r.1.1 ∨ v = r.1.2) → v = s.1.1 ∨ v = s.1.2 := by
    intro r s e v hv
    by_contra hcon
    push_neg at hcon
    have h7 := congrFun e v
    rcases hv with rfl | rfl
    · simp [ne r, hcon.1, hcon.2] at h7; linarith
    · simp [(ne r).symm, hcon.1, hcon.2] at h7; linarith
  refine Subtype.ext (Prod.ext ?_ ?_)
  · exact (sup r s h6 _ (Or.inl rfl)).resolve_right fun e => s.2.2.1 (e ▸ r.2.1)
  · exact (sup r s h6 _ (Or.inr rfl)).resolve_left fun e => r.2.2.1 (e.symm ▸ s.2.1)

/-- **The rest of the boundary of an annulus slides to a curve near a component.** -/
theorem exists_collar (S : SeifertSurface K) (hs : S.Simple) (hc : S.Connected) (he : S.euler = 0) {Q : Finset S.V} (hR : Rim S.tri Q)
    (hQ : Q.Nonempty) (hQ₁ : ∀ v ∈ Q, S.pos v ∈ vset K) (hb : ∃ v ∉ Q, S.pos v ∈ vset K) {nx : Rung S.tri Q → Rung S.tri Q} (hnx : ∀ r, ∃ t y, Leads S.tri Q r (nx r) t y)
    (hnx₁ : Function.Bijective nx) (hnx₂ : ∀ O : Set (Rung S.tri Q), O.Nonempty → (∀ r ∈ O, nx r ∈ O) → O = Set.univ) {ρ : ℝ} (h0 : 0 < ρ)
    (h1 : ρ < 1) :
    ∃ N : PolygonalLink ℝ (Fin 3 → ℝ), DeltaEquiv K N ∧
      (N.dedges = {e ∈ K.dedges | ∃ v ∈ Q, e.1 = S.pos v} ∪ Set.range (fun r => (S.rungPt ρ r, S.rungPt ρ (nx r))) ∨
        N.dedges = {e ∈ K.dedges | ∃ v ∈ Q, e.1 = S.pos v} ∪ Set.range (fun r => (S.rungPt ρ (nx r), S.rungPt ρ r))) := by
  obtain ⟨K', S', h, c⟩ := S.exists_cut hs hR h0 h1
  have hr := c.rim
  have hc' := c.ref.conn hc
  have cn := hc'.conn
  have hu : ∀ v ∈ c.inner S', ∃ t k, S'.tri t k = v := fun v _ => S'.used v
  have hQ' : (c.inner S').Nonempty := by
    obtain ⟨v, hv⟩ := hQ
    obtain ⟨z, hz⟩ := c.old v
    exact ⟨z, c.mem_inner.2 ⟨v, hv, hz⟩⟩
  set X₀ := Rim.star S'.tri (c.inner S') with hX₀
  have cX : Conn S'.tri X₀ := hr.conn_star hQ' hu
  have hpp : Function.Injective (Prod.map S'.pos S'.pos) := S'.pos_injective.prodMap S'.pos_injective
  -- a part that contains `X₀` has boundary edges away from the component
  have away : ∀ Y, X₀ ⊆ Y → ∃ e ∈ bd S'.tri Y, e.1 ∉ c.inner S' := by
    intro Y hY
    by_contra hcon
    push_neg at hcon
    have h2 : Y = Finset.univ := cn.eq_of_bd_subset S'.coherent (Finset.subset_univ _) (cX.1.mono hY)
      fun e he => (c.bd_inner hY (a := e.1) (b := e.2) he (Or.inl (hcon e he))).1
    obtain ⟨v, hv, ⟨e, he, e1⟩⟩ := hb
    obtain ⟨q, hq⟩ := c.ref.sub.vtx e he
    rw [S'.dedges_eq_image] at hq
    obtain ⟨⟨a, b⟩, hab, e2⟩ := hq
    have h3 := c.mem_inner_iff.1 (hcon (a, b) (h2 ▸ hab))
    rw [show S'.pos a = S.pos v from (Prod.mk.inj e2).1.trans e1, c.one v hv] at h3
    exact one_ne_zero h3
  -- the boundary of such a part away from the component
  let F : Finset S'.T → Set ((Fin 3 → ℝ) × (Fin 3 → ℝ)) := fun Y => Prod.map S'.pos S'.pos '' {e | e ∈ bd S'.tri Y ∧ e.1 ∉ c.inner S'}
  have hF : ∀ Y, X₀ ⊆ Y → (∀ e ∈ bd S'.tri Y, e.1 ∉ c.inner S' → e ∈ bd S'.tri X₀) →
      F Y = Set.range (fun r => (S.rungPt ρ r, S.rungPt ρ (nx r))) ∨ F Y = Set.range (fun r => (S.rungPt ρ (nx r), S.rungPt ρ r)) := by
    intro Y hY hsub
    refine eq_cycle hnx₁ hnx₂ (rungPt_injective h0 h1) ?_ ?_ ?_ ?_
    · rintro _ ⟨⟨a, b⟩, ⟨h2, h3⟩, rfl⟩
      exact c.frontier hnx (hsub _ h2 h3) h3
    · rintro _ _ ⟨⟨a, b⟩, ⟨h2, h3⟩, e⟩ ⟨⟨a', b'⟩, ⟨h4, h5⟩, e'⟩
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj e
      obtain ⟨e1, e2⟩ := Prod.mk.inj e'
      rw [S'.pos_injective e1, S'.pos_injective e2] at h4
      exact (mem_bd.1 h4).2 (mem_bd.1 h2).1
    · rintro _ _ ⟨⟨a, b⟩, ⟨h2, h3⟩, e⟩
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj e
      obtain ⟨d, hd⟩ := exists_next S'.coherent h2
      exact ⟨_, ⟨(b, d), ⟨hd, fun hb => h3 (c.bd_inner hY h2 (Or.inr hb)).2.1⟩, rfl⟩⟩
    · obtain ⟨e, h2, h3⟩ := away Y hY
      exact ⟨_, e, ⟨h2, h3⟩, rfl⟩
  -- the component
  have inn : ∀ {a b : S'.V}, a ∈ c.inner S' → ((a, b) ∈ bd S'.tri X₀ ↔ (S'.pos a, S'.pos b) ∈ K'.dedges) := by
    intro a b ha
    rw [← mem_bd_iff]
    refine ⟨fun h2 => (c.bd_inner subset_rfl h2 (Or.inl ha)).1, fun h2 => ?_⟩
    obtain ⟨h3, h4⟩ := mem_bd.1 h2
    refine mem_bd.2 ⟨?_, fun h5 => h4 ?_⟩
    · obtain ⟨t, -, x, ht⟩ := exists_is h3
      obtain ⟨k, hk⟩ := ht.at.1
      exact ht.edge (Rim.mem_star.2 ⟨k, hk ▸ ha⟩)
    · obtain ⟨t, -, x, ht⟩ := exists_is h5; exact ht.edge (Finset.mem_univ _)
  set P := (bd S'.tri X₀).filter fun e => e.1 ∈ c.inner S' with hP
  have memP : ∀ {a b}, (a, b) ∈ P ↔ a ∈ c.inner S' ∧ (S'.pos a, S'.pos b) ∈ K'.dedges := by
    intro a b
    rw [hP, Finset.mem_filter]
    exact ⟨fun h2 => ⟨h2.2, (inn h2.2).1 h2.1⟩, fun h2 => ⟨(inn h2.1).2 h2.2, h2.1⟩⟩
  have ptK : ∀ {a : S'.V} {q}, (S'.pos a, q) ∈ K'.dedges → ∃ b, S'.pos b = q := by
    intro a q h2
    rw [S'.dedges_eq_image] at h2
    obtain ⟨⟨x, y⟩, -, e⟩ := h2; exact ⟨y, (Prod.mk.inj e).2⟩
  have hPc : Closed P := by
    refine ⟨fun h2 h3 => ?_, fun h2 h3 => ?_, fun {a b} h2 => ?_, fun {a b} h2 => ?_⟩
    · exact S'.pos_injective (dedges_fst_unique (memP.1 h2).2 (memP.1 h3).2)
    · exact S'.pos_injective (dedges_snd_unique (memP.1 h2).2 (memP.1 h3).2)
    · obtain ⟨h3, h4⟩ := memP.1 h2
      obtain ⟨q, hq⟩ := PolygonalLink.exists_next h4
      obtain ⟨d, rfl⟩ := ptK hq
      exact ⟨d, memP.2 ⟨(c.edge_const h4).1 h3, hq⟩⟩
    · obtain ⟨h3, h4⟩ := memP.1 h2
      obtain ⟨d, hd⟩ := exists_prev S'.coherent (mem_bd_iff.2 h4)
      have := mem_bd_iff.1 hd
      exact ⟨d, memP.2 ⟨(c.edge_const this).2 h3, this⟩⟩
  have comp : ∀ {v q}, v ∈ Q → (S.pos v, q) ∈ K.dedges → (S.pos v, q) ∈ K'.dedges := by
    intro v q hv h2
    rw [S.dedges_eq_image] at h2
    obtain ⟨⟨x, w⟩, h3, e⟩ := h2
    obtain ⟨e1, rfl⟩ := Prod.mk.inj e
    obtain rfl := S.pos_injective e1
    obtain ⟨h4, h5⟩ := mem_bd.1 h3
    exact c.edge_mem hv (by_contra fun hw => h5 ((hR.rung hv hw).1 h4)) h4
  have hPA : Prod.map S'.pos S'.pos '' (P : Set (S'.V × S'.V)) = {e ∈ K.dedges | ∃ v ∈ Q, e.1 = S.pos v} := by
    ext ⟨x, y⟩
    constructor
    · rintro ⟨⟨a, b⟩, h2, e⟩
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj e
      obtain ⟨h3, h4⟩ := memP.1 h2
      obtain ⟨v, hv, e1⟩ := c.mem_inner.1 h3
      obtain ⟨⟨z, q⟩, hq, e2⟩ := hQ₁ v hv
      obtain rfl : z = S.pos v := e2
      have h5 := dedges_fst_unique (comp hv hq) (e1 ▸ h4)
      refine ⟨?_, v, hv, e1⟩
      change (S'.pos a, S'.pos b) ∈ K.dedges
      rw [e1, ← h5]; exact hq
    · rintro ⟨h2, v, hv, e1⟩
      obtain rfl : x = S.pos v := e1
      have h3 := comp hv h2
      obtain ⟨a, ha⟩ := c.old v
      rw [← ha] at h3
      obtain ⟨b, rfl⟩ := ptK h3
      exact ⟨(a, b), memP.2 ⟨c.mem_inner.2 ⟨v, hv, ha⟩, h3⟩, by rw [Prod.map, ha]⟩
  have hP0 : P.Nonempty := by
    obtain ⟨v, hv⟩ := hQ
    obtain ⟨⟨z, q⟩, hq, e2⟩ := hQ₁ v hv
    have : ((z, q) : _ × _) ∈ Prod.map S'.pos S'.pos '' (P : Set (S'.V × S'.V)) := by rw [hPA]; exact ⟨hq, v, hv, e2⟩
    obtain ⟨e, he, -⟩ := this; exact ⟨e, he⟩
  -- the Euler characteristics
  have eul₀ : eul S'.tri X₀ ≤ 0 := by
    refine eul_nonpos S'.tri_injective S'.coherent cX (Finset.filter_subset _ _) (fun t k h2 => ?_) hPc hP0 ?_
    · exact (mem_bd.1 (mem_bd_iff.2 (memP.1 h2).2)).2 (mem_dirs.2 ⟨t, Finset.mem_univ _, k, rfl⟩)
    · obtain ⟨e, h2, h3⟩ := away X₀ subset_rfl
      exact ⟨e, Finset.mem_sdiff.2 ⟨h2, fun h4 => h3 (Finset.mem_filter.1 h4).2⟩⟩
  have eul₁ : eul S'.tri Finset.univ = 0 := by rw [S'.eul_univ, c.ref.euler, he, mul_zero]
  have mono : ∀ {Y : Finset S'.T}, X₀ ⊆ Y → dirs S'.tri X₀ ⊆ dirs S'.tri Y := fun hY e he => by
    obtain ⟨t, ht, k, h2⟩ := mem_dirs.1 he; exact mem_dirs.2 ⟨t, hY ht, k, h2⟩
  have shell : RelShell S'.tri X₀ Finset.univ := by
    have h2 := relShell_of_eul S'.tri_injective S'.coherent cX cn (Finset.subset_univ _) (by
      intro Y _ hY hne cY
      by_contra hcon
      push_neg at hcon
      have hsub : ∀ e ∈ bd S'.tri Y, e.1 ∉ c.inner S' → e ∈ bd S'.tri X₀ := by
        rintro ⟨a, b⟩ h2 -
        obtain ⟨h3, h4⟩ := mem_bd.1 h2
        obtain ⟨t, ht, x, h5⟩ := exists_is h3
        have h6 : t ∈ X₀ := by_contra fun h6 => hcon t ht h6 (free_of h5 h4)
        exact mem_bd.2 ⟨h5.edge h6, fun h7 => h4 (mono hY h7)⟩
      have h3 : F Y ⊆ F X₀ := by
        rintro _ ⟨e, ⟨h4, h5⟩, rfl⟩; exact ⟨e, ⟨hsub e h4 h5, h5⟩, rfl⟩
      have opp : ∀ {x y}, (x, y) ∈ F X₀ → (y, x) ∉ F X₀ := by
        rintro _ _ ⟨⟨a, b⟩, ⟨h2, h3⟩, e⟩ ⟨⟨a', b'⟩, ⟨h4, h5⟩, e'⟩
        obtain ⟨rfl, rfl⟩ := Prod.mk.inj e
        obtain ⟨e1, e2⟩ := Prod.mk.inj e'
        rw [S'.pos_injective e1, S'.pos_injective e2] at h4
        exact (mem_bd.1 h4).2 (mem_bd.1 h2).1
      obtain ⟨r⟩ : Nonempty (Rung S.tri Q) := by
        obtain ⟨⟨a, b⟩, h2, h3⟩ := away X₀ subset_rfl
        obtain ⟨r, -⟩ := c.frontier hnx h2 h3; exact ⟨r⟩
      have h4 : F Y = F X₀ := by
        rcases hF Y hY hsub with h4 | h4 <;> rcases hF X₀ subset_rfl (fun e h2 _ => h2) with h5 | h5
        · rw [h4, h5]
        · exact absurd (h3 (h4 ▸ ⟨r, rfl⟩ : (S.rungPt ρ r, S.rungPt ρ (nx r)) ∈ F Y)) (opp (h5 ▸ ⟨r, rfl⟩ : (S.rungPt ρ (nx r), S.rungPt ρ r) ∈ F X₀))
        · exact absurd (h3 (h4 ▸ ⟨r, rfl⟩ : (S.rungPt ρ (nx r), S.rungPt ρ r) ∈ F Y)) (opp (h5 ▸ ⟨r, rfl⟩ : (S.rungPt ρ r, S.rungPt ρ (nx r)) ∈ F X₀))
        · rw [h4, h5]
      refine hne (cY.eq_of_bd_subset S'.coherent hY cX.1 ?_).symm
      rintro ⟨a, b⟩ h5
      by_cases ha : a ∈ c.inner S'
      · obtain ⟨h6, h7⟩ := mem_bd.1 (mem_bd_iff.2 ((inn ha).1 h5))
        exact mem_bd.2 ⟨mono hY (mem_bd.1 h5).1, fun h8 => h7 (by
          obtain ⟨t, -, k, h9⟩ := mem_dirs.1 h8; exact mem_dirs.2 ⟨t, Finset.mem_univ _, k, h9⟩)⟩
      · have : Prod.map S'.pos S'.pos (a, b) ∈ F Y := h4 ▸ ⟨(a, b), ⟨h5, ha⟩, rfl⟩
        obtain ⟨e, ⟨h6, -⟩, h7⟩ := this
        exact hpp h7 ▸ h6)
    exact h2.2 (le_antisymm h2.1 (by rw [eul₁]; exact eul₀))
  -- the link at the level
  have hF₀ := hF X₀ subset_rfl fun e h2 _ => h2
  have outF : ∀ {x y z}, (x, y) ∈ F X₀ → (x, z) ∈ F X₀ → y = z := by
    intro x y z h2 h3
    have inj := rungPt_injective (S := S) (Q := Q) h0 h1
    rcases hF₀ with h4 | h4 <;> rw [h4] at h2 h3 <;> obtain ⟨r, e⟩ := h2 <;> obtain ⟨s, e'⟩ := h3 <;>
      obtain ⟨e1, e2⟩ := Prod.mk.inj e <;> obtain ⟨e3, e4⟩ := Prod.mk.inj e'
    · rw [← e2, ← e4, inj (e1.trans e3.symm)]
    · rw [← e2, ← e4, hnx₁.1 (inj (e1.trans e3.symm))]
  have split : Prod.map S'.pos S'.pos '' (bd S'.tri X₀ : Set (S'.V × S'.V)) = {e ∈ K.dedges | ∃ v ∈ Q, e.1 = S.pos v} ∪ F X₀ := by
    rw [← hPA, ← Set.image_union]
    congr 1; ext e
    simp only [Finset.mem_coe, Set.mem_union, hP, Finset.mem_filter, Set.mem_setOf_eq]; tauto
  obtain ⟨N, hN⟩ := S'.triangles.exists_link (F := (bd S'.tri X₀).image (Prod.map S'.pos S'.pos)) (by
      intro e he
      obtain ⟨e, h2, rfl⟩ := Finset.mem_image.1 he
      obtain ⟨t, ht, k, h3⟩ := mem_dirs.1 (mem_bd.1 h2).1
      exact mem_dirs.2 ⟨t, Finset.mem_univ _, k, by rw [← h3]; rfl⟩) (by
      intro x y z h2 h3
      obtain ⟨⟨a, b⟩, g2, e⟩ := Finset.mem_image.1 h2
      obtain ⟨⟨a', d⟩, g3, e'⟩ := Finset.mem_image.1 h3
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj e
      obtain ⟨e1, rfl⟩ := Prod.mk.inj e'
      obtain rfl := S'.pos_injective e1
      by_cases ha : a' ∈ c.inner S'
      · exact congrArg S'.pos (hPc.out (Finset.mem_filter.2 ⟨g2, ha⟩) (Finset.mem_filter.2 ⟨g3, ha⟩))
      · exact outF ⟨_, ⟨g2, ha⟩, rfl⟩ ⟨_, ⟨g3, ha⟩, rfl⟩) (by
      intro x y h2
      obtain ⟨⟨a, b⟩, g2, e⟩ := Finset.mem_image.1 h2
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj e
      obtain ⟨d, hd⟩ := Shelling.exists_next S'.coherent g2
      exact ⟨_, Finset.mem_image_of_mem _ hd⟩) (by
      intro x y h2
      obtain ⟨⟨a, b⟩, g2, e⟩ := Finset.mem_image.1 h2
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj e
      obtain ⟨d, hd⟩ := exists_prev S'.coherent g2
      exact ⟨_, Finset.mem_image_of_mem _ hd⟩) (by
      intro x y h2 h3
      obtain ⟨⟨a, b⟩, g2, e⟩ := Finset.mem_image.1 h2
      obtain ⟨⟨a', b'⟩, g3, e'⟩ := Finset.mem_image.1 h3
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj e
      obtain ⟨e1, e2⟩ := Prod.mk.inj e'
      rw [S'.pos_injective e1, S'.pos_injective e2] at g3
      exact (mem_bd.1 g3).2 (mem_bd.1 g2).1)
  rw [Finset.coe_image] at hN
  obtain ⟨M, h2, h3⟩ := exists_of_relShell S'.tri_injective S'.coherent S'.meets S'.pos_injective shell hN
  have h4 : DeltaEquiv M K' := deltaEquiv_of_dedges_eq (h2.trans S'.dedges_eq_image.symm)
  refine ⟨N, (c.ref.delta.trans _ _ _ (h4.symm _ _)).trans _ _ _ (h3.symm _ _), ?_⟩
  rw [hN, split]
  exact hF₀.imp (fun h5 => by rw [h5]) fun h5 => by rw [h5]

end SeifertSurface

end QOU.MathlibExt.PL
