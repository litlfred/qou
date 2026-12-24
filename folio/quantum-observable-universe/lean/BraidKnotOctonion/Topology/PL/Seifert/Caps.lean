/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.Fans
import BraidKnotOctonion.Topology.PL.Seifert.Lift
import Mathlib.Data.Fintype.Sigma

set_option autoImplicit false

/-!
# Capping a surface over a plane

`Q` is a surface in the half-space `φ ≤ c`. Some components `C i` of its boundary are curves in the plane `φ = c`, and in this plane they
bound discs `D i` that are disjoint or nested. Lift the interior vertices of `D i` to the height `|D i|`, the number of the triangles. Then
the lifted discs are disjoint, because a smaller disc inside another one is below it.

* `Capping` : these data,
* `Capping.capped` : **`Q` with the lifted discs is an embedded surface,**
* `Capping.bd_capped`, `Capping.eul_capped`, `Capping.fanOn_capped` : the curves are no longer in the boundary, the Euler characteristic
  increases by one for each curve, and there is one fan at each vertex.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Finset Shelling

/-- **Curves of the boundary in a plane and discs in the plane.** -/
structure Capping {S T : Type} [Fintype S] [DecidableEq S] [DecidableEq T] (Q : Triangles S) (Δ : Triangles T) (ι : Type)
    (φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (c : ℝ) (e : Fin 3 → ℝ) where
  he : φ e = 1
  below : ∀ s k, φ (Q.P s k) ≤ c
  plane : ∀ t k, φ (Δ.P t k) = c
  /-- The part of a triangle of `Q` on the plane is a face of a triangle of `Δ`. -/
  face : ∀ s, {x ∈ Set.range (Q.P s) | φ x = c}.Nonempty → ∃ u, {x ∈ Set.range (Q.P s) | φ x = c} ⊆ Set.range (Δ.P u)
  /-- The curves. -/
  C : ι → Finset ((Fin 3 → ℝ) × (Fin 3 → ℝ))
  loop : ∀ i, IsLoop (C i)
  sub : ∀ i, C i ⊆ bd Q.P univ
  level : ∀ i, ∀ v ∈ (C i).image Prod.fst, φ v = c
  /-- An edge of `Q` in the plane that begins on a curve is an edge of the curve. -/
  edge : ∀ i a b, (a, b) ∈ dirs Q.P univ → φ a = c → φ b = c → a ∈ (C i).image Prod.fst → (a, b) ∈ C i
  /-- The discs. -/
  D : ι → Finset T
  bdry : ∀ i, bd Δ.P (D i) = C i ∨ bd Δ.P (D i) = (C i).image Prod.swap
  conn : ∀ i, Conn Δ.P (D i)
  euler : ∀ i, eul Δ.P (D i) = 2
  fan : ∀ i v, FanOn Δ.P (D i) v
  nested : ∀ i j, i ≠ j → ∀ v ∈ verts Δ.P (D i), v ∈ verts Δ.P (D j) →
    ((D j).card < (D i).card ∧ Disjoint (verts Δ.P (D j)) ((C i).image Prod.fst)) ∨
    ((D i).card < (D j).card ∧ Disjoint (verts Δ.P (D i)) ((C j).image Prod.fst))

namespace Capping

variable {S T : Type} [Fintype S] [DecidableEq S] [DecidableEq T] {Q : Triangles S} {Δ : Triangles T} {ι : Type}
  {φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} {c : ℝ} {e : Fin 3 → ℝ} (K : Capping Q Δ ι φ c e)

/-- The lifted position of a vertex of the disc `D i`. -/
noncomputable def lift (i : ι) (v : Fin 3 → ℝ) : Fin 3 → ℝ := if v ∈ (K.C i).image Prod.fst then v else v + ((K.D i).card : ℝ) • e

lemma lift_of_mem {i : ι} {v : Fin 3 → ℝ} (h : v ∈ (K.C i).image Prod.fst) : K.lift i v = v := if_pos h

lemma lift_of_notMem {i : ι} {v : Fin 3 → ℝ} (h : v ∉ (K.C i).image Prod.fst) : K.lift i v = v + ((K.D i).card : ℝ) • e := if_neg h

lemma proj_lift {i : ι} {v : Fin 3 → ℝ} (h : φ v = c) : proj φ c e (K.lift i v) = v := by
  by_cases g : v ∈ (K.C i).image Prod.fst
  · rw [K.lift_of_mem g, proj_eq_self h]
  · rw [K.lift_of_notMem g, proj_add K.he h]

lemma level_lift {i : ι} {v : Fin 3 → ℝ} (h : φ v = c) (g : v ∉ (K.C i).image Prod.fst) : φ (K.lift i v) = c + (K.D i).card := by
  rw [K.lift_of_notMem g, map_add, map_smul, K.he, h, smul_eq_mul, mul_one]

lemma level_lift_le {i : ι} {v : Fin 3 → ℝ} (h : φ v = c) : φ (K.lift i v) ≤ c + (K.D i).card := by
  by_cases g : v ∈ (K.C i).image Prod.fst
  · rw [K.lift_of_mem g, h]; linarith [Nat.cast_nonneg (α := ℝ) (K.D i).card]
  · exact (K.level_lift h g).le

lemma le_level_lift {i : ι} {v : Fin 3 → ℝ} (h : φ v = c) : c ≤ φ (K.lift i v) := by
  by_cases g : v ∈ (K.C i).image Prod.fst
  · rw [K.lift_of_mem g, h]
  · rw [K.level_lift h g]; linarith [Nat.cast_nonneg (α := ℝ) (K.D i).card]

lemma card_pos (i : ι) : 0 < ((K.D i).card : ℝ) := Nat.cast_pos.2 (Finset.card_pos.2 (K.conn i).1)

/-- A lifted vertex on the plane is on the curve. -/
lemma mem_of_level {i : ι} {v : Fin 3 → ℝ} (h : φ v = c) (h' : φ (K.lift i v) = c) : v ∈ (K.C i).image Prod.fst := by
  by_contra g
  rw [K.level_lift h g] at h'; linarith [K.card_pos i]

/-- The triangles of `Δ` with the orientation of the cap. -/
lemma exists_orient (i : ι) : ∃ τ : T → Fin 3 → Fin 3 → ℝ, (∀ t, Set.range (τ t) = Set.range (Δ.P t)) ∧ (∀ t, Frame ℝ (τ t 0) (τ t 1) (τ t 2)) ∧
    (Function.Injective fun x : T × Fin 3 => (τ x.1 x.2, τ x.1 (x.2 + 1))) ∧ bd τ (K.D i) = (K.C i).image Prod.swap ∧ Conn τ (K.D i) ∧
    eul τ (K.D i) = 2 ∧ ∀ v, FanOn τ (K.D i) v := by
  rcases K.bdry i with h | h
  · refine ⟨rev Δ.P, fun t => ?_, fun t => frame_rev (Δ.frame t), fun x y e => ?_, by rw [bd_rev, h], conn_rev (K.conn i), by rw [eul_rev, K.euler],
      fun v => fanOn_rev (K.fan i v)⟩
    · ext x
      exact ⟨fun ⟨k, e⟩ => ⟨-k, e⟩, fun ⟨k, e⟩ => ⟨-k, by unfold rev; rw [neg_neg]; exact e⟩⟩
    · obtain ⟨t, k⟩ := x
      obtain ⟨u, l⟩ := y
      obtain ⟨e1, e2⟩ := Prod.ext_iff.1 e
      have := @Δ.coh (t, -(k + 1)) (u, -(l + 1)) (by
        simp only [(by decide : ∀ k : Fin 3, -(k + 1) + 1 = -k)]; exact Prod.ext e2 e1)
      obtain ⟨g1, g2⟩ := Prod.ext_iff.1 this
      exact Prod.ext g1 ((by decide : ∀ k l : Fin 3, -(k + 1) = -(l + 1) → k = l) k l g2)
  · exact ⟨Δ.P, fun t => rfl, Δ.frame, Δ.coh, h, K.conn i, K.euler i, K.fan i⟩

lemma verts_loop {i : ι} {v : Fin 3 → ℝ} (h : v ∈ (K.C i).image Prod.fst) : v ∈ verts Δ.P (K.D i) := by
  have key : ∀ {F : Finset ((Fin 3 → ℝ) × (Fin 3 → ℝ))}, bd Δ.P (K.D i) = F → v ∈ F.image Prod.fst → v ∈ verts Δ.P (K.D i) := fun h0 h' => by
    obtain ⟨⟨v, a⟩, h1, rfl⟩ := mem_image.1 h'
    rw [← h0] at h1; exact fst_mem_verts (mem_bd.1 h1).1
  rcases K.bdry i with h1 | h1
  · exact key h1 h
  · refine key h1 ?_
    obtain ⟨⟨v, a⟩, h2, rfl⟩ := mem_image.1 h
    obtain ⟨b, hb⟩ := (K.loop i).prev h2
    exact mem_image.2 ⟨(v, b), mem_image_swap.2 hb, rfl⟩

/-- Two curves have no common vertex. -/
lemma disjoint {i j : ι} (hij : i ≠ j) : Disjoint ((K.C i).image Prod.fst) ((K.C j).image Prod.fst) := by
  rw [disjoint_left]
  intro v h1 h2
  rcases K.nested i j hij v (K.verts_loop h1) (K.verts_loop h2) with ⟨-, h⟩ | ⟨-, h⟩
  · exact disjoint_left.1 h (K.verts_loop h2) h1
  · exact disjoint_left.1 h (K.verts_loop h1) h2

lemma level_vert {i : ι} {v : Fin 3 → ℝ} (h : v ∈ verts Δ.P (K.D i)) : φ v = c := by
  obtain ⟨t, -, k, rfl⟩ := mem_verts.1 h; exact K.plane t k

/-- Two caps have no common vertex. -/
lemma lift_ne {i j : ι} (hij : i ≠ j) {a b : Fin 3 → ℝ} (ha : a ∈ verts Δ.P (K.D i)) (hb : b ∈ verts Δ.P (K.D j)) : K.lift i a ≠ K.lift j b := by
  intro h
  have ea := K.level_vert ha
  have eb := K.level_vert hb
  obtain rfl : a = b := by rw [← K.proj_lift (i := i) ea, h, K.proj_lift eb]
  rcases K.nested i j hij a ha hb with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · have e1 := K.level_lift ea (disjoint_left.1 h2 hb)
    have e2 := K.level_lift_le (i := j) ea
    rw [← h, e1] at e2
    have : ((K.D j).card : ℝ) < (K.D i).card := Nat.cast_lt.2 h1
    linarith
  · have e1 := K.level_lift eb (disjoint_left.1 h2 ha)
    have e2 := K.level_lift_le (i := i) ea
    rw [h, e1] at e2
    have : ((K.D i).card : ℝ) < (K.D j).card := Nat.cast_lt.2 h1
    linarith

section meet

variable {τ : ι → T → Fin 3 → Fin 3 → ℝ} (hr : ∀ i t, Set.range (τ i t) = Set.range (Δ.P t)) (hF : ∀ i t, Frame ℝ (τ i t 0) (τ i t 1) (τ i t 2))

omit [DecidableEq T] in
include hr in
lemma orient_eq (i : ι) (t : T) (k : Fin 3) : ∃ l, Δ.P t l = τ i t k := by
  have : τ i t k ∈ Set.range (Δ.P t) := hr i t ▸ ⟨k, rfl⟩
  exact this

include hr K in
lemma orient_level (i : ι) (t : T) (k : Fin 3) : φ (τ i t k) = c := by
  obtain ⟨l, h⟩ := orient_eq hr i t k; rw [← h]; exact K.plane t l

include hr in
lemma orient_verts {i j : ι} {t : T} (ht : t ∈ K.D i) (k : Fin 3) : τ j t k ∈ verts Δ.P (K.D i) := by
  obtain ⟨l, h⟩ := orient_eq hr j t k; exact mem_verts.2 ⟨t, ht, l, h⟩

include hr hF in
/-- **Two lifted triangles meet in the common face.** -/
lemma meet_caps {i j : ι} {t u : T} (ht : t ∈ K.D i) (hu : u ∈ K.D j) {x : Fin 3 → ℝ} (h1 : x ∈ convexHull ℝ (Set.range fun k => K.lift i (τ i t k)))
    (h2 : x ∈ convexHull ℝ (Set.range fun k => K.lift j (τ j u k))) :
    x ∈ convexHull ℝ ((Set.range fun k => K.lift i (τ i t k)) ∩ Set.range fun k => K.lift j (τ j u k)) := by
  have p1 : ∀ i t k, proj φ c e (K.lift i (τ i t k)) = τ i t k := fun i t k => K.proj_lift (K.orient_level hr i t k)
  have h3 := proj_mem (f := K.lift i) (p1 i t) h1
  have h4 := proj_mem (f := K.lift j) (p1 j u) h2
  have h5 := Δ.meet t u _ (by rw [← hr i t]; exact h3) (by rw [← hr j u]; exact h4)
  have h6 := mem_hull_lift (hF i t) (f := K.lift i) (p1 i t) (A := Set.range (Δ.P t) ∩ Set.range (Δ.P u)) (by rw [hr i t]; exact Set.inter_subset_left) h1 h5
  have h7 := mem_hull_lift (hF j u) (f := K.lift j) (p1 j u) (A := Set.range (Δ.P t) ∩ Set.range (Δ.P u)) (by rw [hr j u]; exact Set.inter_subset_right) h2 h5
  by_cases hij : i = j
  · subst hij
    refine convexHull_mono ?_ h6
    rintro _ ⟨v, ⟨g1, g2⟩, rfl⟩
    rw [← hr i t] at g1; rw [← hr i u] at g2
    obtain ⟨k, rfl⟩ := g1
    obtain ⟨l, hl⟩ := g2
    exact ⟨⟨k, rfl⟩, ⟨l, by simp only [hl]⟩⟩
  exfalso
  -- the heights differ
  obtain ⟨v, ⟨k, hk⟩, ⟨l, hl⟩⟩ := convexHull_nonempty_iff.1 ⟨_, h5⟩
  have main : ∀ {i j : ι} {t u : T}, t ∈ K.D i → u ∈ K.D j → (K.D j).card < (K.D i).card → Disjoint (verts Δ.P (K.D j)) ((K.C i).image Prod.fst) →
      x ∈ convexHull ℝ (K.lift i '' (Set.range (Δ.P t) ∩ Set.range (Δ.P u))) →
      x ∈ convexHull ℝ (K.lift j '' (Set.range (Δ.P t) ∩ Set.range (Δ.P u))) → False := by
    intro i j t u _ hu hlt hdis h6 h7
    have s1 : convexHull ℝ (K.lift i '' (Set.range (Δ.P t) ∩ Set.range (Δ.P u))) ⊆ {x | φ x = c + (K.D i).card} := by
      refine convexHull_min ?_ (convex_hyperplane φ.isLinear _)
      rintro _ ⟨v, ⟨-, ⟨l, rfl⟩⟩, rfl⟩
      exact K.level_lift (K.plane u l) (disjoint_left.1 hdis (mem_verts.2 ⟨u, hu, l, rfl⟩))
    have s2 : convexHull ℝ (K.lift j '' (Set.range (Δ.P t) ∩ Set.range (Δ.P u))) ⊆ {x | φ x ≤ c + (K.D j).card} := by
      refine convexHull_min ?_ (convex_halfSpace_le φ.isLinear _)
      rintro _ ⟨v, ⟨-, ⟨l, rfl⟩⟩, rfl⟩
      exact K.level_lift_le (K.plane u l)
    have e1 : φ x = c + (K.D i).card := s1 h6
    have e2 : φ x ≤ c + (K.D j).card := s2 h7
    have : ((K.D j).card : ℝ) < (K.D i).card := Nat.cast_lt.2 hlt
    linarith
  rcases K.nested i j hij v (mem_verts.2 ⟨t, ht, k, hk⟩) (mem_verts.2 ⟨u, hu, l, hl⟩) with ⟨g1, g2⟩ | ⟨g1, g2⟩
  · exact main ht hu g1 g2 h6 h7
  · rw [Set.inter_comm] at h6 h7
    exact main hu ht g1 g2 h7 h6

include hr hF in
/-- **A lifted triangle meets a triangle of `Q` in the common face.** -/
lemma meet_low {i : ι} {t : T} {s : S} {x : Fin 3 → ℝ} (h1 : x ∈ convexHull ℝ (Set.range (Q.P s)))
    (h2 : x ∈ convexHull ℝ (Set.range fun k => K.lift i (τ i t k))) :
    x ∈ convexHull ℝ (Set.range (Q.P s) ∩ Set.range fun k => K.lift i (τ i t k)) := by
  have p1 : ∀ k, proj φ c e (K.lift i (τ i t k)) = τ i t k := fun k => K.proj_lift (K.orient_level hr i t k)
  have hlow : φ x ≤ c := by
    have : convexHull ℝ (Set.range (Q.P s)) ⊆ {x | φ x ≤ c} := convexHull_min (by rintro _ ⟨k, rfl⟩; exact K.below s k) (convex_halfSpace_le φ.isLinear _)
    exact this h1
  have hup : c ≤ φ x := by
    have : convexHull ℝ (Set.range fun k => K.lift i (τ i t k)) ⊆ {x | c ≤ φ x} :=
      convexHull_min (by rintro _ ⟨k, rfl⟩; exact K.le_level_lift (K.orient_level hr i t k)) (convex_halfSpace_ge φ.isLinear _)
    exact this h2
  have hx := le_antisymm hlow hup
  have h3 := mem_hull_plane (φ := φ) (by rintro _ ⟨k, rfl⟩; exact K.below s k) h1 hup
  obtain ⟨u, hu⟩ := K.face s (convexHull_nonempty_iff.1 ⟨_, h3⟩)
  have h4 := proj_mem (f := K.lift i) p1 h2
  rw [proj_eq_self hx, hr i t] at h4
  have h5 := Δ.meet u t _ (convexHull_mono hu h3) h4
  have h6 := inter_hull (Δ.frame u) hu Set.inter_subset_left h3 h5
  have h7 := mem_hull_lift (hF i t) (f := K.lift i) p1 (A := {x ∈ Set.range (Q.P s) | φ x = c} ∩ (Set.range (Δ.P u) ∩ Set.range (Δ.P t)))
    (by rw [hr i t]; exact fun _ h => h.2.2) h2 (by rw [proj_eq_self hx]; exact h6)
  have h8 := mem_hull_plane (φ := -φ) (c := -c) (by
    rintro _ ⟨v, h, rfl⟩
    have := K.le_level_lift (i := i) h.1.2
    simpa using this) h7 (by simpa using hlow)
  refine convexHull_mono ?_ h8
  rintro _ ⟨⟨v, h, rfl⟩, h9⟩
  have h10 := K.lift_of_mem (K.mem_of_level h.1.2 (by simpa using h9))
  refine ⟨by rw [h10]; exact h.1.1, ?_⟩
  have := h.2.2
  rw [← hr i t] at this
  obtain ⟨k, rfl⟩ := this
  exact ⟨k, rfl⟩

end meet

/-- The triangles of `Q` and of the caps. -/
abbrev Total : Type := S ⊕ (Σ i, {t // t ∈ K.D i})

variable [DecidableEq ι]

/-- The triangles of a cap. -/
def cap (i : ι) : Finset K.Total := (univ : Finset {t // t ∈ K.D i}).image fun t => .inr ⟨i, t⟩

lemma mem_cap {i j : ι} {t : {t // t ∈ K.D j}} : (.inr ⟨j, t⟩ : K.Total) ∈ K.cap i ↔ j = i := by
  unfold cap
  rw [mem_image]
  constructor
  · rintro ⟨u, -, h⟩
    exact (congrArg Sigma.fst (Sum.inr_injective h)).symm
  · rintro rfl; exact ⟨t, mem_univ _, rfl⟩

lemma inl_notMem_cap {i : ι} {s : S} : (.inl s : K.Total) ∉ K.cap i := fun h => by
  obtain ⟨u, -, h⟩ := mem_image.1 h; exact Sum.inr_ne_inl h

/-- **The surface with the caps.** -/
theorem exists_capped [Fintype ι] (hQ : ∀ v, FanOn Q.P univ v) : ∃ Q' : Triangles K.Total, (∀ s, Q'.P (.inl s) = Q.P s) ∧
    eul Q'.P univ = eul Q.P univ + 2 * Fintype.card ι ∧ bd Q'.P univ = bd Q.P univ \ univ.biUnion K.C ∧ (∀ v, FanOn Q'.P univ v) ∧
    ∀ i, Conn Q'.P (K.cap i) ∧ bd Q'.P (K.cap i) = (K.C i).image Prod.swap := by
  choose τ hr hF hco hb hcn he hfan using K.exists_orient
  have inj : ∀ {i v w}, φ v = c → φ w = c → K.lift i v = K.lift i w → v = w := fun {i v w} hv hw h => by
    rw [← K.proj_lift (i := i) hv, h, K.proj_lift hw]
  let P : K.Total → Fin 3 → Fin 3 → ℝ := Sum.elim Q.P fun x k => K.lift x.1 (τ x.1 x.2 k)
  have hvτ : ∀ i, verts (τ i) (K.D i) = verts Δ.P (K.D i) := fun i => by
    ext v
    rw [mem_verts, mem_verts]
    constructor
    · rintro ⟨t, ht, k, rfl⟩
      obtain ⟨l, h⟩ := orient_eq hr i t k; exact ⟨t, ht, l, h⟩
    · rintro ⟨t, ht, k, rfl⟩
      have : Δ.P t k ∈ Set.range (τ i t) := hr i t ▸ ⟨k, rfl⟩
      obtain ⟨l, h⟩ := this; exact ⟨t, ht, l, h⟩
  have hco' : Function.Injective fun x : K.Total × Fin 3 => (P x.1 x.2, P x.1 (x.2 + 1)) := by
    have mixed : ∀ (s : S) (k : Fin 3) (i : ι) (t : {t // t ∈ K.D i}) (l : Fin 3),
        (Q.P s k, Q.P s (k + 1)) ≠ (K.lift i (τ i t l), K.lift i (τ i t (l + 1))) := by
      intro s k i t l h
      obtain ⟨e1, e2⟩ := Prod.ext_iff.1 h
      have g : ∀ {k l}, Q.P s k = K.lift i (τ i t l) → τ i t l ∈ (K.C i).image Prod.fst := fun {k l} h =>
        K.mem_of_level (K.orient_level hr i t l) (le_antisymm (h ▸ K.below s k) (K.le_level_lift (K.orient_level hr i t l)))
      have g1 := g e1
      have g2 := g e2
      have e1' : Q.P s k = τ i t l := by rw [← K.lift_of_mem g1]; exact e1
      have e2' : Q.P s (k + 1) = τ i t (l + 1) := by rw [← K.lift_of_mem g2]; exact e2
      have h1 : (τ i t l, τ i t (l + 1)) ∈ K.C i := K.edge i _ _ (mem_dirs.2 ⟨s, mem_univ _, k, by rw [e1', e2']⟩)
        (K.orient_level hr i t l) (K.orient_level hr i t _) g1
      have h2 : (τ i t (l + 1), τ i t l) ∈ bd (τ i) (K.D i) := by rw [hb]; exact mem_image_swap.2 h1
      exact (mem_bd.1 h2).2 (mem_dirs.2 ⟨t, t.2, l, rfl⟩)
    rintro ⟨s | ⟨i, t⟩, k⟩ ⟨s' | ⟨j, u⟩, l⟩ h
    · have := @Q.coh (s, k) (s', l) h
      obtain ⟨h1, h2⟩ := Prod.ext_iff.1 this
      exact Prod.ext (congrArg Sum.inl h1) h2
    · exact (mixed _ _ _ _ _ h).elim
    · exact (mixed _ _ _ _ _ h.symm).elim
    · obtain ⟨e1, e2⟩ := Prod.ext_iff.1 h
      by_cases hij : i = j
      · subst hij
        have := @hco i (t.1, k) (u.1, l) (Prod.ext (inj (K.orient_level hr i t k) (K.orient_level hr i u l) e1)
          (inj (K.orient_level hr i t _) (K.orient_level hr i u _) e2))
        obtain ⟨h1, h2⟩ := Prod.ext_iff.1 this
        obtain rfl : t = u := Subtype.ext h1
        exact Prod.ext rfl h2
      · exact (K.lift_ne hij (K.orient_verts hr t.2 k) (K.orient_verts hr u.2 l) e1).elim
  let Q' : Triangles K.Total :=
    { P := P
      frame := by
        rintro (s | ⟨i, t⟩)
        · exact Q.frame s
        · exact frame_lift (φ := φ) (c := c) (e := e) (hF i t) fun k => K.proj_lift (K.orient_level hr i t k)
      meet := by
        rintro (s | ⟨i, t⟩) (s' | ⟨j, u⟩) x h1 h2
        · exact Q.meet s s' x h1 h2
        · exact K.meet_low hr hF h1 h2
        · rw [Set.inter_comm]; exact K.meet_low hr hF h2 h1
        · exact K.meet_caps hr hF t.2 u.2 h1 h2
      coh := hco' }
  -- one cap
  have hinjv : ∀ i, ∀ x ∈ verts (τ i) (K.D i), ∀ y ∈ verts (τ i) (K.D i), K.lift i x = K.lift i y → x = y := fun i x hx y hy h => by
    rw [hvτ] at hx hy; exact inj (K.level_vert hx) (K.level_vert hy) h
  have eP : ∀ i, (fun t : {t // t ∈ K.D i} => P (.inr ⟨i, t⟩)) = fun t => (fun (t : T) k => K.lift i (τ i t k)) t.1 := fun i => rfl
  have cc : ∀ i, Conn P (K.cap i) := fun i => conn_image (g := fun t => (.inr ⟨i, t⟩ : K.Total)) (by
    rw [eP]; exact conn_att (conn_map (f := K.lift i) (hcn i)))
  have cb : ∀ i, bd P (K.cap i) = (K.C i).image Prod.swap := fun i => by
    unfold cap
    rw [bd_image]
    change bd (att (K.D i) fun (t : T) k => K.lift i (τ i t k)) univ = _
    rw [bd_att, image_univ_att, bd_map (hinjv i), hb, image_image]
    refine image_congr fun x hx => ?_
    obtain ⟨a, b⟩ := x
    obtain ⟨d, hd⟩ := (K.loop i).next (mem_coe.1 hx)
    exact Prod.ext (K.lift_of_mem (mem_image.2 ⟨_, hd, rfl⟩)) (K.lift_of_mem (mem_image.2 ⟨_, mem_coe.1 hx, rfl⟩))
  have ce : ∀ i, eul P (K.cap i) = 2 := fun i => by
    unfold cap
    rw [eul_image fun t u h => by have := Sum.inr_injective h; simpa using this]
    change eul (att (K.D i) fun (t : T) k => K.lift i (τ i t k)) univ = _
    rw [eul_att, image_univ_att, eul_map (hinjv i), he]
  have cf : ∀ i v, FanOn P (K.cap i) v := fun i v => fanOn_image (g := fun t => (.inr ⟨i, t⟩ : K.Total)) (by
    rw [eP]; exact fanOn_att (fanOn_map (hinjv i) (hfan i) v))
  -- the low part
  have lb : bd P (univ.image Sum.inl) = bd Q.P univ := by rw [bd_image]; rfl
  have le : eul P (univ.image Sum.inl) = eul Q.P univ := by rw [eul_image Sum.inl_injective]; rfl
  have lf : ∀ v, FanOn P (univ.image Sum.inl) v := fun v => fanOn_image (g := (Sum.inl : S → K.Total)) (hQ v)
  have hinjP : ∀ x, Function.Injective (P x) := Q'.injective
  -- one cap after the other
  have main : ∀ s : Finset ι, eul P (univ.image Sum.inl ∪ s.biUnion K.cap) = eul Q.P univ + 2 * s.card ∧
      bd P (univ.image Sum.inl ∪ s.biUnion K.cap) = bd Q.P univ \ s.biUnion K.C ∧ ∀ v, FanOn P (univ.image Sum.inl ∪ s.biUnion K.cap) v := by
    intro s
    induction s using Finset.induction_on with
    | empty => simp only [biUnion_empty, union_empty, card_empty, sdiff_empty]; exact ⟨by rw [le]; simp, lb, lf⟩
    | insert i s hi ih =>
      obtain ⟨i1, i2, i3⟩ := ih
      set X := univ.image Sum.inl ∪ s.biUnion K.cap with hX
      have eX : univ.image Sum.inl ∪ (insert i s).biUnion K.cap = X ∪ K.cap i := by
        rw [biUnion_insert, hX, union_assoc, union_comm (K.cap i)]
      have dis : Disjoint X (K.cap i) := by
        rw [disjoint_left]
        rintro (s' | ⟨j, u⟩) h h'
        · exact K.inl_notMem_cap h'
        · obtain rfl := K.mem_cap.1 h'
          rcases mem_union.1 h with h | h
          · obtain ⟨x, -, h⟩ := mem_image.1 h; exact Sum.inl_ne_inr h
          · obtain ⟨l, hl, h⟩ := mem_biUnion.1 h
            obtain rfl := K.mem_cap.1 h; exact hi hl
      have sub : K.C i ⊆ bd P X := by
        rw [i2]
        intro x hx
        refine mem_sdiff.2 ⟨K.sub i hx, fun h => ?_⟩
        obtain ⟨j, hj, h⟩ := mem_biUnion.1 h
        exact disjoint_left.1 (K.disjoint (ne_of_mem_of_not_mem hj hi)) (mem_image_of_mem _ h) (mem_image_of_mem _ hx)
      have hv : verts P X ∩ verts P (K.cap i) = (K.C i).image Prod.fst := by
        refine subset_antisymm (fun v h => ?_) fun v h => ?_
        · obtain ⟨h1, h2⟩ := mem_inter.1 h
          obtain ⟨x, hx, k, rfl⟩ := mem_verts.1 h2
          rcases x with s' | ⟨j, t⟩
          · exact (K.inl_notMem_cap hx).elim
          obtain rfl := K.mem_cap.1 hx
          obtain ⟨y, hy, l, h3⟩ := mem_verts.1 h1
          rcases y with s' | ⟨m, u⟩
          · have h4 : Q.P s' l = K.lift j (τ j t k) := h3
            have h5 := K.mem_of_level (K.orient_level hr j t k) (le_antisymm (h4 ▸ K.below s' l) (K.le_level_lift (K.orient_level hr j t k)))
            change K.lift j (τ j t k) ∈ _
            rw [K.lift_of_mem h5]; exact h5
          · have hmj : m ≠ j := by
              rintro rfl; exact disjoint_left.1 dis hy (K.mem_cap.2 rfl)
            exact (K.lift_ne hmj (K.orient_verts hr u.2 l) (K.orient_verts hr t.2 k) h3).elim
        · obtain ⟨⟨v, a⟩, h1, rfl⟩ := mem_image.1 h
          obtain ⟨b, hb⟩ := (K.loop i).prev h1
          refine mem_inter.2 ⟨fst_mem_verts (mem_bd.1 (sub h1)).1, ?_⟩
          have : (v, b) ∈ bd P (K.cap i) := by rw [cb]; exact mem_image_swap.2 hb
          exact fst_mem_verts (mem_bd.1 this).1
      rw [eX]
      refine ⟨?_, ?_, fun v => fanOn_glue sub (cb i) hv hinjP (i3 v) (cf i v)⟩
      · rw [eul_glue hco' dis sub (cb i) (K.loop i) hv, i1, ce, card_insert_of_notMem hi]; push_cast; ring
      · rw [bd_glue hco' dis sub (cb i), i2, biUnion_insert, sdiff_sdiff_left]
        congr 1; exact union_comm _ _
  have hun : univ.image Sum.inl ∪ (univ : Finset ι).biUnion K.cap = (univ : Finset K.Total) := by
    refine eq_univ_of_forall ?_
    rintro (s | ⟨i, t⟩)
    · exact mem_union_left _ (mem_image_of_mem _ (mem_univ _))
    · exact mem_union_right _ (mem_biUnion.2 ⟨i, mem_univ _, K.mem_cap.2 rfl⟩)
  obtain ⟨m1, m2, m3⟩ := main univ
  rw [hun] at m1 m2 m3
  exact ⟨Q', fun s => rfl, m1, m2, m3, fun i => ⟨cc i, cb i⟩⟩

end Capping

end QOU.MathlibExt.PL
