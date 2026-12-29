/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.PlaneMesh
import BraidKnotOctonion.Topology.PL.Seifert.Fans

set_option autoImplicit false

/-!
# A plane region that contains the section of a surface

* `Mesh Q Δ φ c` : `Δ` is a triangulated disc in the plane `φ = c`, and the part of each triangle of `Q` in the plane is a face of a
  triangle of `Δ`,
* `exists_mesh` : **after a subdivision each surface without vertices in the plane has such a disc.**

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Finset Shelling

/-- **A triangulated disc in a plane that contains the section of the triangles `Q`.** -/
structure Mesh {S T : Type} [Fintype S] [Fintype T] (Q : Triangles S) (Δ : Triangles T) (φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (c : ℝ) : Prop where
  level : ∀ t k, φ (Δ.P t k) = c
  conn : Conn Δ.P univ
  loop : IsLoop (bd Δ.P univ)
  euler : eul Δ.P univ = 2
  fan : ∀ v, FanOn Δ.P univ v
  face : ∀ s, {x ∈ Set.range (Q.P s) | φ x = c}.Nonempty → ∃ u, {x ∈ Set.range (Q.P s) | φ x = c} ⊆ Set.range (Δ.P u)
  edge : ∀ a b, (a, b) ∈ dirs Q.P univ → φ a = c → φ b = c → (a, b) ∈ dirs Δ.P univ ∧ (b, a) ∈ dirs Δ.P univ

namespace SeifertSurface

variable {L : PolygonalLink ℝ (Fin 3 → ℝ)} (S : SeifertSurface L)

/-- The triangles of a surface form one fan at each vertex. -/
lemma fanOn_univ (v : S.V) : FanOn S.tri univ v := by
  rintro Y - ⟨t, ht, hk⟩ hcl u - hu
  have h := S.fan v t u hk hu
  induction h with
  | refl => exact ht
  | tail _ h2 ih => exact hcl _ (ih h2.choose_spec.2.1) _ (mem_univ _) h2

lemma fanOn_triangles (v : Fin 3 → ℝ) : FanOn S.triangles.P univ v :=
  fanOn_map (tri := S.tri) (f := S.pos) (fun _ _ _ _ h => S.pos_injective h) S.fanOn_univ v

lemma conn_triangles (h : S.Connected) : Conn S.triangles.P univ := conn_map (f := S.pos) h.conn

lemma bd_triangles : (bd S.triangles.P univ : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))) = L.dedges := by
  rw [S.dedges_eq_image, ← coe_image]
  exact congrArg _ (bd_map (tri := S.tri) (f := S.pos) (fun _ _ _ _ h => S.pos_injective h))

lemma eul_triangles : eul S.triangles.P univ = 2 * S.euler := by
  rw [← S.eul_univ]; exact eul_map (tri := S.tri) (f := S.pos) (fun _ _ _ _ h => S.pos_injective h)

lemma range_pos {x : Fin 3 → ℝ} : x ∈ Set.range S.pos ↔ ∃ t k, S.triangles.P t k = x := by
  constructor
  · rintro ⟨v, rfl⟩
    obtain ⟨t, k, rfl⟩ := S.used v; exact ⟨t, k, rfl⟩
  · rintro ⟨t, k, rfl⟩; exact ⟨_, rfl⟩

lemma mem_pdir {a b : Fin 3 → ℝ} : (a, b) ∈ S.pdir ↔ (a, b) ∈ dirs S.triangles.P univ := by
  rw [mem_dirs]
  exact ⟨fun ⟨t, k, h⟩ => ⟨t, mem_univ _, k, h.symm⟩, fun ⟨t, _, k, h⟩ => ⟨t, k, h.symm⟩⟩

end SeifertSurface

open SeifertSurface

/-- A triangle inside a triangle without vertices in a plane does not lie in the plane. -/
lemma not_level {p q : Fin 3 → Fin 3 → ℝ} (hq : Frame ℝ (q 0) (q 1) (q 2)) {φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} {c : ℝ}
    (hp : φ (p 0) ≠ c) (h : ∀ k, q k ∈ convexHull ℝ (Set.range p)) : ∃ k, φ (q k) ≠ c := by
  by_contra hcon
  push_neg at hcon
  have e1 : Set.range p = p '' (univ : Finset (Fin 3)) := by rw [coe_univ, Set.image_univ]
  simp only [e1] at h
  choose w hw e using fun k => mem_hull_iff.1 (h k)
  have hs : ∀ k, w k 0 = 1 - w k 1 - w k 2 := fun k => by have := (hw k).2.1; rw [Fin.sum_univ_three] at this; linarith
  have e : ∀ k, q k = p 0 + (w k 1 • (p 1 - p 0) + w k 2 • (p 2 - p 0)) := fun k => by
    rw [← e k]; unfold realize; rw [Fin.sum_univ_three, hs]; module
  set A := φ (p 1) - φ (p 0) with hA
  set B := φ (p 2) - φ (p 0) with hB
  have hl : ∀ k, w k 1 * A + w k 2 * B = c - φ (p 0) := fun k => by
    have := hcon k
    rw [e, map_add, map_add, map_smul, map_smul, map_sub, map_sub, smul_eq_mul, smul_eq_mul] at this; linarith
  -- the differences of the weights lie on one line
  have hd : ∀ k, (w k 1 - w 0 1) * A + (w k 2 - w 0 2) * B = 0 := fun k => by have := hl k; have := hl 0; linarith
  have hAB : A ≠ 0 ∨ B ≠ 0 := by
    by_contra h0
    push_neg at h0
    have := hl 0
    rw [h0.1, h0.2, mul_zero, mul_zero, add_zero, eq_comm, sub_eq_zero] at this
    exact hp this.symm
  have hz : ∀ s t : ℝ, s * (w 1 1 - w 0 1) + t * (w 2 1 - w 0 1) = 0 → s * (w 1 2 - w 0 2) + t * (w 2 2 - w 0 2) = 0 → s = 0 ∧ t = 0 := fun s t h1 h2 => by
    refine hq s t ?_
    rw [e 0, e 1, e 2]
    calc _ = (s * (w 1 1 - w 0 1) + t * (w 2 1 - w 0 1)) • (p 1 - p 0) + (s * (w 1 2 - w 0 2) + t * (w 2 2 - w 0 2)) • (p 2 - p 0) := by module
      _ = 0 := by rw [h1, h2, zero_smul, zero_smul, add_zero]
  have h1 := hd 1
  have h2 := hd 2
  have key : (w 1 1 - w 0 1) * (w 2 2 - w 0 2) - (w 2 1 - w 0 1) * (w 1 2 - w 0 2) = 0 := by
    rcases hAB with h | h
    · refine (mul_eq_zero.1 (?_ : _ * A = 0)).resolve_right h; linear_combination (w 2 2 - w 0 2) * h1 - (w 1 2 - w 0 2) * h2
    · refine (mul_eq_zero.1 (?_ : _ * B = 0)).resolve_right h; linear_combination (w 1 1 - w 0 1) * h2 - (w 2 1 - w 0 1) * h1
  obtain ⟨g1, g2⟩ := hz (w 2 1 - w 0 1) (-(w 1 1 - w 0 1)) (by ring) (by linear_combination -key)
  obtain ⟨g3, g4⟩ := hz (w 2 2 - w 0 2) (-(w 1 2 - w 0 2)) (by linear_combination key) (by ring)
  have := hz 1 0 (by rw [neg_eq_zero.1 g2]; ring) (by rw [neg_eq_zero.1 g4]; ring)
  exact one_ne_zero this.1

/-- **A triangulated disc in a plane that contains the vertices of the triangles `Q` in the plane, and their edges in the
plane if the triangle is not in the plane.** -/
structure LevelMesh {S T : Type} [Fintype S] [Fintype T] (Q : Triangles S) (Δ : Triangles T) (φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (c : ℝ) : Prop where
  level : ∀ t k, φ (Δ.P t k) = c
  conn : Conn Δ.P univ
  loop : IsLoop (bd Δ.P univ)
  euler : eul Δ.P univ = 2
  fan : ∀ v, FanOn Δ.P univ v
  vert : ∀ z, (∃ t k, Q.P t k = z) → φ z = c → ∃ t k, Δ.P t k = z
  edge : ∀ t k, (∃ n, φ (Q.P t n) ≠ c) → φ (Q.P t k) = c → φ (Q.P t (k + 1)) = c →
    (Q.P t k, Q.P t (k + 1)) ∈ dirs Δ.P univ ∧ (Q.P t (k + 1), Q.P t k) ∈ dirs Δ.P univ

/-- **After a subdivision the section of a surface is a part of a triangulated disc in the plane.** The surface may have
triangles in the plane. The mesh contains the edges in the plane of all other triangles. -/
theorem exists_levelMesh {L : PolygonalLink ℝ (Fin 3 → ℝ)} (S : SeifertSurface L) (hs : S.Simple) {φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} {c : ℝ}
    {e : Fin 3 → ℝ} (he : φ e = 1) :
    ∃ (L' : PolygonalLink ℝ (Fin 3 → ℝ)) (S' : SeifertSurface L') (M : PolygonalLink ℝ (Fin 3 → ℝ)) (D : SeifertSurface M),
      Refined S S' ∧ S'.OneSide φ c ∧ LevelMesh S'.triangles D.triangles φ c := by
  -- the surface with its triangles on one side
  obtain ⟨L₁, S₁, r₁, o₁, -⟩ := exists_oneSide φ c S hs
  set Z := {x ∈ Set.range S₁.pos | φ x = c} with hZ
  have hZf : Z.Finite := (Set.finite_range _).subset fun x h => h.1
  obtain ⟨p, hp, hpc, hpZ⟩ := exists_bigTriangle he hZf fun z hz => hz.2
  obtain ⟨M₀, D₀, d1, d2, d3, d4, d5, t₀, d6⟩ := exists_triangleDisc hp
  have hs₀ : D₀.Simple := d3.simple (by rw [d1]; exact ⟨_, Or.inl rfl⟩)
  -- the lines through two points
  set Y := Z ∪ Set.range p with hY
  have hYf : Y.Finite := hZf.union (Set.finite_range _)
  have hYc : ∀ y ∈ Y, φ y = c := by
    rintro y (h | ⟨k, rfl⟩)
    exacts [h.2, hpc k]
  have hYY : (Y ×ˢ Y).Finite := hYf.prod hYf
  have hline : ∀ x : (Fin 3 → ℝ) × (Fin 3 → ℝ), ∃ ψ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ, x ∈ Y ×ˢ Y → x.1 ≠ x.2 →
      ψ x.2 = ψ x.1 ∧ ∀ y, φ y = c → ψ y = ψ x.1 → ∃ r, y = pt x.1 x.2 r := fun x => by
    by_cases h : x ∈ Y ×ˢ Y ∧ x.1 ≠ x.2
    · obtain ⟨ψ, h1, h2⟩ := exists_line he h.2 (hYc _ h.1.1) (hYc _ h.1.2)
      exact ⟨ψ, fun _ _ => ⟨h1, h2⟩⟩
    · exact ⟨0, fun h1 h2 => (h ⟨h1, h2⟩).elim⟩
  choose ψ hψ using hline
  obtain ⟨M₁, D₁, e₁, f₁⟩ := exists_oneSides (hYY.toFinset.toList.map fun x => (ψ x, ψ x x.1)) D₀ hs₀
  replace f₁ : ∀ x ∈ Y ×ˢ Y, D₁.OneSide (ψ x) (ψ x x.1) := fun x hx =>
    f₁ _ (List.mem_map.2 ⟨x, Finset.mem_toList.2 (hYY.mem_toFinset.2 hx), rfl⟩)
  -- the vertices of the disc on the surface, and those of the surface on the disc
  obtain ⟨L₂, S₂, r₂, o₂, g₂⟩ := exists_vertices (Set.finite_range D₁.pos) S₁ r₁.simple
  obtain ⟨M₂, D₂, e₂, f₂, k₂⟩ := exists_vertices (Z := {x ∈ Set.range S₂.pos | φ x = c}) ((Set.finite_range _).subset fun x h => h.1) D₁ e₁.simple
  have eR := e₁.trans e₂
  have rR := r₁.trans r₂
  have side : S₂.OneSide φ c := o₁.refined r₂
  have hD : ∀ t k, D₂.triangles.P t k ∈ convexHull ℝ (Set.range p) := fun t k => by
    obtain ⟨j, hj⟩ := eR.hull t
    refine convexHull_mono ?_ (hj k)
    rintro _ ⟨l, rfl⟩; rw [← d5]; exact ⟨_, rfl⟩
  have hDc : ∀ t k, φ (D₂.triangles.P t k) = c := fun t k => by
    have : convexHull ℝ (Set.range p) ⊆ {x | φ x = c} := convexHull_min (by rintro _ ⟨k, rfl⟩; exact hpc k) (convex_hyperplane φ.isLinear c)
    exact this (hD t k)
  have hk : M₂.k = 1 := eR.delta.card_eq.symm.trans d2
  have hcov : ∀ z ∈ convexHull ℝ (Set.range p), ∃ t, z ∈ convexHull ℝ (Set.range (D₂.triangles.P t)) := fun z hz =>
    eR.cover t₀ z (by simp only [d6]; exact hz)
  -- the points of the surface in the plane
  have hin : ∀ j x, x ∈ convexHull ℝ (Set.range (S₁.triangles.P j)) → φ x = c → x ∈ convexHull ℝ {y ∈ Set.range (S₁.triangles.P j) | φ y = c} := fun j x hx h => by
    rcases o₁ j with g | g
    · exact mem_hull_plane (by rintro _ ⟨k, rfl⟩; exact g k) hx h.ge
    · have := mem_hull_plane (φ := -φ) (c := -c) (A := Set.range (S₁.triangles.P j)) (by rintro _ ⟨k, rfl⟩; have h' : c ≤ φ (S₁.triangles.P j k) := g k; simpa using h') hx (by simp [h])
      simpa using this
  have hinZ : ∀ x ∈ Set.range S₂.pos, φ x = c → x ∈ convexHull ℝ Z := fun x hx h => by
    obtain ⟨t, k, rfl⟩ := S₂.range_pos.1 hx
    obtain ⟨j, hj⟩ := r₂.hull t
    refine convexHull_mono ?_ (hin j _ (hj k) h)
    rintro _ ⟨⟨l, rfl⟩, g⟩; exact ⟨⟨_, rfl⟩, g⟩
  -- a vertex of the surface in the plane is a vertex of the disc
  have hon : ∀ {z : Fin 3 → ℝ}, z ∈ Set.range S₂.pos → φ z = c → ∀ x ∈ Y ×ˢ Y, x.1 ≠ x.2 → ψ x z = ψ x x.1 → ∃ t k, D₂.triangles.P t k = z := by
    intro z hz hzc x hx hne h
    obtain ⟨h1, h2⟩ := hψ x hx hne
    obtain ⟨r, hr⟩ := h2 z hzc h
    -- the line through `z` in the direction of the line
    have h3 : ∀ y, φ y = c → ψ x y = ψ x z → ∃ s, y = pt z (z + (x.2 - x.1)) s := fun y hy hy' => by
      obtain ⟨s, hs⟩ := h2 y hy (hy'.trans h)
      exact ⟨s - r, by rw [hs, hr]; unfold pt; module⟩
    refine D₂.triangles.vertex_of_line hDc h3 (by rw [h]; exact (f₁ x hx).refined e₂) (fun t k => f₂ (D₂.triangles.P t k, D₂.triangles.P t (k + 1)) ⟨t, k, rfl⟩ z ⟨hz, hzc⟩)
      (hcov z (hpZ z (hinZ z hz hzc)).1)
  have hver : ∀ z ∈ Set.range S₂.pos, φ z = c → ∃ t k, D₂.triangles.P t k = z := fun z hz hzc => by
    rcases g₂ hz with h | h
    · have hzZ : z ∈ Z := ⟨h, hzc⟩
      obtain ⟨k, hk⟩ : ∃ k, z ≠ p k := by
        by_contra hcon
        push_neg at hcon
        exact (ne_of_frame hp).1 ((hcon 0).symm.trans (hcon 1))
      exact hon hz hzc (z, p k) ⟨Or.inl hzZ, Or.inr ⟨k, rfl⟩⟩ hk rfl
    · exact D₂.range_pos.1 (e₂.range h)
  -- an edge of the surface in the plane is an edge of the disc
  have hedge : ∀ t k, (∃ n, φ (S₂.triangles.P t n) ≠ c) → φ (S₂.triangles.P t k) = c → φ (S₂.triangles.P t (k + 1)) = c →
      (S₂.triangles.P t k, S₂.triangles.P t (k + 1)) ∈ dirs D₂.triangles.P univ ∧
        (S₂.triangles.P t (k + 1), S₂.triangles.P t k) ∈ dirs D₂.triangles.P univ := by
    intro t k hflat ha hb
    have hne : S₂.triangles.P t k ≠ S₂.triangles.P t (k + 1) := fun h => absurd (S₂.triangles.injective t h) ((by decide : ∀ k : Fin 3, k ≠ k + 1) k)
    obtain ⟨j, hj⟩ := r₂.hull t
    obtain ⟨n, hn⟩ : ∃ n, φ (S₁.triangles.P j n) ≠ c := by
      by_contra hcon
      push_neg at hcon
      obtain ⟨m, hm⟩ := hflat
      exact hm (convexHull_min (t := {y | φ y = c}) (by rintro _ ⟨l, rfl⟩; exact hcon l) (convex_hyperplane φ.isLinear c) (hj m))
    have g1 := hin j _ (hj k) ha
    have g2 := hin j _ (hj (k + 1)) hb
    have sub : {y ∈ Set.range (S₁.triangles.P j) | φ y = c} ⊆ {S₁.triangles.P j (n + 1), S₁.triangles.P j (n + 1 + 1)} := by
      rintro _ ⟨⟨l, rfl⟩, h⟩
      rcases (by decide : ∀ n k : Fin 3, k = n ∨ k = n + 1 ∨ k = n + 1 + 1) n l with rfl | rfl | rfl
      exacts [(hn h).elim, Or.inl rfl, Or.inr rfl]
    -- both ends of the edge are in the plane
    obtain ⟨x, hx, hxne, m1, m2⟩ : ∃ x ∈ Y ×ˢ Y, x.1 ≠ x.2 ∧ ψ x (S₂.triangles.P t k) = ψ x x.1 ∧ ψ x (S₂.triangles.P t (k + 1)) = ψ x x.1 := by
      have single : ∀ q : Fin 3 → ℝ, {y ∈ Set.range (S₁.triangles.P j) | φ y = c} ⊆ {q} → False := fun q h => by
        have g1 := convexHull_mono h g1
        have g2 := convexHull_mono h g2
        rw [convexHull_singleton] at g1 g2
        exact hne (g1.trans g2.symm)
      have h1 : φ (S₁.triangles.P j (n + 1)) = c := by
        by_contra hcon
        refine single (S₁.triangles.P j (n + 1 + 1)) fun y hy => (sub hy).resolve_left fun h => hcon (h ▸ hy.2)
      have h2 : φ (S₁.triangles.P j (n + 1 + 1)) = c := by
        by_contra hcon
        refine single (S₁.triangles.P j (n + 1)) fun y hy => (sub hy).resolve_right fun h => hcon ((Set.mem_singleton_iff.1 h) ▸ hy.2)
      have hx : (S₁.triangles.P j (n + 1), S₁.triangles.P j (n + 1 + 1)) ∈ Y ×ˢ Y := ⟨Or.inl ⟨⟨_, rfl⟩, h1⟩, Or.inl ⟨⟨_, rfl⟩, h2⟩⟩
      have hxne : S₁.triangles.P j (n + 1) ≠ S₁.triangles.P j (n + 1 + 1) := fun h => absurd (S₁.triangles.injective j h) ((by decide : ∀ k : Fin 3, k + 1 ≠ k + 1 + 1) n)
      obtain ⟨h3, -⟩ := hψ _ hx hxne
      have hc : convexHull ℝ {y ∈ Set.range (S₁.triangles.P j) | φ y = c} ⊆
          {y | ψ (S₁.triangles.P j (n + 1), S₁.triangles.P j (n + 1 + 1)) y = ψ (S₁.triangles.P j (n + 1), S₁.triangles.P j (n + 1 + 1)) (S₁.triangles.P j (n + 1))} := by
        refine convexHull_min (fun y hy => ?_) (convex_hyperplane (LinearMap.isLinear _) _)
        rcases sub hy with rfl | rfl
        exacts [rfl, h3]
      exact ⟨_, hx, hxne, hc g1, hc g2⟩
    obtain ⟨-, h2⟩ := hψ x hx hxne
    set a := S₂.triangles.P t k
    set b := S₂.triangles.P t (k + 1)
    have va : a ∈ Set.range S₂.pos := ⟨_, rfl⟩
    have vb : b ∈ Set.range S₂.pos := ⟨_, rfl⟩
    -- the line through `a` and `b`
    have h3 : ∀ y, φ y = c → ψ x y = ψ x a → ∃ s, y = pt a b s := fun y hy hy' => by
      obtain ⟨r, hr⟩ := h2 a ha m1
      obtain ⟨s, hs⟩ := h2 b hb m2
      obtain ⟨q, hq⟩ := h2 y hy (hy'.trans m1)
      have hrs : s - r ≠ 0 := fun h => hne (by change a = b; rw [hr, hs, sub_eq_zero.1 h])
      have e3 : (q - r) / (s - r) * (s - r) = q - r := div_mul_cancel₀ _ hrs
      refine ⟨(q - r) / (s - r), ?_⟩
      have : pt a b ((q - r) / (s - r)) = pt x.1 x.2 (r + (q - r) / (s - r) * (s - r)) := by rw [hr, hs]; unfold pt; module
      rw [this, e3, hq]; congr 1; ring
    have hmid : pt a b (1 / 2) ∈ convexHull ℝ Z := by
      have : pt a b (1 / 2) = (1 / 2 : ℝ) • a + (1 / 2 : ℝ) • b := by unfold pt; module
      rw [this]
      exact convex_convexHull ℝ _ (hinZ a va ha) (hinZ b vb hb) (by norm_num) (by norm_num) (by norm_num)
    -- no vertex of the disc is inside the edge
    have hno : ∀ u l, D₂.triangles.P u l ∉ openSegment ℝ a b := by
      intro u l
      rcases k₂ ⟨D₂.tri u l, rfl⟩ with h | ⟨h, -⟩
      · exact o₂ (a, b) ⟨t, k, rfl⟩ _ h
      · obtain ⟨u', l', h⟩ := S₂.range_pos.1 h
        change D₂.pos (D₂.tri u l) ∉ _
        rw [← h]; exact S₂.triangles.vertex_notMem_openSegment u' t l' k
    obtain ⟨u, l, h4⟩ := D₂.triangles.edge_mem he hDc hne (hver a va ha) (hver b vb hb) (m2.trans m1.symm) h3 (by rw [m1]; exact (f₁ x hx).refined e₂) hno
      (hcov _ (hpZ _ hmid).1)
    -- the edge is not in the boundary of the disc
    have hbd : ∀ a b, a ∈ convexHull ℝ Z → (a, b) ∈ dirs D₂.triangles.P univ → (b, a) ∈ dirs D₂.triangles.P univ := fun a b ha hab => by
      by_contra hcon
      have h5 : (a, b) ∈ M₂.dedges := by rw [← D₂.bd_triangles]; exact mem_coe.2 (mem_bd.2 ⟨hab, hcon⟩)
      obtain ⟨a', b', h6, τ, τ', h7, h8, h9, h10, -⟩ := eR.sub.edge _ h5
      obtain ⟨-, h11⟩ := hpZ a ha
      have hseg : a ∈ segment ℝ a' b' := by
        rw [show a = pt a' b' τ from h10]
        exact ⟨1 - τ, τ, by linarith, h7, by ring, by unfold pt; module⟩
      rw [d1] at h6
      rcases h6 with h6 | h6 | h6 <;> obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 h6
      exacts [h11 0 hseg, h11 1 hseg, h11 2 hseg]
    have hd : (D₂.triangles.P u l, D₂.triangles.P u (l + 1)) ∈ dirs D₂.triangles.P univ := mem_dirs.2 ⟨u, mem_univ _, l, rfl⟩
    rcases h4 with ⟨h4, h5⟩ | ⟨h4, h5⟩ <;> rw [h4, h5] at hd
    · exact ⟨hd, hbd _ _ (hinZ a va ha) hd⟩
    · exact ⟨hbd _ _ (hinZ b vb hb) hd, hd⟩
  exact ⟨L₂, S₂, M₂, D₂, rR, side, hDc, D₂.conn_triangles (eR.conn d3), isLoop_of_knot hk D₂.bd_triangles,
    by rw [D₂.eul_triangles, eR.euler, d4]; norm_num, D₂.fanOn_triangles, fun z ⟨t, k, h⟩ hz => hver z (S₂.range_pos.2 ⟨t, k, h⟩) hz, hedge⟩

/-- **After a subdivision the section of a surface is a part of a triangulated disc in the plane.** -/
theorem exists_mesh {L : PolygonalLink ℝ (Fin 3 → ℝ)} (S : SeifertSurface L) (hs : S.Simple) {φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} {c : ℝ} {e : Fin 3 → ℝ}
    (he : φ e = 1) (hc : ∀ v, φ (S.pos v) ≠ c) :
    ∃ (L' : PolygonalLink ℝ (Fin 3 → ℝ)) (S' : SeifertSurface L') (M : PolygonalLink ℝ (Fin 3 → ℝ)) (D : SeifertSurface M),
      Refined S S' ∧ S'.OneSide φ c ∧ Mesh S'.triangles D.triangles φ c := by
  obtain ⟨L₂, S₂, M₂, D₂, rR, side, m⟩ := exists_levelMesh S hs (c := c) he
  have hver := m.vert
  have hedge : ∀ a b, (a, b) ∈ dirs S₂.triangles.P univ → φ a = c → φ b = c → (a, b) ∈ dirs D₂.triangles.P univ ∧ (b, a) ∈ dirs D₂.triangles.P univ := by
    intro a b hab ha hb
    obtain ⟨t, -, k, h⟩ := mem_dirs.1 hab
    obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 h
    obtain ⟨i, hi⟩ := rR.hull t
    exact m.edge t k (not_level (p := S.triangles.P i) (S₂.triangles.frame t) (hc _) hi) ha hb
  refine ⟨L₂, S₂, M₂, D₂, rR, side, m.level, m.conn, m.loop, m.euler, m.fan, fun s hne => ?_, hedge⟩
  obtain ⟨n, hn⟩ : ∃ n, φ (S₂.triangles.P s n) ≠ c := by
    obtain ⟨i, hi⟩ := rR.hull s
    exact not_level (p := S.triangles.P i) (S₂.triangles.frame s) (hc _) hi
  have sub : ∀ l, φ (S₂.triangles.P s l) = c → l = n + 1 ∨ l = n + 1 + 1 := fun l h => by
    rcases (by decide : ∀ n k : Fin 3, k = n ∨ k = n + 1 ∨ k = n + 1 + 1) n l with rfl | h | h
    exacts [(hn h).elim, Or.inl h, Or.inr h]
  by_cases hb : φ (S₂.triangles.P s (n + 1)) = c ∧ φ (S₂.triangles.P s (n + 1 + 1)) = c
  · obtain ⟨u, -, l, h⟩ := mem_dirs.1 (hedge _ _ (mem_dirs.2 ⟨s, mem_univ _, n + 1, rfl⟩) hb.1 hb.2).1
    obtain ⟨h1, h2⟩ := Prod.ext_iff.1 h
    refine ⟨u, ?_⟩
    rintro _ ⟨⟨l', rfl⟩, h'⟩
    rcases sub l' h' with rfl | rfl
    exacts [⟨_, h1⟩, ⟨_, h2⟩]
  · obtain ⟨_, ⟨l, rfl⟩, hl⟩ := hne
    obtain ⟨u, m, hu⟩ := hver _ ⟨_, _, rfl⟩ hl
    refine ⟨u, ?_⟩
    rintro _ ⟨⟨l', rfl⟩, h'⟩
    have : l' = l := by
      rcases sub l' h' with rfl | rfl <;> rcases sub l hl with rfl | rfl
      exacts [rfl, (hb ⟨h', hl⟩).elim, (hb ⟨hl, h'⟩).elim, rfl]
    rw [this]; exact ⟨m, hu⟩

end QOU.MathlibExt.PL
