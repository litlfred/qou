import MathlibExt.LatticeSiegelFiniteness
import Mathlib.Algebra.Order.BigOperators.Ring.Finset

/-!
# Siegel coordinates and Gram coefficients

The torus and unipotent coordinates of a frame depend only on the products `B(b_i, b_j)`, and
multiplying all of these by a scalar `c ≠ 0` multiplies the torus coordinates by `c` and does
not change the unipotent ones. So a Siegel set is stable under isometries and under scaling.
-/

namespace LatticeReduction

open Finset
open LinearMap (BilinForm)

variable {K V W : Type*} [Field K] [LinearOrder K] [AddCommGroup V] [Module K V]
  [AddCommGroup W] [Module K W] {B : BilinForm K V} {B' : BilinForm K W} (hB : PosDef B)
  (hB' : PosDef B') {n : ℕ} {b : Fin n → V} {b' : Fin n → W} {c : K} (hc : c ≠ 0)
  (h : ∀ i j, B' (b' i) (b' j) = c * B (b i) (b j))

/-- The recursion for the products of the orthogonalised frame with the frame. -/
theorem apply_orth_apply (hB : PosDef B) (b : Fin n → V) (i k : Fin n) :
    B (orth B b i) (b k) = B (b i) (b k) -
      ∑ j, if j < i then B (orth B b j) (b i) / B (orth B b j) (b j) * B (orth B b j) (b k)
        else 0 := by
  rw [orth_eq B b i, map_sub, LinearMap.sub_apply, map_sum, LinearMap.sum_apply]
  congr 1
  refine Finset.sum_congr rfl fun j _ => ?_
  split_ifs
  · rw [map_smul, LinearMap.smul_apply, smul_eq_mul, coeff, apply_orth_self hB]
  · rw [map_zero, LinearMap.zero_apply]

include hB hB' hc h

theorem apply_orth_gram (i k : Fin n) : B' (orth B' b' i) (b' k) = c * B (orth B b i) (b k) := by
  induction i using WellFoundedLT.induction generalizing k with
  | ind i ih =>
    rw [apply_orth_apply hB, apply_orth_apply hB', h, mul_sub, Finset.mul_sum]
    congr 1
    refine Finset.sum_congr rfl fun j _ => ?_
    split_ifs with hj
    · rw [ih j hj, ih j hj, ih j hj, mul_div_mul_left _ _ hc]; ring
    · rw [mul_zero]

theorem sqLen_gram (i : Fin n) : sqLen B' b' i = c * sqLen B b i := by
  rw [← apply_orth_self hB, ← apply_orth_self hB', apply_orth_gram hB hB' hc h]

theorem coeff_gram (i j : Fin n) : coeff B' b' i j = coeff B b i j := by
  rw [coeff, coeff, apply_orth_gram hB hB' hc h, sqLen_gram hB hB' hc h, mul_div_mul_left _ _ hc]

/-- Two frames with proportional Gram coefficients lie in the same Siegel sets. -/
theorem isSiegel_gram [IsStrictOrderedRing K] (hc0 : 0 < c) {t u : K} :
    IsSiegel B' t u b' ↔ IsSiegel B t u b := by
  constructor
  · intro H
    refine ⟨fun i j hj => coeff_gram hB hB' hc h i j ▸ H.coeff_le i j hj, fun i j hj => ?_⟩
    have := H.sqLen_le i j hj
    rw [sqLen_gram hB hB' hc h, sqLen_gram hB hB' hc h, mul_left_comm] at this
    exact le_of_mul_le_mul_left this hc0
  · intro H
    refine ⟨fun i j hj => (coeff_gram hB hB' hc h i j).symm ▸ H.coeff_le i j hj, fun i j hj => ?_⟩
    rw [sqLen_gram hB hB' hc h, sqLen_gram hB hB' hc h, mul_left_comm]
    exact mul_le_mul_of_nonneg_left (H.sqLen_le i j hj) hc0.le

omit hB' hc h in
/-- A family is linearly independent exactly when its torus coordinates are positive. -/
theorem linearIndependent_iff_sqLen_pos : LinearIndependent K b ↔ ∀ i, 0 < sqLen B b i := by
  refine ⟨fun h => sqLen_pos hB h, fun h => ?_⟩
  have h0 (i) : B (orth B b i) (orth B b i) ≠ 0 := (h i).ne'
  have h1 : LinearIndependent K (orth B b) := by
    rw [Fintype.linearIndependent_iff]
    intro g hg i
    have h2 := congrArg (B (orth B b i)) hg
    rw [map_sum, map_zero, Finset.sum_eq_single i] at h2
    · rw [map_smul, smul_eq_mul] at h2
      exact (mul_eq_zero.mp h2).resolve_right (h0 i)
    · intro j _ hj; rw [map_smul, orth_orthogonal hB b hj.symm, smul_zero]
    · exact fun h => absurd (mem_univ _) h
  refine linearIndependent_of_smul h1 one_ne_zero fun p => ?_
  rw [one_smul]
  exact Submodule.span_mono (Set.image_subset_range _ _) (orth_mem_span b p)

/-! ## The coordinates of the frame `v, w_1, …, w_n` -/

section Cons

omit hB' hc h
variable {v : V} {w : Fin n → V} (hvw : LinearIndependent K (Fin.cons v w : Fin (n + 1) → V))
include hvw

theorem sqLen_cons_zero : sqLen B (Fin.cons v w : Fin (n + 1) → V) 0 = B v v := by
  rw [sqLen, orth_cons hB hvw, Fin.cons_zero]

theorem sqLen_cons_succ (i : Fin n) :
    sqLen B (Fin.cons v w : Fin (n + 1) → V) i.succ = sqLen B (perp B v ∘ w) i := by
  rw [sqLen, orth_cons hB hvw, Fin.cons_succ, sqLen]

theorem coeff_cons_zero (i : Fin n) :
    coeff B (Fin.cons v w : Fin (n + 1) → V) i.succ 0 = B v (w i) / B v v := by
  rw [coeff, sqLen_cons_zero hB hvw, orth_cons hB hvw, Fin.cons_zero, Fin.cons_succ]

theorem coeff_cons_succ {i j : Fin n} (hj : j < i) :
    coeff B (Fin.cons v w : Fin (n + 1) → V) i.succ j.succ = coeff B (perp B v ∘ w) i j := by
  rw [coeff_unique (b := (Fin.cons v w : Fin (n + 1) → V)) _ (cons_decomp w)
    (cons_orthogonal hB (hvw.ne_zero 0) w) (cons_ne_zero hB hvw) (Fin.succ_lt_succ_iff.mpr hj)]
  simp only [Fin.cons_succ]

/-- If `v, w_1, …, w_n` is in a Siegel set, so is its projection to `v^⊥`. -/
theorem IsSiegel.perp {t u : K} (H : IsSiegel B t u (Fin.cons v w : Fin (n + 1) → V)) :
    IsSiegel B t u (LatticeReduction.perp B v ∘ w) where
  coeff_le i j hj := coeff_cons_succ hB hvw hj ▸ H.coeff_le _ _ (Fin.succ_lt_succ_iff.mpr hj)
  sqLen_le i j hj := by
    rw [← sqLen_cons_succ hB hvw, ← sqLen_cons_succ hB hvw]
    exact H.sqLen_le _ _ (by simpa using hj)

end Cons

omit hB' hc h in
/-- In a Siegel set the first torus coordinate is bounded in terms of the product of all. -/
theorem IsSiegel.sqLen_zero_pow_le [IsStrictOrderedRing K] {t u : K} (ht : 1 ≤ t)
    {b : Fin (n + 1) → V} (H : IsSiegel B t u b) :
    sqLen B b 0 ^ (n + 1) ≤ (t ^ (n + 1)) ^ (n + 1) * ∏ i, sqLen B b i := by
  have h1 := Finset.prod_le_prod₀ (s := univ) (f := fun _ : Fin (n + 1) => sqLen B b 0)
    (g := fun i => t ^ (n + 1) * sqLen B b i) (fun _ _ => hB.nonneg _)
    fun i _ => H.sqLen_le_of_le hB ht (Fin.zero_le i)
  simpa [Finset.prod_mul_distrib] using h1

omit hB' hc h in
/-- Changing the signs of the vectors of a frame does not move it in or out of a Siegel set:
the orthogonalised vectors change sign with them, the torus coordinates do not change, and the
unipotent coordinates change sign. -/
theorem isSiegel_sign [IsStrictOrderedRing K] {b : Fin n → V} (hb : LinearIndependent K b)
    {s : Fin n → K}
    (hs : ∀ i, s i * s i = 1) {t u : K} :
    IsSiegel B t u (fun i => s i • b i) ↔ IsSiegel B t u b := by
  have hsum (i : Fin n) : s i • b i = s i • orth B b i +
      ∑ j, if j < i then (s i * s j * coeff B b i j) • (s j • orth B b j) else 0 := by
    conv_lhs => rw [eq_orth_add B b i, smul_add, Finset.smul_sum]
    congr 1
    refine Finset.sum_congr rfl fun j _ => ?_
    split_ifs
    · rw [smul_smul, smul_smul]
      congr 1
      linear_combination (-(s i * coeff B b i j)) * hs j
    · rw [smul_zero]
  have ho (i j : Fin n) (hij : i ≠ j) : B (s i • orth B b i) (s j • orth B b j) = 0 := by
    simp only [map_smul, LinearMap.smul_apply]
    rw [orth_orthogonal hB b hij, smul_zero, smul_zero]
  have hd (i : Fin n) : B (s i • orth B b i) (s i • orth B b i) = sqLen B b i := by
    simp only [map_smul, LinearMap.smul_apply, smul_eq_mul]
    rw [← mul_assoc, hs, one_mul, sqLen]
  have hd' (i : Fin n) : B (s i • orth B b i) (s i • orth B b i) ≠ 0 := by
    rw [hd]; exact (sqLen_pos hB hb i).ne'
  have hsq (i : Fin n) : sqLen B (fun i => s i • b i) i = sqLen B b i := by
    rw [sqLen, orth_unique _ hsum ho hd' i, hd]
  have habs (i : Fin n) : |s i| = 1 := by
    rcases mul_self_eq_one_iff.mp (hs i) with h | h <;> rw [h] <;> simp
  have hco (i j : Fin n) (hj : j < i) :
      |coeff B (fun i => s i • b i) i j| = |coeff B b i j| := by
    rw [coeff_unique _ hsum ho hd' hj, abs_mul, abs_mul, habs, habs, one_mul, one_mul]
  constructor
  · intro H
    exact ⟨fun i j hj => hco i j hj ▸ H.coeff_le i j hj,
      fun i j hj => by rw [← hsq, ← hsq]; exact H.sqLen_le i j hj⟩
  · intro H
    exact ⟨fun i j hj => (hco i j hj).symm ▸ H.coeff_le i j hj,
      fun i j hj => by rw [hsq, hsq]; exact H.sqLen_le i j hj⟩

end LatticeReduction
