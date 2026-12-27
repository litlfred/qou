/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.BisectSurface

set_option autoImplicit false

/-!
# Subdividing a surface along planes

`Refined S S'` : the surface `S'` is a subdivision of `S`. Its triangles lie in triangles of `S`, its boundary subdivides the boundary
of `S`, and it has the same Euler characteristic.

* `exists_oneSide` : each surface has a subdivision whose triangles lie on one side of a given plane,
* `exists_oneSides` : the same for finitely many planes at once,
* `exists_vertices` : each surface has a subdivision for which no edge has one of finitely many given points in its interior.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink

namespace SeifertSurface

variable {L L' L'' : PolygonalLink ℝ (Fin 3 → ℝ)}

/-- **`S'` is a subdivision of `S`.** -/
structure Refined (S : SeifertSurface L) (S' : SeifertSurface L') : Prop where
  delta : DeltaEquiv L L'
  sub : SubdividedBy L L'
  simple : S'.Simple
  conn : S.Connected → S'.Connected
  euler : S'.euler = S.euler
  range : Set.range S.pos ⊆ Set.range S'.pos
  hull : ∀ i, ∃ j, ∀ k, S'.pos (S'.tri i k) ∈ convexHull ℝ (Set.range fun l => S.pos (S.tri j l))
  cover : ∀ j, ∀ z ∈ convexHull ℝ (Set.range fun l => S.pos (S.tri j l)), ∃ i, z ∈ convexHull ℝ (Set.range fun k => S'.pos (S'.tri i k))

lemma Refined.refl {S : SeifertSurface L} (hs : S.Simple) : Refined S S :=
  ⟨Relation.EqvGen.refl _, ⟨fun _ he => ⟨_, he⟩, fun e he => ⟨e.1, e.2, he, 0, 1, le_rfl, one_pos, le_rfl,
    (pt_zero).symm, (pt_one).symm⟩⟩, hs, id, rfl, subset_rfl, fun i => ⟨i, fun k => subset_convexHull ℝ _ ⟨k, rfl⟩⟩, fun j _ h => ⟨j, h⟩⟩

lemma Refined.trans {S : SeifertSurface L} {S' : SeifertSurface L'} {S'' : SeifertSurface L''} (h : Refined S S') (h' : Refined S' S'') :
    Refined S S'' where
  delta := h.delta.trans _ _ _ h'.delta
  sub := h.sub.trans h'.sub
  simple := h'.simple
  conn := h'.conn ∘ h.conn
  euler := h'.euler.trans h.euler
  range := h.range.trans h'.range
  hull i := by
    obtain ⟨j, hj⟩ := h'.hull i
    obtain ⟨l, hl⟩ := h.hull j
    refine ⟨l, fun k => convexHull_min ?_ (convex_convexHull ℝ _) (hj k)⟩
    rintro _ ⟨r, rfl⟩; exact hl r
  cover j z hz := by
    obtain ⟨i, hi⟩ := h.cover j z hz; exact h'.cover i z hi

/-- Each triangle lies on one side of the plane `φ = c`. -/
def OneSide (S : SeifertSurface L) (φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (c : ℝ) : Prop :=
  ∀ t, (∀ k, φ (S.pos (S.tri t k)) ≤ c) ∨ ∀ k, c ≤ φ (S.pos (S.tri t k))

lemma OneSide.refined {S : SeifertSurface L} {S' : SeifertSurface L'} {φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} {c : ℝ} (h : S.OneSide φ c)
    (r : Refined S S') : S'.OneSide φ c := by
  intro i
  obtain ⟨j, hj⟩ := r.hull i
  rcases h j with h | h
  · refine Or.inl fun k => convexHull_min (t := {x | φ x ≤ c}) ?_ (convex_halfSpace_le φ.isLinear c) (hj k)
    rintro _ ⟨l, rfl⟩; exact h l
  · refine Or.inr fun k => convexHull_min (t := {x | c ≤ φ x}) ?_ (convex_halfSpace_ge φ.isLinear c) (hj k)
    rintro _ ⟨l, rfl⟩; exact h l

lemma pdir_eq (S : SeifertSurface L) : S.pdir = Prod.map S.pos S.pos '' (S.dir : Set (S.V × S.V)) := by
  ext e
  constructor
  · rintro ⟨t, k, rfl⟩; exact ⟨(_, _), Finset.mem_coe.2 (mem_dir.2 ⟨t, k, rfl, rfl⟩), rfl⟩
  · rintro ⟨⟨a, b⟩, h, rfl⟩
    obtain ⟨t, k, rfl, rfl⟩ := mem_dir.1 (Finset.mem_coe.1 h)
    exact ⟨t, k, rfl⟩

lemma pdir_finite (S : SeifertSurface L) : S.pdir.Finite := by
  rw [pdir_eq]; exact (Finset.finite_toSet _).image _

/-- **A new vertex on an edge**, in terms of points. -/
theorem exists_insert (S : SeifertSurface L) (hs : S.Simple) {a b : Fin 3 → ℝ} (h : (a, b) ∈ S.pdir) {κ : ℝ} (h0 : 0 < κ) (h1 : κ < 1) :
    ∃ (L' : PolygonalLink ℝ (Fin 3 → ℝ)) (S' : SeifertSurface L'), Refined S S' ∧ Set.range S'.pos = insert (pt a b κ) (Set.range S.pos) ∧
      ∀ e ∈ S'.pdir, e.1 = pt a b κ ∨ e.2 = pt a b κ ∨ (e ∈ S.pdir ∧ e ≠ (a, b) ∧ e ≠ (b, a)) := by
  obtain ⟨t, k, e⟩ := h
  rw [Prod.mk.injEq] at e
  obtain ⟨rfl, rfl⟩ := e
  obtain ⟨L', S', g1, g2, g3, g4, g5, g6, g7, g9, g8⟩ := exists_bisect hs (mem_dir.2 ⟨t, k, rfl, rfl⟩) h0 h1
  exact ⟨L', S', ⟨g1, g2, g3, g4, g5, g6 ▸ Set.subset_insert _ _, g7, g9⟩, g6, g8⟩

/-- A function on the space that is affine on each triangle. -/
def PLOn (S : SeifertSurface L) (h : (Fin 3 → ℝ) → ℝ) : Prop :=
  ∀ t, ∃ (ψ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (d : ℝ), ∀ x ∈ convexHull ℝ (Set.range fun k => S.pos (S.tri t k)), h x = ψ x + d

lemma PLOn.refined {S : SeifertSurface L} {S' : SeifertSurface L'} {h : (Fin 3 → ℝ) → ℝ} (hh : S.PLOn h) (r : Refined S S') : S'.PLOn h := by
  intro i
  obtain ⟨j, hj⟩ := r.hull i
  obtain ⟨ψ, d, e⟩ := hh j
  exact ⟨ψ, d, fun x hx => e x (convexHull_min (by rintro _ ⟨k, rfl⟩; exact hj k) (convex_convexHull ℝ _) hx)⟩

lemma PLOn.edge {S : SeifertSurface L} {h : (Fin 3 → ℝ) → ℝ} (hh : S.PLOn h) {a b : Fin 3 → ℝ} (hab : (a, b) ∈ S.pdir) {κ : ℝ} (h0 : 0 ≤ κ)
    (h1 : κ ≤ 1) : h (pt a b κ) = h a - κ * (h a - h b) := by
  obtain ⟨t, k, e⟩ := hab
  obtain ⟨rfl, rfl⟩ := Prod.mk.inj e
  obtain ⟨ψ, d, e⟩ := hh t
  have m1 := subset_convexHull ℝ (Set.range fun k => S.pos (S.tri t k)) ⟨k, rfl⟩
  have m2 := subset_convexHull ℝ (Set.range fun k => S.pos (S.tri t k)) ⟨k + 1, rfl⟩
  have m3 := (convex_convexHull ℝ _).segment_subset m1 m2 (pt_mem h0 h1)
  rw [e _ m1, e _ m2, e _ m3]
  unfold pt; simp only [map_add, map_smul, map_sub, smul_eq_mul]; ring

/-- **Every surface has a subdivision whose triangles lie on one side of a level** of a function that is affine on each triangle. Each new
vertex lies inside an edge that crosses the level. -/
theorem exists_level (h : (Fin 3 → ℝ) → ℝ) (c : ℝ) (S : SeifertSurface L) (hs : S.Simple) (hh : S.PLOn h) :
    ∃ (L' : PolygonalLink ℝ (Fin 3 → ℝ)) (S' : SeifertSurface L'), Refined S S' ∧
      (∀ t, (∀ k, h (S'.pos (S'.tri t k)) ≤ c) ∨ ∀ k, c ≤ h (S'.pos (S'.tri t k))) ∧
      ∀ z ∈ Set.range S'.pos, z ∈ Set.range S.pos ∨ h z = c ∧ ∃ e ∈ S.pdir, (h e.1 - c) * (h e.2 - c) < 0 ∧ z ∈ openSegment ℝ e.1 e.2 := by
  generalize hn : {e ∈ S.pdir | (h e.1 - c) * (h e.2 - c) < 0}.ncard = n
  induction n using Nat.strong_induction_on generalizing L with
  | _ n ih =>
    by_cases hex : ∃ e ∈ S.pdir, (h e.1 - c) * (h e.2 - c) < 0
    · obtain ⟨⟨a, b⟩, he, hlt⟩ := hex
      simp only at hlt
      have hne : h a - h b ≠ 0 := fun h' => by
        rw [sub_eq_zero] at h'; rw [h'] at hlt; exact absurd hlt (not_lt.2 (mul_self_nonneg _))
      set κ := (h a - c) / (h a - h b) with hκ
      have hm : κ * (h a - h b) = h a - c := div_mul_cancel₀ _ hne
      have hk : 0 < κ ∧ κ < 1 := by
        rcases mul_neg_iff.1 hlt with ⟨h1, h2⟩ | ⟨h1, h2⟩
        · have h3 : 0 < h a - h b := by linarith
          exact ⟨div_pos h1 h3, (div_lt_one h3).2 (by linarith)⟩
        · have h3 : h a - h b < 0 := by linarith
          exact ⟨div_pos_of_neg_of_neg h1 h3, (div_lt_one_of_neg h3).2 (by linarith)⟩
      have hφ : h (pt a b κ) = c := by rw [hh.edge he hk.1.le hk.2.le, hm]; ring
      obtain ⟨L₁, S₁, r₁, h1, h2⟩ := S.exists_insert hs he hk.1 hk.2
      have old : ∀ e ∈ S₁.pdir, (h e.1 - c) * (h e.2 - c) < 0 → e ∈ S.pdir ∧ e ≠ (a, b) := by
        rintro e h3 h4
        rcases h2 e h3 with h | h | h
        · rw [h, hφ, sub_self, zero_mul] at h4; exact absurd h4 (lt_irrefl _)
        · rw [h, hφ, sub_self, mul_zero] at h4; exact absurd h4 (lt_irrefl _)
        · exact ⟨h.1, h.2.1⟩
      obtain ⟨L₂, S₂, r₂, h3, h4⟩ := ih _ (by
        rw [← hn]
        refine Set.ncard_lt_ncard ⟨fun e he => ⟨(old e he.1 he.2).1, he.2⟩, fun h => ?_⟩ (S.pdir_finite.subset (Set.sep_subset _ _))
        obtain ⟨h3, h4⟩ := h ⟨he, hlt⟩
        exact (old _ h3 h4).2 rfl) S₁ r₁.simple (hh.refined r₁) rfl
      refine ⟨L₂, S₂, r₁.trans r₂, h3, fun z hz => ?_⟩
      rcases h4 z hz with h | ⟨h, e, h5, h6, h7⟩
      · rw [h1] at h
        rcases h with rfl | h
        · refine Or.inr ⟨hφ, (a, b), he, hlt, 1 - κ, κ, by linarith [hk.2], hk.1, by ring, ?_⟩
          unfold pt; module
        · exact Or.inl h
      · exact Or.inr ⟨h, e, (old e h5 h6).1, h6, h7⟩
    · push_neg at hex
      refine ⟨L, S, .refl hs, fun t => ?_, fun z hz => Or.inl hz⟩
      by_contra hcon
      push_neg at hcon
      obtain ⟨⟨i, hi⟩, ⟨j, hj⟩⟩ := hcon
      rcases (by decide : ∀ i j : Fin 3, i = j ∨ j = i + 1 ∨ i = j + 1) i j with rfl | rfl | rfl
      · linarith
      · have := hex _ ⟨t, i, rfl⟩
        simp only at this
        have h3 := mul_neg_of_pos_of_neg (sub_pos.2 hi) (sub_neg.2 hj)
        linarith
      · have := hex _ ⟨t, j, rfl⟩
        simp only at this
        have h3 := mul_neg_of_neg_of_pos (sub_neg.2 hj) (sub_pos.2 hi)
        linarith

/-- **Every surface has a subdivision whose triangles lie on one side of a plane.** The new vertices lie in the plane. -/
theorem exists_oneSide (φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (c : ℝ) (S : SeifertSurface L) (hs : S.Simple) :
    ∃ (L' : PolygonalLink ℝ (Fin 3 → ℝ)) (S' : SeifertSurface L'), Refined S S' ∧ S'.OneSide φ c ∧
      ∀ z ∈ Set.range S'.pos, z ∈ Set.range S.pos ∨ φ z = c := by
  obtain ⟨L', S', r, h1, h2⟩ := S.exists_level φ c hs fun _ => ⟨φ, 0, fun x _ => (add_zero _).symm⟩
  exact ⟨L', S', r, h1, fun z hz => (h2 z hz).imp id And.left⟩

/-- **Finitely many planes at once.** -/
theorem exists_oneSides (P : List (((Fin 3 → ℝ) →ₗ[ℝ] ℝ) × ℝ)) (S : SeifertSurface L) (hs : S.Simple) :
    ∃ (L' : PolygonalLink ℝ (Fin 3 → ℝ)) (S' : SeifertSurface L'), Refined S S' ∧ ∀ p ∈ P, S'.OneSide p.1 p.2 := by
  induction P with
  | nil => exact ⟨L, S, .refl hs, by simp⟩
  | cons p P ih =>
    obtain ⟨L₁, S₁, r₁, h1⟩ := ih
    obtain ⟨L₂, S₂, r₂, h2, -⟩ := exists_oneSide p.1 p.2 S₁ r₁.simple
    refine ⟨L₂, S₂, r₁.trans r₂, fun q hq => ?_⟩
    rcases List.mem_cons.1 hq with rfl | hq
    exacts [h2, (h1 q hq).refined r₂]

/-- **Every surface has a subdivision for which the points of a finite set `Z` are not inside edges.** The new vertices lie in `Z`. -/
theorem exists_vertices {Z : Set (Fin 3 → ℝ)} (hZ : Z.Finite) (S : SeifertSurface L) (hs : S.Simple) :
    ∃ (L' : PolygonalLink ℝ (Fin 3 → ℝ)) (S' : SeifertSurface L'), Refined S S' ∧
      (∀ e ∈ S'.pdir, ∀ z ∈ Z, z ∉ openSegment ℝ e.1 e.2) ∧ Set.range S'.pos ⊆ Set.range S.pos ∪ Z := by
  generalize hn : (Z \ Set.range S.pos).ncard = n
  induction n using Nat.strong_induction_on generalizing L with
  | _ n ih =>
    by_cases hex : ∃ e ∈ S.pdir, ∃ z ∈ Z, z ∈ openSegment ℝ e.1 e.2
    · obtain ⟨⟨a, b⟩, he, z, hz, r, κ, h1, h2, h3, h4⟩ := hex
      obtain rfl : z = pt a b κ := by rw [← h4, show r = 1 - κ by linarith]; unfold pt; module
      obtain ⟨L₁, S₁, r₁, g1, -⟩ := S.exists_insert hs he h2 (by linarith)
      have hz' : pt a b κ ∉ Set.range S.pos := by
        rintro ⟨v, hv⟩
        obtain ⟨t, k, e⟩ := he
        rw [Prod.mk.injEq] at e
        obtain ⟨rfl, rfl⟩ := e
        obtain ⟨u, l, rfl⟩ := S.used v
        have b1 := isBaryOn_pair (pos := S.pos) (A := Finset.univ.image (S.tri t)) (Finset.mem_image_of_mem _ (Finset.mem_univ k))
          (Finset.mem_image_of_mem _ (Finset.mem_univ (k + 1))) h1.le h2.le h3
        have b2 : IsBaryOn (Finset.univ.image (S.tri u)) (Pi.single (S.tri u l) (1 : ℝ)) :=
          ⟨fun w => by by_cases e : w = S.tri u l; (· subst e; simp); (· rw [Pi.single_eq_of_ne e]), by simp,
            fun w hw => Pi.single_eq_of_ne (ne_of_mem_of_not_mem (Finset.mem_image_of_mem _ (Finset.mem_univ l)) hw).symm _⟩
        have b3 := S.meets t u _ _ b1.1 b2 (by rw [b1.2, h4, ← hv]; simp [realize, Pi.single_apply, ite_smul])
        have n : S.tri t k ≠ S.tri t (k + 1) := Bisect.ne_succ S.tri_injective t k
        have c1 := congrFun b3 (S.tri t k)
        have c2 := congrFun b3 (S.tri t (k + 1))
        rw [Pi.add_apply, Pi.single_eq_same, Pi.single_eq_of_ne n, add_zero] at c1
        rw [Pi.add_apply, Pi.single_eq_same, Pi.single_eq_of_ne n.symm, zero_add] at c2
        by_cases e : S.tri t k = S.tri u l
        · rw [← e, Pi.single_eq_of_ne n.symm] at c2; exact h2.ne' c2
        · rw [Pi.single_eq_of_ne e] at c1; exact h1.ne' c1
      obtain ⟨L₂, S₂, r₂, g2, g3⟩ := ih _ (by
        rw [← hn, g1]
        refine Set.ncard_lt_ncard ⟨fun w hw => ⟨hw.1, fun h => hw.2 (Or.inr h)⟩, fun h => ?_⟩ (hZ.subset Set.diff_subset)
        exact (h ⟨hz, hz'⟩).2 (Or.inl rfl)) S₁ r₁.simple rfl
      refine ⟨L₂, S₂, r₁.trans r₂, g2, g3.trans ?_⟩
      rw [g1]
      rintro w ((rfl | h) | h)
      exacts [Or.inr hz, Or.inl h, Or.inr h]
    · push_neg at hex
      exact ⟨L, S, .refl hs, hex, Set.subset_union_left⟩

end SeifertSurface

end QOU.MathlibExt.PL
