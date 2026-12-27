/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Schoenflies.Layer
import BraidKnotOctonion.Topology.PL.Schoenflies.Sync
import BraidKnotOctonion.Topology.PL.Schoenflies.LevelNest
import BraidKnotOctonion.Topology.PL.Schoenflies.Tubes

set_option autoImplicit false

/-!
# A sphere with germs at all points is standard

Let `A` be a triangulated sphere. Suppose that each point of `A` has a germ above its level or no points of `A` above it
near by, and the same below (`HasGerms φ A` and `HasGerms (-φ) A`).

* `Triangles.TriSphere.exists_layer_up`, `exists_layer_down` : near each level the sphere is a layer.
* `exists_partition` : finitely many layers cover the sphere.
* `Triangles.TriSphere.isStandard_of_germs` : if also at each level the curves just below and just above are the same outside
  of a connected set that misses one of the two families, the sphere is standard.
-/

namespace QOU.MathlibExt.PL

open Finset Shelling Topology

/-- Each point of `A` has a germ above its level, or near it `A` does not go above the level. -/
def HasGerms (φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (A : Set (Fin 3 → ℝ)) : Prop :=
  ∀ x ∈ A, (∀ᶠ y in 𝓝 x, y ∈ A → φ y ≤ φ x) ∨ ∃ d u u', Germ φ A x d u u'

variable {S : Type} [Fintype S] [DecidableEq S] {Q : Triangles S} {φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} {e : Fin 3 → ℝ}

omit [DecidableEq S] in
/-- A subdivision of a sphere that no triangle of which crosses one of the given planes. -/
theorem Triangles.TriSphere.exists_sided [DecidableEq S] (hQ : Q.TriSphere) (P : List (((Fin 3 → ℝ) →ₗ[ℝ] ℝ) × ℝ)) :
    ∃ (S' : Type) (_ : Fintype S') (_ : DecidableEq S') (Q' : Triangles S'), Q'.TriSphere ∧ area ℝ Q'.P univ = area ℝ Q.P univ ∧
      ∀ p ∈ P, Q'.OneSided p.1 p.2 := by
  obtain ⟨L, R, h1, h2, h3, h4, h5, -⟩ := hQ.exists_surface
  obtain ⟨L', R', r, h6⟩ := SeifertSurface.exists_oneSides P R h2
  letI := (Fintype.equivFin R'.T).decidableEq
  refine ⟨R'.T, R'.fT, inferInstance, R'.triangles, .of_surface ?_ r.simple (r.conn h3) (r.euler.trans h4), r.area_eq.trans h5, h6⟩
  rw [Set.eq_empty_iff_forall_notMem]
  intro x hx
  obtain ⟨a, b, h, -⟩ := r.sub.edge x hx
  rw [h1] at h; exact h

/-- A subdivision with a mesh in the plane of a level. -/
theorem Triangles.TriSphere.exists_mesh (hQ : Q.TriSphere) (he : φ e = 1) (c : ℝ) :
    ∃ (S' T : Type) (_ : Fintype S') (_ : DecidableEq S') (_ : Fintype T) (_ : DecidableEq T) (Q' : Triangles S') (Δ : Triangles T),
      Q'.TriSphere ∧ area ℝ Q'.P univ = area ℝ Q.P univ ∧ Q'.OneSided φ c ∧ LevelMesh Q' Δ φ c := by
  obtain ⟨L, R, h1, h2, h3, h4, h5, -⟩ := hQ.exists_surface
  obtain ⟨L', R', M, D, r, h6, h7⟩ := exists_levelMesh R h2 (c := c) he
  letI := (Fintype.equivFin R'.T).decidableEq
  letI := (Fintype.equivFin D.T).decidableEq
  refine ⟨R'.T, D.T, R'.fT, inferInstance, D.fT, inferInstance, R'.triangles, D.triangles,
    .of_surface ?_ r.simple (r.conn h3) (r.euler.trans h4), r.area_eq.trans h5, h6, h7⟩
  rw [Set.eq_empty_iff_forall_notMem]
  intro x hx
  obtain ⟨a, b, h, -⟩ := r.sub.edge x hx
  rw [h1] at h; exact h

/-- Between two levels the set is a layer with finitely many walls. -/
def IsLayered (b : AffineBasis (Option (Option (Fin 2))) ℝ (Fin 3 → ℝ)) (φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (A : Set (Fin 3 → ℝ)) (s t : ℝ) :
    Prop :=
  ∃ (ι : Type) (_ : Finite ι) (L U W γ δ : ι → Set (Fin 3 → ℝ)), Layer b φ A s t L U W γ δ

variable {b : AffineBasis (Option (Option (Fin 2))) ℝ (Fin 3 → ℝ)}

/-- **The sphere just above a level.** -/
theorem Triangles.TriSphere.exists_layer_up (hQ : Q.TriSphere) (he : φ e = 1) (hG : HasGerms φ (area ℝ Q.P univ)) (c : ℝ) :
    ∃ δ₀ > 0, ∀ τ : ℝ, 0 < τ → τ < δ₀ → IsLayered b φ (area ℝ Q.P univ) c (c + τ) := by
  obtain ⟨S', T, _, _, _, _, Q', Δ, h1, h2, h3, h4⟩ := hQ.exists_mesh he c
  rw [← h2] at hG ⊢
  have : ∀ x, ∃ d, φ d = 1 ∧ (x ∈ area ℝ Q'.P univ →
      (∀ᶠ y in 𝓝 x, y ∈ area ℝ Q'.P univ → φ y ≤ φ x) ∨ ∃ u u', Germ φ (area ℝ Q'.P univ) x d u u') := fun x => by
    by_cases hx : x ∈ area ℝ Q'.P univ
    · rcases hG x hx with h | ⟨d, u, u', h⟩
      · exact ⟨e, he, fun _ => Or.inl h⟩
      · exact ⟨d, h.d1, fun _ => Or.inr ⟨u, u', h⟩⟩
    · exact ⟨e, he, fun h => absurd h hx⟩
  choose d h5 h6 using this
  have H : Above Q' φ c d := ⟨h1.closed, h1.simple, h3, h5, fun x hx hxc => by have := h6 x hx; rwa [hxc] at this⟩
  obtain ⟨δ₀, h0, h⟩ := H.exists_layer (b := b) he h4
  refine ⟨δ₀, h0, fun τ h7 h8 => ?_⟩
  obtain ⟨ι, hι, L, U, W, γ, δ, h9, -⟩ := h τ h7 h8
  exact ⟨ι, hι, L, U, W, γ, δ, h9⟩

/-- **A drum upside down.** -/
lemma IsDrum.flip {s t : ℝ} {L M W γ δ : Set (Fin 3 → ℝ)} (h : IsDrum b (-φ) s t L M W γ δ) :
    IsDrum b φ (-t) (-s) M L W δ γ where
  lt := neg_lt_neg h.lt
  std := by rw [Set.union_comm M L]; exact h.std
  ballL := h.ballM
  ballM := h.ballL
  low := h.up
  up := h.low
  levL x hx := by have := h.levM x hx; rw [LinearMap.neg_apply] at this; linarith
  levM x hx := by have := h.levL x hx; rw [LinearMap.neg_apply] at this; linarith
  mem x hx := by have := h.mem x hx; rw [LinearMap.neg_apply] at this; constructor <;> linarith
  bot x := by rw [h.top x, LinearMap.neg_apply, neg_eq_iff_eq_neg]
  top x := by rw [h.bot x, LinearMap.neg_apply, neg_eq_iff_eq_neg]
  poly := h.poly

lemma upper_neg (A : Set (Fin 3 → ℝ)) (c : ℝ) : upper (-φ) A c = lower φ A (-c) := by
  ext x
  simp only [upper, lower, LinearMap.neg_apply, Set.mem_setOf_eq, neg_eq_iff_eq_neg, lt_neg]

lemma lower_neg (A : Set (Fin 3 → ℝ)) (c : ℝ) : lower (-φ) A c = upper φ A (-c) := by
  ext x
  simp only [upper, lower, LinearMap.neg_apply, Set.mem_setOf_eq, neg_eq_iff_eq_neg, neg_lt]

/-- **A layer upside down.** -/
lemma IsLayered.flip {A : Set (Fin 3 → ℝ)} {s t : ℝ} (h : IsLayered b (-φ) A s t) : IsLayered b φ A (-t) (-s) := by
  obtain ⟨ι, hι, L, U, W, γ, δ, h⟩ := h
  have e : ∀ i, {x ∈ W i | s < (-φ) x ∧ (-φ) x < t} = {x ∈ W i | -t < φ x ∧ φ x < -s} := fun i => by
    ext x
    simp only [LinearMap.neg_apply, Set.mem_setOf_eq, lt_neg, neg_lt]; tauto
  refine ⟨ι, hι, U, L, W, δ, γ, ⟨fun i => (h.drum i).flip, h.discU, h.discL, h.closed, fun i => by rw [← e]; exact h.conn i,
    fun i => by rw [← e]; exact h.dense i, h.disj, fun i j => (h.nest i j).symm, h.sub, fun x hx h1 h2 =>
      h.cover x hx (by rw [LinearMap.neg_apply]; linarith) (by rw [LinearMap.neg_apply]; linarith), fun x => ?_, fun x => ?_⟩⟩
  · rw [h.up x, lower_neg]
  · rw [h.low x, upper_neg]

/-- **The sphere just below a level.** -/
theorem Triangles.TriSphere.exists_layer_down (hQ : Q.TriSphere) (he : φ e = 1) (hG : HasGerms (-φ) (area ℝ Q.P univ)) (c : ℝ) :
    ∃ δ₀ > 0, ∀ τ : ℝ, 0 < τ → τ < δ₀ → IsLayered b φ (area ℝ Q.P univ) (c - τ) c := by
  obtain ⟨δ₀, h0, h⟩ := hQ.exists_layer_up (b := b) (φ := -φ) (e := -e) (by simp [he]) hG (-c)
  refine ⟨δ₀, h0, fun τ h1 h2 => ?_⟩
  have := (h τ h1 h2).flip
  rwa [neg_neg, neg_add, neg_neg, ← sub_eq_add_neg] at this

/-- **A partition of an interval.** If a relation holds between each number and all numbers near it, some finite increasing
sequence of related numbers joins the ends of an interval. -/
theorem exists_partition {P : ℝ → ℝ → Prop} (h1 : ∀ c, ∃ δ > 0, ∀ τ : ℝ, 0 < τ → τ < δ → P c (c + τ))
    (h2 : ∀ c, ∃ δ > 0, ∀ τ : ℝ, 0 < τ → τ < δ → P (c - τ) c) {a z : ℝ} (haz : a < z) :
    ∃ (g : ℕ → ℝ) (N : ℕ), g 0 = a ∧ g N = z ∧ ∀ k < N, g k < g (k + 1) ∧ P (g k) (g (k + 1)) := by
  let R : ℝ → ℝ → Prop := fun s t => s < t ∧ P s t
  set X := {x | x ∈ Set.Icc a z ∧ Relation.ReflTransGen R a x} with hX
  have haX : a ∈ X := ⟨⟨le_rfl, haz.le⟩, .refl⟩
  have hbd : BddAbove X := ⟨z, fun x hx => hx.1.2⟩
  have hs : a ≤ sSup X := le_csSup hbd haX
  have hs' : sSup X ≤ z := csSup_le ⟨a, haX⟩ fun x hx => hx.1.2
  have hmem : sSup X ∈ X := by
    obtain ⟨δ, h0, h⟩ := h2 (sSup X)
    obtain ⟨x, hx, hlt⟩ := exists_lt_of_lt_csSup ⟨a, haX⟩ (by linarith : sSup X - δ < sSup X)
    rcases (le_csSup hbd hx).eq_or_lt with e | e
    · rwa [← e]
    · have := h (sSup X - x) (by linarith) (by linarith)
      rw [sub_sub_cancel] at this
      exact ⟨⟨hs, hs'⟩, hx.2.tail ⟨e, this⟩⟩
  have hz : sSup X = z := by
    by_contra hne
    have hlt : sSup X < z := lt_of_le_of_ne hs' hne
    obtain ⟨δ, h0, h⟩ := h1 (sSup X)
    have hm : 0 < min δ (z - sSup X) := lt_min h0 (by linarith)
    have := h (min δ (z - sSup X) / 2) (by linarith) (by linarith [min_le_left δ (z - sSup X)])
    have hmem' : sSup X + min δ (z - sSup X) / 2 ∈ X :=
      ⟨⟨by linarith, by linarith [min_le_right δ (z - sSup X)]⟩, hmem.2.tail ⟨by linarith, this⟩⟩
    linarith [le_csSup hbd hmem']
  have key : ∀ x, Relation.ReflTransGen R a x → ∃ (g : ℕ → ℝ) (N : ℕ), g 0 = a ∧ g N = x ∧ ∀ k < N, g k < g (k + 1) ∧ P (g k) (g (k + 1)) := by
    intro x hx
    induction hx with
    | refl => exact ⟨fun _ => a, 0, rfl, rfl, fun k hk => absurd hk (Nat.not_lt_zero _)⟩
    | @tail y w _ hyw ih =>
      obtain ⟨g, N, g0, gN, hg⟩ := ih
      refine ⟨fun k => if k ≤ N then g k else w, N + 1, by simp [g0], by simp, fun k hk => ?_⟩
      dsimp only
      rcases Nat.lt_succ_iff_lt_or_eq.1 hk with h | rfl
      · rw [if_pos h.le, if_pos (by omega)]; exact hg k h
      · rw [if_pos le_rfl, if_neg (by omega), gN]; exact hyw
  rw [← hz]
  exact key _ hmem.2

omit [Fintype S] [DecidableEq S] in
/-- **An open triangle does not meet a line that is an intersection of planes it does not cross.** -/
lemma Triangles.disjoint_openTri (Q : Triangles S) {i : Fin 3} {z w : Fin 3 → ℝ} (hi : w i ≠ z i)
    (side : ∀ j, Q.OneSided (linePlane i z w j) (linePlane i z w j z)) (t : S) : Disjoint (openTri (Q.P t)) (segment ℝ z w) := by
  rw [Set.disjoint_left]
  rintro _ ⟨v, h1, h2, rfl⟩ hx
  have hl : ∀ j, linePlane i z w j (∑ k, v k • Q.P t k) = linePlane i z w j z := fun j => by
    rw [segment_eq_image_lineMap] at hx
    obtain ⟨r, -, hr⟩ := hx
    rw [← hr, AffineMap.lineMap_apply_module', linePlane_apply, linePlane_apply]
    simp only [Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul]; ring
  have key : ∀ k, ∃ r, Q.P t k = pt z w r := fun k => by
    refine exists_pt_of_linePlane hi fun j => ?_
    have e := hl j
    rw [Fin.sum_univ_three] at h2
    simp only [Fin.sum_univ_three, map_add, map_smul, smul_eq_mul] at e
    have p0 := h1 0
    have p1 := h1 1
    have p2 := h1 2
    set c := linePlane i z w j z
    have e' : v 0 * (linePlane i z w j (Q.P t 0) - c) + v 1 * (linePlane i z w j (Q.P t 1) - c) +
        v 2 * (linePlane i z w j (Q.P t 2) - c) = 0 := by linear_combination e - c * h2
    rcases side j t with h | h
    · have q0 := mul_nonneg p0.le (sub_nonneg.2 (h 0))
      have q1 := mul_nonneg p1.le (sub_nonneg.2 (h 1))
      have q2 := mul_nonneg p2.le (sub_nonneg.2 (h 2))
      fin_cases k
      · have : v 0 * (c - linePlane i z w j (Q.P t 0)) = 0 := by linarith
        have := (mul_eq_zero.1 this).resolve_left p0.ne'
        exact (sub_eq_zero.1 this).symm
      · have : v 1 * (c - linePlane i z w j (Q.P t 1)) = 0 := by linarith
        have := (mul_eq_zero.1 this).resolve_left p1.ne'
        exact (sub_eq_zero.1 this).symm
      · have : v 2 * (c - linePlane i z w j (Q.P t 2)) = 0 := by linarith
        have := (mul_eq_zero.1 this).resolve_left p2.ne'
        exact (sub_eq_zero.1 this).symm
    · have q0 := mul_nonneg p0.le (sub_nonneg.2 (h 0))
      have q1 := mul_nonneg p1.le (sub_nonneg.2 (h 1))
      have q2 := mul_nonneg p2.le (sub_nonneg.2 (h 2))
      fin_cases k
      · have : v 0 * (linePlane i z w j (Q.P t 0) - c) = 0 := by linarith
        exact sub_eq_zero.1 ((mul_eq_zero.1 this).resolve_left p0.ne')
      · have : v 1 * (linePlane i z w j (Q.P t 1) - c) = 0 := by linarith
        exact sub_eq_zero.1 ((mul_eq_zero.1 this).resolve_left p1.ne')
      · have : v 2 * (linePlane i z w j (Q.P t 2) - c) = 0 := by linarith
        exact sub_eq_zero.1 ((mul_eq_zero.1 this).resolve_left p2.ne')
  obtain ⟨r0, h0⟩ := key 0
  obtain ⟨r1, h1'⟩ := key 1
  obtain ⟨r2, h2'⟩ := key 2
  obtain ⟨-, h3⟩ := Q.frame t (r2 - r0) (r0 - r1) (by rw [h0, h1', h2']; simp only [pt]; module)
  have : Q.P t 0 = Q.P t 1 := by rw [h0, h1', sub_eq_zero.1 h3]
  exact absurd (Q.injective t this) (by decide)

/-- **A subdivision of a sphere whose open triangles do not meet the boundaries of finitely many discs.** -/
theorem Triangles.TriSphere.exists_opened (hQ : Q.TriSphere) {κ : Type} [Finite κ] {D J : κ → Set (Fin 3 → ℝ)}
    (hD : ∀ k, IsTriDisc (D k) (J k)) :
    ∃ (S' : Type) (_ : Fintype S') (_ : DecidableEq S') (Q' : Triangles S'), Q'.TriSphere ∧ area ℝ Q'.P univ = area ℝ Q.P univ ∧
      ∀ t k, Disjoint (openTri (Q'.P t)) (J k) := by
  haveI := Fintype.ofFinite κ
  have : ∀ k, ∃ C : Finset ((Fin 3 → ℝ) × (Fin 3 → ℝ)), (∀ e ∈ C, e.1 ≠ e.2) ∧ edgeUnion ℝ C = J k := fun k => by
    obtain ⟨T, _, _, Δ, -, -, h⟩ := hD k
    refine ⟨_, fun e he => ?_, h⟩
    obtain ⟨t, -, k, rfl⟩ := mem_dirs.1 (mem_bd.1 he).1
    exact fun h => absurd (Δ.injective t h) (by clear he h; revert k; decide)
  choose C h1 h2 using this
  obtain ⟨S', _, _, Q', h3, h4, h5⟩ := hQ.exists_sided
    ((univ.biUnion C ×ˢ (univ : Finset (Fin 3 × Fin 3))).toList.map fun p =>
      (linePlane p.2.1 p.1.1 p.1.2 p.2.2, linePlane p.2.1 p.1.1 p.1.2 p.2.2 p.1.1))
  refine ⟨S', inferInstance, inferInstance, Q', h3, h4, fun t k => ?_⟩
  rw [← h2 k]
  unfold edgeUnion
  rw [Set.disjoint_iUnion₂_right]
  intro e he
  obtain ⟨i, hi⟩ := Function.ne_iff.1 (h1 k e he)
  exact Q'.disjoint_openTri hi.symm (fun j => h5 _ (List.mem_map.2 ⟨(e, (i, j)), mem_toList.2
    (mem_product.2 ⟨mem_biUnion.2 ⟨k, mem_univ _, he⟩, mem_univ _⟩), rfl⟩)) t

/-- The curves just below and just above a level are the same outside of a connected set of the level that misses one of the
two families. -/
def LevelCond (φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (A : Set (Fin 3 → ℝ)) (c : ℝ) : Prop :=
  ∃ G : Set (Fin 3 → ℝ), IsPreconnected G ∧ (∀ x ∈ G, φ x = c) ∧ (Disjoint G (lower φ A c) ∨ Disjoint G (upper φ A c)) ∧
    ∀ x, x ∉ closure G → (x ∈ upper φ A c ↔ x ∈ lower φ A c)

/-- **Two discs of a level with disjoint boundaries.** -/
lemma IsTriDisc.subset_of_meet (he : φ e = 1) {D J D' J' : Set (Fin 3 → ℝ)} {c : ℝ} (hD : IsTriDisc D J) (hc : ∀ x ∈ D, φ x = c)
    (hD' : IsTriDisc D' J') (hc' : ∀ x ∈ D', φ x = c) (hdis : Disjoint J J') (h : (J' ∩ D).Nonempty) : D' ⊂ D := by
  have hsub : J' ⊆ D := by
    refine (subset_or_disjoint_of_isClosed hD'.isPreconnected_bd hD.isClosed fun x hx hxD => ?_).resolve_right fun h' => ?_
    · filter_upwards [hD.eventually_mem he hc hxD fun h => Set.disjoint_left.1 hdis h hx] with y hy hyJ
      exact (hy (hc' y (hD'.bd_subset hyJ))).1
    · obtain ⟨x, h1, h2⟩ := h
      exact Set.disjoint_left.1 h' h1 h2
  have hs := hD.subset_of_bd he hc hD' hc' hsub
  refine ⟨hs, fun hs' => ?_⟩
  obtain ⟨x, h1, h2⟩ := h
  refine hD'.not_nhds he hc' h1 ?_
  filter_upwards [hD.eventually_mem he hc h2 fun h => Set.disjoint_left.1 hdis h h1] with y hy hyc
  exact hs' (hy hyc).1

/-- **A sphere with germs at all points is standard**, if it satisfies `LevelCond` at each level. -/
theorem Triangles.TriSphere.isStandard_of_germs (hQ : Q.TriSphere) (he : φ e = 1) (hG : HasGerms φ (area ℝ Q.P univ))
    (hG' : HasGerms (-φ) (area ℝ Q.P univ)) (hL : ∀ c, LevelCond φ (area ℝ Q.P univ) c) : IsStandard b (area ℝ Q.P univ) := by
  -- the levels
  have hbd : ∃ a z, a < z ∧ ∀ x ∈ area ℝ Q.P univ, a ≤ φ x ∧ φ x ≤ z := by
    obtain ⟨m, hm⟩ := (Set.finite_range fun p : S × Fin 3 => φ (Q.P p.1 p.2)).bddBelow
    obtain ⟨M, hM⟩ := (Set.finite_range fun p : S × Fin 3 => φ (Q.P p.1 p.2)).bddAbove
    refine ⟨m, max M (m + 1), lt_max_of_lt_right (by linarith), fun x hx => ?_⟩
    obtain ⟨t, -, hx⟩ := Set.mem_iUnion₂.1 hx
    constructor
    · refine convexHull_min (t := {x | m ≤ φ x}) ?_ (convex_halfSpace_ge φ.isLinear m) hx
      rintro _ ⟨k, rfl⟩; exact hm ⟨(t, k), rfl⟩
    · refine le_max_of_le_left (convexHull_min (t := {x | φ x ≤ M}) ?_ (convex_halfSpace_le φ.isLinear M) hx)
      rintro _ ⟨k, rfl⟩; exact hM ⟨(t, k), rfl⟩
  obtain ⟨a, z, haz, hbd⟩ := hbd
  obtain ⟨g', N, g0, gN, hg'⟩ := exists_partition (P := IsLayered b φ (area ℝ Q.P univ)) (hQ.exists_layer_up he hG)
    (hQ.exists_layer_down he hG') haz
  obtain ⟨g, hg, hgg⟩ : ∃ g : ℕ → ℝ, StrictMono g ∧ ∀ k ≤ N, g k = g' k := by
    refine ⟨fun k => if k ≤ N then g' k else g' N + (k - N : ℝ), strictMono_nat_of_lt_succ fun k => ?_, fun k hk => if_pos hk⟩
    dsimp only
    rcases lt_trichotomy k N with h | rfl | h
    · rw [if_pos h.le, if_pos (by omega)]; exact (hg' k h).1
    · rw [if_pos le_rfl, if_neg (by omega)]; push_cast; linarith
    · rw [if_neg (by omega), if_neg (by omega)]; push_cast; linarith
  have hlay : ∀ k : Fin N, IsLayered b φ (area ℝ Q.P univ) (g k) (g (k + 1)) := fun k => by
    rw [hgg k k.2.le, hgg (k + 1) k.2]; exact (hg' k k.2).2
  choose κ hκ L U W γ δ hl using hlay
  let ι := Σ k : Fin N, κ k
  haveI : Finite ι := inferInstance
  have hγW : ∀ k i, γ k i ⊆ W k i := fun k i x hx => (((hl k).drum i).bot x |>.1 hx).1
  have hδW : ∀ k i, δ k i ⊆ W k i := fun k i x hx => (((hl k).drum i).top x |>.1 hx).1
  have hT : Tubes b φ g (fun i : ι => (i.1 : ℕ)) (fun i => L i.1 i.2) (fun i => U i.1 i.2) (fun i => W i.1 i.2)
      (fun i => γ i.1 i.2) (fun i => δ i.1 i.2) := by
    refine ⟨hg, fun i => (hl i.1).drum i.2, fun i => (hl i.1).discL i.2, fun i => (hl i.1).discU i.2, fun i => (hl i.1).closed i.2,
      fun i => (hl i.1).conn i.2, fun i => (hl i.1).dense i.2, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · rintro ⟨k, i⟩ ⟨k', j⟩ hij h
      obtain rfl := Fin.ext h
      exact (hl k).disj i j fun h => hij (h ▸ rfl)
    · rintro ⟨k, i⟩ ⟨k', j⟩ hij h hm
      obtain rfl := Fin.ext h
      exact ((hl k).discL i).subset_of_meet he ((hl k).drum i).levL ((hl k).discL j) ((hl k).drum j).levL
        (((hl k).disj i j fun h => hij (h ▸ rfl)).mono (hγW k i) (hγW k j)) hm
    · rintro ⟨k, i⟩ ⟨k', j⟩ hij h hm
      obtain rfl := Fin.ext h
      exact (((hl k).discU i).subset_of_meet he ((hl k).drum i).levM ((hl k).discU j) ((hl k).drum j).levM
        (((hl k).disj i j fun h => hij (h ▸ rfl)).mono (hδW k i) (hδW k j)) hm).1
    · rintro ⟨k, i⟩ ⟨k', j⟩ h
      obtain rfl := Fin.ext h
      exact ((hl k).nest i j).1
    · rintro ⟨k, i⟩ ⟨k', j⟩ h hm
      dsimp only at h hm ⊢
      have ls : ∀ j, ∀ x ∈ L k' j, φ x = g (k + 1) := fun j x hx => by rw [((hl k').drum j).levL x hx, h]
      have us : ∀ i, ∀ x ∈ U k i, φ x = g (k + 1) := fun i => ((hl k).drum i).levM
      obtain ⟨G, h1, h2, h3, h4⟩ := hL (g (k + 1))
      have low : ∀ x, (∃ i, x ∈ γ k' i) ↔ x ∈ upper φ (area ℝ Q.P univ) (g (k + 1)) := fun x => by rw [← h]; exact (hl k').low x
      have up := (hl k).up
      haveI := hκ k
      haveI := hκ k'
      rcases h3 with h3 | h3
      · exact IsTriDisc.cross_of_disjoint he (hl k).discU us (fun i j h => ((hl k).disj i j h).mono (hδW k i) (hδW k j)) ((hl k').discL j) (ls j)
          h1 h2 (fun i => h3.mono_right fun x hx => (up x).1 ⟨i, hx⟩)
          (fun x hx hxG => (up x).2 ((h4 x hxG).1 ((low x).1 ⟨j, hx⟩))) hm
      · refine IsTriDisc.cross_of_swap he ((hl k).discU i) (us i) ((hl k').discL j) (ls j) (fun hs => ?_) hm
        exact IsTriDisc.cross_of_disjoint he (hl k').discL ls (fun i j h => ((hl k').disj i j h).mono (hγW k' i) (hγW k' j)) ((hl k).discU i) (us i)
          h1 h2 (fun i => h3.mono_right fun x hx => (low x).1 ⟨i, hx⟩)
          (fun x hx hxG => (low x).2 ((h4 x hxG).2 ((up x).1 ⟨i, hx⟩))) hs
    · rintro ⟨k, i⟩ ⟨k', j⟩ h hs
      dsimp only at h hs ⊢
      exact ((hl k).discU i).inner he ((hl k).drum i).levM ((hl k').discL j)
        (fun x hx => by rw [((hl k').drum j).levL x hx, h]) hs
  obtain ⟨S₂, _, _, Q₂, h4, h5, h6, h7⟩ : ∃ (S' : Type) (_ : Fintype S') (_ : DecidableEq S') (Q' : Triangles S'), Q'.TriSphere ∧
      area ℝ Q'.P univ = area ℝ Q.P univ ∧ (∀ t, ∀ i : ι, Disjoint (openTri (Q'.P t)) (γ i.1 i.2)) ∧
        ∀ t, ∀ i : ι, Disjoint (openTri (Q'.P t)) (δ i.1 i.2) := by
    obtain ⟨S', _, _, Q', h, h', h''⟩ := hQ.exists_opened (κ := ι ⊕ ι) (D := Sum.elim (fun i => L i.1 i.2) fun i => U i.1 i.2)
      (J := Sum.elim (fun i => γ i.1 i.2) fun i => δ i.1 i.2) (by
        rintro (i | i)
        exacts [(hl i.1).discL i.2, (hl i.1).discU i.2])
    exact ⟨S', inferInstance, inferInstance, Q', h, h', fun t i => h'' t (.inl i), fun t i => h'' t (.inr i)⟩
  haveI := Fintype.ofFinite ι
  rw [← h5]
  refine hT.isStandard (I := univ) he ⟨h4, fun x hx hxg => ?_, fun i _ => by rw [h5]; exact (hl i.1).sub i.2, fun t i _ =>
    Set.disjoint_union_right.2 ⟨h6 t i, h7 t i⟩⟩
  rw [h5] at hx
  obtain ⟨hax, hxz⟩ := hbd x hx
  have hN : φ x < g N := lt_of_le_of_ne (by rw [hgg N le_rfl, gN]; exact hxz) (hxg N)
  have h0' : g 0 < φ x := lt_of_le_of_ne (by rw [hgg 0 (Nat.zero_le _), g0]; exact hax) (hxg 0).symm
  obtain ⟨k, hk1, hk2, hk3⟩ : ∃ k < N, g k < φ x ∧ φ x < g (k + 1) := by
    by_contra hno
    push_neg at hno
    have : ∀ k ≤ N, g k < φ x := fun k hk => by
      induction k with
      | zero => exact h0'
      | succ k ih => exact lt_of_le_of_ne (hno k hk (ih (by omega))) (hxg _).symm
    exact lt_asymm hN (this N le_rfl)
  obtain ⟨i, hi⟩ := (hl ⟨k, hk1⟩).cover x hx hk2 hk3
  exact ⟨⟨⟨k, hk1⟩, i⟩, mem_univ _, hi⟩

end QOU.MathlibExt.PL
