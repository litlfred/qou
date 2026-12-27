/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.ExistsReady
import BraidKnotOctonion.Topology.PL.Seifert.BandTurn
import BraidKnotOctonion.Topology.PL.Seifert.Collar
import BraidKnotOctonion.Topology.PL.ConnectedSum.Reverse
import BraidKnotOctonion.Topology.PL.ConnectedSum.Carry
import BraidKnotOctonion.Topology.PL.GenBraid.BraidedLevel

set_option autoImplicit false

/-!
# The second boundary of an annulus moves to a curve around the first one

* `SeifertSurface.radii_inj`, `SeifertSurface.radii_off` : a curve through the edges at a boundary component has no double point and does not
  meet this component, for all radii,
* `Curve` : a closed curve beside a link, `Curve.system`, `Curve.system_rev` : the two together, with each direction of the curve,
* `Turning` : such a curve that runs once around a triangle and turns in one direction,
* `SeifertSurface.Ready.exists_turning` : **the boundary of an annulus with a flat triangle as one component has the type of this triangle
  together with a curve around it that turns in one direction, or with the reversed curve.**

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink Shelling

lemma union_eq_edgeSet {I : Type*} {M : PolygonalLink ℝ (Fin 3 → ℝ)} (f g : I → Fin 3 → ℝ) : M.dedges ∪ range (fun r => (f r, g r)) =
    edgeSet (Sum.elim (fun e : {e // e ∈ M.dedges} => e.1.1) f) (Sum.elim (fun e => e.1.2) g) := by
  ext e; constructor
  · rintro (he | ⟨r, rfl⟩)
    exacts [⟨.inl ⟨e, he⟩, rfl⟩, ⟨.inr r, rfl⟩]
  · rintro ⟨e | r, rfl⟩
    exacts [.inl e.2, .inr ⟨r, rfl⟩]

/-- A closed curve with the vertices `z r` beside the edges `P`. -/
structure Curve {I : Type*} (P : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))) (nx : I → I) (z : I → Fin 3 → ℝ) : Prop where
  inj : ∀ {r s u v}, (0 : ℝ) ≤ u → u < 1 → (0 : ℝ) ≤ v → v < 1 → (1 - u) • z r + u • z (nx r) = (1 - v) • z s + v • z (nx s) → r = s ∧ u = v
  off : ∀ {r u}, (0 : ℝ) ≤ u → u < 1 → ∀ e ∈ P, ∀ w : ℝ, 0 ≤ w → w ≤ 1 → (1 - u) • z r + u • z (nx r) ≠ (1 - w) • e.1 + w • e.2

namespace Curve

variable {I : Type*} [Finite I] {M : PolygonalLink ℝ (Fin 3 → ℝ)} {nx : I → I} {z : I → Fin 3 → ℝ} (h : Curve M.dedges nx z)
  (hs : Function.Surjective nx)
include h hs

omit [Finite I] in
lemma edges : EdgeSystem ℝ z (fun r => z (nx r)) :=
  ⟨fun _ _ _ _ hu hv e => h.inj hu.1 hu.2 hv.1 hv.2 e, fun r => ⟨nx r, rfl⟩, fun r => by obtain ⟨s, hs⟩ := hs r; exact ⟨s, by rw [hs]⟩⟩

omit [Finite I] hs in
lemma off_closed {r : I} {u : ℝ} (u0 : 0 ≤ u) (u1 : u ≤ 1) {e} (he : e ∈ M.dedges) {w : ℝ} (w0 : 0 ≤ w) (w1 : w ≤ 1) :
    (1 - u) • z r + u • z (nx r) ≠ (1 - w) • e.1 + w • e.2 := by
  rcases u1.lt_or_eq with u1 | rfl
  · exact h.off u0 u1 e he w w0 w1
  · intro e'
    exact h.off (r := nx r) le_rfl one_pos e he w w0 w1 (by rw [← e']; simp)

omit [Finite I] in
/-- The link and the curve. -/
theorem system : EdgeSystem ℝ (Sum.elim (fun e : {e // e ∈ M.dedges} => e.1.1) z) (Sum.elim (fun e => e.1.2) fun r => z (nx r)) := by
  refine ⟨?_, ?_, ?_⟩
  · rintro (e | r) (e' | s) u v hu hv eq
    · obtain ⟨rfl, h2⟩ := M.edgeSystem.inj e e' u v hu hv eq; exact ⟨rfl, h2⟩
    · exact absurd eq.symm (h.off hv.1 hv.2 _ e.2 u hu.1 hu.2.le)
    · exact absurd eq (h.off hu.1 hu.2 _ e'.2 v hv.1 hv.2.le)
    · obtain ⟨rfl, h2⟩ := h.inj hu.1 hu.2 hv.1 hv.2 eq; exact ⟨rfl, h2⟩
  · rintro (e | r)
    · obtain ⟨j, hj⟩ := M.edgeSystem.ends e; exact ⟨.inl j, hj⟩
    · exact ⟨.inr (nx r), rfl⟩
  · rintro (e | r)
    · obtain ⟨j, hj⟩ := M.edgeSystem.starts e; exact ⟨.inl j, hj⟩
    · obtain ⟨s, hs⟩ := hs r; exact ⟨.inr s, by simp [hs]⟩

/-- The link and the reversed curve. -/
theorem system_rev : EdgeSystem ℝ (Sum.elim (fun e : {e // e ∈ M.dedges} => e.1.1) fun r => z (nx r)) (Sum.elim (fun e => e.1.2) z) := by
  have k := (h.edges hs).swap
  have off : ∀ (r : I) (e : {e // e ∈ M.dedges}) (u w : ℝ), u ∈ Ico (0 : ℝ) 1 → w ∈ Ico (0 : ℝ) 1 →
      (1 - u) • z (nx r) + u • z r ≠ (1 - w) • e.1.1 + w • e.1.2 := fun r e u w hu hw e' =>
    h.off_closed (r := r) (u := 1 - u) (sub_nonneg.2 hu.2.le) (by linarith [hu.1]) e.2 hw.1 hw.2.le (by rw [← e', sub_sub_cancel, add_comm])
  refine ⟨?_, ?_, ?_⟩
  · rintro (e | r) (e' | s) u v hu hv eq
    · obtain ⟨rfl, h2⟩ := M.edgeSystem.inj e e' u v hu hv eq; exact ⟨rfl, h2⟩
    · exact absurd eq.symm (off s e v u hv hu)
    · exact absurd eq (off r e' u v hu hv)
    · obtain ⟨rfl, h2⟩ := k.inj r s u v hu hv eq; exact ⟨rfl, h2⟩
  · rintro (e | r)
    · obtain ⟨j, hj⟩ := M.edgeSystem.ends e; exact ⟨.inl j, hj⟩
    · obtain ⟨s, hs⟩ := hs r; exact ⟨.inr s, by simp [hs]⟩
  · rintro (e | r)
    · obtain ⟨j, hj⟩ := M.edgeSystem.starts e; exact ⟨.inl j, hj⟩
    · exact ⟨.inr (nx r), rfl⟩

theorem exists_link : ∃ L : PolygonalLink ℝ (Fin 3 → ℝ), L.dedges = M.dedges ∪ range (fun r => (z r, z (nx r))) := by
  haveI := M.dedges_finite.to_subtype
  obtain ⟨L, hL⟩ := (h.system hs).exists_link
  exact ⟨L, hL.trans (union_eq_edgeSet _ _).symm⟩

theorem exists_link_rev : ∃ L : PolygonalLink ℝ (Fin 3 → ℝ), L.dedges = M.dedges ∪ range (fun r => (z (nx r), z r)) := by
  haveI := M.dedges_finite.to_subtype
  obtain ⟨L, hL⟩ := (h.system_rev hs).exists_link
  exact ⟨L, hL.trans (union_eq_edgeSet _ _).symm⟩

end Curve

/-- **A straight motion of the curve beside the link does not change the type**, for each direction of the curve. -/
theorem Curve.motion {I : Type*} [Finite I] {M : PolygonalLink ℝ (Fin 3 → ℝ)} {nx : I → I} (hs : Function.Surjective nx) {z : ℝ → I → Fin 3 → ℝ}
    (hz : ∀ r, ∃ a v, ∀ t, z t r = a + t • v) (h : ∀ t, 0 ≤ t → t ≤ 1 → Curve M.dedges nx (z t)) {L L' : PolygonalLink ℝ (Fin 3 → ℝ)} :
    (L.dedges = M.dedges ∪ range (fun r => (z 0 r, z 0 (nx r))) → L'.dedges = M.dedges ∪ range (fun r => (z 1 r, z 1 (nx r))) → DeltaEquiv L L') ∧
    (L.dedges = M.dedges ∪ range (fun r => (z 0 (nx r), z 0 r)) → L'.dedges = M.dedges ∪ range (fun r => (z 1 (nx r), z 1 r)) → DeltaEquiv L L') := by
  have st : ∀ r, Straight fun θ : unitInterval => z θ.1 r := fun r => by obtain ⟨a, v, e⟩ := hz r; exact ⟨a, v, fun θ => e θ.1⟩
  haveI := M.dedges_finite.to_subtype
  constructor <;> intro h1 h2
  · exact EdgeSystem.deltaEquiv_of_straight (fun θ => Sum.elim (fun e : {e // e ∈ M.dedges} => e.1.1) (z θ.1))
      (fun θ => Sum.elim (fun e => e.1.2) fun r => z θ.1 (nx r)) (by rintro (e | r); exacts [straight_const _, st r])
      (by rintro (e | r); exacts [straight_const _, st (nx r)]) (fun θ => (h θ.1 θ.2.1 θ.2.2).system hs) (h1.trans (union_eq_edgeSet _ _)) (h2.trans (union_eq_edgeSet _ _))
  · exact EdgeSystem.deltaEquiv_of_straight (fun θ => Sum.elim (fun e : {e // e ∈ M.dedges} => e.1.1) fun r => z θ.1 (nx r))
      (fun θ => Sum.elim (fun e => e.1.2) (z θ.1)) (by rintro (e | r); exacts [straight_const _, st (nx r)])
      (by rintro (e | r); exacts [straight_const _, st r]) (fun θ => (h θ.1 θ.2.1 θ.2.2).system_rev hs) (h1.trans (union_eq_edgeSet _ _)) (h2.trans (union_eq_edgeSet _ _))

namespace SeifertSurface

variable {K : PolygonalLink ℝ (Fin 3 → ℝ)} {S : SeifertSurface K} {Q : Finset S.V}

/-- The point `u` on the edge after the rung `r`, as weights on the triangle after `r`. -/
lemma exists_wt {r r' : Rung S.tri Q} {t : S.T} {y : S.V} (hl : Leads S.tri Q r r' t y) {ρ ρ' u : ℝ} (h0 : 0 < ρ) (h1 : ρ < 1)
    (h0' : 0 < ρ') (h1' : ρ' < 1) (u0 : 0 ≤ u) (u1 : u < 1) :
    ∃ w : S.V → ℝ, IsBaryOn (Finset.univ.image (S.tri t)) w ∧ realize S.pos w = (1 - u) • S.rungPt ρ r + u • S.rungPt ρ' r' ∧
      0 < w r.1.1 ∧ 0 < w r.1.2 ∧ w y = u * (if y ∈ Q then 1 - ρ' else ρ') ∧ ∀ v, w v ≠ 0 → v = r.1.1 ∨ v = r.1.2 ∨ v = y := by
  obtain ⟨a1, a2, a3⟩ := hl.1.at
  have im : ∀ {v}, (∃ k, S.tri t k = v) → v ∈ Finset.univ.image (S.tri t) := by simp
  have nx := hl.1.ne S.tri_injective
  have nvy := hl.1.rot.ne S.tri_injective
  have nyx := hl.1.rot.rot.ne S.tri_injective
  have u1' := sub_pos.2 u1
  have p1 := mul_pos u1' (sub_pos.2 h1)
  have p2 := mul_pos u1' h0
  have p3 := mul_nonneg u0 (sub_pos.2 h1').le
  have p4 := mul_nonneg u0 h0'.le
  rcases hl.2 with ⟨hy, e⟩ | ⟨hy, e⟩
  · obtain ⟨b1, b2⟩ := isBaryOn_three (S := S) (im a2) (im a3) (im a1) p1.le p3 (add_nonneg p2.le p4) (by ring)
    refine ⟨_, b1, b2.trans ?_, ?_, ?_, ?_, fun v hv => ?_⟩
    · unfold rungPt pt; rw [e]; module
    · simpa [nvy, nx.symm] using p1
    · simpa [nx, nyx.symm] using add_pos_of_pos_of_nonneg p2 p4
    · simp [nvy.symm, nyx, hy]
    · by_contra hcon; push_neg at hcon; exact hv (by simp [hcon.1, hcon.2.1, hcon.2.2])
  · obtain ⟨b1, b2⟩ := isBaryOn_three (S := S) (im a2) (im a3) (im a1) (add_nonneg p1.le p3) p4 p2.le (by ring)
    refine ⟨_, b1, b2.trans ?_, ?_, ?_, ?_, fun v hv => ?_⟩
    · unfold rungPt pt; rw [e]; module
    · simpa [nvy, nx.symm] using add_pos_of_pos_of_nonneg p1 p3
    · simpa [nx, nyx.symm] using p2
    · simp [nvy.symm, nyx, hy]
    · by_contra hcon; push_neg at hcon; exact hv (by simp [hcon.1, hcon.2.1, hcon.2.2])

variable (hs : S.Simple) {nx : Rung S.tri Q → Rung S.tri Q} (hnx : ∀ r, ∃ t y, Leads S.tri Q r (nx r) t y) {ρ : Rung S.tri Q → ℝ}
  (h0 : ∀ r, 0 < ρ r) (h1 : ∀ r, ρ r < 1)
include hnx h0 h1

include hs in
/-- **The curve through the rungs has no double point**, for all radii. -/
theorem radii_inj {r s : Rung S.tri Q} {u v : ℝ} (u0 : 0 ≤ u) (u1 : u < 1) (v0 : 0 ≤ v) (v1 : v < 1)
    (e : (1 - u) • S.rungPt (ρ r) r + u • S.rungPt (ρ (nx r)) (nx r) = (1 - v) • S.rungPt (ρ s) s + v • S.rungPt (ρ (nx s)) (nx s)) :
    r = s ∧ u = v := by
  obtain ⟨t, y, hl⟩ := hnx r
  obtain ⟨t', y', hl'⟩ := hnx s
  obtain ⟨w, a1, a2, a3, a4, a5, a6⟩ := exists_wt hl (h0 r) (h1 r) (h0 (nx r)) (h1 (nx r)) u0 u1
  obtain ⟨w', b1, b2, b3, b4, b5, b6⟩ := exists_wt hl' (h0 s) (h1 s) (h0 (nx s)) (h1 (nx s)) v0 v1
  obtain rfl := S.meets t t' _ _ a1 b1 (a2.trans (e.trans b2.symm))
  -- an inner point of an edge determines the triangle
  have key : ∀ {r s : Rung S.tri Q} {t t' : S.T} {y y' : S.V}, Leads S.tri Q r (nx r) t y → Leads S.tri Q s (nx s) t' y' → w y ≠ 0 → w r.1.1 ≠ 0 →
      w r.1.2 ≠ 0 → (∀ v, w v ≠ 0 → v = s.1.1 ∨ v = s.1.2 ∨ v = y') → r = s ∧ y = y' := by
    intro r s t t' y y' hl hl' c1 c2 c3 c4
    obtain ⟨m1, m2, m3⟩ := hl.1.at
    obtain ⟨n1, n2, n3⟩ := hl'.1.at
    have sub : (Finset.univ.image (S.tri t)) ⊆ Finset.univ.image (S.tri t') := by
      intro v hv
      obtain ⟨k, -, rfl⟩ := Finset.mem_image.1 hv
      have : w (S.tri t k) ≠ 0 := by
        obtain ⟨l, h2, h3, h4⟩ := hl.1
        rcases (by decide : ∀ k l : Fin 3, k = l ∨ k = l + 1 ∨ k = l + 2) k l with rfl | rfl | rfl
        · rw [h2]; exact c3
        · rw [h3]; exact c2
        · rw [h4]; exact c1
      have im : ∀ {v}, (∃ k, S.tri t' k = v) → v ∈ Finset.univ.image (S.tri t') := by simp
      rcases c4 _ this with e | e | e <;> rw [e]
      exacts [im n2, im n1, im n3]
    have eqi := Finset.eq_of_subset_of_card_le sub (by
      rw [Finset.card_image_of_injective _ (S.tri_injective _), Finset.card_image_of_injective _ (S.tri_injective _)])
    obtain rfl := hs t t' fun v => by
      have := Finset.ext_iff.1 eqi v
      simpa [Bisect.Has] using this
    have hr := r.2
    have hs' := s.2
    rcases hl.1.cases hl'.1 with ⟨e1, e2, e3⟩ | ⟨e1, e2, e3⟩ | ⟨e1, e2, e3⟩
    · exact ⟨Subtype.ext (Prod.ext e2.symm e1.symm), e3.symm⟩
    · exact absurd (e1 ▸ hr.1) hs'.2.1
    · exact absurd (e2 ▸ hs'.1) hr.2.1
  have fin : ∀ {y : S.V} {u v ρ : ℝ}, 0 < ρ → ρ < 1 → u * (if y ∈ Q then 1 - ρ else ρ) = v * (if y ∈ Q then 1 - ρ else ρ) → u = v := by
    intro y u v ρ h0 h1 h
    refine mul_right_cancel₀ ?_ h
    split_ifs <;> linarith
  have pos : ∀ {y : S.V} {u ρ : ℝ}, 0 ≤ u → u ≠ 0 → 0 < ρ → ρ < 1 → u * (if y ∈ Q then 1 - ρ else ρ) ≠ 0 := by
    intro y u ρ _ h h0 h1
    refine mul_ne_zero h ?_
    split_ifs <;> linarith
  by_cases hu : u = 0
  · by_cases hv : v = 0
    · refine ⟨?_, hu.trans hv.symm⟩
      have hr := r.2
      have hs' := s.2
      have c1 := b6 _ a3.ne'
      have c2 := b6 _ a4.ne'
      rw [hv, zero_mul] at b5
      have d1 : r.1.1 = s.1.1 := by
        rcases c1 with e | e | e
        exacts [e, absurd (e ▸ hr.1) hs'.2.1, absurd (e ▸ b5) a3.ne']
      have d2 : r.1.2 = s.1.2 := by
        rcases c2 with e | e | e
        exacts [absurd (e ▸ hs'.1) hr.2.1, e, absurd (e ▸ b5) a4.ne']
      exact Subtype.ext (Prod.ext d1 d2)
    · obtain ⟨rfl, rfl⟩ := key hl' hl (by rw [b5]; exact pos v0 hv (h0 _) (h1 _)) b3.ne' b4.ne' a6
      exact ⟨rfl, fin (h0 _) (h1 _) (a5.symm.trans b5)⟩
  · obtain ⟨rfl, rfl⟩ := key hl hl' (by rw [a5]; exact pos u0 hu (h0 _) (h1 _)) a3.ne' a4.ne' b6
    exact ⟨rfl, fin (h0 _) (h1 _) (a5.symm.trans b5)⟩

/-- **The curve through the rungs does not meet the component.** -/
theorem radii_off {r : Rung S.tri Q} {u : ℝ} (u0 : 0 ≤ u) (u1 : u < 1) {a b : S.V} (ha : a ∈ Q) (hb : b ∈ Q) (hab : (a, b) ∈ bd S.tri Finset.univ)
    {v : ℝ} (v0 : 0 ≤ v) (v1 : v ≤ 1) : (1 - u) • S.rungPt (ρ r) r + u • S.rungPt (ρ (nx r)) (nx r) ≠ (1 - v) • S.pos a + v • S.pos b := by
  intro e
  obtain ⟨t, y, hl⟩ := hnx r
  obtain ⟨w, a1, a2, a3, a4, a5, a6⟩ := exists_wt hl (h0 r) (h1 r) (h0 (nx r)) (h1 (nx r)) u0 u1
  obtain ⟨s, -, x, hs⟩ := exists_is (mem_bd.1 hab).1
  obtain ⟨m1, m2, -⟩ := hs.at
  have im : ∀ {v}, (∃ k, S.tri s k = v) → v ∈ Finset.univ.image (S.tri s) := by simp
  obtain ⟨b1, b2⟩ := isBaryOn_pair (pos := S.pos) (im m1) (im m2) (sub_nonneg.2 v1) v0 (by ring)
  have := S.meets t s _ _ a1 b1 (a2.trans (e.trans b2.symm))
  rw [this] at a4
  have hr := r.2.2.1
  have n1 : r.1.2 ≠ a := fun e => hr (e ▸ ha)
  have n2 : r.1.2 ≠ b := fun e => hr (e ▸ hb)
  simp [n1, n2] at a4

end SeifertSurface

/-- A closed curve that runs once along the three sides of the triangle `corner` and turns in one direction. -/
structure Turning {I : Type*} (P : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))) (nx : I → I) (z : I → Fin 3 → ℝ) (sd : I → Fin 3) : Prop extends Curve P nx z where
  bij : Function.Bijective nx
  orbit : ∀ O : Set I, O.Nonempty → (∀ r ∈ O, nx r ∈ O) → O = Set.univ
  along : ∀ r, PlaneBand.Along (sd r) (z r) (z (nx r))
  next : ∀ r, sd (nx r) = sd r ∨ sd (nx r) = sd r + 1
  once : ∀ r s, sd r = sd s → sd (nx r) ≠ sd r → sd (nx s) ≠ sd s → r = s

namespace SeifertSurface

variable {K : PolygonalLink ℝ (Fin 3 → ℝ)} {S : SeifertSurface K}

/-- **The other boundary of an annulus is a curve that turns around the triangle**, or the reversed curve. -/
theorem Ready.exists_turning {M : PolygonalLink ℝ (Fin 3 → ℝ)} {g : Fin 3 → (Fin 3 → ℝ) →ₗ[ℝ] ℝ} (h : S.Ready M corner g) (hs : S.Simple)
    (hc : S.Connected) (he : S.euler = 0) (hb : ∃ z ∈ vset K, z ∉ vset M) :
    ∃ (I : Type) (_ : Finite I) (nx : I → I) (z : I → Fin 3 → ℝ) (sd : I → Fin 3) (N : PolygonalLink ℝ (Fin 3 → ℝ)),
      Turning M.dedges nx z sd ∧ DeltaEquiv K N ∧
      (N.dedges = M.dedges ∪ range (fun r => (z r, z (nx r))) ∨ N.dedges = M.dedges ∪ range (fun r => (z (nx r), z r))) := by
  obtain ⟨nx, h1, h2, h3⟩ := h.rim.exists_cycle
  obtain ⟨sd, u, E, lam, f, B⟩ := h.exists_band h1 h2.1 h3
  -- the collar
  have hQ : (S.on M).Nonempty := by
    obtain ⟨⟨p, p'⟩, hp, -⟩ := h.corner 0
    obtain ⟨-, v, -, -, -, -, -, hv, -⟩ := h.toFlat.is_of_mem hp
    exact ⟨v, hv⟩
  obtain ⟨N, n1, n2⟩ := S.exists_collar hs hc he h.rim hQ (fun v hv => by
      obtain ⟨e, he, e1⟩ := mem_on.1 hv; exact ⟨e, h.sub he, e1⟩) (by
      obtain ⟨_, ⟨e, he, rfl⟩, hz⟩ := hb
      have he' := he
      rw [S.dedges_eq_image] at he'
      obtain ⟨⟨v, y⟩, -, rfl⟩ := he'
      exact ⟨v, fun hv => hz (mem_on.1 hv), ⟨_, he, rfl⟩⟩) h1 h2 h3 (ρ := 1 / 2) (by norm_num) (by norm_num)
  have hset : {e ∈ K.dedges | ∃ v ∈ S.on M, e.1 = S.pos v} = M.dedges := by
    ext ⟨p, p'⟩; constructor
    · rintro ⟨h4, v, hv, rfl⟩
      obtain ⟨⟨q, q'⟩, h5, e1⟩ := mem_on.1 hv
      simp only at e1 h4
      subst e1
      rw [← dedges_fst_unique (h.sub h5) h4]; exact h5
    · intro h4
      obtain ⟨-, v, -, -, -, e1, -, hv, -⟩ := h.toFlat.is_of_mem h4
      exact ⟨h.sub h4, v, hv, e1.symm⟩
  rw [hset] at n2
  -- the numbers
  have fp : ∀ r, True → 0 < f r (S.pos r.1.2 - S.pos r.1.1) ∧ 0 < f r (S.pos (nx r).1.2 - S.pos (nx r).1.1) := fun r _ =>
    ((B.strip (sd r)).pos (r := r) (by cases u r <;> simp)).2
  obtain ⟨R, hR₀⟩ := Strip.exists_large nx (fun r => S.pos r.1.2 - S.pos r.1.1) f (fun _ => True) fp
  have hR : Strip.Large nx (fun r => S.pos r.1.2 - S.pos r.1.1) f (fun _ => True) (R + 1) :=
    ⟨by linarith [hR₀.1], fun r _ s => ⟨by linarith [(hR₀.2 r trivial s).1, (fp r trivial).1], by linarith [(hR₀.2 r trivial s).2, (fp r trivial).2]⟩⟩
  have R1 : 1 < R + 1 := by linarith [hR₀.1]
  obtain ⟨κ, κ0, δ₁, d1, hδ₁⟩ := PlaneBand.steps B R1
  obtain ⟨ε, -, δ₂, d2, hδ₂⟩ := B.exists_good R1 κ0
  obtain ⟨m, hm⟩ := (Set.finite_range E).bddAbove
  have Rm : 0 < (R + 1) ^ m := by positivity
  obtain ⟨δ, d0, hδ⟩ := exists_between (lt_min (lt_min d1 d2) (inv_pos.2 Rm))
  rw [lt_min_iff, lt_min_iff] at hδ
  obtain ⟨⟨hδa, hδb⟩, hδc⟩ := hδ
  have r0 : ∀ r, 0 < δ * (R + 1) ^ E r := fun r => mul_pos d0 (by positivity)
  have r1 : ∀ r, δ * (R + 1) ^ E r < 1 := fun r => by
    calc _ ≤ δ * (R + 1) ^ m := mul_le_mul_of_nonneg_left (pow_le_pow_right₀ R1.le (hm ⟨r, rfl⟩)) d0.le
      _ < ((R + 1) ^ m)⁻¹ * (R + 1) ^ m := mul_lt_mul_of_pos_right hδc Rm
      _ = 1 := inv_mul_cancel₀ Rm.ne'
  -- the first motion: the radii change
  set z₁ : ℝ → Rung S.tri (S.on M) → Fin 3 → ℝ := fun t r => S.rungPt ((1 - t) * (1 / 2) + t * (δ * (R + 1) ^ E r)) r with hz₁
  set z₂ : ℝ → Rung S.tri (S.on M) → Fin 3 → ℝ := PlaneBand.pos corner g sd u E (fun r => S.pos r.1.1) (fun r => S.pos r.1.2 - S.pos r.1.1) lam (R + 1) κ δ
    with hz₂
  have c₁ : ∀ t, 0 ≤ t → t ≤ 1 → Curve M.dedges nx (z₁ t) := by
    intro t t0 t1
    have a0 : ∀ r, 0 < (1 - t) * (1 / 2) + t * (δ * (R + 1) ^ E r) := fun r => by
      rcases t0.lt_or_eq with t0 | rfl
      · have := mul_pos t0 (r0 r); linarith
      · norm_num
    have a1 : ∀ r, (1 - t) * (1 / 2) + t * (δ * (R + 1) ^ E r) < 1 := fun r => by
      rcases t0.lt_or_eq with t0 | rfl
      · have := mul_lt_mul_of_pos_left (r1 r) t0; linarith
      · norm_num
    refine ⟨fun u0 u1 v0 v1 e => radii_inj hs h1 a0 a1 u0 u1 v0 v1 e, fun {r u} u0 u1 e he w w0 w1 e' => ?_⟩
    have h4 := h.sub he
    obtain ⟨-, a, b, -, -, e1, e2, ha, hb'⟩ := h.toFlat.is_of_mem (p := e.1) (p' := e.2) he
    rw [← e1, ← e2] at e'
    exact radii_off h1 a0 a1 u0 u1 ha hb' (mem_bd_iff.2 (by rw [e1, e2]; exact h4)) w0 w1 e'
  have c₂ : ∀ t, 0 ≤ t → t ≤ 1 → Curve M.dedges nx (z₂ t) := by
    intro t t0 t1
    have hg := hδ₂ δ d0 hδb t t0 t1
    refine ⟨fun u0 u1 v0 v1 e => B.inj hR d0 hg u0 u1 v0 v1 e, fun {r u} u0 u1 e he w w0 w1 e' => ?_⟩
    obtain ⟨i, τ, τ', t0, t1, t2, e1, e2⟩ := h.edge e he
    refine B.off_side hR d0 hg r u0 u1 i (w := (1 - w) * τ + w * τ') ?_ ?_ (e'.trans ?_)
    · have := mul_nonneg (sub_nonneg.2 w1) t0; have := mul_nonneg w0 (t0.trans t1.le); linarith
    · nlinarith [mul_nonneg (sub_nonneg.2 w1) (sub_nonneg.2 (t1.le.trans t2)), mul_nonneg w0 (sub_nonneg.2 t2)]
    · rw [e1, e2]; unfold pt; module
  have hz : z₁ 1 = z₂ 0 := by
    funext r
    simp only [hz₁, hz₂, PlaneBand.pos, rungPt, pt]; module
  have hz' : ∀ r, z₁ 0 r = S.rungPt (1 / 2) r := fun r => by simp [hz₁]
  have m₁ := @Curve.motion _ _ M nx h2.2 z₁ (fun r => ⟨S.rungPt (1 / 2) r, (δ * (R + 1) ^ E r - 1 / 2) • (S.pos r.1.2 - S.pos r.1.1), fun t => by
    simp only [hz₁, rungPt, pt]; module⟩) c₁
  have m₂ := @Curve.motion _ _ M nx h2.2 z₂ (fun r => ⟨S.pos r.1.1 + (δ * (R + 1) ^ E r) • (S.pos r.1.2 - S.pos r.1.1),
    PlaneBand.shear corner g sd u E (fun r => S.pos r.1.2 - S.pos r.1.1) lam (R + 1) κ δ r • (corner (sd r + 1) - corner (sd r)), fun t => by
    simp only [hz₂, PlaneBand.pos]; module⟩) c₂
  have c1 := c₁ 1 zero_le_one le_rfl
  have c2 := c₂ 1 zero_le_one le_rfl
  have T : Turning M.dedges nx (z₂ 1) sd := by
    refine ⟨c2, h2, h3, fun r => hδ₁ δ d0 hδa r, fun r => ?_, fun r s h4 h5 h6 => ?_⟩
    · cases hu : u r
      · rcases B.next_down hu with h | h
        exacts [.inl h.2, .inr h.2.1]
      · exact .inl (B.next_up hu)
    · have ch : ∀ r, sd (nx r) ≠ sd r → u (nx r) = true ∧ sd (nx r) = sd r + 1 ∧ E (nx r) = 0 := fun r h => by
        cases hu : u r
        · rcases B.next_down hu with h' | h'
          exacts [absurd h'.2 h, h']
        · exact absurd (B.next_up hu) h
      obtain ⟨a1, a2, a3⟩ := ch r h5
      obtain ⟨b1, b2, b3⟩ := ch s h6
      exact h2.1 ((B.strip (sd r + 1)).uinj ⟨a1, a2⟩ ⟨b1, by rw [b2, h4]⟩ (a3.trans b3.symm))
  rcases n2 with n2 | n2
  · obtain ⟨L₁, e1⟩ := c1.exists_link h2.2
    obtain ⟨L₂, e2⟩ := c2.exists_link h2.2
    exact ⟨_, inferInstance, nx, z₂ 1, sd, L₂, T, (n1.trans _ _ _ (m₁.1 (by simpa only [hz'] using n2) e1)).trans _ _ _
      (m₂.1 (by rw [← hz]; exact e1) e2), .inl e2⟩
  · obtain ⟨L₁, e1⟩ := c1.exists_link_rev h2.2
    obtain ⟨L₂, e2⟩ := c2.exists_link_rev h2.2
    exact ⟨_, inferInstance, nx, z₂ 1, sd, L₂, T, (n1.trans _ _ _ (m₁.2 (by simpa only [hz'] using n2) e1)).trans _ _ _
      (m₂.2 (by rw [← hz]; exact e1) e2), .inr e2⟩

end SeifertSurface

end QOU.MathlibExt.PL
