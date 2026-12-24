/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Skein.Position
import BraidKnotOctonion.Topology.PL.Skein.Corner
import BraidKnotOctonion.Topology.PL.Markov.Reduce

set_option autoImplicit false

/-!
# Turning the rest of a skein triple

Let a skein triple be in position. The two strands of the crossing already run round the axis in the
positive direction. Throw every other edge that runs in the negative direction across the axis,
without touching the convex hull of the crossing (`SkeinAt.throw`). The same fans serve the three
links, and at the end all edges of the rest turn positively (`SkeinAt.exists_closed`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink

variable {S : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))} {a b c d m u v z : Fin 3 → ℝ} {μ κ ν : ℝ}
  {P N O : PolygonalLink ℝ (Fin 3 → ℝ)}

/-- A functional that is smaller at `p` than on `T` keeps `p` out of the convex hull of `T`. -/
lemma not_mem_hull {f : (Fin 3 → ℝ) →ᵃ[ℝ] ℝ} {p : Fin 3 → ℝ} {T : Set (Fin 3 → ℝ)}
    (hT : ∀ t ∈ T, f p < f t) : p ∉ convexHull ℝ T := by
  have hc : Convex ℝ {t | f p < f t} := by
    intro x hx y hy s t hs ht hst
    simp only [mem_setOf_eq] at hx hy ⊢
    obtain rfl : s = 1 - t := by linarith
    have e : (1 - t) • x + t • y = pt x y t := by unfold pt; module
    rw [e, aff_pt]
    rcases ht.eq_or_lt with rfl | ht
    · linarith
    · nlinarith [mul_pos ht (sub_pos.2 hy), mul_nonneg hs (sub_pos.2 hx).le]
  exact fun h => lt_irrefl (f p) (convexHull_min hT hc h)

/-- **The four ends are corners of the hull of the crossing.** -/
lemma Crossing.corner (h : Crossing a b c d m μ κ ν) {p : Fin 3 → ℝ}
    (hp : p = a ∨ p = b ∨ p = c ∨ p = d) : p ∉ convexHull ℝ (({a, b, c, d, m} : Set (Fin 3 → ℝ)) \ {p}) := by
  obtain ⟨fX, fY, fZ, C, -⟩ := h.exists_chart
  have := h.μ0; have := h.μ1; have := h.κ0; have := h.κ1
  rcases hp with rfl | rfl | rfl | rfl
  · refine not_mem_hull (f := affAt (pt p b μ) fX) ?_
    rintro t ⟨rfl | rfl | rfl | rfl | rfl, ht⟩
    · exact absurd rfl ht
    all_goals simp only [C.Xa, C.Xb, C.Xc, C.Xd, C.Xm]; linarith
  · refine not_mem_hull (f := -affAt (pt a p μ) fX) ?_
    rintro t ⟨rfl | rfl | rfl | rfl | rfl, ht⟩
    · simp only [aff_neg, C.Xa, C.Xb]; linarith
    · exact absurd rfl ht
    all_goals simp only [aff_neg, C.Xb, C.Xc, C.Xd, C.Xm]; linarith
  · refine not_mem_hull (f := affAt (pt a b μ) fY) ?_
    rintro t ⟨rfl | rfl | rfl | rfl | rfl, ht⟩
    · simp only [C.Ya, C.Yc]; linarith
    · simp only [C.Yb, C.Yc]; linarith
    · exact absurd rfl ht
    · simp only [C.Yd, C.Yc]; linarith
    · simp only [C.Ym, C.Yc]; linarith
  · refine not_mem_hull (f := -affAt (pt a b μ) fY) ?_
    rintro t ⟨rfl | rfl | rfl | rfl | rfl, ht⟩
    · simp only [aff_neg, C.Ya, C.Yd]; linarith
    · simp only [aff_neg, C.Yb, C.Yd]; linarith
    · simp only [aff_neg, C.Yc, C.Yd]; linarith
    · exact absurd rfl ht
    · simp only [aff_neg, C.Ym, C.Yd]; linarith

namespace SkeinAt

variable (h : SkeinAt S a b c d m μ κ ν P N O)
include h

/-- No edge of the rest lies in the hull of the crossing. -/
lemma not_both {x y : Fin 3 → ℝ} (he : (x, y) ∈ S) (hx : x ∈ convexHull ℝ {a, b, c, d, m})
    (hy : y ∈ convexHull ℝ {a, b, c, d, m}) : False := by
  have hsub := fun z hz => h.clean _ he z ((convex_convexHull ℝ _).segment_subset hx hy hz) hz
  exact (segment_infinite (h.ne he)) ((Set.toFinite {a, b, c, d}).subset fun z hz => by
    simpa using hsub z hz)

/-- An edge of the rest that meets the crossing ends there. -/
lemma end_of_mem (he : (u, v) ∈ S) (hz : z ∈ convexHull ℝ {a, b, c, d, m}) (hz' : z ∈ segment ℝ u v) :
    (z = a ∨ z = b ∨ z = c ∨ z = d) ∧ (z = u ∨ z = v) := by
  have h1 := h.clean _ he z hz hz'
  refine ⟨h1, ?_⟩
  have hu : (u, v) ∈ P.dedges := by
    rw [h.pass]; exact mem_insert_of_mem _ (mem_insert_of_mem _ he)
  have key : ∀ {x y}, (x, y) ∈ P.dedges → x ∈ convexHull ℝ {a, b, c, d, m} →
      y ∈ convexHull ℝ {a, b, c, d, m} → z ∈ segment ℝ x y → z = u ∨ z = v := by
    intro x y hxy hx hy hz
    refine (dedges_meet hu hxy (fun e => ?_) hz' hz).imp And.left And.left |>.symm
    rw [e] at he
    exact h.not_both he hx hy
  have k1 : (a, b) ∈ P.dedges := by rw [h.pass]; exact mem_insert _ _
  have k2 : (c, d) ∈ P.dedges := by rw [h.pass]; exact mem_insert_of_mem _ (mem_insert _ _)
  rcases h1 with rfl | rfl | rfl | rfl
  · exact key k1 c5a c5b (left_mem_segment ℝ _ _)
  · exact key k1 c5a c5b (right_mem_segment ℝ _ _)
  · exact key k2 c5c c5d (left_mem_segment ℝ _ _)
  · exact key k2 c5c c5d (right_mem_segment ℝ _ _)

/-- **The crossing leaves heights clear on every edge of the rest.** -/
theorem leaves (he : (u, v) ∈ S) : Leaves (convexHull ℝ {a, b, c, d, m}) u v := by
  refine leaves_hull (Set.toFinite _) (h.ne he) fun p hp hpK => ?_
  obtain ⟨h1, h2⟩ := h.end_of_mem he hpK hp
  refine ⟨?_, h.cross.corner h1, h2, ?_⟩
  · rcases h1 with rfl | rfl | rfl | rfl <;> simp
  · rintro q ⟨hq, hq'⟩
    by_contra hne
    have h3 := (h.end_of_mem he hq hq').2
    rcases h2 with rfl | rfl <;> rcases h3 with rfl | rfl
    · exact hne rfl
    · exact h.not_both he hpK hq
    · exact h.not_both he hq hpK
    · exact hne rfl

/-- **Throw one edge of the rest**, in all three links. -/
theorem throw (hP : NoFlat P) (he : (u, v) ∈ S) (hneg : turn u v < 0) :
    ∃ l P' N' O', SkeinAt ((S \ {(u, v)}) ∪ fanEdges u l) a b c d m μ κ ν P' N' O' ∧
      Throw P u v l P' ∧ DeltaEquiv N N' ∧ DeltaEquiv O O' := by
  have hu : ∀ {L : PolygonalLink ℝ (Fin 3 → ℝ)} {R}, L.dedges = R ∪ S → (u, v) ∈ L.dedges :=
    fun hL => by rw [hL]; exact Or.inr he
  have eP : P.dedges = {(a, b), (c, d)} ∪ S := by rw [h.pass]; ext e; simp; tauto
  have eN : N.dedges = {(a, m), (m, b), (c, d)} ∪ S := by rw [h.other]; ext e; simp; tauto
  have eO : O.dedges = {(a, d), (c, b)} ∪ S := by rw [h.smooth]; ext e; simp; tauto
  obtain ⟨l, P', hP', hl⟩ := exists_throw (W := ∅) (Y := ∅) (Z := ∅) (X := ∅) hP (hu eP) hneg
    (h.leaves he) finite_empty finite_empty finite_empty (by simp) finite_empty
  have hok := hP'.ok
  have hoff := hl.off
  rw [pt_zero] at hoff
  have hS : ∀ e ∈ S, e ≠ (u, v) → segment ℝ e.1 e.2 ⊆ rest P u v := fun e he' hne z hz =>
    mem_rest.2 ⟨e, by rw [eP]; exact Or.inr he', hne, hz⟩
  have key : ∀ {L : PolygonalLink ℝ (Fin 3 → ℝ)} {R : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))},
      L.dedges = R ∪ S → (∀ e ∈ R, e.1 ∈ convexHull ℝ {a, b, c, d, m} ∧
        e.2 ∈ convexHull ℝ {a, b, c, d, m}) →
      ∃ L', Throw L u v l L' ∧ L'.dedges = R ∪ ((S \ {(u, v)}) ∪ fanEdges u l) := by
    intro L R hL hR
    have hR' : ∀ e ∈ R, e ≠ (u, v) := fun e he' e' =>
      h.not_both he (by have := (hR e he').1; rwa [e'] at this) (by have := (hR e he').2; rwa [e'] at this)
    obtain ⟨L', hL'⟩ := Throw.exists_link (hu hL) hneg hok (fun e he' hne => by
      have hok' : FanOK v (pt u v 0) l := by rwa [pt_zero]
      have := hok'.off_of_ends (S := segment ℝ e.1 e.2) hneg le_rfl zero_le_one
      rw [pt_zero] at this
      refine this ?_
      rintro z ⟨hz, hz'⟩
      have hz2 : z ∈ segment ℝ u v := by
        refine hoff ⟨hz, ?_⟩
        rw [hL] at he'
        rcases he' with he' | he'
        · exact Or.inl ((convex_convexHull ℝ _).segment_subset (hR e he').1 (hR e he').2 hz')
        · exact Or.inr (hS e he' hne hz')
      rcases dedges_meet he' (hu hL) hne hz' hz2 with h1 | h1
      · exact Or.inl h1.2
      · exact Or.inr h1.2)
    refine ⟨L', hL', ?_⟩
    rw [hL'.eq, hL]
    ext e
    simp only [mem_union, mem_diff, mem_singleton_iff]
    have := hR' e
    tauto
  obtain ⟨P₁, tP, eP'⟩ := key eP (by
    rintro e (rfl | rfl)
    exacts [⟨c5a, c5b⟩, ⟨c5c, c5d⟩])
  obtain ⟨N₁, tN, eN'⟩ := key eN (by
    rintro e (rfl | rfl | rfl)
    exacts [⟨c5a, c5m⟩, ⟨c5m, c5b⟩, ⟨c5c, c5d⟩])
  obtain ⟨O₁, tO, eO'⟩ := key eO (by
    rintro e (rfl | rfl)
    exacts [⟨c5a, c5d⟩, ⟨c5c, c5b⟩])
  refine ⟨l, P₁, N₁, O₁, ⟨h.cross, ?_, ?_, ?_, ?_⟩, tP, tN.deltaEquiv, tO.deltaEquiv⟩
  · rintro e (he' | he') z hz hz'
    · exact h.clean e he'.1 z hz hz'
    · exact h.clean _ he z hz (hoff ⟨fanEdges_sub e he' hz', Or.inl hz⟩)
  · rw [eP']; ext e; simp; tauto
  · rw [eN']; ext e; simp; tauto
  · rw [eO']; ext e; simp; tauto

end SkeinAt

/-- **The rest of a skein triple in position can be turned**: all its edges run round the axis in the
positive direction. -/
theorem SkeinAt.exists_closed (h : SkeinAt S a b c d m μ κ ν P N O) (hs : Stand a b c d m μ)
    (hS : ∀ e ∈ S, turn e.1 e.2 ≠ 0) :
    ∃ S' P' N' O', SkeinAt S' a b c d m μ κ ν P' N' O' ∧ (∀ e ∈ S', 0 < turn e.1 e.2) ∧
      DeltaEquiv P P' ∧ DeltaEquiv N N' ∧ DeltaEquiv O O' := by
  have hP : NoFlat P := fun e he => by
    rw [h.pass] at he
    rcases he with rfl | rfl | he
    · exact hs.ab.ne'
    · exact hs.cd.ne'
    · exact hS e he
  clear hS
  induction hn : (badSet P).ncard using Nat.strong_induction_on generalizing S P N O with
  | _ n ih =>
    by_cases hb : ∃ e ∈ S, turn e.1 e.2 < 0
    · obtain ⟨⟨u, v⟩, he, hneg⟩ := hb
      obtain ⟨l, P₁, N₁, O₁, h₁, tP, dN, dO⟩ := h.throw hP he hneg
      obtain ⟨S', P', N', O', h', hpos, eP, eN, eO⟩ :=
        ih _ (by have := tP.card; omega) h₁ (tP.noFlat hP) rfl
      exact ⟨S', P', N', O', h', hpos, .trans _ _ _ tP.deltaEquiv eP, .trans _ _ _ dN eN,
        .trans _ _ _ dO eO⟩
    · push_neg at hb
      refine ⟨S, P, N, O, h, fun e he => lt_of_le_of_ne (hb e he) (hP e ?_).symm, .refl _, .refl _,
        .refl _⟩
      rw [h.pass]; exact mem_insert_of_mem _ (mem_insert_of_mem _ he)

end QOU.MathlibExt.PL
