import MathlibExt.ModularBranching.AffineAction
import Mathlib.Tactic.LinearCombination

/-!
# Contents along the rows of a vector

Let `z` be a vector on which `T j` acts by `q` for the places `j, j + 1` in one row. The operators
`x l` then act on `z` by the `q`-contents, one box after the other:

* `x_next_col`: along a row, the eigenvalue `a` becomes `1 + q a`;
* `x_next_row`: the first box of the next row has the eigenvalue `b` with `1 + q b = a`, for `a` the
  eigenvalue of the first box of the row above. The hypotheses are the two Garnir relations
  `∑ T (h - d) ⋯ T (h - 1) v = 0` for `v = z` and `v = x h z`.

Everything holds over a commutative ring in which `q` is a unit.

-- Ref: [mathas1999] A. Mathas, Iwahori–Hecke algebras and Schur algebras of the symmetric group,
--   Proposition 3.7 and Theorem 3.32
-/

set_option autoImplicit false

namespace ModularBranching.IsAffine

open Module

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M] {q : R} {n : ℕ}
  {T x : ℕ → End R M}

/-- The next box of a row. -/
theorem x_next_col (H : IsAffine q n T x) {j : ℕ} (hj : j + 1 < n) {z : M} {a : R}
    (hT : T j z = q • z) (hx : x j z = a • z) : x (j + 1) z = (1 + q * a) • z := by
  have h1 := H.Tx j hj z
  rw [hx, hT, map_smul, map_smul, hT] at h1
  have h2 : x (j + 1) z = z + q • a • z := by
    rw [smul_comm q a z, h1]
    module
  rw [h2]
  module

/-- The operator `x (h - d)` on `T (h - d) ⋯ T (h - 1) z`. -/
theorem x_mv_row (H : IsAffine q n T x) {h : ℕ} (hh : h < n) {m : ℕ} (hm : m ≤ h) {z : M}
    (hT : ∀ j, h - m ≤ j → j + 1 < h → T j z = q • z) : ∀ d ≤ m,
    x (h - d) (mv T h d z) = mv T h d (x h z)
      - ∑ e ∈ Finset.range d, (mv T h e z + (q - 1) • mv T h e (x h z)) := by
  intro d
  induction d with
  | zero => intro _; simp [mv]
  | succ d ih =>
    intro hd
    have ih := ih (by omega)
    obtain ⟨j, hj⟩ : ∃ j, j = h - (d + 1) := ⟨_, rfl⟩
    have hj1 : j + 1 = h - d := by omega
    have h1 := H.Tx' j (by omega) (mv T h d z)
    rw [hj1, ih] at h1
    have h2 : T j (∑ e ∈ Finset.range d, (mv T h e z + (q - 1) • mv T h e (x h z)))
        = q • ∑ e ∈ Finset.range d, (mv T h e z + (q - 1) • mv T h e (x h z)) := by
      rw [map_sum, Finset.smul_sum]
      refine Finset.sum_congr rfl fun e he => ?_
      have he := Finset.mem_range.1 he
      have h3 := hT j (by omega) (by omega)
      rw [map_add, map_smul, H.T_mv_low hh (by omega) (.inl (by omega)),
        H.T_mv_low hh (by omega) (.inl (by omega)), H.Tx_far j h (by omega) hh (by omega)
            (by omega),
        h3, map_smul, map_smul, map_smul]
      module
    rw [map_sub, h2] at h1
    rw [Finset.sum_range_succ, mv, Module.End.mul_apply, Module.End.mul_apply, ← hj]
    rw [← sub_eq_iff_eq_add] at h1
    rw [← h1]
    module

theorem isUnit_T (H : IsAffine q n T x) (hq : IsUnit q) {j : ℕ} (hj : j + 1 < n) {v : M}
    (hv : T j v = 0) : v = 0 := by
  have h := H.quad j hj v
  rw [hv, map_zero, smul_zero, zero_add] at h
  exact (hq.smul_eq_zero).1 h.symm

theorem mv_eq_zero (H : IsAffine q n T x) (hq : IsUnit q) {h : ℕ} (hh : h < n) {d : ℕ} (hd : d ≤ h)
    {v : M} (hv : mv T h d v = 0) : v = 0 := by
  induction d with
  | zero => exact hv
  | succ d ih => exact ih (by omega) (H.isUnit_T hq (by omega) hv)

/-- The first box of the next row. -/
theorem x_next_row (H : IsAffine q n T x) (hq : IsUnit q) {h : ℕ} (hh : h < n) {m : ℕ} (hm : m ≤ h)
    {z : M} {b : R} (hT : ∀ j, h - m ≤ j → j + 1 < h → T j z = q • z)
    (hx : x (h - m) z = (1 + q * b) • z)
    (h0 : ∑ d ∈ Finset.range (m + 1), mv T h d z = 0)
    (h1 : ∑ d ∈ Finset.range (m + 1), mv T h d (x h z) = 0) : x h z = b • z := by
  have h2 := H.x_mv_row hh hm hT m le_rfl
  rw [Finset.sum_range_succ] at h0 h1
  have h3 : x (h - m) (∑ d ∈ Finset.range m, mv T h d z)
      = (1 + q * b) • ∑ d ∈ Finset.range m, mv T h d z := by
    rw [map_sum, Finset.smul_sum]
    refine Finset.sum_congr rfl fun d hd => ?_
    have hd := Finset.mem_range.1 hd
    rw [H.x_mv_out hh (by omega) (by omega) (.inr (by omega)), hx, map_smul]
  rw [Finset.sum_add_distrib, ← Finset.smul_sum, eq_neg_of_add_eq_zero_left h0,
    eq_neg_of_add_eq_zero_left h1] at h2
  rw [eq_neg_of_add_eq_zero_left h0, map_neg, h2] at h3
  have h4 : q • mv T h m (x h z - b • z) = 0 := by
    rw [map_sub, map_smul]
    linear_combination (norm := module) (-1 : R) • h3
  exact sub_eq_zero.1 (H.mv_eq_zero hq hh hm ((hq.smul_eq_zero).1 h4))

/-- A generator above the strands of the move commutes with it. -/
theorem T_mv_out (H : IsAffine q n T x) {h j : ℕ} (hj : j + 1 < n) (hj' : h < j) {d : ℕ}
    (hd : d ≤ h) (v : M) : T j (mv T h d v) = mv T h d (T j v) := by
  induction d with
  | zero => rfl
  | succ d ih =>
    rw [mv, Module.End.mul_apply, Module.End.mul_apply, ← H.far _ j (by omega) hj, ih (by omega)]

/-- The Garnir sum is an eigenvector of the generators on the strands `h - m, …, h`. -/
theorem T_sum_mv (H : IsAffine q n T x) {h : ℕ} (hh : h < n) {m : ℕ} (hm : m ≤ h) {v : M}
    (hT : ∀ j, h - m ≤ j → j + 1 < h → T j v = q • v) {j : ℕ} (hj : h - m ≤ j) (hj' : j < h) :
    T j (∑ d ∈ Finset.range (m + 1), mv T h d v)
      = q • ∑ d ∈ Finset.range (m + 1), mv T h d v := by
  obtain ⟨d, hd⟩ : ∃ d, d = h - j - 1 := ⟨_, rfl⟩
  obtain ⟨r, hr⟩ : ∃ r, m + 1 = d + 2 + r := ⟨m + 1 - (d + 2), by omega⟩
  rw [hr, Finset.sum_range_add, Finset.sum_range_succ, Finset.sum_range_succ]
  simp only [map_add, map_sum, smul_add, Finset.smul_sum]
  have h1 : ∀ e ∈ Finset.range d, T j (mv T h e v) = q • mv T h e v := fun e he => by
    have he := Finset.mem_range.1 he
    rw [H.T_mv_low hh (by omega) (.inl (by omega)), hT j hj (by omega), map_smul]
  have h2 : ∀ e ∈ Finset.range r, T j (mv T h (d + 2 + e) v) = q • mv T h (d + 2 + e) v :=
    fun e he => by
      have he := Finset.mem_range.1 he
      obtain ⟨i, rfl⟩ : ∃ i, j = i + 1 := ⟨j - 1, by omega⟩
      rw [H.T_mv_high hh (by omega) (by omega) (by omega), hT i (by omega) (by omega), map_smul]
  have h3 : mv T h (d + 1) v = T j (mv T h d v) := by
    rw [mv, Module.End.mul_apply, show h - (d + 1) = j by omega]
  rw [Finset.sum_congr rfl h1, Finset.sum_congr rfl h2, h3, H.quad j (by omega)]
  module

theorem map_mv {M' : Type*} [AddCommGroup M'] [Module R M'] {T' : ℕ → End R M'} {f : M →ₗ[R] M'}
    (hf : ∀ j v, f (T j v) = T' j (f v)) (h d : ℕ) (v : M) : f (mv T h d v) = mv T' h d (f v) := by
  induction d with
  | zero => rfl
  | succ d ih => rw [mv, mv, Module.End.mul_apply, Module.End.mul_apply, hf, ih]

end ModularBranching.IsAffine
