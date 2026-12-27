/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Schoenflies.ClosedCut
import BraidKnotOctonion.Topology.PL.Schoenflies.GlueDisc
import Mathlib.Analysis.NormedSpace.HahnBanach.Separation

set_option autoImplicit false

/-!
# Cutting a triangulated sphere along a plane

`Triangles.TriSphere.exists_cut`: let `Q` be a triangulated sphere in `ℝ³` and `φ = c` a plane that meets it
and contains none of its vertices. Then the sphere is the union of two parts `X` and `Y`, and there is a
disc `D` in the plane such that `X ∪ D` and `Y ∪ D` are again triangulated spheres. If both of these are
standard, so is the given sphere. Near some common point of `X` and `Y`, the part `X` lies below the plane
and `Y` above it.

The disc is the one bounded by an innermost loop of the section (`ClosedCrossing.exists_innermost`).
-/

namespace QOU.MathlibExt.PL

open Finset Shelling

variable {S T : Type} [Fintype S] [DecidableEq S]

namespace Triangles

omit [DecidableEq S] in
/-- A triangle that contains points near `x` on a segment from `x` contains `x`. -/
lemma exists_tri_of_openSegment (Q : Triangles S) {X : Finset S} {x y : Fin 3 → ℝ}
    (h : openSegment ℝ x y ⊆ area ℝ Q.P X) :
    ∃ u ∈ X, x ∈ convexHull ℝ (Set.range (Q.P u)) ∧
      ∃ z ∈ openSegment ℝ x y, z ∈ convexHull ℝ (Set.range (Q.P u)) := by
  -- a triangle without `x` is on one side of a plane, and `x` is strictly on the other side
  have hsep : ∀ u, ∃ (g : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (c : ℝ), x ∉ convexHull ℝ (Set.range (Q.P u)) →
      g x < c ∧ ∀ z ∈ convexHull ℝ (Set.range (Q.P u)), c < g z := fun u => by
    by_cases hx : x ∈ convexHull ℝ (Set.range (Q.P u))
    · exact ⟨0, 0, fun h => absurd hx h⟩
    · obtain ⟨g, c, h1, h2⟩ := geometric_hahn_banach_point_closed (convex_convexHull ℝ (Set.range (Q.P u)))
        ((Set.finite_range (Q.P u)).isCompact_convexHull).isClosed hx
      exact ⟨g, c, fun _ => ⟨h1, h2⟩⟩
  choose g c hg using hsep
  let ρ : S → ℝ := fun u => if g u x < c u then (c u - g u x) / (|g u y - g u x| + 1) else 1
  have hρ : ∀ u, 0 < ρ u := fun u => by
    simp only [ρ]; split_ifs with h
    · exact div_pos (by linarith) (by positivity)
    · exact one_pos
  obtain ⟨u₀, -, -⟩ := Set.mem_iUnion₂.1 (h (⟨1 / 2, 1 / 2, by norm_num, by norm_num, by norm_num, rfl⟩ :
    (1 / 2 : ℝ) • x + (1 / 2 : ℝ) • y ∈ openSegment ℝ x y))
  haveI : Nonempty S := ⟨u₀⟩
  obtain ⟨u₁, hu₁⟩ := Finite.exists_min ρ
  obtain ⟨r, h0, hr⟩ := exists_between (lt_min (hρ u₁) one_pos)
  have h1 : r < 1 := hr.trans_le (min_le_right _ _)
  have hz : pt x y r ∈ openSegment ℝ x y :=
    ⟨1 - r, r, by linarith, h0, by ring, by unfold pt; module⟩
  obtain ⟨u, hu, hzu⟩ := Set.mem_iUnion₂.1 (h hz)
  refine ⟨u, hu, ?_, _, hz, hzu⟩
  by_contra hxu
  obtain ⟨h2, h3⟩ := hg u hxu
  have h4 := h3 _ hzu
  have h5 : r < ρ u := (hr.trans_le (min_le_left _ _)).trans_le (hu₁ u)
  simp only [ρ, if_pos h2] at h5
  rw [lt_div_iff₀ (by positivity)] at h5
  have h6 : g u (pt x y r) = g u x + r * (g u y - g u x) := by
    unfold pt; rw [map_add, map_smul, map_sub, smul_eq_mul]
  rw [h6] at h4
  nlinarith [mul_le_mul_of_nonneg_left (le_abs_self (g u y - g u x)) h0.le]

/-- **Each loop on a sphere bounds a disc on each side.** -/
theorem exists_sides (Q : Triangles S) (hc : Conn Q.P univ) (h0 : bd Q.P univ = ∅)
    (he : eul Q.P univ = 4) {C : Finset ((Fin 3 → ℝ) × (Fin 3 → ℝ))} (hC : IsLoop C)
    (hCX : C ⊆ dirs Q.P univ) (hCs : ∀ a b, (a, b) ∈ C → (b, a) ∉ C) :
    ∃ X : Finset S, bd Q.P X = C ∧ Conn Q.P X ∧ eul Q.P X = 2 ∧ Conn Q.P (univ \ X) ∧
      eul Q.P (univ \ X) = 2 ∧ verts Q.P X ∩ verts Q.P (univ \ X) = C.image Prod.fst := by
  let f : {x // x ∈ Q.vts} → Fin 3 → ℝ := Subtype.val
  have hf : Function.Injective f := Subtype.val_injective
  have hff := hf.prodMap hf
  have eP : Q.P = fun t k => f (Q.tri t k) := rfl
  have hinj : ∀ X : Finset S, ∀ x ∈ verts Q.tri X, ∀ y ∈ verts Q.tri X, f x = f y → x = y :=
    fun _ _ _ _ _ h => hf h
  have ebd : ∀ X, bd Q.P X = (bd Q.tri X).image (Prod.map f f) := fun X => by
    rw [eP]; exact bd_map (hinj X)
  have eeul : ∀ X, eul Q.P X = eul Q.tri X := fun X => by rw [eP]; exact eul_map (hinj X)
  have ev : ∀ X, verts Q.P X = (verts Q.tri X).image f := fun X => by rw [eP]; exact verts_map
  have ed : ∀ X, dirs Q.P X = (dirs Q.tri X).image (Prod.map f f) := fun X => by
    rw [eP]; exact dirs_map
  obtain ⟨C', hC', e'⟩ : ∃ C' ⊆ dirs Q.tri univ, C'.image (Prod.map f f) = C := by
    rw [ed, subset_image_iff] at hCX
    exact hCX
  have m : ∀ {a b}, (a, b) ∈ C' ↔ (f a, f b) ∈ C := fun {a b} => by
    rw [← e', ← hff.mem_finset_image (a := (a, b))]; rfl
  obtain ⟨X, -, h1, h2, h3, h4, h5, h6⟩ := Shelling.exists_sides (tri := Q.tri) (X := univ) (C := C')
    (fun t _ _ h => Q.injective t (congrArg f h))
    (fun x y h => Q.coh (by
      obtain ⟨e1, e2⟩ := Prod.ext_iff.1 h; exact Prod.ext (congrArg f e1) (congrArg f e2)))
    ⟨hc.1, fun C hC h0 hcl => hc.2 C hC h0 fun u hu v hv ⟨k, l, h⟩ => hcl u hu v hv ⟨k, l, by
      obtain ⟨e1, e2⟩ := Prod.ext_iff.1 h; exact Prod.ext (hf e1) (hf e2)⟩⟩
    (by rw [ebd] at h0; exact image_eq_empty.1 h0) (by rw [← eeul]; exact he)
    (IsLoop.of_map hf (by rw [e']; exact hC)) hC' (fun a b h h' => hCs _ _ (m.1 h) (m.1 h'))
  refine ⟨X, by rw [ebd, h1, e'], conn_map (f := f) h2, by rw [eeul, h3], conn_map (f := f) h4,
    by rw [eeul, h5], ?_⟩
  rw [ev, ev, ← image_inter _ _ hf, h6, ← e', image_image, image_image]; rfl

variable {Q : Triangles S} {φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} {c : ℝ}

omit [DecidableEq S] in
/-- A point of a triangle on a level between those of its vertices has points of the triangle below it and
above it. -/
lemma exists_below {p : Fin 3 → Fin 3 → ℝ} {x : Fin 3 → ℝ} (hx : x ∈ convexHull ℝ (Set.range p))
    (hφ : φ x = c) (hp : ∀ k, φ (p k) ≠ c) : ∃ k, φ (p k) < c := by
  by_contra hcon
  push_neg at hcon
  have : convexHull ℝ (Set.range p) ⊆ {y | c < φ y} := convexHull_min (by
    rintro _ ⟨k, rfl⟩; exact lt_of_le_of_ne (hcon k) (hp k).symm) (convex_halfSpace_gt φ.isLinear c)
  exact (this hx).ne' hφ

/-- **Subdividing a sphere so that a plane is a union of edges.** -/
theorem TriSphere.exists_subdivision (hQ : Q.TriSphere) {e : Fin 3 → ℝ} (he : φ e = 1)
    (hc : ∀ t k, φ (Q.P t k) ≠ c) :
    ∃ (S' T : Type) (_ : Fintype S') (_ : DecidableEq S') (_ : Fintype T) (_ : DecidableEq T)
      (Q' : Triangles S') (Δ : Triangles T), Q'.TriSphere ∧ ClosedCrossing Q' φ c ∧ Mesh Q' Δ φ c ∧
        (∀ s, ∃ k, φ (Q'.P s k) ≠ c) ∧ area ℝ Q'.P univ = area ℝ Q.P univ := by
  obtain ⟨L, hL⟩ := Q.exists_link (F := ∅) (empty_subset _) (fun h => absurd h (notMem_empty _))
    (fun h => absurd h (notMem_empty _)) (fun h => absurd h (notMem_empty _))
    (fun h => absurd h (notMem_empty _))
  have chain : ∀ v i j, (∃ k, Q.P i k = v) → (∃ k, Q.P j k = v) →
      Relation.ReflTransGen (Triangles.Fan Q.P v) i j := fun v i j hi hj => by
    have hR := Set.toFinite {j | Relation.ReflTransGen (Triangles.Fan Q.P v) i j}
    exact hR.mem_toFinset.1 (hQ.fan v hR.toFinset (subset_univ _) ⟨i, hR.mem_toFinset.2 .refl, hi⟩
      (fun a ha b _ hab => hR.mem_toFinset.2 (.tail (hR.mem_toFinset.1 ha) hab)) j (mem_univ _) hj)
  let R := Q.surface chain (hL.trans (by rw [hQ.closed]))
  have hs : R.Simple := fun t u h => hQ.simple t u (by
    ext x
    constructor
    · rintro ⟨k, rfl⟩
      obtain ⟨l, hl⟩ := (h (Q.tri t k)).1 ⟨k, rfl⟩
      exact ⟨l, congrArg Subtype.val hl⟩
    · rintro ⟨k, rfl⟩
      obtain ⟨l, hl⟩ := (h (Q.tri u k)).2 ⟨k, rfl⟩
      exact ⟨l, congrArg Subtype.val hl⟩)
  obtain ⟨K, R', N, D, r, o, mesh⟩ := exists_mesh R hs he (c := c) (fun v => by
    obtain ⟨t, k, rfl⟩ := R.used v; exact hc t k)
  have hK : ∀ x, x ∉ K.dedges := fun x hx => by
    obtain ⟨a, b, h, -⟩ := r.sub.edge x hx
    rw [hL] at h; simp at h
  have hhull : ∀ i, ∃ j, ∀ k, R'.triangles.P i k ∈ convexHull ℝ (Set.range (Q.P j)) := r.hull
  refine ⟨R'.T, D.T, R'.fT, (Fintype.equivFin R'.T).decidableEq, D.fT,
    (Fintype.equivFin D.T).decidableEq, R'.triangles, D.triangles,
    ⟨?_, ?_, ?_, R'.fanOn_triangles, ?_⟩, ⟨?_, o, ?_⟩, mesh, ?_, ?_⟩
  · exact R'.conn_triangles (r.conn (Q.connected_surface _ _ hQ.conn))
  · refine eq_empty_of_forall_notMem fun x hx => hK x ?_
    rw [← R'.bd_triangles]; exact mem_coe.2 hx
  · rw [R'.eul_triangles, r.euler, Q.eul_surface]; exact hQ.euler
  · intro t u h
    refine r.simple t u fun v => ?_
    have key : ∀ t, Bisect.Has R'.tri t v ↔ R'.pos v ∈ Set.range (R'.triangles.P t) := fun t =>
      ⟨fun ⟨k, hk⟩ => ⟨k, congrArg R'.pos hk⟩, fun ⟨k, hk⟩ => ⟨k, R'.pos_injective hk⟩⟩
    rw [key, key, h]
  · refine eq_empty_of_forall_notMem fun x hx => hK x ?_
    rw [← R'.bd_triangles]; exact mem_coe.2 hx
  · exact fun hvc w hw => Triangles.two_neighbours Q R'.triangles hc hhull hQ.simple hvc hw
  · intro s
    obtain ⟨j, hj⟩ := hhull s
    exact not_level (p := Q.P j) (R'.triangles.frame s) (hc j 0) hj
  · refine Set.Subset.antisymm (Set.iUnion₂_subset fun i _ => ?_) (Set.iUnion₂_subset fun j _ z hz => ?_)
    · obtain ⟨j, hj⟩ := hhull i
      exact (convexHull_min (by rintro _ ⟨k, rfl⟩; exact hj k) (convex_convexHull ℝ _)).trans
        (Set.subset_biUnion_of_mem (u := fun j => convexHull ℝ (Set.range (Q.P j))) (mem_univ j))
    · obtain ⟨i, hi⟩ := r.cover j z hz
      exact Set.mem_iUnion₂.2 ⟨i, mem_univ _, hi⟩

omit [DecidableEq S] in
/-- A sphere without a vertex in the plane goes through the plane at each common point. -/
lemma exists_segment_below (hc : ∀ t k, φ (Q.P t k) ≠ c) {x : Fin 3 → ℝ} (hx : x ∈ area ℝ Q.P univ)
    (hφ : φ x = c) : ∃ y, φ y < c ∧ openSegment ℝ x y ⊆ area ℝ Q.P univ := by
  obtain ⟨t, ht, hx⟩ := Set.mem_iUnion₂.1 hx
  obtain ⟨k, hk⟩ := exists_below hx hφ (hc t)
  exact ⟨_, hk, ((openSegment_subset_segment ℝ _ _).trans ((convex_convexHull ℝ _).segment_subset hx
    (subset_convexHull ℝ _ ⟨k, rfl⟩))).trans
      (Set.subset_biUnion_of_mem (u := fun j => convexHull ℝ (Set.range (Q.P j))) ht)⟩

end Triangles

namespace ClosedCrossing

variable [Fintype T] {Q : Triangles S} {Δ : Triangles T} {φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} {c : ℝ}

omit [DecidableEq S] in
lemma meet_mesh (H : ClosedCrossing Q φ c) (M : Mesh Q Δ φ c) {s : S} {t : T} {x : Fin 3 → ℝ}
    (h1 : x ∈ convexHull ℝ (Set.range (Q.P s))) (h2 : x ∈ convexHull ℝ (Set.range (Δ.P t))) :
    x ∈ convexHull ℝ (Set.range (Q.P s) ∩ Set.range (Δ.P t)) := by
  have hx : φ x = c := (convexHull_min (s := Set.range (Δ.P t)) (t := {y | φ y = c})
    (by rintro _ ⟨k, rfl⟩; exact M.level t k) (convex_hyperplane φ.isLinear c)) h2
  have h3 : x ∈ convexHull ℝ {y ∈ Set.range (Q.P s) | φ y = c} := by
    rcases H.side s with h | h
    · exact mem_hull_plane (by rintro _ ⟨k, rfl⟩; exact h k) h1 hx.ge
    · have := mem_hull_plane (φ := -φ) (c := -c) (by
        rintro _ ⟨k, rfl⟩; simpa using h k) h1 (by simp [hx])
      simpa using this
  obtain ⟨u, hu⟩ := M.face s (convexHull_nonempty_iff.1 ⟨_, h3⟩)
  have h4 := inter_hull (Δ.frame u) hu Set.inter_subset_left h3
    (Δ.meet u t _ (convexHull_mono hu h3) h2)
  refine convexHull_mono ?_ h4
  exact fun y hy => ⟨hy.1.1, hy.2.2⟩

omit [Fintype S] in
lemma nb (Q : Triangles S) {a b : Fin 3 → ℝ} {X : Finset S} (h : (a, b) ∈ dirs Q.P X) (ha : φ a = c)
    (hb : φ b = c) : Q.Nb φ c a b ∧ Q.Nb φ c b a := by
  obtain ⟨s, hs, k, hk⟩ := mem_dirs.1 h
  obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 hk
  have hne : Q.P s k ≠ Q.P s (k + 1) := fun h =>
    absurd (Q.injective s h) ((by decide : ∀ k : Fin 3, k ≠ k + 1) k)
  exact ⟨⟨hne.symm, hb, s, ⟨_, rfl⟩, ⟨_, rfl⟩⟩, ⟨hne, ha, s, ⟨_, rfl⟩, ⟨_, rfl⟩⟩⟩

section side

variable (H : ClosedCrossing Q φ c) {C : Finset ((Fin 3 → ℝ) × (Fin 3 → ℝ))} (hC : IsLoop C)
  (hl : ∀ e ∈ C, φ e.1 = c ∧ φ e.2 = c) {X : Finset S} (hb : bd Q.P X = C)

include H hC hl hb

/-- A neighbour in the plane of a vertex of the loop is on the loop. -/
lemma nb_loop {x w : Fin 3 → ℝ} (hx : x ∈ C.image Prod.fst) (hw : Q.Nb φ c x w) :
    (x, w) ∈ C ∨ (w, x) ∈ C := by
  obtain ⟨⟨x, a⟩, h, rfl⟩ := mem_image.1 hx
  obtain ⟨a', h'⟩ := hC.prev h
  obtain ⟨h1, h2⟩ := hl _ h
  obtain ⟨h3, h4⟩ := hl _ h'
  rcases H.three h1 hw (nb Q (mem_bd.1 (hb ▸ h : (x, a) ∈ bd Q.P X)).1 h1 h2).1
    (nb Q (mem_bd.1 (hb ▸ h' : (a', x) ∈ bd Q.P X)).1 h3 h4).2 with rfl | rfl | rfl
  · exact Or.inl h
  · exact Or.inr h'
  · exact absurd (mem_bd.1 (hb ▸ h' : (a, x) ∈ bd Q.P X)).1 (mem_bd.1 (hb ▸ h : (x, a) ∈ bd Q.P X)).2

lemma edge_loop {a b : Fin 3 → ℝ} (h : (a, b) ∈ dirs Q.P X) (ha : a ∈ C.image Prod.fst)
    (hb' : b ∈ C.image Prod.fst) : (a, b) ∈ C := by
  have hl' : ∀ {v}, v ∈ C.image Prod.fst → φ v = c := fun hv => by
    obtain ⟨e, he, rfl⟩ := mem_image.1 hv
    exact (hl e he).1
  rcases H.nb_loop hC hl hb ha (nb Q h (hl' ha) (hl' hb')).1 with h1 | h1
  · exact h1
  · exact absurd h (mem_bd.1 (hb ▸ h1 : (b, a) ∈ bd Q.P X)).2

/-- **The part bounded by a loop in the plane stays on one side of the plane at the loop.** Here `L` is one
of the two sides. -/
lemma collar (hf : ∀ v, FanOn Q.P univ v) (L : S → Prop)
    (hL : ∀ i j, L i → ¬ L j → ∀ w ∈ Set.range (Q.P i), w ∈ Set.range (Q.P j) → φ w = c)
    (h0 : ∀ e ∈ C, ∃ t ∈ X, L t ∧ e.1 ∈ Set.range (Q.P t)) {x : Fin 3 → ℝ} (hx : x ∈ C.image Prod.fst)
    {t : S} (ht : t ∈ X) (hxt : x ∈ Set.range (Q.P t)) : L t := by
  have hm : ∀ {t}, t ∈ (Set.toFinite {t | t ∈ X ∧ L t}).toFinset ↔ t ∈ X ∧ L t := fun {t} => by
    rw [Set.Finite.mem_toFinset]; rfl
  have hfan : FanOn Q.P X x := (hf x).sub Q.injective Q.coh (subset_univ _) fun a a' h h' =>
    hC.out (hb ▸ h) (hb ▸ h')
  have := hfan _ (fun t ht => (hm.1 ht).1) (by
      obtain ⟨e, he, rfl⟩ := mem_image.1 hx
      obtain ⟨t, h1, h2, h3⟩ := h0 e he
      exact ⟨t, hm.2 ⟨h1, h2⟩, h3⟩) (fun i hi j hj ⟨w, h1, h2, h3, h4, h5⟩ => by
    obtain ⟨hiX, hiL⟩ := hm.1 hi
    refine hm.2 ⟨hj, ?_⟩
    by_contra hjL
    have hw := hL i j hiL hjL w h3 h5
    have hij : i ≠ j := fun h => hjL (h ▸ hiL)
    -- a boundary edge is in one triangle only
    have key : ∀ {a b}, (a, b) ∈ C → a ≠ b → a ∈ Set.range (Q.P i) → b ∈ Set.range (Q.P i) →
        a ∈ Set.range (Q.P j) → b ∈ Set.range (Q.P j) → False := fun {a b} hab hne g1 g2 g3 g4 => by
      have hn := (mem_bd.1 (hb ▸ hab : (a, b) ∈ bd Q.P X)).2
      have one : ∀ u ∈ X, a ∈ Set.range (Q.P u) → b ∈ Set.range (Q.P u) →
          ∃ k, (Q.P u k, Q.P u (k + 1)) = (a, b) := fun u hu g g' => by
        obtain ⟨k, ⟨h1, h2⟩ | ⟨h1, h2⟩⟩ := Q.edge_of_mem g g' hne
        · exact ⟨k, Prod.ext h1 h2⟩
        · exact absurd (mem_dirs.2 ⟨u, hu, k, Prod.ext h1 h2⟩) hn
      obtain ⟨k, hk⟩ := one i hiX g1 g2
      obtain ⟨l, hl⟩ := one j hj g3 g4
      exact hij (congrArg Prod.fst (@Q.coh (i, k) (j, l) (hk.trans hl.symm)))
    rcases H.nb_loop hC hl hb hx ⟨h1, hw, i, h2, h3⟩ with h | h
    · exact key h h1.symm h2 h3 h4 h5
    · exact key h h1 h3 h2 h5 h4) t ht hxt
  exact (hm.1 this).2

end side

/-- A vertex in a lower and in an upper triangle is on an edge between the halves. -/
lemma mem_edges (hf : ∀ v, FanOn Q.P univ v) {v : Fin 3 → ℝ} {i j : S} (hi : i ∈ Q.low φ c)
    (hiv : v ∈ Set.range (Q.P i)) (hj : j ∉ Q.low φ c) (hjv : v ∈ Set.range (Q.P j)) :
    v ∈ (edges Q φ c).image Prod.fst := by
  have hm : ∀ {t}, t ∈ (Set.toFinite {t | t ∈ Q.low φ c ∧ ∃ k, Q.P t k = v}).toFinset ↔
      t ∈ Q.low φ c ∧ ∃ k, Q.P t k = v := fun {t} => by rw [Set.Finite.mem_toFinset]; rfl
  obtain ⟨a, ha⟩ := exists_bd_at Q.coh (hf v) (Y := (Set.toFinite {t | t ∈ Q.low φ c ∧ ∃ k, Q.P t k = v}).toFinset)
    (subset_univ _) (fun t ht => (hm.1 ht).2) ⟨i, hm.2 ⟨hi, hiv⟩⟩
    ⟨j, mem_univ _, hjv, fun h => hj (hm.1 h).1⟩
  obtain ⟨h1, h2⟩ := mem_bd.1 ha
  refine mem_image.2 ⟨(v, a), mem_bd.2 ⟨PlaneCrossing.dirs_mono (fun t ht => (hm.1 ht).1) h1, fun h => ?_⟩, rfl⟩
  obtain ⟨t, ht, k, hk⟩ := mem_dirs.1 h
  exact h2 (mem_dirs.2 ⟨t, hm.2 ⟨ht, k + 1, (Prod.ext_iff.1 hk).2⟩, k, hk⟩)

end ClosedCrossing

/-- **A cut of a set along a plane** `φ = c`: the set is `X ∪ Y`; the set `D` lies in the plane and is a union
of triangles; `X` and `Y` meet only in `D`; and at one common point of the three sets `X` lies below the
plane and `Y` above it. -/
structure IsCut (φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (c : ℝ) (X Y D : Set (Fin 3 → ℝ)) : Prop where
  closedX : IsClosed X
  closedY : IsClosed Y
  closedD : IsClosed D
  inter : X ∩ Y ⊆ D
  level : ∀ x ∈ D, φ x = c
  flat : ∀ x ∈ D, ∃ p : Fin 3 → Fin 3 → ℝ, Frame ℝ (p 0) (p 1) (p 2) ∧
    convexHull ℝ (Set.range p) ⊆ D ∧ x ∈ convexHull ℝ (Set.range p)
  side : ∃ x ∈ X ∩ Y, (∀ y, φ y < c → ¬ openSegment ℝ x y ⊆ Y) ∧ ∀ y, c < φ y → ¬ openSegment ℝ x y ⊆ X

omit [Fintype S] [DecidableEq S] in
lemma isClosed_area (Q : Triangles S) (X : Finset S) : IsClosed (area ℝ Q.P X) :=
  X.finite_toSet.isClosed_biUnion fun u _ => ((Set.finite_range (Q.P u)).isCompact_convexHull).isClosed

/-- **Cutting a sphere along a plane.** A plane that meets a triangulated sphere and contains none of its
vertices cuts off a disc: there are two spheres `X ∪ D` and `Y ∪ D`, and if both are standard then so is
the given one. -/
theorem Triangles.TriSphere.exists_cut {Q : Triangles S} (hQ : Q.TriSphere)
    {φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} {c : ℝ} {e : Fin 3 → ℝ} (he : φ e = 1) (hc : ∀ t k, φ (Q.P t k) ≠ c)
    (hne : ∃ x ∈ area ℝ Q.P univ, φ x = c) :
    ∃ (S₁ S₂ : Type) (_ : Fintype S₁) (_ : DecidableEq S₁) (_ : Fintype S₂) (_ : DecidableEq S₂)
      (Q₁ : Triangles S₁) (Q₂ : Triangles S₂) (X Y D : Set (Fin 3 → ℝ)), Q₁.TriSphere ∧ Q₂.TriSphere ∧
        area ℝ Q.P univ = X ∪ Y ∧ area ℝ Q₁.P univ = X ∪ D ∧ area ℝ Q₂.P univ = Y ∪ D ∧
          IsCut φ c X Y D ∧ ∀ b : AffineBasis (Option (Option (Fin 2))) ℝ (Fin 3 → ℝ),
            IsStandard b (X ∪ D) → IsStandard b (Y ∪ D) → IsStandard b (X ∪ Y) := by
  obtain ⟨S', T, _, _, _, _, Q', Δ, hQ', H, M, nlev, hA⟩ := hQ.exists_subdivision he hc
  -- lower and upper triangles at each vertex in the plane
  have ex : ∀ {x}, x ∈ area ℝ Q'.P univ → φ x = c →
      (∃ i ∈ Q'.low φ c, x ∈ convexHull ℝ (Set.range (Q'.P i))) ∧
        ∃ j ∉ Q'.low φ c, x ∈ convexHull ℝ (Set.range (Q'.P j)) := by
    intro x hx hφ
    have hx' : x ∈ area ℝ Q.P univ := hA ▸ hx
    have ends : ∀ {ψ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} {d : ℝ} {y z}, ψ x = d → ψ y < d → z ∈ openSegment ℝ x y →
        ψ z < d := by
      rintro ψ d y z h1 h2 ⟨r, s, hr, hs, hrs, rfl⟩
      rw [map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul, h1]
      have h3 := mul_lt_mul_of_pos_left h2 hs
      have h4 : r * d + s * d = d := by rw [← add_mul, hrs, one_mul]
      linarith
    constructor
    · obtain ⟨y, hy, hxy⟩ := Triangles.exists_segment_below hc hx' hφ
      obtain ⟨u, -, h1, z, hz, h2⟩ := Q'.exists_tri_of_openSegment (hA ▸ hxy)
      refine ⟨u, Triangles.mem_low.2 ((H.side u).resolve_right fun h => ?_), h1⟩
      have : c ≤ φ z := (convexHull_min (s := Set.range (Q'.P u)) (t := {y | c ≤ φ y})
        (by rintro _ ⟨k, rfl⟩; exact h k) (convex_halfSpace_ge φ.isLinear c)) h2
      exact absurd (ends hφ hy hz) (not_lt.2 this)
    · obtain ⟨y, hy, hxy⟩ := Triangles.exists_segment_below (φ := -φ) (c := -c)
        (fun t k => by simpa using hc t k) hx' (by simpa using hφ)
      obtain ⟨u, -, h1, z, hz, h2⟩ := Q'.exists_tri_of_openSegment (hA ▸ hxy)
      refine ⟨u, fun h => ?_, h1⟩
      have : φ z ≤ c := (convexHull_min (s := Set.range (Q'.P u)) (t := {y | φ y ≤ c})
        (by rintro _ ⟨k, rfl⟩; exact Triangles.mem_low.1 h k) (convex_halfSpace_le φ.isLinear c)) h2
      have h3 := ends (ψ := -φ) (d := -c) (by simpa using hφ) hy hz
      simp only [LinearMap.neg_apply, neg_lt_neg_iff] at h3
      exact absurd h3 (not_lt.2 this)
  have on : ∀ {v}, v ∈ verts Q'.P univ → φ v = c →
      v ∈ (ClosedCrossing.edges Q' φ c).image Prod.fst := by
    intro v hv hφ
    obtain ⟨t, ht, k, rfl⟩ := mem_verts.1 hv
    obtain ⟨⟨i, hi, h1⟩, j, hj, h2⟩ := ex (Set.mem_iUnion₂.2 ⟨t, ht, subset_convexHull ℝ _ ⟨k, rfl⟩⟩) hφ
    exact ClosedCrossing.mem_edges hQ'.fan hi (Q'.vertex_mem h1) hj (Q'.vertex_mem h2)
  -- there are edges in the plane
  have hE : (ClosedCrossing.edges Q' φ c).Nonempty := by
    obtain ⟨x, hx, hφ⟩ := hne
    obtain ⟨⟨i, hi, -⟩, j, hj, -⟩ := ex (hA ▸ hx) hφ
    rw [nonempty_iff_ne_empty]
    intro h
    have := hQ'.conn.eq_of_bd_empty (subset_univ _) ⟨i, hi⟩ h Q'.coh
    exact hj (this ▸ mem_univ j)
  obtain ⟨C, hCE, D, hC, hbD, hcD, heD, hin⟩ := H.exists_innermost M hE
  have hl : ∀ e ∈ C, φ e.1 = c ∧ φ e.2 = c := fun e he => H.level (hCE he)
  have hCs : ∀ a b, (a, b) ∈ C → (b, a) ∉ C := fun a b h h' => ClosedCrossing.asymm (hCE h) (hCE h')
  obtain ⟨X, hbX, hcX, heX, hcY, heY, hXY⟩ := Q'.exists_sides hQ'.conn hQ'.closed hQ'.euler hC
    (fun e he => PlaneCrossing.dirs_mono (subset_univ _) (mem_bd.1 (hCE he)).1) hCs
  set Y := univ \ X with hY
  have hbY : bd Q'.P Y = C.image Prod.swap := by rw [hY, bd_sdiff Q'.coh hQ'.closed (subset_univ _), hbX]
  have hC' := hC.swap
  have hl' : ∀ e ∈ C.image Prod.swap, φ e.1 = c ∧ φ e.2 = c := fun e he => (hl _ (mem_image_swap.1 he)).symm
  have hfst : (C.image Prod.swap).image Prod.fst = C.image Prod.fst := by
    ext v
    constructor
    · intro h
      obtain ⟨⟨v, a⟩, h1, rfl⟩ := mem_image.1 h
      obtain ⟨d, hd⟩ := hC.next (mem_image_swap.1 h1)
      exact mem_image.2 ⟨_, hd, rfl⟩
    · intro h
      obtain ⟨⟨v, a⟩, h1, rfl⟩ := mem_image.1 h
      obtain ⟨d, hd⟩ := hC.prev h1
      exact mem_image.2 ⟨(v, d), mem_image_swap.2 hd, rfl⟩
  have hvD : ∀ {Z : Finset S'}, ∀ v ∈ verts Q'.P Z, v ∈ verts Δ.P D → v ∈ C.image Prod.fst := by
    intro Z v h1 h2
    refine hin v h2 (on ?_ ?_)
    · obtain ⟨t, -, k, h⟩ := mem_verts.1 h1; exact mem_verts.2 ⟨t, mem_univ _, k, h⟩
    · obtain ⟨t, -, k, rfl⟩ := mem_verts.1 h2; exact M.level t k
  have hfs : ∀ {Z : Finset S'} {C' : Finset ((Fin 3 → ℝ) × (Fin 3 → ℝ))}, IsLoop C' → bd Q'.P Z = C' →
      ∀ v, FanOn Q'.P Z v := fun hC' hb v =>
    (hQ'.fan v).sub Q'.injective Q'.coh (subset_univ _) fun a a' h h' => hC'.out (hb ▸ h) (hb ▸ h')
  have hfD : ∀ v, FanOn Δ.P D v := fun v =>
    (M.fan v).sub Δ.injective Δ.coh (subset_univ _) fun a a' h h' => by
      rcases hbD with hb | hb
      · exact hC.out (hb ▸ h) (hb ▸ h')
      · exact hC'.out (hb ▸ h) (hb ▸ h')
  have hneq : ∀ {Z : Finset S'}, ∀ s ∈ Z, ∀ t ∈ D, Set.range (Q'.P s) ≠ Set.range (Δ.P t) := by
    intro Z s _ t _ h
    obtain ⟨k, hk⟩ := nlev s
    obtain ⟨l, hl⟩ : Q'.P s k ∈ Set.range (Δ.P t) := h ▸ ⟨k, rfl⟩
    exact hk (hl ▸ M.level t l)
  obtain ⟨Q₁, hQ₁, a₁, i₁⟩ := Q'.exists_glue Δ hC hbX hcX heX (hfs hC hbX) hbD hcD heD hfD hvD
    (fun a b => H.edge_loop hC hl hbX) (fun s _ t _ x => H.meet_mesh M) hneq
  obtain ⟨Q₂, hQ₂, a₂, i₂⟩ := Q'.exists_glue Δ hC' hbY hcY heY (hfs hC' hbY)
    (by rw [image_image, Prod.swap_swap_eq, image_id]; exact hbD.symm) hcD heD hfD
    (by rw [hfst]; exact hvD) (fun a b => H.edge_loop hC' hl' hbY) (fun s _ t _ x => H.meet_mesh M) hneq
  rw [edgeUnion_swap] at i₂
  have hU : area ℝ Q.P univ = area ℝ Q'.P X ∪ area ℝ Q'.P Y := by
    rw [hY, area_union_sdiff (subset_univ _), hA]
  have fX : ∃ t ∈ X, Shelling.Free Q'.P X t := free_of_bd (by rw [hbX]; exact hC.nonempty)
  have fY : ∃ t ∈ Y, Shelling.Free Q'.P Y t := free_of_bd (by rw [hbY]; exact hC'.nonempty)
  have fD : ∃ t ∈ D, Shelling.Free Δ.P D t := free_of_bd (by
    rcases hbD with hb | hb
    · rw [hb]; exact hC.nonempty
    · rw [hb]; exact hC'.nonempty)
  obtain ⟨-, bX⟩ := isBallPair_of_eul Q'.isTriangulated hcX fX heX
  obtain ⟨-, bY⟩ := isBallPair_of_eul Q'.isTriangulated hcY fY heY
  obtain ⟨-, bD⟩ := isBallPair_of_eul Δ.isTriangulated hcD fD heD
  rw [hbX] at bX
  rw [hbY, edgeUnion_swap] at bY
  have bD : IsBallPair ℝ 2 (area ℝ Δ.P D) (edgeUnion ℝ C) := by
    rcases hbD with hb | hb
    · rwa [hb] at bD
    · rwa [hb, edgeUnion_swap] at bD
  have iXY : area ℝ Q'.P X ∩ area ℝ Q'.P Y ⊆ edgeUnion ℝ C := by
    have := area_inter_sdiff Q'.isTriangulated (fun t _ u _ => hQ'.simple t u) (subset_univ X)
      (by rw [hbX]; intro v hv; rw [← hXY]; exact hv)
    rwa [hbX] at this
  have hCD : edgeUnion ℝ C ⊆ area ℝ Δ.P D := bD.subset
  refine ⟨_, _, inferInstance, inferInstance, inferInstance, inferInstance, Q₁, Q₂, area ℝ Q'.P X,
    area ℝ Q'.P Y, area ℝ Δ.P D, hQ₁, hQ₂, hU, a₁, a₂, ⟨isClosed_area _ _, isClosed_area _ _,
      isClosed_area _ _, iXY.trans hCD, ?_, ?_, ?_⟩, fun b h1 h2 => h1.surgery bX bY bD iXY i₁ i₂ h2⟩
  · intro x hx
    obtain ⟨t, -, hx⟩ := Set.mem_iUnion₂.1 hx
    exact (convexHull_min (s := Set.range (Δ.P t)) (t := {y | φ y = c})
      (by rintro _ ⟨k, rfl⟩; exact M.level t k) (convex_hyperplane φ.isLinear c)) hx
  · intro x hx
    obtain ⟨t, ht, hx⟩ := Set.mem_iUnion₂.1 hx
    exact ⟨Δ.P t, Δ.frame t, Set.subset_biUnion_of_mem (u := fun j => convexHull ℝ (Set.range (Δ.P j))) ht, hx⟩
  · obtain ⟨⟨x, a⟩, hx⟩ := hC.nonempty
    have hxC : x ∈ C.image Prod.fst := mem_image.2 ⟨_, hx, rfl⟩
    have hφ := (hl _ hx).1
    simp only at hφ
    have hxv := hXY.ge hxC
    obtain ⟨hxX, hxY⟩ := mem_inter.1 hxv
    have memA : ∀ {Z : Finset S'}, x ∈ verts Q'.P Z → x ∈ area ℝ Q'.P Z := fun h => by
      obtain ⟨t, ht, k, rfl⟩ := mem_verts.1 h
      exact Set.mem_iUnion₂.2 ⟨t, ht, subset_convexHull ℝ _ ⟨k, rfl⟩⟩
    have at_x : ∀ {u}, x ∈ convexHull ℝ (Set.range (Q'.P u)) → x ∈ Set.range (Q'.P u) := fun h => by
      obtain ⟨t, -, k, rfl⟩ := mem_verts.1 hxX
      exact Q'.vertex_mem h
    have low_high : ∀ i j, i ∈ Q'.low φ c → j ∉ Q'.low φ c → ∀ w ∈ Set.range (Q'.P i),
        w ∈ Set.range (Q'.P j) → φ w = c := by
      rintro i j hi hj _ ⟨k, rfl⟩ ⟨l, hl⟩
      have h1 := Triangles.mem_low.1 hi k
      have h2 := ((H.side j).resolve_left fun h => hj (Triangles.mem_low.2 h)) l
      rw [hl] at h2
      exact le_antisymm h1 h2
    refine ⟨x, ⟨memA hxX, memA hxY⟩, fun y hy h => ?_, fun y hy h => ?_⟩
    · obtain ⟨u, hu, h1, z, hz, h2⟩ := Q'.exists_tri_of_openSegment h
      have h3 : u ∉ Q'.low φ c := H.collar hC' hl' hbY hQ'.fan (fun t => t ∉ Q'.low φ c)
        (fun i j hi hj w h h' => low_high j i (not_not.1 hj) hi w h' h) (fun e he => by
          have h4 := mem_image_swap.1 he
          obtain ⟨t, ht, k, hk⟩ := mem_dirs.1 (mem_bd.1 (hbY ▸ he)).1
          refine ⟨t, ht, fun h => ?_, k, (Prod.ext_iff.1 hk).1⟩
          exact (mem_bd.1 (hCE h4)).2 (mem_dirs.2 ⟨t, h, k, by rw [hk]; rfl⟩))
        (by rw [hfst]; exact hxC) hu (at_x h1)
      have h4 : c ≤ φ z := (convexHull_min (s := Set.range (Q'.P u)) (t := {y | c ≤ φ y})
        (by rintro _ ⟨k, rfl⟩; exact ((H.side u).resolve_left fun h => h3 (Triangles.mem_low.2 h)) k)
        (convex_halfSpace_ge φ.isLinear c)) h2
      obtain ⟨r, s, hr, hs, hrs, rfl⟩ := hz
      rw [map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul, hφ] at h4
      have h5 := mul_lt_mul_of_pos_left hy hs
      have h6 : r * c + s * c = c := by rw [← add_mul, hrs, one_mul]
      linarith
    · obtain ⟨u, hu, h1, z, hz, h2⟩ := Q'.exists_tri_of_openSegment h
      have h3 : u ∈ Q'.low φ c := H.collar hC hl hbX hQ'.fan (fun t => t ∈ Q'.low φ c)
        low_high (fun e he => by
          obtain ⟨t, ht, k, hk⟩ := mem_dirs.1 (mem_bd.1 (hbX ▸ he : e ∈ bd Q'.P X)).1
          obtain ⟨u, hu, l, hl⟩ := mem_dirs.1 (mem_bd.1 (hCE he)).1
          have : t = u := congrArg Prod.fst (@Q'.coh (t, k) (u, l) (hk.trans hl.symm))
          exact ⟨t, ht, this ▸ hu, k, (Prod.ext_iff.1 hk).1⟩) hxC hu (at_x h1)
      have h4 : φ z ≤ c := (convexHull_min (s := Set.range (Q'.P u)) (t := {y | φ y ≤ c})
        (by rintro _ ⟨k, rfl⟩; exact Triangles.mem_low.1 h3 k) (convex_halfSpace_le φ.isLinear c)) h2
      obtain ⟨r, s, hr, hs, hrs, rfl⟩ := hz
      rw [map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul, hφ] at h4
      have h5 := mul_lt_mul_of_pos_left hy hs
      have h6 : r * c + s * c = c := by rw [← add_mul, hrs, one_mul]
      linarith

end QOU.MathlibExt.PL
