-- mathlib-contrib candidate
/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.TriangleComplex
import BraidKnotOctonion.PLPolygonalLink

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# The standard triangulated annulus

The annulus with `N` columns has vertices `(r, k)`, row `r ∈ {0, 1, 2}` and column `k ∈ ℤ/N`.
Row `0` and row `2` are the two boundary circles and row `1` is the core circle. Each column step
`k → k + 1` carries four triangles,

* `(0,k) (0,k+1) (1,k+1)` and `(0,k) (1,k+1) (1,k)` between row `0` and the core,
* `(1,k) (1,k+1) (2,k+1)` and `(1,k) (2,k+1) (2,k)` between the core and row `2`.

Read with these vertex orders the triangles are coherently oriented, and the induced orientation
of the boundary runs forward along row `0` and backward along row `2`.

## Embedding tests

A realization `f` puts each core vertex at the midpoint of the two boundary vertices of its
column (`IsMidRealization`). Then each column is a straight rung `f(0,k) — f(1,k) — f(2,k)`.

* `rung` — weights on one half of a rung and weights on the other meet properly.
* `meets_adj` — triangles of consecutive steps separated by an affine function that vanishes on
  their common rung.
* `meets_strict` — triangles of steps strictly separated by an affine function.
* `meets_slab` — the four triangles of one step meet properly, given three separating affine
  functions and four non-degenerate triangles.

## What is a DEFINITION here

* `annulus N` — the standard annulus complex.
* `IsMidRealization f` — the core is the midpoint of each rung.
* `CoboundAnnulus P Q` — two polygons with the same number of vertices are the two boundary
  circles of an embedded realization of `annulus`, `P` along row `0` and `Q` along row `2`.
-/

namespace QOU.MathlibExt.PL

open Finset

/-- A linear functional on `ℝ³` given by its three coefficients. -/
def lin3 (a b c : ℝ) : (Fin 3 → ℝ) →ₗ[ℝ] ℝ where
  toFun x := a * x 0 + b * x 1 + c * x 2
  map_add' x y := by simp; ring
  map_smul' r x := by simp; ring

@[simp] lemma lin3_apply (a b c : ℝ) (x : Fin 3 → ℝ) :
    lin3 a b c x = a * x 0 + b * x 1 + c * x 2 := rfl

variable {N : ℕ}

/-- The next column, `k + 1` modulo `N`. -/
def nx (hN : 0 < N) (k : Fin N) : Fin N := ⟨(k.val + 1) % N, Nat.mod_lt _ hN⟩

lemma nx_ne (hN : 2 ≤ N) (k : Fin N) : nx (by omega) k ≠ k := by
  intro h
  have := congrArg Fin.val h
  simp only [nx] at this
  have hk := k.isLt
  by_cases e : k.val + 1 = N
  · rw [e, Nat.mod_self] at this; omega
  · rw [Nat.mod_eq_of_lt (by omega)] at this; omega

/-- The four triangles of the step from column `k` to column `k + 1`. -/
def annTri (hN : 0 < N) (k : Fin N) : Fin 4 → Finset (Fin 3 × Fin N) :=
  ![{(0, k), (0, nx hN k), (1, nx hN k)}, {(0, k), (1, nx hN k), (1, k)},
    {(1, k), (1, nx hN k), (2, nx hN k)}, {(1, k), (2, nx hN k), (2, k)}]

lemma annTri_card (hN : 2 ≤ N) (k : Fin N) (p : Fin 4) : (annTri (by omega) k p).card = 3 := by
  have h := nx_ne hN k
  fin_cases p <;> simp [annTri, Ne.symm h, h]

/-- **The standard annulus with `N` columns.** -/
def annulus (N : ℕ) (hN : 2 ≤ N) : TriComplex (Fin 3 × Fin N) where
  F := N * 4
  tri j := annTri (by omega) (finProdFinEquiv.symm j).1 (finProdFinEquiv.symm j).2
  card_tri j := annTri_card hN _ _

/-- An embedding test for the annulus: pairwise proper meeting of the steps' triangles. -/
theorem annulus_embedded {E : Type*} [AddCommGroup E] [Module ℝ E] (hN : 2 ≤ N)
    {f : Fin 3 × Fin N → E}
    (h : ∀ k p k' p', MeetsProperly f (annTri (by omega) k p) (annTri (by omega) k' p')) :
    (annulus N hN).Embedded f :=
  TriComplex.embedded_of_meetsProperly _ fun _ _ => h _ _ _ _

/-- The core vertex of each column is the midpoint of its rung. -/
def IsMidRealization (f : Fin 3 × Fin N → Fin 3 → ℝ) : Prop :=
  ∀ k, f (1, k) = (1 / 2 : ℝ) • (f (0, k) + f (2, k))

variable {f : Fin 3 × Fin N → Fin 3 → ℝ}

lemma mid_lin (hf : IsMidRealization f) (ℓ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (k : Fin N) :
    ℓ (f (1, k)) = (ℓ (f (0, k)) + ℓ (f (2, k))) / 2 := by
  rw [hf k, map_smul, map_add, smul_eq_mul]; ring

lemma rows_lt (hf : IsMidRealization f) (ℓ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) {c : ℝ} {k : Fin N}
    (h0 : ℓ (f (0, k)) < c) (h2 : ℓ (f (2, k)) < c) : ∀ r, ℓ (f (r, k)) < c := by
  intro r; fin_cases r
  · exact h0
  · show ℓ (f (1, k)) < c; rw [mid_lin hf]; linarith
  · exact h2

lemma rows_gt (hf : IsMidRealization f) (ℓ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) {c : ℝ} {k : Fin N}
    (h0 : c < ℓ (f (0, k))) (h2 : c < ℓ (f (2, k))) : ∀ r, c < ℓ (f (r, k)) := by
  intro r; fin_cases r
  · exact h0
  · show c < ℓ (f (1, k)); rw [mid_lin hf]; linarith
  · exact h2

lemma rows_eq (hf : IsMidRealization f) (ℓ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) {c : ℝ} {k : Fin N}
    (h0 : ℓ (f (0, k)) = c) (h2 : ℓ (f (2, k)) = c) : ∀ r, ℓ (f (r, k)) = c := by
  intro r; fin_cases r
  · exact h0
  · show ℓ (f (1, k)) = c; rw [mid_lin hf]; linarith
  · exact h2

/-- Reduction to an explicit wall set `S` in general position. -/
lemma meets_of_wall (ℓ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (c : ℝ) {A B S : Finset (Fin 3 × Fin N)}
    (hA : ∀ x ∈ A, ℓ (f x) ≤ c) (hB : ∀ x ∈ B, c ≤ ℓ (f x)) (hS : AffIndOn f S)
    (hAS : ∀ x ∈ A, ℓ (f x) = c → x ∈ S) (hBS : ∀ x ∈ B, ℓ (f x) = c → x ∈ S) :
    MeetsProperly f A B :=
  meetsProperly_of_sep ℓ c hA hB (meetsProperly_of_affInd hS
    (fun x hx => by rw [Finset.mem_filter] at hx; exact hAS x hx.1 hx.2)
    (fun x hx => by rw [Finset.mem_filter] at hx; exact hBS x hx.1 hx.2))

/-- The squared length, as the value of a linear functional. -/
lemma lin3_self_pos {d : Fin 3 → ℝ} (hd : d ≠ 0) : 0 < lin3 (d 0) (d 1) (d 2) d := by
  simp only [lin3_apply]
  by_contra h
  push_neg at h
  apply hd
  have h0 : d 0 = 0 := by nlinarith [sq_nonneg (d 0), sq_nonneg (d 1), sq_nonneg (d 2)]
  have h1 : d 1 = 0 := by nlinarith [sq_nonneg (d 0), sq_nonneg (d 1), sq_nonneg (d 2)]
  have h2 : d 2 = 0 := by nlinarith [sq_nonneg (d 0), sq_nonneg (d 1), sq_nonneg (d 2)]
  funext i; fin_cases i <;> assumption

/-- **The rung.** If the two boundary vertices of column `k` are distinct, weights on one half of
the rung and weights on either half meet properly. -/
theorem rung (hf : IsMidRealization f) (k : Fin N) (hPQ : f (0, k) ≠ f (2, k))
    {A B : Finset (Fin 3 × Fin N)}
    (hA : A ⊆ {(0, k), (1, k)} ∨ A ⊆ {(1, k), (2, k)})
    (hB : B ⊆ {(0, k), (1, k)} ∨ B ⊆ {(1, k), (2, k)}) : MeetsProperly f A B := by
  set d := f (0, k) - f (2, k) with hd
  have hd0 : d ≠ 0 := sub_ne_zero.mpr hPQ
  set ℓ := lin3 (d 0) (d 1) (d 2)
  have hpos := lin3_self_pos hd0
  have hP : ℓ (f (0, k)) = ℓ (f (1, k)) + ℓ d / 2 := by
    rw [mid_lin hf, hd, map_sub]; ring
  have hQ : ℓ (f (2, k)) = ℓ (f (1, k)) - ℓ d / 2 := by
    rw [mid_lin hf, hd, map_sub]; ring
  have h01 : (0 : Fin 3) ≠ 1 := by decide
  have h12 : (1 : Fin 3) ≠ 2 := by decide
  have hPC : f (0, k) ≠ f (1, k) := fun h => by rw [h] at hP; linarith
  have hCQ : f (1, k) ≠ f (2, k) := fun h => by rw [← h] at hQ; linarith
  have pair01 : AffIndOn f {(0, k), (1, k)} :=
    affInd_pair (by simp [h01]) hPC
  have pair12 : AffIndOn f {(1, k), (2, k)} :=
    affInd_pair (by simp [h12]) hCQ
  have mixed : ∀ {A B : Finset (Fin 3 × Fin N)}, A ⊆ {(0, k), (1, k)} →
      B ⊆ {(1, k), (2, k)} → MeetsProperly f A B := by
    intro A B hA hB
    refine meets_of_wall (-ℓ) (-ℓ (f (1, k))) (fun x hx => ?_) (fun x hx => ?_)
      (affInd_single (1, k)) (fun x hx he => ?_) (fun x hx he => ?_)
    · rcases Finset.mem_insert.mp (hA hx) with rfl | h
      · simp only [LinearMap.neg_apply]; linarith
      · rw [Finset.mem_singleton.mp h]; simp
    · rcases Finset.mem_insert.mp (hB hx) with rfl | h
      · simp
      · rw [Finset.mem_singleton.mp h]; simp only [LinearMap.neg_apply]; linarith
    · rcases Finset.mem_insert.mp (hA hx) with rfl | h
      · simp only [LinearMap.neg_apply] at he; linarith
      · simpa using h
    · rcases Finset.mem_insert.mp (hB hx) with rfl | h
      · simp
      · rw [Finset.mem_singleton.mp h] at he; simp only [LinearMap.neg_apply] at he; linarith
  rcases hA with hA | hA <;> rcases hB with hB | hB
  · exact meetsProperly_of_affInd pair01 hA hB
  · exact mixed hA hB
  · exact (mixed hB hA).symm
  · exact meetsProperly_of_affInd pair12 hA hB

variable (hN : 2 ≤ N)

include hN in
/-- The vertices of a step's triangle on its far column lie on one half of that rung. -/
lemma wall_far (k : Fin N) (p : Fin 4) {S : Finset (Fin 3 × Fin N)}
    (hS : ∀ x ∈ S, x ∈ annTri (by omega) k p ∧ x.2 = nx (by omega) k) :
    S ⊆ {(0, nx (by omega) k), (1, nx (by omega) k)} ∨
      S ⊆ {(1, nx (by omega) k), (2, nx (by omega) k)} := by
  have hne := nx_ne hN k
  fin_cases p
  · left; intro x hx; obtain ⟨h1, h2⟩ := hS x hx
    simp only [annTri, Fin.zero_eta, Fin.isValue, Matrix.cons_val_zero, Finset.mem_insert,
      Finset.mem_singleton] at h1
    rcases h1 with rfl | rfl | rfl
    · exact absurd h2.symm hne
    · simp
    · simp
  · left; intro x hx; obtain ⟨h1, h2⟩ := hS x hx
    simp only [annTri, Fin.mk_one, Fin.isValue, Matrix.cons_val_one, Matrix.cons_val_zero,
      Finset.mem_insert, Finset.mem_singleton] at h1
    rcases h1 with rfl | rfl | rfl
    · exact absurd h2.symm hne
    · simp
    · exact absurd h2.symm hne
  · right; intro x hx; obtain ⟨h1, h2⟩ := hS x hx
    simp only [annTri, Fin.reduceFinMk, Fin.isValue, Matrix.cons_val, Finset.mem_insert,
      Finset.mem_singleton] at h1
    rcases h1 with rfl | rfl | rfl
    · exact absurd h2.symm hne
    · simp
    · simp
  · right; intro x hx; obtain ⟨h1, h2⟩ := hS x hx
    simp only [annTri, Fin.reduceFinMk, Fin.isValue, Matrix.cons_val, Finset.mem_insert,
      Finset.mem_singleton] at h1
    rcases h1 with rfl | rfl | rfl
    · exact absurd h2.symm hne
    · simp
    · exact absurd h2.symm hne

include hN in
/-- The vertices of a step's triangle on its near column lie on one half of that rung. -/
lemma wall_near (k : Fin N) (p : Fin 4) {S : Finset (Fin 3 × Fin N)}
    (hS : ∀ x ∈ S, x ∈ annTri (by omega) k p ∧ x.2 = k) :
    S ⊆ {(0, k), (1, k)} ∨ S ⊆ {(1, k), (2, k)} := by
  have hne := nx_ne hN k
  fin_cases p
  · left; intro x hx; obtain ⟨h1, h2⟩ := hS x hx
    simp only [annTri, Fin.zero_eta, Fin.isValue, Matrix.cons_val_zero, Finset.mem_insert,
      Finset.mem_singleton] at h1
    rcases h1 with rfl | rfl | rfl
    · simp
    · exact absurd h2 hne
    · exact absurd h2 hne
  · left; intro x hx; obtain ⟨h1, h2⟩ := hS x hx
    simp only [annTri, Fin.mk_one, Fin.isValue, Matrix.cons_val_one, Matrix.cons_val_zero,
      Finset.mem_insert, Finset.mem_singleton] at h1
    rcases h1 with rfl | rfl | rfl
    · simp
    · exact absurd h2 hne
    · simp
  · right; intro x hx; obtain ⟨h1, h2⟩ := hS x hx
    simp only [annTri, Fin.reduceFinMk, Fin.isValue, Matrix.cons_val, Finset.mem_insert,
      Finset.mem_singleton] at h1
    rcases h1 with rfl | rfl | rfl
    · simp
    · exact absurd h2 hne
    · exact absurd h2 hne
  · right; intro x hx; obtain ⟨h1, h2⟩ := hS x hx
    simp only [annTri, Fin.reduceFinMk, Fin.isValue, Matrix.cons_val, Finset.mem_insert,
      Finset.mem_singleton] at h1
    rcases h1 with rfl | rfl | rfl
    · simp
    · exact absurd h2 hne
    · simp

lemma mem_annTri_col {hN0 : 0 < N} {k : Fin N} {p : Fin 4} {x : Fin 3 × Fin N}
    (hx : x ∈ annTri hN0 k p) : x.2 = k ∨ x.2 = nx hN0 k := by
  fin_cases p <;>
    simp only [annTri, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, Finset.mem_insert,
      Finset.mem_singleton] at hx <;>
    rcases hx with rfl | rfl | rfl <;> simp

include hN in
/-- **Consecutive steps.** If an affine function is below `c` on column `k`, equal to `c` on
column `k + 1` and above `c` on column `k + 2`, the triangles of steps `k` and `k + 1` meet
properly. -/
theorem meets_adj (hf : IsMidRealization f) (ℓ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (c : ℝ) (k : Fin N)
    (hk : ∀ r, ℓ (f (r, k)) < c) (hw : ∀ r, ℓ (f (r, nx (by omega) k)) = c)
    (hk2 : ∀ r, c < ℓ (f (r, nx (by omega) (nx (by omega) k))))
    (hPQ : f (0, nx (by omega) k) ≠ f (2, nx (by omega) k)) (p p' : Fin 4) :
    MeetsProperly f (annTri (by omega) k p) (annTri (by omega) (nx (by omega) k) p') := by
  have hN0 : 0 < N := by omega
  refine meetsProperly_of_sep ℓ c (fun x hx => ?_) (fun x hx => ?_) ?_
  · rcases mem_annTri_col hx with h | h <;> obtain ⟨r, j⟩ := x <;> simp only at h <;> subst h
    · exact (hk r).le
    · exact (hw r).le
  · rcases mem_annTri_col hx with h | h <;> obtain ⟨r, j⟩ := x <;> simp only at h <;> subst h
    · exact (hw r).ge
    · exact (hk2 r).le
  · apply rung hf _ hPQ
    · apply wall_far hN k p
      intro x hx
      rw [Finset.mem_filter] at hx
      refine ⟨hx.1, ?_⟩
      rcases mem_annTri_col hx.1 with h | h
      · obtain ⟨r, j⟩ := x; simp only at h; subst h; exact absurd hx.2 (hk r).ne
      · exact h
    · apply wall_near hN _ p'
      intro x hx
      rw [Finset.mem_filter] at hx
      refine ⟨hx.1, ?_⟩
      rcases mem_annTri_col hx.1 with h | h
      · exact h
      · obtain ⟨r, j⟩ := x; simp only at h; subst h; exact absurd hx.2 (hk2 r).ne'

/-- **Separated steps.** An affine function strictly below `c` on the two columns of step `k`
and strictly above `c` on those of step `k'`. -/
theorem meets_strict (ℓ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (c : ℝ) {hN0 : 0 < N} (k k' : Fin N)
    (hk : ∀ r, ℓ (f (r, k)) < c) (hk1 : ∀ r, ℓ (f (r, nx hN0 k)) < c)
    (hk' : ∀ r, c < ℓ (f (r, k'))) (hk'1 : ∀ r, c < ℓ (f (r, nx hN0 k'))) (p p' : Fin 4) :
    MeetsProperly f (annTri hN0 k p) (annTri hN0 k' p') := by
  refine meets_of_wall ℓ c (fun x hx => ?_) (fun x hx => ?_) affInd_empty
    (fun x hx he => ?_) (fun x hx he => ?_)
  · rcases mem_annTri_col hx with h | h <;> obtain ⟨r, j⟩ := x <;> simp only at h <;> subst h
    · exact (hk r).le
    · exact (hk1 r).le
  · rcases mem_annTri_col hx with h | h <;> obtain ⟨r, j⟩ := x <;> simp only at h <;> subst h
    · exact (hk' r).le
    · exact (hk'1 r).le
  · exfalso
    rcases mem_annTri_col hx with h | h <;> obtain ⟨r, j⟩ := x <;> simp only at h <;> subst h
    · exact (hk r).ne he
    · exact (hk1 r).ne he
  · exfalso
    rcases mem_annTri_col hx with h | h <;> obtain ⟨r, j⟩ := x <;> simp only at h <;> subst h
    · exact (hk' r).ne' he
    · exact (hk'1 r).ne' he

lemma annTri_0 (h : 0 < N) (k : Fin N) :
    annTri h k 0 = {(0, k), (0, nx h k), (1, nx h k)} := rfl
lemma annTri_1 (h : 0 < N) (k : Fin N) :
    annTri h k 1 = {(0, k), (1, nx h k), (1, k)} := rfl
lemma annTri_2 (h : 0 < N) (k : Fin N) :
    annTri h k 2 = {(1, k), (1, nx h k), (2, nx h k)} := rfl
lemma annTri_3 (h : 0 < N) (k : Fin N) :
    annTri h k 3 = {(1, k), (2, nx h k), (2, k)} := rfl

/-- **One step.** The four triangles of the step from column `k` to `k + 1` meet properly when
`μ` separates the triangles on row `0` from those on row `2` along the core edge, `λ₁` separates
the two triangles on row `0` along their diagonal, `λ₂` does the same on row `2`, and each of
the four triangles is non-degenerate. -/
theorem meets_slab {hN0 : 0 < N} (k : Fin N) (hne : nx hN0 k ≠ k)
    (μ l₁ l₂ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (c₀ c₁ c₂ : ℝ)
    (hμC : μ (f (1, k)) = c₀) (hμC' : μ (f (1, nx hN0 k)) = c₀)
    (hμP : c₀ < μ (f (0, k))) (hμP' : c₀ < μ (f (0, nx hN0 k)))
    (hμQ : μ (f (2, k)) < c₀) (hμQ' : μ (f (2, nx hN0 k)) < c₀)
    (h1P : l₁ (f (0, k)) = c₁) (h1C' : l₁ (f (1, nx hN0 k)) = c₁)
    (h1P' : c₁ < l₁ (f (0, nx hN0 k))) (h1C : l₁ (f (1, k)) < c₁)
    (h2C : l₂ (f (1, k)) = c₂) (h2Q' : l₂ (f (2, nx hN0 k)) = c₂)
    (h2C' : c₂ < l₂ (f (1, nx hN0 k))) (h2Q : l₂ (f (2, k)) < c₂)
    (t0 : crossProduct (f (0, nx hN0 k) - f (0, k)) (f (1, nx hN0 k) - f (0, k)) ≠ 0)
    (t1 : crossProduct (f (1, nx hN0 k) - f (0, k)) (f (1, k) - f (0, k)) ≠ 0)
    (t2 : crossProduct (f (1, nx hN0 k) - f (1, k)) (f (2, nx hN0 k) - f (1, k)) ≠ 0)
    (t3 : crossProduct (f (2, nx hN0 k) - f (1, k)) (f (2, k) - f (1, k)) ≠ 0)
    (p p' : Fin 4) : MeetsProperly f (annTri hN0 k p) (annTri hN0 k p') := by
  have hne' := Ne.symm hne
  have A0 : AffIndOn f (annTri hN0 k 0) := by
    rw [annTri_0]; exact affInd_triple (by simp [hne']) (by simp) (by simp) t0
  have A1 : AffIndOn f (annTri hN0 k 1) := by
    rw [annTri_1]; exact affInd_triple (by simp) (by simp) (by simp [hne]) t1
  have A2 : AffIndOn f (annTri hN0 k 2) := by
    rw [annTri_2]; exact affInd_triple (by simp [hne']) (by simp) (by simp) t2
  have A3 : AffIndOn f (annTri hN0 k 3) := by
    rw [annTri_3]; exact affInd_triple (by simp) (by simp) (by simp [hne]) t3
  -- the row-0 pair against the row-2 pair, along the core edge
  have core : ∀ {i j : Fin 4}, i.val < 2 → 2 ≤ j.val →
      MeetsProperly f (annTri hN0 k j) (annTri hN0 k i) := by
    intro i j hi hj
    refine meets_of_wall μ c₀ (fun x hx => ?_) (fun x hx => ?_) A1
      (fun x hx he => ?_) (fun x hx he => ?_)
    all_goals
      first
      | (have hj' : j = 2 ∨ j = 3 := by omega
         rcases hj' with rfl | rfl <;>
           simp only [annTri_2, annTri_3, mem_insert, mem_singleton] at hx <;>
           rcases hx with rfl | rfl | rfl <;>
           first | linarith | (rw [annTri_1]; simp [hne, hne']))
      | (have hi' : i = 0 ∨ i = 1 := by omega
         rcases hi' with rfl | rfl <;>
           simp only [annTri_0, annTri_1, mem_insert, mem_singleton] at hx <;>
           rcases hx with rfl | rfl | rfl <;>
           first | linarith | (rw [annTri_1]; simp [hne, hne']))
  have d01 : MeetsProperly f (annTri hN0 k 1) (annTri hN0 k 0) := by
    refine meets_of_wall l₁ c₁ (fun x hx => ?_) (fun x hx => ?_) A0
      (fun x hx he => ?_) (fun x hx _ => hx)
    all_goals
      simp only [annTri_0, annTri_1, mem_insert, mem_singleton] at hx
      rcases hx with rfl | rfl | rfl <;>
        first | linarith | (rw [annTri_0]; simp [hne, hne'])
  have d23 : MeetsProperly f (annTri hN0 k 3) (annTri hN0 k 2) := by
    refine meets_of_wall l₂ c₂ (fun x hx => ?_) (fun x hx => ?_) A2
      (fun x hx he => ?_) (fun x hx _ => hx)
    all_goals
      simp only [annTri_2, annTri_3, mem_insert, mem_singleton] at hx
      rcases hx with rfl | rfl | rfl <;>
        first | linarith | (rw [annTri_2]; simp [hne, hne'])
  fin_cases p <;> fin_cases p'
  · exact meetsProperly_of_affInd A0 subset_rfl subset_rfl
  · exact d01.symm
  · exact (core (i := 0) (j := 2) (by decide) (by decide)).symm
  · exact (core (i := 0) (j := 3) (by decide) (by decide)).symm
  · exact d01
  · exact meetsProperly_of_affInd A1 subset_rfl subset_rfl
  · exact (core (i := 1) (j := 2) (by decide) (by decide)).symm
  · exact (core (i := 1) (j := 3) (by decide) (by decide)).symm
  · exact core (i := 0) (j := 2) (by decide) (by decide)
  · exact core (i := 1) (j := 2) (by decide) (by decide)
  · exact meetsProperly_of_affInd A2 subset_rfl subset_rfl
  · exact d23.symm
  · exact core (i := 0) (j := 3) (by decide) (by decide)
  · exact core (i := 1) (j := 3) (by decide) (by decide)
  · exact d23
  · exact meetsProperly_of_affInd A3 subset_rfl subset_rfl

end QOU.MathlibExt.PL
