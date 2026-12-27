/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Schoenflies.Walls
import BraidKnotOctonion.Topology.PL.Schoenflies.ThinDrum
import BraidKnotOctonion.Topology.PL.Seifert.PlaneRegion

set_option autoImplicit false

/-!
# A thin layer of a surface

`Layer` : between the levels `s` and `t` the surface `A` consists of disjoint walls `W i`. Each wall forms a drum with a lower
disc `L i` and an upper disc `U i`, and the upper discs are nested in the same way as the lower ones.

`Above.exists_layer` : if a closed triangulated surface has a germ at each point of the level `c`, then the part between the
levels `c` and `c + τ` is such a layer, for all small `τ > 0`.
-/

namespace QOU.MathlibExt.PL

open Finset Shelling Topology

/-- The points of the level that are limits of points of `A` above the level. -/
def upper (φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (A : Set (Fin 3 → ℝ)) (c : ℝ) : Set (Fin 3 → ℝ) :=
  {x | φ x = c ∧ x ∈ closure {y ∈ A | c < φ y}}

/-- The points of the level that are limits of points of `A` below the level. -/
def lower (φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (A : Set (Fin 3 → ℝ)) (c : ℝ) : Set (Fin 3 → ℝ) :=
  {x | φ x = c ∧ x ∈ closure {y ∈ A | φ y < c}}

/-- **A layer** of the surface `A` between two levels. -/
structure Layer {ι : Type} (b : AffineBasis (Option (Option (Fin 2))) ℝ (Fin 3 → ℝ)) (φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ)
    (A : Set (Fin 3 → ℝ)) (s t : ℝ) (L U W γ δ : ι → Set (Fin 3 → ℝ)) : Prop where
  drum : ∀ i, IsDrum b φ s t (L i) (U i) (W i) (γ i) (δ i)
  discL : ∀ i, IsTriDisc (L i) (γ i)
  discU : ∀ i, IsTriDisc (U i) (δ i)
  closed : ∀ i, IsClosed (W i)
  conn : ∀ i, IsPreconnected {x ∈ W i | s < φ x ∧ φ x < t}
  dense : ∀ i, W i ⊆ closure {x ∈ W i | s < φ x ∧ φ x < t}
  disj : ∀ i j, i ≠ j → Disjoint (W i) (W j)
  nest : ∀ i j, U j ⊆ U i ↔ L j ⊆ L i
  sub : ∀ i, W i ⊆ A
  cover : ∀ x ∈ A, s < φ x → φ x < t → ∃ i, x ∈ W i
  low : ∀ x, (∃ i, x ∈ γ i) ↔ x ∈ upper φ A s
  up : ∀ x, (∃ i, x ∈ δ i) ↔ x ∈ lower φ A t

/-- Finitely many properties that hold for all small `τ > 0` hold together. -/
lemma exists_all_small {ι : Type*} [Finite ι] {P : ι → ℝ → Prop} (h : ∀ i, ∃ δ > 0, ∀ τ : ℝ, 0 < τ → τ < δ → P i τ) :
    ∃ δ > 0, ∀ τ : ℝ, 0 < τ → τ < δ → ∀ i, P i τ := by
  have : ∀ᶠ τ in 𝓝 (0 : ℝ), ∀ i, 0 < τ → P i τ := Filter.eventually_all.2 fun i => by
    obtain ⟨δ, h0, h1⟩ := h i
    exact Metric.eventually_nhds_iff.2 ⟨δ, h0, fun τ h2 h3 => h1 τ h3 (by
      rw [Real.dist_0_eq_abs, abs_of_pos h3] at h2; exact h2)⟩
  obtain ⟨δ, h0, h1⟩ := Metric.eventually_nhds_iff.1 this
  exact ⟨δ, h0, fun τ h2 h3 i => h1 (by rw [Real.dist_0_eq_abs, abs_of_pos h2]; exact h3) i h2⟩

/-- A union over the edges of a loop does not depend on the orientation. -/
lemma biUnion_swap {C B : Finset ((Fin 3 → ℝ) × (Fin 3 → ℝ))} (h : B = C ∨ B = C.image Prod.swap)
    {f : (Fin 3 → ℝ) → (Fin 3 → ℝ) → Set (Fin 3 → ℝ)} (hf : ∀ a b, f b a = f a b) : ⋃ e ∈ B, f e.1 e.2 = ⋃ e ∈ C, f e.1 e.2 := by
  rcases h with rfl | rfl
  · rfl
  · ext x
    simp only [Set.mem_iUnion, exists_prop]
    constructor
    · rintro ⟨e, he, hx⟩
      exact ⟨e.swap, mem_image_swap.1 he, by rw [Prod.fst_swap, Prod.snd_swap, hf]; exact hx⟩
    · rintro ⟨e, he, hx⟩
      exact ⟨e.swap, mem_image_of_mem _ he, by rw [Prod.fst_swap, Prod.snd_swap, hf]; exact hx⟩

namespace Above

variable {S : Type} [Fintype S] [DecidableEq S] {T : Type} [Fintype T] [DecidableEq T] {Q : Triangles S} {Δ : Triangles T}
  {φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} {c : ℝ} {d : (Fin 3 → ℝ) → Fin 3 → ℝ}

omit [DecidableEq T] in
/-- The edges of the rim are edges of the mesh. -/
lemma mesh_edge (H : Above Q φ c d) (M : LevelMesh Q Δ φ c) {a b : Fin 3 → ℝ} (h : (a, b) ∈ bd Q.P (Q.up φ c)) :
    (a, b) ∈ dirs Δ.P univ ∧ (b, a) ∈ dirs Δ.P univ := by
  obtain ⟨ha, hb, -⟩ := H.edge h
  obtain ⟨t, ht, k, hk⟩ := mem_dirs.1 (mem_bd.1 h).1
  obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 hk
  obtain ⟨n, hn⟩ := Triangles.mem_up.1 ht
  exact M.edge t k ⟨n, hn.ne'⟩ ha hb

/-- The level of a point of a wall. -/
lemma level_wall (H : Above Q φ c d) {e : (Fin 3 → ℝ) × (Fin 3 → ℝ)} (h : e ∈ bd Q.P (Q.up φ c)) (t s : ℝ) :
    φ (e.1 + t • (e.2 - e.1) + s • ((1 - t) • d e.1 + t • d e.2)) = c + s := by
  obtain ⟨ha, hb, -⟩ := H.edge (a := e.1) (b := e.2) h
  simp only [map_add, map_smul, map_sub, ha, hb, H.d1, smul_eq_mul]; ring

/-- The edges at the start of the walls are the points of the level that are limits of points above it. -/
lemma mem_rim_iff (H : Above Q φ c d) (x : Fin 3 → ℝ) :
    (∃ e ∈ bd Q.P (Q.up φ c), x ∈ segment ℝ e.1 e.2) ↔ x ∈ upper φ (area ℝ Q.P univ) c := by
  constructor
  · rintro ⟨⟨a, b⟩, he, hx⟩
    obtain ⟨ha, hb, -⟩ := H.edge he
    have hxc := level_of_mem ha hb hx
    obtain ⟨u, u', g, -⟩ := H.germ_of_edge he hx
    refine ⟨hxc, mem_closure_iff_nhds.2 fun O hO => ?_⟩
    obtain ⟨ε₁, h01, hε₁⟩ := exists_small_comb g.near (d x) 0
    obtain ⟨ε₂, h02, hε₂⟩ := exists_small_comb (p := (· ∈ O)) hO (d x) 0
    obtain ⟨ε, h0, i1, i2⟩ : ∃ ε > 0, ε ≤ ε₁ ∧ ε ≤ ε₂ := ⟨min ε₁ ε₂, lt_min h01 h02, min_le_left _ _, min_le_right _ _⟩
    have h1 := hε₁ (ε / 2) 0 (by rw [abs_of_pos (by linarith)]; linarith) (by simpa using h01)
    have h2 := hε₂ (ε / 2) 0 (by rw [abs_of_pos (by linarith)]; linarith) (by simpa using h02)
    rw [smul_zero, add_zero] at h1 h2
    have hl : φ (x + (ε / 2) • d x) = c + ε / 2 := by simp [H.d1, hxc]
    rw [hl, hxc] at h1
    exact ⟨_, h2, (h1 (by linarith)).2 ⟨0, le_rfl, Or.inl (by rw [zero_smul, add_zero]; congr 2; ring)⟩, by rw [hl]; linarith⟩
  · rintro ⟨hx, hcl⟩
    have hA : x ∈ area ℝ Q.P univ := (closure_minimal (fun y hy => hy.1) (isClosed_area Q univ)) hcl
    rcases H.germ x hA hx with g | ⟨u, u', g⟩
    · obtain ⟨y, h1, h2, h3⟩ := mem_closure_iff_nhds.1 hcl _ g
      exact absurd (h1 h2) (not_le.2 h3)
    · obtain ⟨e, he, h, -⟩ := g.exists_rim H.side H.simple hx
      exact ⟨e, he, h⟩

set_option maxHeartbeats 1000000 in
/-- **The surface just above a level is a layer.** -/
theorem exists_layer {b : AffineBasis (Option (Option (Fin 2))) ℝ (Fin 3 → ℝ)} {e₀ : Fin 3 → ℝ} (he : φ e₀ = 1)
    (H : Above Q φ c d) (M : LevelMesh Q Δ φ c) :
    ∃ δ₀ > 0, ∀ τ : ℝ, 0 < τ → τ < δ₀ → ∃ (ι : Type) (_ : Finite ι) (L U W γ δ : ι → Set (Fin 3 → ℝ)),
      Layer b φ (area ℝ Q.P univ) c (c + τ) L U W γ δ ∧
        ∀ x ∈ area ℝ Q.P univ, φ x = c + τ → x ∈ lower φ (area ℝ Q.P univ) (c + τ) ∧ x ∈ upper φ (area ℝ Q.P univ) (c + τ) := by
  set R := bd Q.P (Q.up φ c) with hR
  set A := area ℝ Q.P univ with hA
  let ι := {C : Finset ((Fin 3 → ℝ) × (Fin 3 → ℝ)) // C ⊆ R ∧ IsLoop C}
  haveI : Finite ι := ((R.powerset.finite_toSet).subset (s := R.powerset) (t := {C | C ⊆ R ∧ IsLoop C})
    fun C h => mem_coe.2 (mem_powerset.2 h.1)).to_subtype
  let C : ι → Finset ((Fin 3 → ℝ) × (Fin 3 → ℝ)) := fun i => i.1
  have hCR : ∀ i, C i ⊆ R := fun i => i.2.1
  have hC : ∀ i, IsLoop (C i) := fun i => i.2.2
  have hloop : ∀ e ∈ R, ∃ i, e ∈ C i := fun e he => by
    obtain ⟨C₀, h1, h2, h3⟩ := exists_loop H.out H.inn next he
    exact ⟨⟨C₀, h1, h3⟩, h2⟩
  have hdis : ∀ i j, i ≠ j → Disjoint ((C i).image Prod.fst) ((C j).image Prod.fst) := fun i j hij => by
    rw [disjoint_left]
    exact fun v hv hv' => hij (Subtype.ext ((hC i).eq_of_common H.out (hC j) (hCR i) (hCR j) hv hv'))
  obtain ⟨D, hD, -⟩ := Triangles.exists_nested Δ M.conn M.loop M.euler C hC (fun i e he => (H.mesh_edge M (hCR i he)).1)
    (fun i a b h h' => asymm (hCR i h) (hCR i h')) hdis
  have hends : ∀ {i a b}, (a, b) ∈ C i → a ∈ (C i).image Prod.fst ∧ b ∈ (C i).image Prod.fst := fun {i a b} h => by
    obtain ⟨v, hv⟩ := (hC i).next h
    exact ⟨mem_image.2 ⟨_, h, rfl⟩, mem_image.2 ⟨_, hv, rfl⟩⟩
  have hfan : ∀ i v, FanOn Δ.P (D i) v := fun i v => (M.fan v).sub Δ.injective Δ.coh (subset_univ _) fun a a' h h' => by
    have : IsLoop (bd Δ.P (D i)) := by rcases (hD i).1 with h | h <;> rw [h]; exacts [hC i, (hC i).swap]
    exact this.out h h'
  have hbne : ∀ i, (bd Δ.P (D i)).Nonempty := fun i => by
    rcases (hD i).1 with h | h <;> rw [h]; exacts [(hC i).nonempty, (hC i).nonempty.image _]
  have hpart := fun i => Triangles.TriDisc.part (Q := Δ) (hD i).2.1 (hbne i) (hD i).2.2 (hfan i)
  have hshell : ∀ i, Shell Δ.P (D i) := fun i =>
    (eul_le_two Δ.injective Δ.coh (hD i).2.1 (free_of_bd (hbne i))).2 (hD i).2.2
  -- small heights
  obtain ⟨δ₁, h1, hδ₁⟩ := H.exists_wall
  obtain ⟨δ₂, h2, hδ₂⟩ := Δ.exists_moved d
  have hpar : ∀ e ∈ R, ∃ k : ℝ, d e.2 - d e.1 = k • (e.2 - e.1) := fun e he => H.par (a := e.1) (b := e.2) he (right_mem_segment ℝ _ _)
  obtain ⟨δ₃, h3, hδ₃⟩ := exists_all_small (ι := R) (P := fun e τ =>
      convexHull ℝ {e.1.1, e.1.2, e.1.1 + τ • d e.1.1, e.1.2 + τ • d e.1.2} = wall d e.1.1 e.1.2 τ) fun e => by
    obtain ⟨k, hk⟩ := hpar e.1 e.2
    have hp : 0 < |k| + 1 := by positivity
    refine ⟨1 / (|k| + 1), by positivity, fun τ h4 h5 => hull_eq_wall h4 hk ?_⟩
    have := (lt_div_iff₀ hp).1 h5
    nlinarith [neg_abs_le k]
  obtain ⟨δ₄, h4, hδ₄⟩ := exists_all_small fun i => Δ.exists_thin_drum (b := b) he M.level (hshell i) d H.d1 fun p q hpq => by
    rcases (hD i).1 with h | h
    · rw [h] at hpq; exact hpar (p, q) (hCR i hpq)
    · rw [h] at hpq
      obtain ⟨k, hk⟩ := hpar (q, p) (hCR i (mem_image_swap.1 hpq))
      dsimp only at hk
      exact ⟨k, by rw [← neg_sub, hk]; module⟩
  obtain ⟨δ₀, h0, i1, i2, i3, i4, i5⟩ : ∃ δ₀ > 0, δ₀ ≤ δ₁ ∧ δ₀ ≤ δ₂ ∧ δ₀ ≤ δ₃ ∧ δ₀ ≤ δ₄ ∧ δ₀ ≤ 1 :=
    ⟨min (min δ₁ δ₂) (min (min δ₃ δ₄) 1), by simp [h1, h2, h3, h4], by simp, by simp, by simp, by simp, by simp⟩
  -- the walls and the surface
  have hWA : ∀ e ∈ R, ∀ τ < δ₀, wall d e.1 e.2 τ ⊆ A := by
    rintro e he τ hτ _ ⟨t, s, t0, t1, s0, s1, rfl⟩
    rcases s0.eq_or_lt with rfl | s0
    · obtain ⟨-, -, -, z, -, hT⟩ := H.edge (a := e.1) (b := e.2) he
      have hseg : segment ℝ e.1 e.2 ⊆ convexHull ℝ {e.1, e.2, z} := (convex_convexHull ℝ _).segment_subset
        (subset_convexHull ℝ _ (Or.inl rfl)) (subset_convexHull ℝ _ (Or.inr (Or.inl rfl)))
      refine hT (hseg ?_)
      rw [segment_eq_image', zero_smul, add_zero]
      exact ⟨t, ⟨t0, t1⟩, rfl⟩
    · exact (hδ₁ _ (by rw [H.level_wall he]; linarith) (by rw [H.level_wall he]; linarith)).2
        ⟨e, he, t, s, t0, t1, s0.le, by linarith, rfl⟩
  have hAW : ∀ x ∈ A, ∀ τ < δ₀, c < φ x → φ x ≤ c + τ → ∃ e ∈ R, x ∈ wall d e.1 e.2 τ := by
    intro x hx τ hτ h5 h6
    obtain ⟨e, he, t, s, t0, t1, s0, s1, rfl⟩ := (hδ₁ x h5 (by linarith)).1 hx
    rw [H.level_wall he] at h6
    exact ⟨e, he, t, s, t0, t1, s0, by linarith, rfl⟩
  refine ⟨δ₀, h0, fun τ hτ0 hτ => ?_⟩
  obtain ⟨K, Δ', hP, hK, hinj⟩ := hδ₂ τ hτ0.le (hτ.trans_le i2)
  let f : (Fin 3 → ℝ) → Fin 3 → ℝ := fun v => v + τ • d v
  have hPf : Δ'.P = fun t k => f (Δ.P t k) := hP
  have hfin : ∀ X : Finset T, ∀ x ∈ verts Δ.P X, ∀ y ∈ verts Δ.P X, f x = f y → x = y := by
    intro X x hx y hy h
    obtain ⟨t, -, k, rfl⟩ := mem_verts.1 hx
    obtain ⟨u, -, l, rfl⟩ := mem_verts.1 hy
    exact hinj t k u l (by rw [hPf]; exact h)
  have hpart' := fun i => Triangles.TriDisc.part (Q := Δ') (X := D i) (by rw [hPf]; exact conn_map (hD i).2.1)
    (by rw [hPf, bd_map (hfin _)]; exact (hbne i).image _) (by rw [hPf, eul_map (hfin _)]; exact (hD i).2.2)
    (by rw [hPf]; exact fanOn_map (hfin _) (hfan i))
  have segsw : ∀ a b : Fin 3 → ℝ, segment ℝ (f b) (f a) = segment ℝ (f a) (f b) := fun a b => segment_symm _ _ _
  have wallR : ∀ i, (⋃ x ∈ bd Δ.P (D i), convexHull ℝ {x.1, x.2, x.1 + τ • d x.1, x.2 + τ • d x.2}) =
      ⋃ e ∈ C i, wall d e.1 e.2 τ := fun i => by
    rw [biUnion_swap (hD i).1 (f := fun a b => convexHull ℝ {a, b, a + τ • d a, b + τ • d b}) fun a b =>
      congrArg (convexHull ℝ) (by ext z; simp only [Set.mem_insert_iff, Set.mem_singleton_iff]; tauto)]
    exact Set.iUnion₂_congr fun e he => hδ₃ τ hτ0 (hτ.trans_le i3) ⟨e, hCR i he⟩
  have eγ : ∀ i, edgeUnion ℝ (bd Δ.P (D i)) = edgeUnion ℝ (C i) := fun i =>
    biUnion_swap (hD i).1 (f := fun a b => segment ℝ a b) fun a b => segment_symm _ _ _
  have eδ : ∀ i, (⋃ x ∈ bd Δ.P (D i), segment ℝ (f x.1) (f x.2)) = ⋃ e ∈ C i, segment ℝ (f e.1) (f e.2) := fun i =>
    biUnion_swap (hD i).1 (f := fun a b => segment ℝ (f a) (f b)) segsw
  have hdr : ∀ i, IsDrum b φ c (c + τ) (area ℝ Δ.P (D i)) (area ℝ Δ'.P (D i)) (⋃ e ∈ C i, wall d e.1 e.2 τ)
      (edgeUnion ℝ (C i)) (⋃ e ∈ C i, segment ℝ (f e.1) (f e.2)) := fun i => by
    have := hδ₄ τ hτ0 (hτ.trans_le i4) i
    rw [wallR i, eγ i, show (⋃ x ∈ bd Δ.P (D i), segment ℝ (x.1 + τ • d x.1) (x.2 + τ • d x.2)) = _ from eδ i] at this
    rw [hPf]; exact this
  have hdL : ∀ i, IsTriDisc (area ℝ Δ.P (D i)) (edgeUnion ℝ (C i)) := fun i =>
    ⟨_, inferInstance, inferInstance, Δ.part (D i), (hpart i).1, (hpart i).2.1, by rw [(hpart i).2.2, eγ i]⟩
  have hdU : ∀ i, IsTriDisc (area ℝ Δ'.P (D i)) (⋃ e ∈ C i, segment ℝ (f e.1) (f e.2)) := fun i =>
    ⟨_, inferInstance, inferInstance, Δ'.part (D i), (hpart' i).1, (hpart' i).2.1, by
      rw [(hpart' i).2.2, hPf, bd_map (hfin _), ← eδ i]
      unfold edgeUnion
      rw [Finset.set_biUnion_finset_image]; rfl⟩
  -- the levels of the points of a wall
  have hlev : ∀ i, ∀ x ∈ ⋃ e ∈ C i, wall d e.1 e.2 τ, ∃ e ∈ C i, ∃ t s : ℝ, 0 ≤ t ∧ t ≤ 1 ∧ 0 ≤ s ∧ s ≤ τ ∧ φ x = c + s ∧
      x = e.1 + t • (e.2 - e.1) + s • ((1 - t) • d e.1 + t • d e.2) := fun i x hx => by
    obtain ⟨e, he, t, s, t0, t1, s0, s1, rfl⟩ := Set.mem_iUnion₂.1 hx
    exact ⟨e, he, t, s, t0, t1, s0, s1, H.level_wall (hCR i he) t s, rfl⟩
  have hopenconv : ∀ i, ∀ e ∈ C i, Convex ℝ (wall d e.1 e.2 τ ∩ {x | c < φ x ∧ φ x < c + τ}) := fun i e he => by
    rw [← hδ₃ τ hτ0 (hτ.trans_le i3) ⟨e, hCR i he⟩]
    exact (convex_convexHull ℝ _).inter ((convex_halfSpace_gt φ.isLinear c).inter (convex_halfSpace_lt φ.isLinear (c + τ)))
  have hopeneq : ∀ i, {x ∈ ⋃ e ∈ C i, wall d e.1 e.2 τ | c < φ x ∧ φ x < c + τ} =
      ⋃ e ∈ C i, wall d e.1 e.2 τ ∩ {x | c < φ x ∧ φ x < c + τ} := fun i => by
    ext x
    simp only [Set.mem_setOf_eq, Set.mem_iUnion, Set.mem_inter_iff, exists_prop]
    exact ⟨fun ⟨⟨e, he, h⟩, h'⟩ => ⟨e, he, h, h'⟩, fun ⟨e, he, h, h'⟩ => ⟨⟨e, he, h⟩, h'⟩⟩
  -- the points between the levels are dense in a wall
  have hdens : ∀ e ∈ R, ∀ x ∈ wall d e.1 e.2 τ, x ∈ closure (wall d e.1 e.2 τ ∩ {x | c < φ x ∧ φ x < c + τ}) := by
    rintro e he x ⟨t, s, t0, t1, s0, s1, rfl⟩
    have hc : ContinuousOn (fun s : ℝ => e.1 + t • (e.2 - e.1) + s • ((1 - t) • d e.1 + t • d e.2)) (closure (Set.Ioo 0 τ)) := by fun_prop
    refine hc.image_closure.trans (closure_mono ?_) ⟨s, by rw [closure_Ioo hτ0.ne]; exact ⟨s0, s1⟩, rfl⟩
    rintro _ ⟨r, ⟨r0, r1⟩, rfl⟩
    refine ⟨⟨t, r, t0, t1, r0.le, r1.le, rfl⟩, ?_⟩
    change c < φ _ ∧ φ _ < c + τ
    rw [H.level_wall he]; constructor <;> linarith
  refine ⟨ι, inferInstance, fun i => area ℝ Δ.P (D i), fun i => area ℝ Δ'.P (D i), fun i => ⋃ e ∈ C i, wall d e.1 e.2 τ,
    fun i => edgeUnion ℝ (C i), fun i => ⋃ e ∈ C i, segment ℝ (f e.1) (f e.2), ⟨hdr, hdL, hdU, fun i => ?_, fun i => ?_,
      fun i => ?_, fun i j hij => ?_, fun i j => ?_, fun i => ?_, fun x hx h5 h6 => ?_, fun x => ?_, fun x => ?_⟩, fun x hx hxl => ?_⟩
  · exact Set.Finite.isClosed_biUnion (Finset.finite_toSet _) fun e _ => isClosed_wall _ _ _ _
  · rw [hopeneq i]
    refine isPreconnected_biUnion_loop (hC i) (fun e he => (hopenconv i e he).isPreconnected) fun a v w h h' => ?_
    refine ⟨v + (τ / 2) • d v, ⟨⟨1, τ / 2, zero_le_one, le_rfl, by linarith, by linarith, by module⟩, ?_⟩,
      ⟨0, τ / 2, le_rfl, zero_le_one, by linarith, by linarith, by module⟩, ?_⟩ <;>
    · change c < φ _ ∧ φ _ < c + τ
      rw [map_add, map_smul, H.d1, (H.edge (hCR i h')).1, smul_eq_mul]; constructor <;> linarith
  · intro x hx
    obtain ⟨e, he, hx⟩ := Set.mem_iUnion₂.1 hx
    rw [hopeneq i]
    have h7 : wall d e.1 e.2 τ ∩ {x | c < φ x ∧ φ x < c + τ} ⊆ ⋃ e ∈ C i, wall d e.1 e.2 τ ∩ {x | c < φ x ∧ φ x < c + τ} :=
      fun y hy => Set.mem_iUnion₂.2 ⟨e, he, hy⟩
    exact closure_mono h7 (hdens e (hCR i he) x hx)
  · rw [Set.disjoint_left]
    intro x hx hx'
    obtain ⟨⟨a, a'⟩, he, t, s, t0, t1, s0, s1, l1, e1⟩ := hlev i x hx
    obtain ⟨⟨v, v'⟩, he', t', s', t0', t1', s0', s1', l2, e2⟩ := hlev j x hx'
    obtain rfl : s = s' := by linarith
    obtain ⟨-, Δs, hPs, -, hs⟩ := hδ₂ s s0 (by linarith)
    have mem : ∀ {a a'}, (a, a') ∈ R → ∃ t, a + s • d a ∈ Set.range (Δs.P t) ∧ a' + s • d a' ∈ Set.range (Δs.P t) := fun h => by
      obtain ⟨u, -, k, hk⟩ := mem_dirs.1 (H.mesh_edge M h).1
      obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 hk
      exact ⟨u, ⟨k, by rw [hPs]⟩, ⟨k + 1, by rw [hPs]⟩⟩
    have vt : ∀ {a a'}, (a, a') ∈ R → (∃ u k, Δ.P u k = a) ∧ ∃ u k, Δ.P u k = a' := fun h => by
      obtain ⟨u, -, k, hk⟩ := mem_dirs.1 (H.mesh_edge M h).1
      obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 hk
      exact ⟨⟨u, k, rfl⟩, u, k + 1, rfl⟩
    have ne : ∀ {p q}, p ∈ (C i).image Prod.fst → q ∈ (C j).image Prod.fst → (∃ u k, Δ.P u k = p) → (∃ u k, Δ.P u k = q) →
        p + s • d p ≠ q + s • d q := by
      rintro _ _ hp hq ⟨u, k, rfl⟩ ⟨u', k', rfl⟩ h
      have := hs u k u' k' (by rw [hPs]; exact h)
      exact disjoint_left.1 (hdis i j hij) hp (this ▸ hq)
    have m1 : x ∈ segment ℝ (a + s • d a) (a' + s • d a') := by
      rw [segment_eq_image']; exact ⟨t, ⟨t0, t1⟩, by rw [e1]; module⟩
    have m2 : x ∈ segment ℝ (v + s • d v) (v' + s • d v') := by
      rw [segment_eq_image']; exact ⟨t', ⟨t0', t1'⟩, by rw [e2]; module⟩
    refine Set.disjoint_left.1 (Δs.disjoint_edges (mem (hCR i he)) (mem (hCR j he')) ?_) m1 m2
    rw [Set.eq_empty_iff_forall_notMem]
    obtain ⟨v1, v2⟩ := vt (hCR i he)
    obtain ⟨w1, w2⟩ := vt (hCR j he')
    rintro z ⟨rfl | rfl, h | h⟩
    exacts [ne (hends he).1 (hends he').1 v1 w1 h, ne (hends he).1 (hends he').2 v1 w2 h,
      ne (hends he).2 (hends he').1 v2 w1 h, ne (hends he).2 (hends he').2 v2 w2 h]
  · have hU : ∀ i, area ℝ Δ'.P (D i) = K '' area ℝ Δ.P (D i) := fun i => by
      unfold area; simp only [Set.image_iUnion, hK]
    rw [hU, hU]
    exact Set.image_subset_image_iff K.injective
  · exact Set.iUnion₂_subset fun e he => hWA e (hCR i he) τ hτ
  · obtain ⟨e, he, h⟩ := hAW x hx τ hτ h5 h6.le
    obtain ⟨i, hi⟩ := hloop e he
    exact ⟨i, Set.mem_iUnion₂.2 ⟨e, hi, h⟩⟩
  · rw [← H.mem_rim_iff]
    constructor
    · rintro ⟨i, h⟩
      obtain ⟨e, he, h⟩ := Set.mem_iUnion₂.1 h
      exact ⟨e, hCR i he, h⟩
    · rintro ⟨e, he, h⟩
      obtain ⟨i, hi⟩ := hloop e he
      exact ⟨i, Set.mem_iUnion₂.2 ⟨e, hi, h⟩⟩
  · constructor
    · rintro ⟨i, h⟩
      obtain ⟨e, he, h⟩ := Set.mem_iUnion₂.1 h
      rw [segment_eq_image'] at h
      obtain ⟨t, ⟨t0, t1⟩, rfl⟩ := h
      dsimp only
      have e1 : f e.1 + t • (f e.2 - f e.1) = e.1 + t • (e.2 - e.1) + τ • ((1 - t) • d e.1 + t • d e.2) := by simp only [f]; module
      rw [e1]
      refine ⟨H.level_wall (hCR i he) _ _, ?_⟩
      refine closure_mono ?_ (hdens e (hCR i he) _ ⟨t, τ, t0, t1, hτ0.le, le_rfl, rfl⟩)
      exact fun y hy => ⟨hWA e (hCR i he) τ hτ hy.1, hy.2.2⟩
    · rintro ⟨hx, hcl⟩
      have hxA : x ∈ A := (closure_minimal (fun y hy => hy.1) (isClosed_area Q univ)) hcl
      obtain ⟨e, he, t, s, t0, t1, s0, s1, h⟩ := hAW x hxA τ hτ (by linarith) hx.le
      obtain ⟨i, hi⟩ := hloop e he
      have : s = τ := by
        have := H.level_wall he t s
        rw [← h, hx] at this; linarith
      subst this
      refine ⟨i, Set.mem_iUnion₂.2 ⟨e, hi, ?_⟩⟩
      rw [segment_eq_image']
      exact ⟨t, ⟨t0, t1⟩, by simp only [f]; rw [h]; module⟩
  · obtain ⟨e, he, t, s, t0, t1, s0, s1, h⟩ := hAW x hx τ hτ (by linarith) hxl.le
    have : s = τ := by
      have := H.level_wall he t s
      rw [← h, hxl] at this; linarith
    subst this
    refine ⟨⟨hxl, ?_⟩, hxl, ?_⟩
    · refine closure_mono ?_ (hdens e he _ ⟨t, s, t0, t1, hτ0.le, le_rfl, h⟩)
      exact fun y hy => ⟨hWA e he s hτ hy.1, hy.2.2⟩
    · have hc : ContinuousOn (fun s : ℝ => e.1 + t • (e.2 - e.1) + s • ((1 - t) • d e.1 + t • d e.2)) (closure (Set.Ioo s δ₀)) := by fun_prop
      refine hc.image_closure.trans (closure_mono ?_) ⟨s, by rw [closure_Ioo hτ.ne]; exact ⟨le_rfl, hτ.le⟩, h.symm⟩
      rintro _ ⟨r, ⟨r0, r1⟩, rfl⟩
      refine ⟨hWA e he r r1 ⟨t, r, t0, t1, by linarith, le_rfl, rfl⟩, ?_⟩
      change c + s < φ _
      rw [H.level_wall he]; linarith

end Above

end QOU.MathlibExt.PL
