/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.Lift
import BraidKnotOctonion.Topology.PL.Seifert.TentSupport
import BraidKnotOctonion.Topology.PL.Seifert.PlaneRefine

set_option autoImplicit false

/-!
# A triangulated piece of a plane that contains given segments

* `Triangles.vertex_mem` : a vertex that lies in a triangle is a vertex of the triangle,
* `Triangles.edge_mem` : a segment between two vertices, on a line that no triangle crosses, and without a vertex inside, is an edge.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Finset Shelling

variable {φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} {c : ℝ} {e : Fin 3 → ℝ}

/-- **A line in a plane is the intersection with a second plane.** -/
theorem exists_line (he : φ e = 1) {z w : Fin 3 → ℝ} (hzw : z ≠ w) (hz : φ z = c) (hw : φ w = c) :
    ∃ (ψ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ), ψ w = ψ z ∧ ∀ x, φ x = c → ψ x = ψ z → ∃ r, x = pt z w r := by
  have hF : Frame ℝ z w (z + e) := by
    intro u v h
    have hv : v = 0 := by
      have := congrArg φ h
      simp only [map_add, map_smul, map_sub, smul_eq_mul, map_zero, he, hz, hw] at this
      linarith
    subst hv
    rw [zero_smul, add_zero] at h
    exact ⟨(eq_zero_or_eq_zero_of_smul_eq_zero h).resolve_right (sub_ne_zero.2 hzw.symm), rfl⟩
  obtain ⟨C⟩ := exists_coords hF
  have eW : C.W e = 0 := by have := C.Wc; rwa [add_sub_cancel_left] at this
  have eU : C.U e = 0 := by have := C.Uc; rwa [add_sub_cancel_left] at this
  have eV : C.V e = 1 := by have := C.Vc; rwa [add_sub_cancel_left] at this
  refine ⟨C.W, by have := C.Wb; rwa [map_sub, sub_eq_zero] at this, fun x hx hxW => ⟨C.U (x - z), ?_⟩⟩
  have h0 : (x - z) - C.U (x - z) • (w - z) - C.V (x - z) • e = 0 := by
    refine C.eq_zero _ ?_ ?_ ?_
    · rw [map_sub, map_sub, map_smul, map_smul, C.Ub, eU]; simp
    · rw [map_sub, map_sub, map_smul, map_smul, C.Vb, eV]; simp
    · rw [map_sub, map_sub, map_smul, map_smul, C.Wb, eW, map_sub, hxW]; simp
  have h1 : C.V (x - z) = 0 := by
    have := congrArg φ h0
    simp only [map_sub, map_smul, smul_eq_mul, map_zero, he, hz, hw, hx] at this
    rw [map_sub]; linarith
  rw [h1, zero_smul, sub_zero, sub_eq_zero] at h0
  unfold pt
  rw [← h0]; module

/-! ## The boundary of a surface of a knot is one loop -/

/-- **The edges of a knot are one loop.** -/
theorem isLoop_of_knot {L : PolygonalLink ℝ (Fin 3 → ℝ)} (hL : L.k = 1) {F : Finset ((Fin 3 → ℝ) × (Fin 3 → ℝ))}
    (hF : (F : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))) = L.dedges) : IsLoop F := by
  have m : ∀ {x}, x ∈ F ↔ x ∈ L.dedges := fun {x} => by rw [← hF]; rfl
  have one : ∀ i j : Fin L.k, i = j := fun i j => Fin.ext (by have := i.2; have := j.2; omega)
  let i₀ : Fin L.k := ⟨0, by omega⟩
  refine ⟨⟨_, m.2 ⟨i₀, 0, rfl⟩⟩, fun h h' => PolygonalLink.dedges_fst_unique (m.1 h) (m.1 h'), fun h h' => PolygonalLink.dedges_snd_unique (m.1 h) (m.1 h'), fun {a b} h => ?_,
    fun E hE h0 hcl => ?_⟩
  · obtain ⟨i, j, e⟩ := m.1 h
    obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 e
    exact ⟨(L.comp i).v ((L.comp i).next ((L.comp i).next j)), m.2 ⟨i, (L.comp i).next j, rfl⟩⟩
  · obtain ⟨x, hx⟩ := h0
    obtain ⟨i, j, rfl⟩ := m.1 (hE hx)
    have step : ∀ n : ℕ, (((L.comp i).v (((L.comp i).next^[n]) j), (L.comp i).v ((L.comp i).next (((L.comp i).next^[n]) j)))) ∈ E := by
      intro n
      induction n with
      | zero => exact hx
      | succ n ih =>
        rw [Function.iterate_succ_apply']
        exact hcl _ _ _ ih (m.2 ⟨i, _, rfl⟩)
    refine subset_antisymm hE fun y hy => ?_
    obtain ⟨i', l, rfl⟩ := m.1 hy
    obtain rfl := one i i'
    obtain ⟨n, hn⟩ : ∃ n : ℕ, ((L.comp i).next^[n]) j = l := by
      refine ⟨((L.comp i).n + 1 - j.val) + l.val, Fin.ext ?_⟩
      rw [Polygon.iterate_next_val, ← add_assoc, show j.val + ((L.comp i).n + 1 - j.val) = (L.comp i).n + 1 by have := j.2; omega, Nat.add_mod_left,
        Nat.mod_eq_of_lt l.2]
    rw [← hn]; exact step n

/-! ## A large triangle in a plane -/

/-- The surface with one triangle. -/
theorem exists_triangleDisc {p : Fin 3 → Fin 3 → ℝ} (hp : Frame ℝ (p 0) (p 1) (p 2)) : ∃ (L : PolygonalLink ℝ (Fin 3 → ℝ)) (S : SeifertSurface L),
    L.dedges = {(p 0, p 1), (p 1, p 2), (p 2, p 0)} ∧ L.k = 1 ∧ S.Connected ∧ S.euler = 1 ∧ Set.range S.pos = Set.range p ∧
      ∃ t, ∀ k, S.pos (S.tri t k) = p k := by
  obtain ⟨M, hM, hU⟩ := exists_triangle hp
  have hk : M.k = 1 := hU.card_eq.symm
  let S : SeifertSurface M :=
    { V := Fin 3
      T := Unit
      pos := p
      tri := fun _ => id
      tri_injective := fun _ => Function.injective_id
      meets := fun _ _ t s ht hs h => unique_of_frame (p := id) hp ht hs h
      coherent := by
        rintro ⟨_, i⟩ ⟨_, j⟩ h
        exact Prod.ext rfl (congrArg Prod.fst h)
      used := fun v => ⟨(), v, rfl⟩
      fan := fun _ _ _ _ _ => Relation.ReflTransGen.refl
      boundary := by
        rw [hM]
        ext e
        constructor
        · rintro (rfl | rfl | rfl)
          · exact ⟨(), 0, rfl, fun _ l h => by revert l; decide⟩
          · exact ⟨(), 1, rfl, fun _ l h => by revert l; decide⟩
          · exact ⟨(), 2, rfl, fun _ l h => by revert l; decide⟩
        · rintro ⟨-, i, rfl, -⟩
          fin_cases i
          exacts [Or.inl rfl, Or.inr (Or.inl rfl), Or.inr (Or.inr rfl)] }
  refine ⟨M, S, hM, hk, ⟨⟨()⟩, fun _ _ => Relation.ReflTransGen.refl⟩, ?_, rfl, (), fun k => rfl⟩
  have h1 := S.two_mul_euler
  have h2 : S.bdry.card = 3 := by
    change ((univ.image fun x : Unit × Fin 3 => ((id x.2 : Fin 3), (id (x.2 + 1) : Fin 3))).filter
      fun e => e.swap ∉ (univ.image fun x : Unit × Fin 3 => ((id x.2 : Fin 3), (id (x.2 + 1) : Fin 3)))).card = 3
    decide
  have h3 : Fintype.card S.V = 3 := rfl
  have h4 : Fintype.card S.T = 1 := rfl
  rw [h2, h3, h4] at h1
  push_cast at h1; linarith

/-- **A triangle in a plane with given points in its interior.** -/
theorem exists_bigTriangle (he : φ e = 1) {Z : Set (Fin 3 → ℝ)} (hZ : Z.Finite) (hZc : ∀ z ∈ Z, φ z = c) :
    ∃ p : Fin 3 → Fin 3 → ℝ, Frame ℝ (p 0) (p 1) (p 2) ∧ (∀ k, φ (p k) = c) ∧ ∀ z ∈ convexHull ℝ Z, z ∈ convexHull ℝ (Set.range p) ∧
      ∀ k, z ∉ segment ℝ (p k) (p (k + 1)) := by
  -- two directions in the plane
  obtain ⟨u, v, hu, hv, huv⟩ : ∃ u v, φ u = 0 ∧ φ v = 0 ∧ ∀ s t : ℝ, s • u + t • v = 0 → s = 0 ∧ t = 0 := by
    have h1 := φ.finrank_range_add_finrank_ker
    have h2 : LinearMap.range φ = ⊤ := LinearMap.range_eq_top.2 fun r => ⟨r • e, by rw [map_smul, he, smul_eq_mul, mul_one]⟩
    rw [h2, finrank_top, Module.finrank_self, Module.finrank_fin_fun] at h1
    let b := Module.finBasisOfFinrankEq ℝ (LinearMap.ker φ) (by omega : Module.finrank ℝ (LinearMap.ker φ) = 2)
    refine ⟨b 0, b 1, (b 0).2, (b 1).2, fun s t h => ?_⟩
    have h3 := Fintype.linearIndependent_iff.1 b.linearIndependent ![s, t] (by
      rw [Fin.sum_univ_two]; exact Subtype.ext h)
    exact ⟨h3 0, h3 1⟩
  set o := c • e with ho
  have hoc : φ o = c := by rw [ho, map_smul, he, smul_eq_mul, mul_one]
  have hF : Frame ℝ o (o + u) (o + v) := fun s t h => huv s t (by rw [← h]; module)
  obtain ⟨C⟩ := exists_coords hF
  have eW : ∀ x, φ x = 0 → x = C.U x • u + C.V x • v := by
    -- `u, v` span the directions of the plane
    have g : ∀ x, x = C.U x • u + C.V x • v + (x - C.U x • u - C.V x • v) := fun x => by module
    have Uu := C.Ub; have Vu := C.Vb; have Wu := C.Wb; have Uv := C.Uc; have Vv := C.Vc; have Wv := C.Wc
    rw [add_sub_cancel_left] at Uu Vu Wu Uv Vv Wv
    set d := e - C.U e • u - C.V e • v with hd
    have dU : C.U d = 0 := by rw [hd, map_sub, map_sub, map_smul, map_smul, Uu, Uv]; simp
    have dV : C.V d = 0 := by rw [hd, map_sub, map_sub, map_smul, map_smul, Vu, Vv]; simp
    have dφ : φ d = 1 := by rw [hd, map_sub, map_sub, map_smul, map_smul, hu, hv, he]; simp
    have dW : C.W d ≠ 0 := fun h => by rw [C.eq_zero d dU dV h, map_zero] at dφ; exact zero_ne_one dφ
    intro x hx
    set y := x - C.U x • u - C.V x • v with hy
    have yU : C.U y = 0 := by rw [hy, map_sub, map_sub, map_smul, map_smul, Uu, Uv]; simp
    have yV : C.V y = 0 := by rw [hy, map_sub, map_sub, map_smul, map_smul, Vu, Vv]; simp
    have yφ : φ y = 0 := by rw [hy, map_sub, map_sub, map_smul, map_smul, hu, hv, hx]; simp
    have hyd : C.W d • y - C.W y • d = 0 := by
      refine C.eq_zero _ ?_ ?_ ?_
      · rw [map_sub, map_smul, map_smul, yU, dU]; simp
      · rw [map_sub, map_smul, map_smul, yV, dV]; simp
      · rw [map_sub, map_smul, map_smul, smul_eq_mul, smul_eq_mul]; ring
    have h1 : C.W y = 0 := by
      have := congrArg φ hyd
      rw [map_sub, map_smul, map_smul, yφ, dφ, map_zero] at this
      simpa using this
    rw [h1, zero_smul, sub_zero] at hyd
    have h2 : y = 0 := (eq_zero_or_eq_zero_of_smul_eq_zero hyd).resolve_left dW
    have h3 := g x
    rw [← hy, h2, add_zero] at h3; exact h3
  -- a bound for the coordinates
  obtain ⟨N, hN⟩ : ∃ N : ℝ, ∀ z ∈ Z, |C.U (z - o)| ≤ N ∧ |C.V (z - o)| ≤ N := by
    obtain ⟨N₁, h1⟩ := (hZ.image fun z => |C.U (z - o)|).bddAbove
    obtain ⟨N₂, h2⟩ := (hZ.image fun z => |C.V (z - o)|).bddAbove
    exact ⟨max N₁ N₂, fun z hz => ⟨(h1 ⟨z, hz, rfl⟩).trans (le_max_left _ _), (h2 ⟨z, hz, rfl⟩).trans (le_max_right _ _)⟩⟩
  replace hZc : ∀ z ∈ convexHull ℝ Z, φ z = c := fun z hz => by
    have : convexHull ℝ Z ⊆ {x | φ x = c} := convexHull_min hZc (convex_hyperplane φ.isLinear c)
    exact this hz
  replace hN : ∀ z ∈ convexHull ℝ Z, |C.U (z - o)| ≤ N ∧ |C.V (z - o)| ≤ N := by
    have key : ∀ f : (Fin 3 → ℝ) →ₗ[ℝ] ℝ, (∀ z ∈ Z, |f (z - o)| ≤ N) → ∀ z ∈ convexHull ℝ Z, |f (z - o)| ≤ N := fun f h z hz => by
      have h1 : convexHull ℝ Z ⊆ {x | f x ≤ f o + N} := convexHull_min (fun x hx => by
        have := (abs_le.1 (h x hx)).2; rw [map_sub] at this; change f x ≤ f o + N; linarith) (convex_halfSpace_le f.isLinear _)
      have h2 : convexHull ℝ Z ⊆ {x | f o - N ≤ f x} := convexHull_min (fun x hx => by
        have := (abs_le.1 (h x hx)).1; rw [map_sub] at this; change f o - N ≤ f x; linarith) (convex_halfSpace_ge f.isLinear _)
      have g1 : f z ≤ f o + N := h1 hz
      have g2 : f o - N ≤ f z := h2 hz
      rw [map_sub]; exact abs_le.2 ⟨by linarith, by linarith⟩
    exact fun z hz => ⟨key C.U (fun z hz => (hN z hz).1) z hz, key C.V (fun z hz => (hN z hz).2) z hz⟩
  set R := |N| + 1 with hR
  have hR0 : 0 < R := by positivity
  set M := 4 * R with hM
  have hM0 : 0 < M := by positivity
  set a := o - R • u - R • v with ha
  let p : Fin 3 → Fin 3 → ℝ := ![a, a + M • u, a + M • v]
  have e0 : p 0 = a := rfl
  have e1 : p 1 = a + M • u := rfl
  have e2 : p 2 = a + M • v := rfl
  have hF' : Frame ℝ (p 0) (p 1) (p 2) := by
    rw [e0, e1, e2]
    intro s t h
    obtain ⟨h1, h2⟩ := huv (s * M) (t * M) (by rw [← h]; module)
    exact ⟨(mul_eq_zero.1 h1).resolve_right hM0.ne', (mul_eq_zero.1 h2).resolve_right hM0.ne'⟩
  have hac : φ a = c := by rw [ha, map_sub, map_sub, map_smul φ R u, map_smul φ R v, hu, hv, hoc]; simp
  refine ⟨p, hF', fun k => ?_, fun z hz => ?_⟩
  · fin_cases k
    · exact hac
    · change φ (a + M • u) = c; rw [map_add, map_smul, hu, hac]; simp
    · change φ (a + M • v) = c; rw [map_add, map_smul, hv, hac]; simp
  obtain ⟨h1, h2⟩ := hN z hz
  have hNR : N < R := by have := le_abs_self N; linarith
  obtain ⟨h3, h4⟩ := abs_le.1 h1
  obtain ⟨h5, h6⟩ := abs_le.1 h2
  -- the weights
  let w : Fin 3 → ℝ := ![1 - (C.U (z - o) + R) / M - (C.V (z - o) + R) / M, (C.U (z - o) + R) / M, (C.V (z - o) + R) / M]
  have w1 : 0 < (C.U (z - o) + R) / M := div_pos (by linarith) hM0
  have w2 : 0 < (C.V (z - o) + R) / M := div_pos (by linarith) hM0
  have w0 : 0 < 1 - (C.U (z - o) + R) / M - (C.V (z - o) + R) / M := by
    have g1 : (C.U (z - o) + R) / M < 1 / 2 := (div_lt_iff₀ hM0).2 (by linarith)
    have g2 : (C.V (z - o) + R) / M < 1 / 2 := (div_lt_iff₀ hM0).2 (by linarith)
    linarith
  have hw : ∀ k, 0 < w k := fun k => by fin_cases k; exacts [w0, w1, w2]
  have hz' : z = realize p w := by
    have h7 := eW (z - o) (by rw [map_sub, hoc, hZc z hz, sub_self])
    have g1 : (C.U (z - o) + R) / M * M = C.U (z - o) + R := div_mul_cancel₀ _ hM0.ne'
    have g2 : (C.V (z - o) + R) / M * M = C.V (z - o) + R := div_mul_cancel₀ _ hM0.ne'
    unfold realize
    rw [Fin.sum_univ_three]
    change z = (1 - (C.U (z - o) + R) / M - (C.V (z - o) + R) / M) • a + ((C.U (z - o) + R) / M) • (a + M • u) + ((C.V (z - o) + R) / M) • (a + M • v)
    have : (1 - (C.U (z - o) + R) / M - (C.V (z - o) + R) / M) • a + ((C.U (z - o) + R) / M) • (a + M • u) + ((C.V (z - o) + R) / M) • (a + M • v) =
        a + ((C.U (z - o) + R) / M * M) • u + ((C.V (z - o) + R) / M * M) • v := by module
    rw [this, g1, g2, ha]
    have h8 : z = o + (C.U (z - o) • u + C.V (z - o) • v) := by rw [← h7]; module
    nth_rewrite 1 [h8]; module
  have hbary : IsBaryOn (univ : Finset (Fin 3)) w := ⟨fun k => (hw k).le, by
      rw [Fin.sum_univ_three]; change 1 - (C.U (z - o) + R) / M - (C.V (z - o) + R) / M + (C.U (z - o) + R) / M + (C.V (z - o) + R) / M = 1; ring,
    fun k hk => absurd (mem_univ k) hk⟩
  refine ⟨?_, fun k h => ?_⟩
  · rw [← Set.image_univ, ← coe_univ]; exact mem_hull_iff.2 ⟨w, hbary, hz'.symm⟩
  · obtain ⟨r, s, hr, hs, hrs, h⟩ := h
    obtain ⟨g1, g2⟩ := isBaryOn_pair (pos := p) (A := {k, k + 1}) (x := k) (y := k + 1) (by simp) (by simp) hr hs hrs
    have := weights_unique hF' hbary g1 (hz'.symm.trans (h.symm.trans g2.symm))
    have h9 := hw (k + 2)
    rw [this, g1.2.2 (k + 2) ((by decide : ∀ k : Fin 3, k + 2 ∉ ({k, k + 1} : Finset (Fin 3))) k)] at h9
    exact lt_irrefl _ h9

/-! ## Triangles in a plane -/

namespace Triangles

variable {T : Type} (Q : Triangles T)

/-- **A vertex in a triangle is a vertex of the triangle.** -/
theorem vertex_mem {t u : T} {k : Fin 3} (h : Q.P u k ∈ convexHull ℝ (Set.range (Q.P t))) : Q.P u k ∈ Set.range (Q.P t) := by
  have h1 := Q.meet t u _ h (subset_convexHull ℝ _ ⟨k, rfl⟩)
  have h2 := inter_hull (Q.frame u) Set.inter_subset_right (Set.singleton_subset_iff.2 ⟨k, rfl⟩) h1 (subset_convexHull ℝ _ rfl)
  obtain ⟨x, ⟨h3, -⟩, rfl⟩ := convexHull_nonempty_iff.1 ⟨_, h2⟩
  exact h3

/-- No vertex is inside an edge. -/
theorem vertex_notMem_openSegment (u t : T) (n k : Fin 3) : Q.P u n ∉ openSegment ℝ (Q.P t k) (Q.P t (k + 1)) := by
  intro h
  have hne : Q.P t k ≠ Q.P t (k + 1) := fun h => absurd (Q.injective t h) ((by decide : ∀ k : Fin 3, k ≠ k + 1) k)
  have h1 : Q.P u n ∈ convexHull ℝ ({Q.P t k, Q.P t (k + 1)} : Set (Fin 3 → ℝ)) := by rw [convexHull_pair]; exact openSegment_subset_segment ℝ _ _ h
  have sub : ({Q.P t k, Q.P t (k + 1)} : Set (Fin 3 → ℝ)) ⊆ Set.range (Q.P t) := by rintro _ (rfl | rfl); exacts [⟨k, rfl⟩, ⟨_, rfl⟩]
  have h2 := inter_hull (Q.frame t) sub (Set.singleton_subset_iff.2 (Q.vertex_mem (convexHull_mono sub h1))) h1 (subset_convexHull ℝ _ rfl)
  obtain ⟨x, h3, rfl⟩ := convexHull_nonempty_iff.1 ⟨_, h2⟩
  rcases h3 with h3 | h3 <;> rw [h3] at h
  · exact hne (left_mem_openSegment_iff.1 h)
  · exact hne (right_mem_openSegment_iff.1 h)

/-- **A segment without a vertex inside, on a line that no triangle crosses, is an edge.** -/
theorem edge_mem (he : φ e = 1) (hφ : ∀ t k, φ (Q.P t k) = c) {z w : Fin 3 → ℝ} (hzw : z ≠ w) (hz : ∃ t k, Q.P t k = z) (hw : ∃ t k, Q.P t k = w)
    {ψ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} (hψ : ψ w = ψ z) (hl : ∀ x, φ x = c → ψ x = ψ z → ∃ r, x = pt z w r)
    (side : ∀ t, (∀ k, ψ (Q.P t k) ≤ ψ z) ∨ ∀ k, ψ z ≤ ψ (Q.P t k)) (hn : ∀ t k, Q.P t k ∉ openSegment ℝ z w)
    (hc : ∃ t, pt z w (1 / 2) ∈ convexHull ℝ (Set.range (Q.P t))) :
    ∃ t k, (Q.P t k = z ∧ Q.P t (k + 1) = w) ∨ (Q.P t k = w ∧ Q.P t (k + 1) = z) := by
  obtain ⟨t, ht⟩ := hc
  have hm : ψ (pt z w (1 / 2)) = ψ z := by unfold pt; rw [map_add, map_smul, map_sub, hψ, sub_self, smul_zero, add_zero]
  -- the part of the triangle on the line
  have h1 : pt z w (1 / 2) ∈ convexHull ℝ {x ∈ Set.range (Q.P t) | ψ x = ψ z} := by
    rcases side t with h | h
    · exact mem_hull_plane (by rintro _ ⟨k, rfl⟩; exact h k) ht hm.ge
    · have := mem_hull_plane (φ := -ψ) (c := -ψ z) (A := Set.range (Q.P t)) (by rintro _ ⟨k, rfl⟩; simpa using h k) ht (by rw [LinearMap.neg_apply, hm])
      simpa using this
  have inj : ∀ {r s : ℝ}, pt z w r = pt z w s → r = s := fun {r s} h => by
    have : (r - s) • (w - z) = 0 := by
      have e : (r - s) • (w - z) = pt z w r - pt z w s := by unfold pt; module
      rw [e, h, sub_self]
    exact sub_eq_zero.1 ((eq_zero_or_eq_zero_of_smul_eq_zero this).resolve_right (sub_ne_zero.2 hzw.symm))
  -- a vertex on each side of the middle
  have par : ∀ x ∈ {x ∈ Set.range (Q.P t) | ψ x = ψ z}, ∃ r, x = pt z w r ∧ (r ≤ 0 ∨ 1 ≤ r) := by
    rintro _ ⟨⟨k, rfl⟩, h⟩
    obtain ⟨r, hr⟩ := hl _ (hφ t k) h
    refine ⟨r, hr, ?_⟩
    by_contra hcon
    push_neg at hcon
    exact hn t k ⟨1 - r, r, by linarith [hcon.2], hcon.1, by ring, by rw [hr]; unfold pt; module⟩
  obtain ⟨C⟩ : Nonempty {f : (Fin 3 → ℝ) →ₗ[ℝ] ℝ // f (w - z) = 1} := by
    have hF : Frame ℝ z w (z + e) := by
      intro u v h
      obtain ⟨t1, k1, h1⟩ := hz
      obtain ⟨t2, k2, h2⟩ := hw
      have e1 : φ z = c := h1 ▸ hφ t1 k1
      have e2 : φ w = c := h2 ▸ hφ t2 k2
      have hv : v = 0 := by
        have := congrArg φ h
        simp only [map_add, map_smul, map_sub, smul_eq_mul, map_zero, he, e1, e2] at this
        linarith
      subst hv
      rw [zero_smul, add_zero] at h
      exact ⟨(eq_zero_or_eq_zero_of_smul_eq_zero h).resolve_right (sub_ne_zero.2 hzw.symm), rfl⟩
    obtain ⟨C⟩ := exists_coords hF
    exact ⟨C.U, C.Ub⟩
  obtain ⟨f, hf⟩ := C
  have hfp : ∀ r, f (pt z w r) = f z + r := fun r => by unfold pt; rw [map_add, map_smul, hf, smul_eq_mul, mul_one]
  have lo : ∃ x ∈ {x ∈ Set.range (Q.P t) | ψ x = ψ z}, ∃ r, x = pt z w r ∧ r ≤ 0 := by
    by_contra hcon
    push_neg at hcon
    have : convexHull ℝ {x ∈ Set.range (Q.P t) | ψ x = ψ z} ⊆ {x | f z + 1 ≤ f x} := convexHull_min (fun x hx => by
      obtain ⟨r, hr, h⟩ := par x hx
      have h := h.resolve_left (not_le.2 (hcon x hx r hr))
      change f z + 1 ≤ f x
      rw [hr, hfp]; linarith) (convex_halfSpace_ge f.isLinear _)
    have h2 : f z + 1 ≤ f (pt z w (1 / 2)) := this h1
    rw [hfp] at h2; linarith
  have hi : ∃ x ∈ {x ∈ Set.range (Q.P t) | ψ x = ψ z}, ∃ r, x = pt z w r ∧ 1 ≤ r := by
    by_contra hcon
    push_neg at hcon
    have : convexHull ℝ {x ∈ Set.range (Q.P t) | ψ x = ψ z} ⊆ {x | f x ≤ f z} := convexHull_min (fun x hx => by
      obtain ⟨r, hr, h⟩ := par x hx
      have h := h.resolve_right (not_le.2 (hcon x hx r hr))
      change f x ≤ f z
      rw [hr, hfp]; linarith) (convex_halfSpace_le f.isLinear _)
    have h2 : f (pt z w (1 / 2)) ≤ f z := this h1
    rw [hfp] at h2; linarith
  obtain ⟨x, ⟨⟨k, rfl⟩, -⟩, r, hr, hr0⟩ := lo
  obtain ⟨y, ⟨⟨l, rfl⟩, -⟩, s, hs, hs1⟩ := hi
  -- the ends are vertices of the edge
  have hin : ∀ q : ℝ, r ≤ q → q ≤ s → (∃ u n, Q.P u n = pt z w q) → pt z w q = Q.P t k ∨ pt z w q = Q.P t l := by
    rintro q h2 h3 ⟨u, n, hq⟩
    have hrs : 0 < s - r := by linarith
    have h4 : pt z w q ∈ convexHull ℝ ({Q.P t k, Q.P t l} : Set (Fin 3 → ℝ)) := by
      rw [convexHull_pair, hr, hs]
      refine ⟨(s - q) / (s - r), (q - r) / (s - r), div_nonneg (by linarith) hrs.le, div_nonneg (by linarith) hrs.le, ?_, ?_⟩
      · rw [← add_div, show s - q + (q - r) = s - r by ring, div_self hrs.ne']
      · have e1 : (q - r) / (s - r) * (s - r) = q - r := div_mul_cancel₀ _ hrs.ne'
        have e2 : (s - q) / (s - r) = 1 - (q - r) / (s - r) := by rw [eq_sub_iff_add_eq, ← add_div, show s - q + (q - r) = s - r by ring, div_self hrs.ne']
        rw [e2]
        have e3 : q = r + (q - r) / (s - r) * (s - r) := by rw [e1]; ring
        nth_rewrite 3 [e3]
        unfold pt; module
    have sub : ({Q.P t k, Q.P t l} : Set (Fin 3 → ℝ)) ⊆ Set.range (Q.P t) := by
      rintro _ (rfl | rfl); exacts [⟨k, rfl⟩, ⟨l, rfl⟩]
    have h5 : Q.P u n ∈ Set.range (Q.P t) := Q.vertex_mem (by rw [hq]; exact convexHull_mono sub h4)
    rw [hq] at h5
    have h6 := inter_hull (Q.frame t) sub (Set.singleton_subset_iff.2 h5) h4 (subset_convexHull ℝ _ rfl)
    obtain ⟨x, h7, rfl⟩ := convexHull_nonempty_iff.1 ⟨_, h6⟩
    exact h7
  have hz' := hin 0 hr0 (by linarith) (by rw [pt_zero]; exact hz)
  have hw' := hin 1 (by linarith) hs1 (by rw [pt_one]; exact hw)
  rw [pt_zero] at hz'
  rw [pt_one] at hw'
  have hkl : k ≠ l := by
    rintro rfl
    have := inj (hr.symm.trans hs); linarith
  have step : ∀ {k l : Fin 3}, k ≠ l → l = k + 1 ∨ k = l + 1 := fun {k l} => (by decide : ∀ k l : Fin 3, k ≠ l → l = k + 1 ∨ k = l + 1) k l
  have fin : (z = Q.P t k ∧ w = Q.P t l) ∨ (z = Q.P t l ∧ w = Q.P t k) := by
    rcases hz' with h | h <;> rcases hw' with h' | h'
    exacts [(hzw (h.trans h'.symm)).elim, Or.inl ⟨h, h'⟩, Or.inr ⟨h, h'⟩, (hzw (h.trans h'.symm)).elim]
  rcases step hkl with rfl | rfl <;> rcases fin with ⟨h, h'⟩ | ⟨h, h'⟩
  exacts [⟨t, _, Or.inl ⟨h.symm, h'.symm⟩⟩, ⟨t, _, Or.inr ⟨h'.symm, h.symm⟩⟩, ⟨t, _, Or.inr ⟨h'.symm, h.symm⟩⟩, ⟨t, _, Or.inl ⟨h.symm, h'.symm⟩⟩]

/-- **A point on a line that no triangle crosses, and on no edge, is a vertex.** -/
theorem vertex_of_line (hφ : ∀ t k, φ (Q.P t k) = c) {z w : Fin 3 → ℝ} {ψ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} (hl : ∀ x, φ x = c → ψ x = ψ z → ∃ r, x = pt z w r)
    (side : ∀ t, (∀ k, ψ (Q.P t k) ≤ ψ z) ∨ ∀ k, ψ z ≤ ψ (Q.P t k)) (hn : ∀ t k, z ∉ openSegment ℝ (Q.P t k) (Q.P t (k + 1)))
    (hc : ∃ t, z ∈ convexHull ℝ (Set.range (Q.P t))) : ∃ t k, Q.P t k = z := by
  obtain ⟨t, ht⟩ := hc
  have h1 : z ∈ convexHull ℝ {x ∈ Set.range (Q.P t) | ψ x = ψ z} := by
    rcases side t with h | h
    · exact mem_hull_plane (by rintro _ ⟨k, rfl⟩; exact h k) ht le_rfl
    · have := mem_hull_plane (φ := -ψ) (c := -ψ z) (A := Set.range (Q.P t)) (by rintro _ ⟨k, rfl⟩; simpa using h k) ht (by simp)
      simpa using this
  have hF := Q.frame t
  -- one of the vertices is not on the line
  obtain ⟨n, hn'⟩ : ∃ n, ψ (Q.P t n) ≠ ψ z := by
    by_contra hcon
    push_neg at hcon
    obtain ⟨r0, h0⟩ := hl _ (hφ t 0) (hcon 0)
    obtain ⟨r1, h1⟩ := hl _ (hφ t 1) (hcon 1)
    obtain ⟨r2, h2⟩ := hl _ (hφ t 2) (hcon 2)
    have h3 := hF (r2 - r0) (-(r1 - r0)) (by rw [h0, h1, h2]; unfold pt; module)
    have h4 : r1 = r0 := by have := h3.2; linarith
    exact (ne_of_frame hF).1 (by rw [h0, h1, h4])
  have h2 : z ∈ convexHull ℝ ({Q.P t (n + 1), Q.P t (n + 1 + 1)} : Set (Fin 3 → ℝ)) := by
    refine convexHull_mono ?_ h1
    rintro _ ⟨⟨k, rfl⟩, h⟩
    rcases (by decide : ∀ n k : Fin 3, k = n ∨ k = n + 1 ∨ k = n + 1 + 1) n k with rfl | rfl | rfl
    exacts [(hn' h).elim, Or.inl rfl, Or.inr rfl]
  rw [convexHull_pair, segment_eq_image_lineMap] at h2
  obtain ⟨r, ⟨r0, r1⟩, h3⟩ := h2
  rw [AffineMap.lineMap_apply, vsub_eq_sub, vadd_eq_add] at h3
  rcases r0.lt_or_eq with r0 | rfl
  · rcases r1.lt_or_eq with r1 | rfl
    · exact (hn t (n + 1) ⟨1 - r, r, by linarith, r0, by ring, by rw [← h3]; module⟩).elim
    · exact ⟨t, n + 1 + 1, by rw [← h3]; module⟩
  · exact ⟨t, n + 1, by rw [← h3]; module⟩

end Triangles

end QOU.MathlibExt.PL
