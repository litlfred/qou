/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.ConnectedSum.TriangleHost
import QOU.Transcendental.BraidKnotOctonion.ConnectedSum.Carry

set_option autoImplicit false

/-!
# A small arc on the unknot is the closed arc

* `Carries.triangle` : when `M` is a triangle with a small arc inserted and `M₁` is the closed arc,
  `M` and `M₁` are Δ-equivalent.
* `Carries.unknot` : in particular for a small arc on an edge of the unknot.

The plane of the arc leaves the apex `c` of the triangle on some side, or contains it. One of the
four points `c`, `2z - c`, `z + e`, `z - e` is on the side away from the arc, where `z` is the
place of the arc and `e` points out of the plane of the triangle. The apex moves there first.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set AffineMap Metric PolygonalLink

section

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable {M M₁ : PolygonalLink ℝ E} {N : Set (E × E)} {a b c e z x y : E}

/-- The place of the arc is off a triangle that meets the line `a b` only in an end. -/
lemma not_mem_far {χ μ : E →ₗ[ℝ] ℝ} {k l : ℝ} (hab : a ≠ b)
    (ka : χ a = k) (kb : χ b = k) (kx : χ x = k) (ky : χ y ≠ k)
    (la : μ a = l) (lb : μ b = l) (lx : μ x ≠ l) (hz : z ∈ openSegment ℝ a b) {u : E}
    (hu : u = a ∨ u = b) : z ∉ convexHull ℝ {y, u, x} := by
  intro h
  obtain ⟨h1, h2, -⟩ := openSegment_facts hab hz
  have ku : χ u = k := by rcases hu with rfl | rfl <;> assumption
  have lu : μ u = l := by rcases hu with rfl | rfl <;> assumption
  have hz' := openSegment_subset_segment ℝ _ _ hz
  have h3 := edge_plane lu lx (cone_plane ku kx ky h (apply_segment ka kb hz'))
    (apply_segment la lb hz')
  rcases hu with rfl | rfl
  · exact h1 h3
  · exact h2 h3

/-- **A triangle with a small arc inserted is the closed arc.** The functional `χ` vanishes on the
directions of the triangle and `μ` on `b - a` and `e`; together `b - a`, `c - a`, `e` see every
functional. -/
theorem Carries.triangle (h : Carries M M₁ N a b z) (hN : N \ {(a, b)} = {(b, c), (c, a)})
    (hab : a ≠ b) (hz : z ∈ openSegment ℝ a b) {χ μ : E →ₗ[ℝ] ℝ} (kb : χ b = χ a) (kc : χ c = χ a)
    (ke : χ e ≠ 0) (lb : μ b = μ a) (lc : μ c ≠ μ a) (le : μ e = 0)
    (span : ∀ ψ : E →ₗ[ℝ] ℝ, ψ b = ψ a → ψ c = ψ a → ψ e = 0 → ψ = 0) : DeltaEquiv M M₁ := by
  have hz' := openSegment_subset_segment ℝ _ _ hz
  have kz : χ z = χ a := apply_segment rfl kb hz'
  have lz : μ z = μ a := apply_segment rfl lb hz'
  set c' := (2 : ℝ) • z - c with hc'
  set w := z + e with hw
  set w' := z - e with hw'
  have kc' : χ c' = χ a := by rw [hc', map_sub, map_smul, kz, kc, smul_eq_mul]; ring
  have kw : χ w ≠ χ a := fun g => ke (by rw [hw, map_add, kz] at g; linarith)
  have kw' : χ w' ≠ χ a := fun g => ke (by rw [hw', map_sub, kz] at g; linarith)
  have lc' : μ c' ≠ μ a := fun g => lc (by
    rw [hc', map_sub, map_smul, lz, smul_eq_mul] at g; linarith)
  have lw : μ w = μ a := by rw [hw, map_add, lz, le, add_zero]
  have lw' : μ w' = μ a := by rw [hw', map_sub, lz, le, sub_zero]
  -- the six triangles that the apex crosses
  let Z : Set E := (convexHull ℝ {w, b, c} ∪ convexHull ℝ {c, w, a}) ∪
    ((convexHull ℝ {w', b, c} ∪ convexHull ℝ {c, w', a}) ∪
      (convexHull ℝ {c', b, w} ∪ convexHull ℝ {w, c', a}))
  have cl : ∀ u v w : E, IsClosed (convexHull ℝ {u, v, w}) := fun u v w =>
    (((finite_singleton w).insert v).insert u).isCompact_convexHull.isClosed
  have hZ : IsClosed Z := ((cl _ _ _).union (cl _ _ _)).union
    (((cl _ _ _).union (cl _ _ _)).union ((cl _ _ _).union (cl _ _ _)))
  have swap : ∀ u v w : E, ({u, v, w} : Set E) = {u, w, v} := fun u v w => by
    ext x; simp only [mem_insert_iff, mem_singleton_iff]; tauto
  have hzZ : z ∉ Z := by
    rintro ((g | g) | (g | g) | (g | g))
    · exact not_mem_far hab rfl kb kc kw rfl lb lc hz (.inr rfl) g
    · exact not_mem_far hab rfl lb lw lc rfl kb kw hz (.inl rfl) (swap c w a ▸ g)
    · exact not_mem_far hab rfl kb kc kw' rfl lb lc hz (.inr rfl) g
    · exact not_mem_far hab rfl lb lw' lc rfl kb kw' hz (.inl rfl) (swap c w' a ▸ g)
    · exact not_mem_far hab rfl lb lw lc' rfl kb kw hz (.inr rfl) g
    · exact not_mem_far hab rfl kb kc' kw rfl lb lc' hz (.inl rfl) (swap w c' a ▸ g)
  obtain ⟨δ, hδ, hd⟩ := exists_ball_disjoint (isCompact_singleton (x := z)) hZ
    (Set.disjoint_singleton_left.2 hzZ)
  obtain ⟨n, s, t, p, q, K, K₁, hT, hP, hb, hK, eK, hK₁, eK₁⟩ := h δ hδ
  have D : ∀ i, Disjoint (segment ℝ (s i) (t i)) Z := fun i => (hd z rfl).mono_left (hb i)
  have d1 : ∀ i, Disjoint (segment ℝ (s i) (t i)) (convexHull ℝ {w, b, c}) := fun i =>
    (D i).mono_right (subset_union_left.trans subset_union_left)
  have d2 : ∀ i, Disjoint (segment ℝ (s i) (t i)) (convexHull ℝ {c, w, a}) := fun i =>
    (D i).mono_right (subset_union_right.trans subset_union_left)
  have d3 : ∀ i, Disjoint (segment ℝ (s i) (t i)) (convexHull ℝ {w', b, c}) := fun i =>
    (D i).mono_right (subset_union_left.trans (subset_union_left.trans subset_union_right))
  have d4 : ∀ i, Disjoint (segment ℝ (s i) (t i)) (convexHull ℝ {c, w', a}) := fun i =>
    (D i).mono_right (subset_union_right.trans (subset_union_left.trans subset_union_right))
  have d5 : ∀ i, Disjoint (segment ℝ (s i) (t i)) (convexHull ℝ {c', b, w}) := fun i =>
    (D i).mono_right (subset_union_left.trans (subset_union_right.trans subset_union_right))
  have d6 : ∀ i, Disjoint (segment ℝ (s i) (t i)) (convexHull ℝ {w, c', a}) := fun i =>
    (D i).mono_right (subset_union_right.trans (subset_union_right.trans subset_union_right))
  have side : ∀ {u v w : E}, segment ℝ v w ⊆ convexHull ℝ {u, v, w} := fun {u v w} => by
    rw [← convexHull_pair]; exact convexHull_mono (subset_insert _ _)
  have side' : ∀ {u v w : E}, segment ℝ u v ⊆ convexHull ℝ {u, v, w} := fun {u v w} => by
    rw [← convexHull_pair]; exact convexHull_mono (by rintro x (rfl | rfl) <;> simp)
  have side'' : ∀ {u v w : E}, segment ℝ v u ⊆ convexHull ℝ {u, v, w} := fun {u v w} => by
    rw [segment_symm]; exact side'
  have eK : K.dedges = triEdges a b c s t p q := by rw [eK, insEdges, hN]; rfl
  obtain ⟨Kw, eKw⟩ := exists_triEdges hT hP hab (rfl : χ a = χ a) kb kw fun i =>
    Set.disjoint_union_right.2 ⟨(d1 i).mono_right side'', (d2 i).mono_right side⟩
  obtain ⟨Kw', eKw'⟩ := exists_triEdges hT hP hab (rfl : χ a = χ a) kb kw' fun i =>
    Set.disjoint_union_right.2 ⟨(d3 i).mono_right side'', (d4 i).mono_right side⟩
  obtain ⟨Kc', eKc'⟩ := exists_triEdges hT hP hab (rfl : μ a = μ a) lb lc' fun i =>
    Set.disjoint_union_right.2 ⟨(d5 i).mono_right side'', (d6 i).mono_right side⟩
  have hw₁ := deltaEquiv_swing hP rfl kb kc kw rfl lb lw lc d1 d2 eK eKw
  have hw₂ := deltaEquiv_swing hP rfl kb kc kw' rfl lb lw' lc d3 d4 eK eKw'
  have hc₁ := deltaEquiv_swing hP rfl lb lw lc' rfl kb kc' kw d5 d6 eKw eKc'
  -- the plane of the arc
  obtain ⟨ψ, d, hp, hq, H⟩ := hT.plane
  obtain ⟨ha, hb'⟩ := hP.apply hp hq
  have hψz : ψ z = d := apply_segment ha hb' hz'
  have fin : ∀ {x : E} {K' : PolygonalLink ℝ E}, DeltaEquiv K K' →
      K'.dedges = triEdges a b x s t p q → d < ψ x → DeltaEquiv M M₁ := fun hKK' eK' hx =>
    Relation.EqvGen.trans _ _ _ hK (Relation.EqvGen.trans _ _ _ hKK'
      (Relation.EqvGen.trans _ _ _ (Relation.EqvGen.symm _ _
        (deltaEquiv_of_apex hT hP hab hp hq H hx eK₁ eK')) (Relation.EqvGen.symm _ _ hK₁)))
  by_cases h1 : ψ c = d
  · by_cases h2 : ψ e = 0
    · -- then the plane would contain everything, the arc included
      exfalso
      have h0 : ψ = 0 := span ψ (hb'.trans ha.symm) (h1.trans ha.symm) h2
      obtain ⟨_ | i, hi⟩ := hT.sys.ends none
      · exact hT.ne hi.symm
      · have hd0 : d = 0 := by rw [← ha, h0]; rfl
        have hall : ∀ x ∈ segment ℝ (s i) (t i), x = p ∨ x = q := fun x hx =>
          (H i x hx).2 (by rw [h0, hd0]; rfl)
        have hst : s i ≠ t i := hT.sys.ne (some i)
        have hm : lineMap (s i) (t i) (1 / 2 : ℝ) ∈ openSegment ℝ (s i) (t i) :=
          mem_openSegment_iff_lineMap.2 ⟨_, by constructor <;> norm_num, rfl⟩
        obtain ⟨m1, m2, -⟩ := openSegment_facts hst hm
        have g1 : s i = p := hi
        rcases hall _ (openSegment_subset_segment ℝ _ _ hm) with g | g
        · exact m1 (g.trans g1.symm)
        · rcases hall _ (right_mem_segment ℝ _ _) with g' | g'
          · exact hst (g1.trans g'.symm)
          · exact m2 (g.trans g'.symm)
    · rcases lt_or_gt_of_ne h2 with h3 | h3
      · exact fin hw₂ eKw' (by rw [hw', map_sub, hψz]; linarith)
      · exact fin hw₁ eKw (by rw [hw, map_add, hψz]; linarith)
  · rcases lt_or_gt_of_ne h1 with h3 | h3
    · exact fin (Relation.EqvGen.trans _ _ _ hw₁ hc₁) eKc'
        (by rw [hc', map_sub, map_smul, hψz, smul_eq_mul]; linarith)
    · exact fin (Relation.EqvGen.refl _) eK h3

end

/-! ## The unknot -/

lemma dedges_unknot : unknot.dedges = {((![0, 0, 0] : Fin 3 → ℝ), ![1, 0, 0]),
    (![1, 0, 0], ![0, 1, 0]), (![0, 1, 0], ![0, 0, 0])} := by
  ext e
  constructor
  · rintro ⟨-, j, rfl⟩
    fin_cases j
    exacts [Or.inl rfl, Or.inr (Or.inl rfl), Or.inr (Or.inr rfl)]
  · rintro (rfl | rfl | rfl)
    exacts [⟨(0 : Fin 1), (0 : Fin 3), rfl⟩, ⟨(0 : Fin 1), (1 : Fin 3), rfl⟩,
      ⟨(0 : Fin 1), (2 : Fin 3), rfl⟩]

/-- The three coordinates are independent functionals. -/
lemma functional_eq_zero {ψ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} (h1 : ψ ![1, 0, 0] = ψ ![0, 0, 0])
    (h2 : ψ ![0, 1, 0] = ψ ![0, 0, 0]) (h3 : ψ ![0, 0, 1] = 0) : ψ = 0 := by
  have h0 : ψ ![0, 0, 0] = 0 := by
    rw [show (![0, 0, 0] : Fin 3 → ℝ) = 0 by ext i; fin_cases i <;> rfl, map_zero]
  ext i
  fin_cases i
  · refine Eq.trans ?_ (h1.trans h0)
    show ψ _ = ψ _
    congr 1; ext i; fin_cases i <;> simp
  · refine Eq.trans ?_ (h2.trans h0)
    show ψ _ = ψ _
    congr 1; ext i; fin_cases i <;> simp
  · refine Eq.trans ?_ h3
    show ψ _ = ψ _
    congr 1; ext i; fin_cases i <;> simp

/-- **An arc on the unknot is the closed arc.** -/
theorem Carries.unknot {M M₁ : PolygonalLink ℝ (Fin 3 → ℝ)} {a b z : Fin 3 → ℝ}
    (hab : (a, b) ∈ unknot.dedges) (hz : z ∈ openSegment ℝ a b)
    (H : Carries M M₁ unknot.dedges a b z) : DeltaEquiv M M₁ := by
  rw [dedges_unknot] at hab H
  have ne1 : (![1, 0, 0] : Fin 3 → ℝ) ≠ ![0, 1, 0] := fun h => by simpa using congrFun h 0
  have ne2 : (![0, 0, 0] : Fin 3 → ℝ) ≠ ![0, 1, 0] := fun h => by simpa using congrFun h 1
  have ne3 : (![0, 0, 0] : Fin 3 → ℝ) ≠ ![1, 0, 0] := fun h => by simpa using congrFun h 0
  let X : (Fin 3 → ℝ) →ₗ[ℝ] ℝ := LinearMap.proj 0
  let Y : (Fin 3 → ℝ) →ₗ[ℝ] ℝ := LinearMap.proj 1
  let Z : (Fin 3 → ℝ) →ₗ[ℝ] ℝ := LinearMap.proj 2
  have hX : ∀ x, X x = x 0 := fun _ => rfl
  have hY : ∀ x, Y x = x 1 := fun _ => rfl
  have hZ : ∀ x, Z x = x 2 := fun _ => rfl
  rcases hab with h | h | h <;> obtain ⟨rfl, rfl⟩ := Prod.mk.inj h
  · refine H.triangle (c := ![0, 1, 0]) (e := ![0, 0, 1]) (χ := Z) (μ := Y) ?_ ne3 hz
      ?_ ?_ ?_ ?_ ?_ ?_ fun ψ h1 h2 h3 => functional_eq_zero h1 h2 h3
    · ext f
      simp only [mem_diff, mem_insert_iff, mem_singleton_iff]
      constructor
      · rintro ⟨h | h, h'⟩
        · exact absurd h h'
        · exact h
      · rintro (rfl | rfl)
        · exact ⟨Or.inr (Or.inl rfl), fun h => ne3 (congrArg Prod.fst h).symm⟩
        · exact ⟨Or.inr (Or.inr rfl), fun h => ne2 (congrArg Prod.fst h).symm⟩
    all_goals simp [hY, hZ]
  · refine H.triangle (c := ![0, 0, 0]) (e := ![0, 0, 1]) (χ := Z) (μ := X + Y) ?_ ne1 hz
      ?_ ?_ ?_ ?_ ?_ ?_ fun ψ h1 h2 h3 => functional_eq_zero h2.symm (h1.trans h2.symm) h3
    · ext f
      simp only [mem_diff, mem_insert_iff, mem_singleton_iff]
      constructor
      · rintro ⟨h | h | h, h'⟩
        · exact Or.inr h
        · exact absurd h h'
        · exact Or.inl h
      · rintro (rfl | rfl)
        · exact ⟨Or.inr (Or.inr rfl), fun h => ne1 (congrArg Prod.fst h).symm⟩
        · exact ⟨Or.inl rfl, fun h => ne3 (congrArg Prod.fst h)⟩
    all_goals simp [hX, hY, hZ]
  · refine H.triangle (c := ![1, 0, 0]) (e := ![0, 0, 1]) (χ := Z) (μ := X) ?_ ne2.symm hz
      ?_ ?_ ?_ ?_ ?_ ?_ fun ψ h1 h2 h3 => functional_eq_zero (h2.trans h1.symm) h1.symm h3
    · ext f
      simp only [mem_diff, mem_insert_iff, mem_singleton_iff]
      constructor
      · rintro ⟨h | h | h, h'⟩
        · exact Or.inl h
        · exact Or.inr h
        · exact absurd h h'
      · rintro (rfl | rfl)
        · exact ⟨Or.inl rfl, fun h => ne2 (congrArg Prod.fst h)⟩
        · exact ⟨Or.inr (Or.inl rfl), fun h => ne1 (congrArg Prod.fst h)⟩
    all_goals simp [hX, hZ]

end QOU.MathlibExt.PL
