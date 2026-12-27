/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Schoenflies.GlueBalls
import Mathlib.LinearAlgebra.AffineSpace.FiniteDimensional
import Mathlib.Analysis.Convex.Combination

set_option autoImplicit false

/-!
# Simplices of lower dimension are balls

`isBallPair_convexHull`: `n + 1` affinely independent points in a finite-dimensional space span an
`n`-ball, whose boundary is the union of the hulls of all but one of the points.

Special cases: a point is a `0`-ball with empty boundary, a segment is a `1`-ball with boundary its two
ends, and a triangle is a `2`-ball with boundary its three sides.
-/

namespace QOU.MathlibExt.PL

open Set

variable {𝕜 : Type*} [Field 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]
variable {E : Type*} [AddCommGroup E] [Module 𝕜 E] [FiniteDimensional 𝕜 E]

omit [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜] in
/-- Affinely independent points are part of an affine basis with index type `Fin m`. -/
lemma exists_basis_extending {ι : Type*} {p : ι → E} (hp : AffineIndependent 𝕜 p) :
    ∃ (m : ℕ) (b : AffineBasis (Fin m) 𝕜 E) (k : ι → Fin m), Function.Injective k ∧
      ∀ i, b (k i) = p i := by
  obtain ⟨t, hst, ht, htop⟩ := exists_subset_affineIndependent_affineSpan_eq_top hp.range
  have hfin : t.Finite := finite_set_of_fin_dim_affineIndependent 𝕜 ht
  obtain ⟨m, ⟨e⟩⟩ := hfin.exists_equiv_fin
  let b : AffineBasis (Fin m) 𝕜 E :=
    (AffineBasis.mk ((↑) : t → E) ht (by rw [Subtype.range_coe]; exact htop)).reindex e
  have hb : ∀ x : t, b (e x) = x := fun x => by simp only [b, AffineBasis.reindex_apply, Equiv.symm_apply_apply]; rfl
  refine ⟨m, b, fun i => e ⟨p i, hst (mem_range_self i)⟩, fun i j h => ?_, fun i => hb _⟩
  exact hp.injective (congrArg Subtype.val (e.injective h))

/-- **Affinely independent points span a ball.** -/
theorem isBallPair_convexHull {n : ℕ} {p : Option (Fin n) → E} (hp : AffineIndependent 𝕜 p) :
    IsBallPair 𝕜 n (convexHull 𝕜 (range p)) (⋃ j, convexHull 𝕜 (p '' {j}ᶜ)) := by
  obtain ⟨m, b, k, hk, hb⟩ := exists_basis_extending hp
  set Z : Set E := {y | ∀ i, (∀ j, k j ≠ i) → b.coord i y = 0} with hZ
  have hsplit : ∀ {M : Type _} [AddCommMonoid M] (g : Fin m → M),
      (∀ i, (∀ j, k j ≠ i) → g i = 0) → ∑ i, g i = ∑ j, g (k j) := by
    intro M _ g hg
    rw [← Finset.sum_image (s := Finset.univ) (g := k) (f := g) fun i _ j _ h => hk h]
    refine (Finset.sum_subset (Finset.subset_univ _) fun i _ hi => hg i fun j hj => hi ?_).symm
    exact Finset.mem_image.mpr ⟨j, Finset.mem_univ j, hj⟩
  have hsum : ∀ y ∈ Z, ∑ j, b.coord (k j) y = 1 := fun y hy => by
    rw [← hsplit (fun i => b.coord i y) hy, b.sum_coord_apply_eq_one]
  have hself : ∀ y ∈ Z, ∑ j, b.coord (k j) y • p j = y := fun y hy => by
    have h := Finset.sum_image (s := Finset.univ) (g := k) (f := fun i => b.coord i y • b i)
      fun i _ j _ h => hk h
    simp_rw [← hb]
    rw [← h]
    conv_rhs => rw [← b.linear_combination_coord_eq_self y]
    refine Finset.sum_subset (Finset.subset_univ _) fun i _ hi => ?_
    rw [hy i fun j hj => hi (Finset.mem_image.mpr ⟨j, Finset.mem_univ j, hj⟩), zero_smul]
  have hpZ : ∀ j, p j ∈ Z := fun j i hi => by rw [← hb, b.coord_apply_ne (Ne.symm (hi j))]
  have hcp : ∀ i j, b.coord (k i) (p j) = if i = j then 1 else 0 := fun i j => by
    rw [← hb, b.coord_apply]; simp only [hk.eq_iff]
  have hzero : ∀ i, IsPolyhedron 𝕜 {y | (∀ j, k j ≠ i) → b.coord i y = 0} := fun i => by
    by_cases h : ∀ j, k j ≠ i
    · have := (IsPolyhedron.affine_le (b.coord i) (AffineMap.const 𝕜 E (0 : 𝕜))).inter
        (IsPolyhedron.affine_le (AffineMap.const 𝕜 E (0 : 𝕜)) (b.coord i))
      convert this using 1
      ext y
      exact ⟨fun h' => ⟨(h' h).le, (h' h).ge⟩, fun h' _ => le_antisymm h'.1 h'.2⟩
    · convert IsPolyhedron.univ 𝕜 (E := E) using 1
      exact eq_univ_of_forall fun y h' => absurd h' h
  have hZp : IsPolyhedron 𝕜 Z := by
    have : Z = ⋂ i, {y | (∀ j, k j ≠ i) → b.coord i y = 0} := by ext; simp [hZ]
    rw [this]
    exact IsPolyhedron.iInter hzero
  -- the hull of some of the points, in coordinates
  have hhull : ∀ (S : Set (Option (Fin n))) [DecidablePred (· ∈ S)] (y : E),
      y ∈ convexHull 𝕜 (p '' S) ↔ y ∈ Z ∧ (∀ j, 0 ≤ b.coord (k j) y) ∧ ∀ j ∉ S, b.coord (k j) y = 0 := by
    intro S _ y
    constructor
    · intro hy
      refine convexHull_min (t := {y | y ∈ Z ∧ (∀ j, 0 ≤ b.coord (k j) y) ∧
        ∀ j ∉ S, b.coord (k j) y = 0}) ?_ ?_ hy
      · rintro _ ⟨j, hj, rfl⟩
        refine ⟨hpZ j, fun i => ?_, fun i hi => ?_⟩
        · rw [hcp]; split_ifs <;> norm_num
        · rw [hcp, if_neg fun (h : i = j) => hi (h ▸ hj)]
      · have hlin : ∀ i (u v : E) (s t : 𝕜), s + t = 1 →
            b.coord i (s • u + t • v) = s * b.coord i u + t * b.coord i v := fun i u v s t h => by
          have := affine_sum (b.coord i) Finset.univ ![s, t] ![u, v] (by simpa using h)
          simpa [Fin.sum_univ_two] using this
        rintro u ⟨h1, h2, h3⟩ v ⟨h1', h2', h3'⟩ s t hs ht hst
        refine ⟨fun i hi => ?_, fun j => ?_, fun j hj => ?_⟩
        · rw [hlin _ _ _ _ _ hst, h1 i hi, h1' i hi]; ring
        · rw [hlin _ _ _ _ _ hst]
          exact add_nonneg (mul_nonneg hs (h2 j)) (mul_nonneg ht (h2' j))
        · rw [hlin _ _ _ _ _ hst, h3 j hj, h3' j hj]; ring
    · rintro ⟨h1, h2, h3⟩
      rw [← hself y h1, ← Finset.sum_filter_add_sum_filter_not Finset.univ (· ∈ S),
        Finset.sum_eq_zero (s := Finset.univ.filter fun j => ¬ j ∈ S) fun j hj => by
          rw [h3 j (Finset.mem_filter.mp hj).2, zero_smul], add_zero]
      refine (convex_convexHull 𝕜 _).sum_mem (fun j _ => h2 j) ?_ fun j hj =>
        subset_convexHull 𝕜 _ ⟨j, (Finset.mem_filter.mp hj).2, rfl⟩
      rw [← hsum y h1, ← Finset.sum_filter_add_sum_filter_not Finset.univ (· ∈ S),
        Finset.sum_eq_zero (s := Finset.univ.filter fun j => ¬ j ∈ S) fun j hj =>
          h3 j (Finset.mem_filter.mp hj).2, add_zero]
  have h := isBallPair_of_coords p (fun j => b.coord (k j)) hcp hsum hself hpZ hZp
  convert h using 1
  · ext y
    rw [← image_univ, hhull univ y]
    simp
  · ext y
    simp only [mem_iUnion, mem_setOf_eq]
    constructor
    · rintro ⟨j, hj⟩
      obtain ⟨h1, h2, h3⟩ := (hhull {j}ᶜ y).mp hj
      exact ⟨h1, h2, j, h3 j (by simp)⟩
    · rintro ⟨h1, h2, j, h3⟩
      refine ⟨j, (hhull {j}ᶜ y).mpr ⟨h1, h2, fun i hi => ?_⟩⟩
      have : i = j := by simpa using hi
      rw [this, h3]

/-- A point is a `0`-ball with empty boundary. -/
lemma isBallPair_point (a : E) : IsBallPair 𝕜 0 {a} ∅ := by
  have hp : AffineIndependent 𝕜 (fun _ : Option (Fin 0) => a) :=
    affineIndependent_of_subsingleton 𝕜 _
  have h := isBallPair_convexHull hp
  have e1 : convexHull 𝕜 (range fun _ : Option (Fin 0) => a) = {a} := by simp
  have e2 : (⋃ j : Option (Fin 0), convexHull 𝕜 ((fun _ : Option (Fin 0) => a) '' {j}ᶜ)) = ∅ := by
    simp only [iUnion_eq_empty, convexHull_eq_empty, image_eq_empty]
    intro j
    ext i
    simp [Subsingleton.elim i j]
  rwa [e1, e2] at h

/-- A segment is a `1`-ball with boundary its two ends. -/
lemma isBallPair_segment {a b : E} (hab : a ≠ b) : IsBallPair 𝕜 1 (segment 𝕜 a b) {a, b} := by
  have hp : AffineIndependent 𝕜 (fun o : Option (Fin 1) => o.elim a fun _ => b) := by
    have := affineIndependent_of_ne 𝕜 hab
    let e : Option (Fin 1) ≃ Fin 2 := (finSuccEquiv 1).symm
    convert this.comp_embedding e.toEmbedding using 1
    ext o
    rcases o with _ | i
    · simp [e]
    · have : i = 0 := Subsingleton.elim _ _
      subst this
      simp [e]
  have h := isBallPair_convexHull hp
  convert h using 1
  · rw [← convexHull_pair]
    congr 1
    ext x
    simp [Option.exists, eq_comm]
  · have e1 : (fun o : Option (Fin 1) => o.elim a fun _ => b) '' {none}ᶜ = {b} := by
      ext x; simp [Option.exists, eq_comm]
    have e2 : (fun o : Option (Fin 1) => o.elim a fun _ => b) '' {some 0}ᶜ = {a} := by
      ext x; simp [Option.exists, eq_comm]
    ext x
    simp only [mem_iUnion, Option.exists, Fin.exists_fin_one, e1, e2, convexHull_singleton,
      mem_singleton_iff, mem_insert_iff]
    tauto

/-- A triangle is a `2`-ball with boundary its three sides. -/
lemma isBallPair_triangle {a b c : E} (h : AffineIndependent 𝕜 ![a, b, c]) :
    IsBallPair 𝕜 2 (convexHull 𝕜 {a, b, c}) (segment 𝕜 a b ∪ (segment 𝕜 b c ∪ segment 𝕜 c a)) := by
  have hp : AffineIndependent 𝕜 (fun o : Option (Fin 2) => o.elim a ![b, c]) := by
    let e : Option (Fin 2) ≃ Fin 3 := (finSuccEquiv 2).symm
    convert h.comp_embedding e.toEmbedding using 1
    ext o
    rcases o with _ | i
    · simp [e]
    · fin_cases i <;> simp [e]
  have h := isBallPair_convexHull hp
  convert h using 1
  · congr 1
    ext x
    simp [Option.exists, Fin.exists_fin_two, eq_comm]
  · have e1 : (fun o : Option (Fin 2) => o.elim a ![b, c]) '' {none}ᶜ = {b, c} := by
      ext x; simp [Option.exists, Fin.exists_fin_two, eq_comm]
    have e2 : (fun o : Option (Fin 2) => o.elim a ![b, c]) '' {some 0}ᶜ = {c, a} := by
      ext x; simp [Option.exists, Fin.exists_fin_two, eq_comm, or_comm]
    have e3 : (fun o : Option (Fin 2) => o.elim a ![b, c]) '' {some 1}ᶜ = {a, b} := by
      ext x; simp [Option.exists, Fin.exists_fin_two, eq_comm]
    ext x
    simp only [mem_iUnion, Option.exists, Fin.exists_fin_two, e1, e2, e3, convexHull_pair, mem_union]
    tauto

end QOU.MathlibExt.PL
