/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Schoenflies.NewSurface
import BraidKnotOctonion.Topology.PL.Schoenflies.BoxChoice
import BraidKnotOctonion.Topology.PL.Schoenflies.NoCorner

set_option autoImplicit false

/-!
# The polyhedral Schoenflies theorem

A triangulated sphere in space is standard: a piecewise-linear homeomorphism of space carries it to the boundary of a simplex
(Alexander 1924, *On the subdivision of 3-space by a polyhedron*).

Proof. Choose a linear form `φ` that is injective on the vertices. Around each vertex the sphere is changed in a small flat box,
one vertex after the other (`Corners.exists_step`). At the end the sphere has germs at all points, and it is standard by
`Triangles.TriSphere.isStandard_of_germs`.
-/

namespace QOU.MathlibExt.PL

open Finset Shelling Topology

variable {S₀ : Type} [Fintype S₀] [DecidableEq S₀] {Q₀ : Triangles S₀} {φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ}

/-- The sphere `A` looks like the sphere `Q₀` near the points of `B`, it has germs at all other points, and the conditions at the
levels hold off `B`. -/
structure Corners (Q₀ : Triangles S₀) (φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (B : Finset (Fin 3 → ℝ)) (A : Set (Fin 3 → ℝ)) : Prop where
  sphere : ∃ (S : Type) (_ : Fintype S) (_ : DecidableEq S) (Q : Triangles S), Q.TriSphere ∧ area ℝ Q.P univ = A
  loc : ∀ b ∈ B, ∀ᶠ y in 𝓝 b, y ∈ A ↔ y ∈ area ℝ Q₀.P univ
  up : ∀ x ∈ A, x ∉ B → (∀ᶠ y in 𝓝 x, y ∈ A → φ y ≤ φ x) ∨ ∃ d u u', Germ φ A x d u u'
  down : ∀ x ∈ A, x ∉ B → (∀ᶠ y in 𝓝 x, y ∈ A → (-φ) y ≤ (-φ) x) ∨ ∃ d u u', Germ (-φ) A x d u u'
  level : ∀ c, (∀ b ∈ B, φ b ≠ c) → LevelCond φ A c
  reg : ∀ b ∈ B, ∀ x, x ≠ b → (x ∈ upper φ A (φ b) ↔ x ∈ lower φ A (φ b))

set_option maxHeartbeats 1000000 in
/-- **Removing one corner.** -/
theorem Corners.exists_step (hQ₀ : Q₀.TriSphere) {e₀ : Fin 3 → ℝ} (he₀ : φ e₀ = 1) {B : Finset (Fin 3 → ℝ)} {A : Set (Fin 3 → ℝ)}
    (H : Corners Q₀ φ B A) {v : Fin 3 → ℝ} (hv : v ∈ B) (hvQ : ∃ t k, Q₀.P t k = v)
    (hφ : ∀ t a b, Is Q₀.P t v a b → φ (a - v) ≠ 0 ∧ φ (b - v) ≠ 0) (hinj : ∀ b ∈ B, φ b = φ v → b = v) :
    ∃ A' : Set (Fin 3 → ℝ), Corners Q₀ φ (B.erase v) A' ∧
      ∀ b : AffineBasis (Option (Option (Fin 2))) ℝ (Fin 3 → ℝ), IsStandard b A' → IsStandard b A := by
  obtain ⟨S, _, _, Q, hQ, hQA⟩ := H.sphere
  have hAc : IsClosed A := hQA ▸ isClosed_area Q univ
  have hvA : v ∈ A := ((H.loc v hv).self_of_nhds).2 (by
    obtain ⟨t, k, h⟩ := hvQ
    exact Set.mem_iUnion₂.2 ⟨t, mem_univ _, subset_convexHull ℝ _ ⟨k, h⟩⟩)
  -- the shape of the box
  let ι₀ := {x : S₀ × Fin 3 // Q₀.P x.1 x.2 = v}
  have his : ∀ x : ι₀, Is Q₀.P x.1.1 v (Q₀.P x.1.1 (x.1.2 + 1)) (Q₀.P x.1.1 (x.1.2 + 2)) := fun x => ⟨x.1.2, x.2, rfl, rfl⟩
  obtain ⟨X, Y, e, f₁, f₂, κ, C, hco, hκ, hC, hCκ, hpq⟩ := exists_box_params (κ := ι₀) he₀ (fun x => Q₀.P x.1.1 (x.1.2 + 1) - v)
    (fun x => Q₀.P x.1.1 (x.1.2 + 2) - v) (fun x => (hφ _ _ _ (his x)).1) (fun x => (hφ _ _ _ (his x)).2) (fun x h => by
      obtain ⟨h1, -⟩ := Q₀.frame_of_is (his x) (φ (Q₀.P x.1.1 (x.1.2 + 1) - v))⁻¹ (-(φ (Q₀.P x.1.1 (x.1.2 + 2) - v))⁻¹) (by
        rw [neg_smul, ← sub_eq_add_neg]; exact h)
      exact inv_ne_zero (hφ _ _ _ (his x)).1 h1)
  set θ := boxForm φ X Y κ with hθ
  have hb : BoundedBody θ := hco.bounded hκ
  -- the size of the box
  obtain ⟨ε₁, p1, h1⟩ := hQ₀.exists_star_disc hb (v := v) ((H.loc v hv).self_of_nhds.1 hvA)
  obtain ⟨ε₂, p2, h2⟩ := hQ₀.exists_star_near hb hvQ
  obtain ⟨ε₃, p3, h3⟩ := exists_gauge_small hb (H.loc v hv)
  obtain ⟨x₁, hx₁, hx₁v⟩ : ∃ x ∈ A, x ≠ v := by
    obtain ⟨t, -⟩ := hQ.conn.1
    have hm : ∀ k, Q.P t k ∈ A := fun k => hQA ▸ Set.mem_iUnion₂.2 ⟨t, mem_univ _, subset_convexHull ℝ _ ⟨k, rfl⟩⟩
    by_cases h : Q.P t 0 = v
    · exact ⟨_, hm 1, fun h' => absurd (Q.injective t (h.trans h'.symm)) (by decide)⟩
    · exact ⟨_, hm 0, h⟩
  have p4 := gauge₁_pos hb (sub_ne_zero.2 hx₁v)
  obtain ⟨δ, p5, h5⟩ : ∃ δ > 0, ∀ c ∈ (B ∪ verts Q.P univ).image φ, c ≠ φ v → δ < |c - φ v| := by
    generalize (B ∪ verts Q.P univ).image φ = F
    induction F using Finset.induction_on with
    | empty => exact ⟨1, one_pos, by simp⟩
    | insert c F _ ih =>
      obtain ⟨δ, h0, h⟩ := ih
      by_cases hc : c = φ v
      · refine ⟨δ, h0, fun c' hc' hne => ?_⟩
        rcases mem_insert.1 hc' with rfl | h'
        exacts [absurd hc hne, h c' h' hne]
      · have hpos := abs_pos.2 (sub_ne_zero.2 hc)
        refine ⟨min δ (|c - φ v| / 2), lt_min h0 (by linarith), fun c' hc' hne => ?_⟩
        rcases mem_insert.1 hc' with rfl | h'
        · exact (min_le_right _ _).trans_lt (by linarith)
        · exact (min_le_left _ _).trans_lt (h c' h' hne)
  obtain ⟨ε, hε, i1, i2, i3, i4, i5⟩ : ∃ ε > 0, ε ≤ ε₁ ∧ ε ≤ ε₂ ∧ ε < ε₃ ∧ ε < gauge₁ θ (x₁ - v) ∧ ε ≤ κ * δ := by
    have hm : 0 < min (min ε₁ ε₂) (min ε₃ (min (gauge₁ θ (x₁ - v)) (κ * δ))) := by
      simp only [lt_min_iff]; exact ⟨⟨p1, p2⟩, p3, p4, by positivity⟩
    have hlt := half_lt_self hm
    simp only [lt_min_iff] at hlt
    exact ⟨_, half_pos hm, hlt.1.1.le, hlt.1.2.le, hlt.2.1, hlt.2.2.1, hlt.2.2.2.le⟩
  -- levels near the vertex
  have far : ∀ c ∈ (B ∪ verts Q.P univ).image φ, c ≠ φ v → ε < |κ * (c - φ v)| := fun c hc hne => by
    rw [abs_mul, abs_of_pos hκ]
    exact i5.trans_lt (mul_lt_mul_of_pos_left (h5 c hc hne) hκ)
  have novert : ∀ c, c ≠ φ v → |κ * (c - φ v)| ≤ ε → ∀ t k, φ (Q.P t k) ≠ c := fun c hc hle t k h =>
    absurd (far c (mem_image.2 ⟨_, mem_union_right _ (mem_verts.2 ⟨t, mem_univ _, k, rfl⟩), h⟩) hc) (not_lt.2 hle)
  have regular : ∀ c, c ≠ φ v → |κ * (c - φ v)| ≤ ε → ∀ x, x ∈ upper φ A c ↔ x ∈ lower φ A c := fun c hc hle x => by
    rw [← hQA]; exact level_iff_of_vertices (novert c hc hle) x
  have same : ∀ x, gauge₁ θ (x - v) ≤ ε → (x ∈ A ↔ x ∈ area ℝ Q₀.P univ) := fun x hx => h3 x (hx.trans i3.le)
  -- the surgery
  obtain ⟨M, hM, hMa⟩ := hco.exists_box_sphere hκ hε v
  obtain ⟨T, _, _, Δ, d1, d2, d3, d4⟩ := h1 ε hε i1
  have hΔA : area ℝ Δ.P univ = {x ∈ area ℝ Q.P univ | gauge₁ θ (x - v) ≤ ε} := by
    rw [d2, hQA]; ext x; exact and_congr_left fun h => (same x h).symm
  have hΔJ : edgeUnion ℝ (bd Δ.P univ) = {x ∈ area ℝ Q.P univ | gauge₁ θ (x - v) = ε} := by
    rw [d3, hQA]; ext x; exact and_congr_left fun h => (same x h.le).symm
  obtain ⟨S', _, _, Q', D, D', g1, g2, g3, g4, g5, g6, g7⟩ := exists_box_surgery hb hε hM hMa hQ (by rw [hQA]; exact hvA) d1 hΔA hΔJ d4
    ⟨x₁, by rw [hQA]; exact hx₁, i4⟩
  rw [hQA] at g2 g3 g4 g6 g7
  set A' := area ℝ Q'.P univ with hA'
  have hDg : ∀ y ∈ D, gauge₁ θ (y - v) = ε := fun y hy => (g5 y).1 (Or.inl hy)
  have hcont := gauge₁_sub_continuousAt (θ := θ) v
  -- the new surface at the sides of the box
  have side : ∀ x ∈ A', gauge₁ θ (x - v) = ε → (∃ i, sideForm X Y i (x - v) = ε) → SideGerm φ κ ε v A' x := by
    rintro x hx hxε ⟨i, hi⟩
    by_cases hxA : x ∈ A
    · have hx₀ := (same x hxε.le).1 hxA
      obtain ⟨t, a, b, ht, α, β, c1, c2, c3, c4⟩ := h2 x hx₀ (hxε.le.trans i2)
      obtain ⟨k, hk, rfl, rfl⟩ := id ht
      obtain ⟨n1, n2, n3⟩ := hpq ⟨(t, k), hk⟩
      obtain ⟨n4, n5⟩ := hφ _ _ _ ht
      obtain ⟨⟨m1, m2⟩, -⟩ := (gauge_side_eq hε _).1 hxε
      rw [c4] at m1 m2 hi
      obtain ⟨s1, s2, s3, d, w, s4, s5, s6, s7, s8, s9, ⟨a₁, b₁, s10⟩, a₂, b₂, s11⟩ :=
        side_cone hκ hε n4 n5 hC n1 n2 hCκ n3 c1 c2 m1 m2 hi
      rw [← c4] at s3 hi
      set p := Q₀.P t (k + 1) - v with hp
      set q := Q₀.P t (k + 2) - v with hq
      have hx' : x = v + α • p + β • q := by rw [add_assoc, ← c4]; abel
      have plane : ∀ᶠ y in 𝓝 x, y ∈ A ↔ y = x + φ (y - x) • d + (sideForm X Y i (y - x) / sideForm X Y i w) • w := by
        have h6 := Q₀.near_plane ht hx' s1 s2 c3 s8 s9 ⟨a₁, b₁, s10⟩ ⟨a₂, b₂, s11⟩
        filter_upwards [h6, (hcont x).eventually_lt continuousAt_const (hxε.trans_lt i3)] with y hy hy'
        rw [h3 y hy'.le]; exact hy
      rw [g2]
      exact hco.sideGerm_on hκ hε hxε g3.isClosed g4.isClosed g5 g6 g3.bd_subset (fun y hy hyε => g3.subset_closure_inside (g3.bd_subset ⟨hy, hyε⟩))
        (fun y hy hyε => g4.subset_closure_inside (g4.bd_subset ⟨hy, hyε⟩)) hi s3 s4 s5 s6 s7 plane
    · have hxD : x ∈ D := by
        rw [g2] at hx; exact hx.resolve_left fun h => hxA h.1
      have hxD' : x ∉ D' := fun h => hxA (g6 ⟨hxD, h⟩).1
      refine hco.sideGerm_off hκ hε hxε hi ?_
      filter_upwards [hAc.isOpen_compl.eventually_mem hxA, g4.isClosed.isOpen_compl.eventually_mem hxD'] with y hy hy'
      rw [g2]
      constructor
      · rintro (h | h)
        exacts [absurd h.1 hy, hDg y h]
      · intro h
        exact Or.inr (((g5 y).2 h).resolve_right hy')
  have N : NewSurface φ (sideForm X Y) κ ε v (fun x => gauge₁ θ (x - v)) A A' := by
    refine ⟨hκ, hε, fun y hy => ?_, fun y hy => ?_, fun y => gauge_side_le hε.le _, fun y hy => ((gauge_side_eq hε _).1 hy).2, hcont, hAc,
      isClosed_area Q' univ, side⟩
    · rw [g2]
      exact ⟨fun h => h.elim (fun h => h.1) fun h => absurd (hDg y h) (ne_of_gt hy), fun h => Or.inl ⟨h, hy⟩⟩
    · rw [g2] at hy
      exact hy.elim (fun h => h.2.le) fun h => (hDg y h).symm.le
  have hvg : ∀ x, ε ≤ gauge₁ θ (x - v) → x ∉ B.erase v → x ∉ B := fun x hx h h' => by
    refine h (mem_erase.2 ⟨?_, h'⟩)
    rintro rfl
    rw [sub_self, gauge₁_zero] at hx; linarith
  have hκε : κ * (ε / κ) = ε := mul_div_cancel₀ _ hκ.ne'
  have hεκ : 0 < ε / κ := div_pos hε hκ
  refine ⟨A', ⟨⟨S', inferInstance, inferInstance, Q', g1, rfl⟩, fun b hb' => ?_, ?_, ?_, fun c hc => ?_, fun b hb' x hxb => ?_⟩, g7⟩
  · obtain ⟨n1, n2⟩ := mem_erase.1 hb'
    have hbg : ε < gauge₁ θ (b - v) := by
      by_contra hn
      have := ((N.le_iff b).1 (not_lt.1 hn)).1
      rw [map_sub] at this
      exact absurd (far (φ b) (mem_image_of_mem _ (mem_union_left _ n2)) fun h => n1 (hinj b n2 h)) (not_lt.2 this)
    filter_upwards [N.near_out hbg, H.loc b n2] with y h h' using h.trans h'
  · exact N.germs (B := B.erase v) fun x hx hxg hxB => H.up x hx (hvg x hxg hxB)
  · exact N.neg.germs (B := B.erase v) fun x hx hxg hxB => H.down x hx (hvg x hxg hxB)
  · -- the levels
    rcases lt_trichotomy ε |κ * (c - φ v)| with h | h | h
    · have hcv : c ≠ φ v := by rintro rfl; rw [sub_self, mul_zero, abs_zero] at h; linarith
      obtain ⟨G, q1, q2, q3, q4⟩ := H.level c fun b hb' hbc => by
        by_cases hbv : b = v
        · exact hcv (by rw [← hbc, hbv])
        · exact hc b (mem_erase.2 ⟨hbv, hb'⟩) hbc
      have eU : upper φ A' c = upper φ A c := Set.ext fun x => (N.level_outside h x).1
      have eL : lower φ A' c = lower φ A c := Set.ext fun x => (N.level_outside h x).2
      exact ⟨G, q1, q2, by rw [eU, eL]; exact q3, by rw [eU, eL]; exact q4⟩
    · have hcv : c ≠ φ v := by rintro rfl; rw [sub_self, mul_zero, abs_zero] at h; linarith
      have hreg := regular c hcv h.symm.le
      rcases (abs_eq hε.le).1 h.symm with h' | h'
      · obtain rfl : c = φ v + ε / κ := by
          have : κ * (c - φ v - ε / κ) = 0 := by rw [mul_sub, h', hκε, sub_self]
          linarith [(mul_eq_zero.1 this).resolve_left hκ.ne']
        exact N.level_top hco.φe hco.ψe hreg
      · obtain rfl : c = φ v - ε / κ := by
          have : κ * (c - φ v + ε / κ) = 0 := by rw [mul_add, h', hκε, neg_add_cancel]
          linarith [(mul_eq_zero.1 this).resolve_left hκ.ne']
        refine LevelCond.flip ?_
        have e1 : -(φ v - ε / κ) = (-φ) v + ε / κ := by rw [LinearMap.neg_apply]; ring
        rw [e1]
        refine N.neg.level_top (e := -e) (by simp [hco.φe]) (fun i => by rw [map_neg, hco.ψe, neg_zero]) fun x => ?_
        rw [← e1, upper_neg, lower_neg, neg_neg]
        exact (hreg x).symm
    · refine ⟨∅, isPreconnected_empty, by simp, Or.inl (Set.empty_disjoint _), fun x _ => N.level_between h (fun x hx => ?_) x⟩
      by_cases hcv : c = φ v
      · rw [hcv]
        refine H.reg v hv x ?_
        rintro rfl
        rw [sub_self, gauge₁_zero] at hx; linarith
      · exact regular c hcv h.le x
  · obtain ⟨n1, n2⟩ := mem_erase.1 hb'
    have h := far (φ b) (mem_image_of_mem _ (mem_union_left _ n2)) fun h => n1 (hinj b n2 h)
    rw [(N.level_outside h x).1, (N.level_outside h x).2]
    exact H.reg b n2 x hxb

/-- **The polyhedral Schoenflies theorem**, first form (Alexander 1924). A piecewise-linear homeomorphism of space carries a given
triangulated sphere to the boundary of a simplex. -/
theorem Triangles.TriSphere.isStandard (hQ₀ : Q₀.TriSphere) (b : AffineBasis (Option (Option (Fin 2))) ℝ (Fin 3 → ℝ)) :
    IsStandard b (area ℝ Q₀.P univ) := by
  set V := verts Q₀.P univ with hV
  obtain ⟨φ, hφ⟩ := exists_generic_form ((V ×ˢ V).image (fun p => p.1 - p.2) |>.filter fun w => w ≠ 0) fun w hw => (mem_filter.1 hw).2
  have hinj : ∀ p ∈ V, ∀ q ∈ V, φ p = φ q → p = q := fun p hp q hq h => by
    by_contra hn
    refine hφ (p - q) (mem_filter.2 ⟨mem_image.2 ⟨(p, q), mem_product.2 ⟨hp, hq⟩, rfl⟩, sub_ne_zero.2 hn⟩) ?_
    rw [map_sub, h, sub_self]
  have hvert : ∀ t k, Q₀.P t k ∈ V := fun t k => mem_verts.2 ⟨t, mem_univ _, k, rfl⟩
  have hne : ∀ t k l, k ≠ l → φ (Q₀.P t k) ≠ φ (Q₀.P t l) := fun t k l hkl h => hkl (Q₀.injective t (hinj _ (hvert t k) _ (hvert t l) h))
  obtain ⟨t₀, -⟩ := hQ₀.conn.1
  obtain ⟨e₀, he₀⟩ : ∃ e₀, φ e₀ = 1 := by
    have h := sub_ne_zero.2 (hne t₀ 0 1 (by decide))
    refine ⟨(φ (Q₀.P t₀ 0) - φ (Q₀.P t₀ 1))⁻¹ • (Q₀.P t₀ 0 - Q₀.P t₀ 1), ?_⟩
    rw [map_smul, map_sub, smul_eq_mul, inv_mul_cancel₀ h]
  -- remove the corners
  have key : ∀ (B : Finset (Fin 3 → ℝ)), B ⊆ V → ∀ A, Corners Q₀ φ B A → IsStandard b A := by
    intro B
    induction B using Finset.strongInduction with
    | H B ih =>
      intro hB A H
      rcases B.eq_empty_or_nonempty with rfl | ⟨v, hv⟩
      · obtain ⟨S, _, _, Q, hQ, rfl⟩ := H.sphere
        exact hQ.isStandard_of_germs he₀ (fun x hx => H.up x hx (notMem_empty _)) (fun x hx => H.down x hx (notMem_empty _))
          fun c => H.level c (by simp)
      · obtain ⟨t, -, k, hk⟩ := mem_verts.1 (hB hv)
        obtain ⟨A', H', hA'⟩ := H.exists_step hQ₀ he₀ hv ⟨t, k, hk⟩ (fun t a c h => by
            obtain ⟨k, rfl, rfl, rfl⟩ := h
            constructor <;> rw [map_sub, sub_ne_zero] <;> apply hne
            exacts [(by decide : ∀ k : Fin 3, k + 1 ≠ k) k, (by decide : ∀ k : Fin 3, k + 2 ≠ k) k]) (fun w hw h => hinj w (hB hw) v (hB hv) h)
        exact hA' b (ih _ (erase_ssubset hv) ((erase_subset _ _).trans hB) A' H')
  have hoff : ∀ x ∈ area ℝ Q₀.P univ, x ∉ V → (∃ d u u', Germ φ (area ℝ Q₀.P univ) x d u u') ∧
      ∃ d u u', Germ (-φ) (area ℝ Q₀.P univ) x d u u' := fun x hx hxV => by
    have hxv : ∀ t k, Q₀.P t k ≠ x := fun t k h => hxV (h ▸ hvert t k)
    exact ⟨hQ₀.exists_germ hne hx hxv, hQ₀.exists_germ (fun t k l hkl h => hne t k l hkl (neg_injective h)) hx hxv⟩
  have hc := isClosed_area Q₀ univ
  refine key V subset_rfl _ ⟨⟨S₀, inferInstance, inferInstance, Q₀, hQ₀, rfl⟩, fun _ _ => Filter.Eventually.of_forall fun _ => Iff.rfl,
    fun x hx hxV => Or.inr (hoff x hx hxV).1, fun x hx hxV => Or.inr (hoff x hx hxV).2, fun c hc => ?_, fun v hv x hxv => ?_⟩
  · exact ⟨∅, isPreconnected_empty, by simp, Or.inl (Set.empty_disjoint _), fun x _ =>
      level_iff_of_vertices (fun t k => hc _ (hvert t k)) x⟩
  · have hxV : φ x = φ v → x ∉ V := fun h h' => hxv (hinj x h' v hv h)
    constructor
    · intro hx
      obtain ⟨d, u, u', g⟩ := (hoff x (upper_subset hc _ hx) (hxV hx.1)).2
      have := g.mem_upper
      rwa [upper_neg, LinearMap.neg_apply, neg_neg, hx.1] at this
    · intro hx
      obtain ⟨d, u, u', g⟩ := (hoff x (lower_subset hc _ hx) (hxV hx.1)).1
      have := g.mem_upper
      rwa [hx.1] at this

end QOU.MathlibExt.PL
