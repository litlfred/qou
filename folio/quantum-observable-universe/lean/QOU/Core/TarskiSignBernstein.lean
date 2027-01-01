/-
Copyright (c) 2026. All rights reserved.
-/
import QOU.Core.TarskiSign
import Mathlib.Algebra.Order.Archimedean.Basic

/-!
# Bernstein completeness: a polynomial positive on `[0, 1]` has a certificate

`bernstein_pos` (in `QOU.Core.TarskiSign`) is the soundness half: positive
Bernstein coefficients give positivity. This file proves the converse used by
the certificate generator. If `f(x) = ∑_{k ≤ n} aₖ xᵏ` satisfies `f ≥ δ > 0` on
`[0, 1]`, then for some degree `N ≥ n` all Bernstein coefficients of `f` are
positive, so `bernstein_pos` applies. The search for a certificate by degree
elevation therefore terminates.

* `elevate n N a j = ∑_{k ≤ n} aₖ · C(N − k, j − k)` (zero when `j < k`) is the
  degree-`N` Bernstein coefficient of `f` (`powPoly_eq_bernstein`), from
  `xᵏ = xᵏ (x + (1 − x))^{N−k}`.
* `elevate n N a j = C(N, j) · ∑ₖ aₖ C(j, k)/C(N, k)`, and
  `|C(j, k)/C(N, k) − (j/N)ᵏ| ≤ k²/N` (`ratio_err`), so the bracket is within
  `(∑ₖ |aₖ|) n²/N` of `f(j/N) ≥ δ`.

The hypothesis is a uniform `δ`, not pointwise positivity: over `ℚ` a rational
polynomial can be positive at every rational point of `[0, 1]` and vanish at an
irrational one, and then no certificate exists. Any ordered field with the
Archimedean property; no completeness, no axiom.
-/

namespace QOU.Core.TarskiSign

open Finset

section Elevation

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- A polynomial in the power basis: `∑_{k ≤ n} aₖ xᵏ`. -/
def powPoly (n : ℕ) (a : ℕ → K) (x : K) : K :=
  ∑ k ∈ range (n + 1), a k * x ^ k

/-- The degree-`N` Bernstein coefficient (binomial absorbed) of `powPoly n a`. -/
def elevate (n N : ℕ) (a : ℕ → K) (j : ℕ) : K :=
  ∑ k ∈ range (n + 1), a k * (if k ≤ j then ((N - k).choose (j - k) : K) else 0)

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- `xᵏ = ∑_{k ≤ j ≤ N} C(N − k, j − k) xʲ (1 − x)^{N−j}`. -/
theorem monomial_eq_bernstein (k N : ℕ) (hk : k ≤ N) (x : K) :
    x ^ k = ∑ j ∈ range (N + 1),
      (if k ≤ j then ((N - k).choose (j - k) : K) else 0) * (x - 0) ^ j * (1 - x) ^ (N - j) := by
  rw [← sum_range_add_sum_Ico _ (by omega : k ≤ N + 1)]
  have h0 : ∑ j ∈ range k,
      (if k ≤ j then ((N - k).choose (j - k) : K) else 0) * (x - 0) ^ j * (1 - x) ^ (N - j) = 0 := by
    apply sum_eq_zero; intro j hj
    have : ¬ k ≤ j := by simp at hj; omega
    simp [this]
  rw [h0, zero_add, sum_Ico_eq_sum_range]
  have h1 : (x + (1 - x)) ^ (N - k) = 1 := by simp
  calc x ^ k = x ^ k * (x + (1 - x)) ^ (N - k) := by rw [h1, mul_one]
    _ = _ := by
      rw [add_pow, mul_sum]
      have : N + 1 - k = N - k + 1 := by omega
      rw [this]
      apply sum_congr rfl; intro i hi
      simp only [mem_range] at hi
      have e1 : k + i - k = i := by omega
      have e2 : N - (k + i) = N - k - i := by omega
      simp only [Nat.le_add_right, if_true, e1, e2, sub_zero, pow_add]
      ring

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- **Degree elevation.** For `N ≥ n`, `powPoly n a` is the degree-`N`
Bernstein polynomial on `[0, 1]` with coefficients `elevate n N a`. -/
theorem powPoly_eq_bernstein (n N : ℕ) (hn : n ≤ N) (a : ℕ → K) (x : K) :
    powPoly n a x = bernstein 0 1 N (elevate n N a) x := by
  unfold powPoly bernstein elevate
  calc ∑ k ∈ range (n + 1), a k * x ^ k
      = ∑ k ∈ range (n + 1), ∑ j ∈ range (N + 1), a k *
          ((if k ≤ j then ((N - k).choose (j - k) : K) else 0) * (x - 0) ^ j * (1 - x) ^ (N - j)) := by
        apply sum_congr rfl; intro k hk
        simp only [mem_range] at hk
        rw [monomial_eq_bernstein k N (by omega), mul_sum]
    _ = _ := by
        rw [sum_comm]; apply sum_congr rfl; intro j _
        rw [sum_mul, sum_mul]; apply sum_congr rfl; intro k _; ring

end Elevation

section Ratio

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] [Algebra ℚ K]

private theorem isUnit_natCast_of_pos {m : ℕ} (hm : 0 < m) : IsUnit (m : K) := by
  have hq : IsUnit (m : ℚ) := isUnit_iff_ne_zero.mpr (Nat.cast_ne_zero.mpr hm.ne')
  simpa using hq.map (algebraMap ℚ K)

private theorem ring_inverse_pos_nat {m : ℕ} (hm : 0 < m) : 0 < Ring.inverse (m : K) := by
  have hmK : (0 : K) < m := by exact_mod_cast hm
  by_contra h
  push_neg at h
  have : (m : K) * Ring.inverse (m : K) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hmK.le h
  rw [Ring.mul_inverse_cancel _ (isUnit_natCast_of_pos hm)] at this
  linarith

/-- The ratio `C(j, k) / C(N, k)`. -/
noncomputable def ratio (N j k : ℕ) : K := (j.choose k : K) * Ring.inverse (N.choose k : K)

omit [LinearOrder K] [IsStrictOrderedRing K] [Algebra ℚ K] in
private theorem sq_cast (k : ℕ) : ((k + 1 : ℕ) : K) ^ 2 = (k : K) ^ 2 + k + (k + 1) := by
  push_cast; ring

private theorem sq_step (k N : ℕ) (hN : 0 < N) :
    (k : K) ^ 2 * Ring.inverse (N : K) + (k : K) * Ring.inverse (N : K) ≤
      ((k + 1 : ℕ) : K) ^ 2 * Ring.inverse (N : K) := by
  rw [sq_cast, ← add_mul]
  have hk : (0 : K) ≤ (k : K) + 1 := by positivity
  exact mul_le_mul_of_nonneg_right (le_add_of_nonneg_right hk) (ring_inverse_pos_nat hN).le

/-- **The ratio is close to `(j/N)ᵏ`.** For `j ≤ N` and `k ≤ N`,
`|C(j, k)/C(N, k) − (j/N)ᵏ| ≤ k²/N`. -/
theorem ratio_err (N j : ℕ) (hN : 0 < N) (hj : j ≤ N) :
    ∀ k ≤ N, |(ratio N j k : K) - ((j : K) * Ring.inverse (N : K)) ^ k| ≤
      (k : K) ^ 2 * Ring.inverse (N : K) := by
  have hNK : (0 : K) < N := by exact_mod_cast hN
  have hNu : IsUnit (N : K) := isUnit_natCast_of_pos hN
  have hNinv : (0 : K) < Ring.inverse (N : K) := ring_inverse_pos_nat hN
  intro k
  induction k with
  | zero => intro _; simp [ratio]
  | succ k ih =>
    intro hk
    have hkN : k < N := by omega
    have ih := ih (by omega)
    set v : K := (j : K) * Ring.inverse (N : K)
    set u : K := ((j - k : ℕ) : K) * Ring.inverse ((N - k : ℕ) : K)
    have hNk_nat : 0 < N - k := by omega
    have hNk : (0 : K) < ((N - k : ℕ) : K) := by exact_mod_cast hNk_nat
    have hNku : IsUnit ((N - k : ℕ) : K) := isUnit_natCast_of_pos hNk_nat
    have hNkinv : (0 : K) < Ring.inverse ((N - k : ℕ) : K) := ring_inverse_pos_nat hNk_nat
    have hCN_nat : 0 < N.choose k := Nat.choose_pos (by omega)
    have hCNu : IsUnit (N.choose k : K) := isUnit_natCast_of_pos hCN_nat
    have hCN1_nat : 0 < N.choose (k + 1) := Nat.choose_pos hk
    have hCN1u : IsUnit (N.choose (k + 1) : K) := isUnit_natCast_of_pos hCN1_nat
    have hk1u : IsUnit ((k + 1 : ℕ) : K) := isUnit_natCast_of_pos (Nat.succ_pos k)
    -- the recurrence `ratio (k+1) = ratio k * u`
    have hrec : (ratio N j (k + 1) : K) = ratio N j k * u := by
      have b1 : ((j.choose (k + 1) : ℕ) : K) * ((k + 1 : ℕ) : K) =
          (j.choose k : K) * ((j - k : ℕ) : K) := by exact_mod_cast Nat.choose_succ_right_eq j k
      have b2 : ((N.choose (k + 1) : ℕ) : K) * ((k + 1 : ℕ) : K) =
          (N.choose k : K) * ((N - k : ℕ) : K) := by exact_mod_cast Nat.choose_succ_right_eq N k
      unfold ratio
      simp only [u]
      have hcross : (j.choose (k + 1) : K) * ((N.choose k : K) * ((N - k : ℕ) : K)) =
          ((j.choose k : K) * ((j - k : ℕ) : K)) * (N.choose (k + 1) : K) := by
        rw [← b2, ← b1]; ring
      have hmul : ((j.choose (k + 1) : K) * Ring.inverse (N.choose (k + 1) : K)) *
          ((N.choose (k + 1) : K) * ((N.choose k : K) * ((N - k : ℕ) : K))) =
          ((j.choose k : K) * Ring.inverse (N.choose k : K) *
            (((j - k : ℕ) : K) * Ring.inverse ((N - k : ℕ) : K))) *
          ((N.choose (k + 1) : K) * ((N.choose k : K) * ((N - k : ℕ) : K))) := by
        have e1 : (N.choose (k + 1) : K) * Ring.inverse (N.choose (k + 1) : K) = 1 :=
          Ring.mul_inverse_cancel _ hCN1u
        have e2 : (N.choose k : K) * Ring.inverse (N.choose k : K) = 1 :=
          Ring.mul_inverse_cancel _ hCNu
        have e3 : ((N - k : ℕ) : K) * Ring.inverse ((N - k : ℕ) : K) = 1 :=
          Ring.mul_inverse_cancel _ hNku
        calc ((j.choose (k + 1) : K) * Ring.inverse (N.choose (k + 1) : K)) *
              ((N.choose (k + 1) : K) * ((N.choose k : K) * ((N - k : ℕ) : K)))
            = (j.choose (k + 1) : K) * ((N.choose k : K) * ((N - k : ℕ) : K)) *
                ((N.choose (k + 1) : K) * Ring.inverse (N.choose (k + 1) : K)) := by ring
          _ = (j.choose (k + 1) : K) * ((N.choose k : K) * ((N - k : ℕ) : K)) := by rw [e1, mul_one]
          _ = ((j.choose k : K) * ((j - k : ℕ) : K)) * (N.choose (k + 1) : K) := hcross
          _ = ((j.choose k : K) * ((j - k : ℕ) : K)) * (N.choose (k + 1) : K) *
                ((N.choose k : K) * Ring.inverse (N.choose k : K)) *
                (((N - k : ℕ) : K) * Ring.inverse ((N - k : ℕ) : K)) := by rw [e2, e3, mul_one, mul_one]
          _ = ((j.choose k : K) * Ring.inverse (N.choose k : K) *
                (((j - k : ℕ) : K) * Ring.inverse ((N - k : ℕ) : K))) *
              ((N.choose (k + 1) : K) * ((N.choose k : K) * ((N - k : ℕ) : K))) := by ring
      have htotU : IsUnit ((N.choose (k + 1) : K) * ((N.choose k : K) * ((N - k : ℕ) : K))) :=
        hCN1u.mul (hCNu.mul hNku)
      exact htotU.mul_right_cancel hmul
    have hv0 : 0 ≤ v := mul_nonneg (Nat.cast_nonneg j) hNinv.le
    have hv1 : v ≤ 1 := by
      have hmul : (N : K) * v ≤ (N : K) * 1 := by
        simp only [v]
        rw [show (N : K) * ((j : K) * Ring.inverse (N : K)) =
            (j : K) * ((N : K) * Ring.inverse (N : K)) by ring,
          Ring.mul_inverse_cancel _ hNu, mul_one, mul_one]
        exact_mod_cast hj
      exact le_of_mul_le_mul_left hmul hNK
    have hu0 : 0 ≤ u := mul_nonneg (Nat.cast_nonneg _) hNkinv.le
    have huv : u ≤ v := by
      rcases le_or_gt k j with hkj | hjk
      · have hmul : ((N - k : ℕ) : K) * (N : K) * u ≤ ((N - k : ℕ) : K) * (N : K) * v := by
          have hl : ((N - k : ℕ) : K) * (N : K) * u = ((j - k : ℕ) : K) * (N : K) := by
            simp only [u]
            calc ((N - k : ℕ) : K) * (N : K) * (((j - k : ℕ) : K) * Ring.inverse ((N - k : ℕ) : K))
                = ((j - k : ℕ) : K) * (N : K) *
                    (((N - k : ℕ) : K) * Ring.inverse ((N - k : ℕ) : K)) := by ring
              _ = ((j - k : ℕ) : K) * (N : K) := by rw [Ring.mul_inverse_cancel _ hNku, mul_one]
          have hr : ((N - k : ℕ) : K) * (N : K) * v = (j : K) * ((N - k : ℕ) : K) := by
            simp only [v]
            calc ((N - k : ℕ) : K) * (N : K) * ((j : K) * Ring.inverse (N : K))
                = (j : K) * ((N - k : ℕ) : K) * ((N : K) * Ring.inverse (N : K)) := by ring
              _ = (j : K) * ((N - k : ℕ) : K) := by rw [Ring.mul_inverse_cancel _ hNu, mul_one]
          rw [hl, hr]
          have e1 : ((j - k : ℕ) : K) = j - k := by push_cast [Nat.cast_sub hkj]; ring
          have e2 : ((N - k : ℕ) : K) = N - k := by push_cast [Nat.cast_sub hkN.le]; ring
          rw [e1, e2]
          have : (j : K) * k ≤ N * k := by
            have : (j : K) ≤ N := by exact_mod_cast hj
            nlinarith [(Nat.cast_nonneg k : (0 : K) ≤ k)]
          nlinarith
        exact le_of_mul_le_mul_left hmul (mul_pos hNk hNK)
      · have : j - k = 0 := by omega
        simp only [u, this, Nat.cast_zero, zero_mul]; exact hv0
    have hvu : v - u ≤ (k : K) * Ring.inverse (N : K) := by
      rcases le_or_gt k j with hkj | hjk
      · have e1 : ((j - k : ℕ) : K) = j - k := by push_cast [Nat.cast_sub hkj]; ring
        have hNle : ((N - k : ℕ) : K) ≤ N := by exact_mod_cast Nat.sub_le N k
        have hjk0 : (0 : K) ≤ (j : K) - k := by
          rw [sub_nonneg]; exact_mod_cast hkj
        have hle : ((j : K) - k) * Ring.inverse (N : K) ≤ u := by
          have hmul : ((N - k : ℕ) : K) * (N : K) * (((j : K) - k) * Ring.inverse (N : K)) ≤
              ((N - k : ℕ) : K) * (N : K) * u := by
            have hl : ((N - k : ℕ) : K) * (N : K) * (((j : K) - k) * Ring.inverse (N : K)) =
                ((N - k : ℕ) : K) * ((j : K) - k) := by
              calc ((N - k : ℕ) : K) * (N : K) * (((j : K) - k) * Ring.inverse (N : K))
                  = ((N - k : ℕ) : K) * ((j : K) - k) * ((N : K) * Ring.inverse (N : K)) := by ring
                _ = ((N - k : ℕ) : K) * ((j : K) - k) := by rw [Ring.mul_inverse_cancel _ hNu, mul_one]
            have hr : ((N - k : ℕ) : K) * (N : K) * u = (N : K) * ((j : K) - k) := by
              simp only [u, e1]
              calc ((N - k : ℕ) : K) * (N : K) * (((j : K) - k) * Ring.inverse ((N - k : ℕ) : K))
                  = (N : K) * ((j : K) - k) *
                      (((N - k : ℕ) : K) * Ring.inverse ((N - k : ℕ) : K)) := by ring
                _ = (N : K) * ((j : K) - k) := by rw [Ring.mul_inverse_cancel _ hNku, mul_one]
            rw [hl, hr]
            exact mul_le_mul_of_nonneg_right hNle hjk0
          exact le_of_mul_le_mul_left hmul (mul_pos hNk hNK)
        have : v - (k : K) * Ring.inverse (N : K) = ((j : K) - k) * Ring.inverse (N : K) := by
          simp only [v]; ring
        linarith
      · have : j - k = 0 := by omega
        simp only [u, this, Nat.cast_zero, zero_mul, sub_zero, v]
        exact mul_le_mul_of_nonneg_right (by exact_mod_cast hjk.le) hNinv.le
    have hp0 : 0 ≤ v ^ k := pow_nonneg hv0 k
    have hp1 : v ^ k ≤ 1 := pow_le_one₀ hv0 hv1
    rw [hrec, pow_succ]
    have key : ratio N j k * u - v ^ k * v = (ratio N j k - v ^ k) * u + v ^ k * (u - v) := by ring
    rw [key]
    calc |(ratio N j k - v ^ k) * u + v ^ k * (u - v)|
        ≤ |(ratio N j k - v ^ k) * u| + |v ^ k * (u - v)| := abs_add_le _ _
      _ ≤ (k : K) ^ 2 * Ring.inverse (N : K) + (k : K) * Ring.inverse (N : K) := by
          refine add_le_add ?_ ?_
          · rw [abs_mul, abs_of_nonneg hu0]
            calc |ratio N j k - v ^ k| * u ≤ |ratio N j k - v ^ k| * 1 := by
                  gcongr; linarith
              _ ≤ _ := by rw [mul_one]; exact ih
          · rw [abs_mul, abs_of_nonneg hp0, abs_of_nonpos (by linarith)]
            calc v ^ k * -(u - v) ≤ 1 * -(u - v) := by gcongr; linarith
              _ ≤ _ := by linarith
      _ ≤ ((k + 1 : ℕ) : K) ^ 2 * Ring.inverse (N : K) := sq_step k N hN

/-- `elevate n N a j = C(N, j) · ∑ₖ aₖ C(j, k)/C(N, k)` for `n ≤ N`, `j ≤ N`. -/
theorem elevate_eq (n N : ℕ) (hn : n ≤ N) (a : ℕ → K) (j : ℕ) (hj : j ≤ N) :
    elevate n N a j = (N.choose j : K) * ∑ k ∈ range (n + 1), a k * ratio N j k := by
  unfold elevate; rw [mul_sum]; apply sum_congr rfl; intro k hk
  simp only [mem_range] at hk
  have hCk : IsUnit (N.choose k : K) := isUnit_natCast_of_pos (Nat.choose_pos (by omega))
  unfold ratio
  split_ifs with hkj
  · have h := Nat.choose_mul (n := N) (k := j) (s := k) hkj
    have h' : (N.choose j : K) * (j.choose k : K) = (N.choose k : K) * ((N - k).choose (j - k) : K) := by
      exact_mod_cast h
    linear_combination (-(a k * ((N - k).choose (j - k) : K))) * Ring.mul_inverse_cancel _ hCk -
      a k * Ring.inverse (N.choose k : K) * h'
  · have : j.choose k = 0 := Nat.choose_eq_zero_of_lt (by omega)
    simp [this]

end Ratio

section Complete

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] [Algebra ℚ K]

/-- **Bernstein completeness.** If `powPoly n a ≥ δ > 0` on `[0, 1]`, then at
some degree `N ≥ n` every Bernstein coefficient is positive. -/
theorem bernstein_complete [Archimedean K] (n : ℕ) (a : ℕ → K) {δ : K} (hδ : 0 < δ)
    (hf : ∀ x : K, 0 ≤ x → x ≤ 1 → δ ≤ powPoly n a x) :
    ∃ N, n ≤ N ∧ ∀ j ≤ N, 0 < elevate n N a j := by
  set A : K := ∑ k ∈ range (n + 1), |a k|
  have hA : 0 ≤ A := sum_nonneg (fun _ _ => abs_nonneg _)
  obtain ⟨M, hM⟩ := Archimedean.arch (A * (n : K) ^ 2) hδ
  refine ⟨max (max n (M + 1)) 1, by omega, ?_⟩
  set N := max (max n (M + 1)) 1
  have hN : 0 < N := by omega
  have hNK : (0 : K) < N := by exact_mod_cast hN
  have hNu : IsUnit (N : K) := isUnit_natCast_of_pos hN
  have hNinv : (0 : K) < Ring.inverse (N : K) := ring_inverse_pos_nat hN
  have hMN : (M : K) + 1 ≤ N := by exact_mod_cast (by omega : M + 1 ≤ N)
  intro j hj
  rw [elevate_eq n N (by omega) a j hj]
  have hC : (0 : K) < (N.choose j : K) := by exact_mod_cast Nat.choose_pos hj
  apply mul_pos hC
  set v : K := (j : K) * Ring.inverse (N : K)
  have hv0 : 0 ≤ v := mul_nonneg (Nat.cast_nonneg j) hNinv.le
  have hv1 : v ≤ 1 := by
    have hmul : (N : K) * v ≤ (N : K) * 1 := by
      simp only [v]
      rw [show (N : K) * ((j : K) * Ring.inverse (N : K)) =
          (j : K) * ((N : K) * Ring.inverse (N : K)) by ring,
        Ring.mul_inverse_cancel _ hNu, mul_one, mul_one]
      exact_mod_cast hj
    exact le_of_mul_le_mul_left hmul hNK
  have hfv := hf v hv0 hv1
  -- termwise: aₖ r ≥ aₖ vᵏ − |aₖ| n²/N
  have hterm : ∀ k ∈ range (n + 1),
      a k * v ^ k - |a k| * ((n : K) ^ 2 * Ring.inverse (N : K)) ≤ a k * ratio N j k := by
    intro k hk
    simp only [mem_range] at hk
    have he := ratio_err (K := K) N j hN hj k (by omega)
    have hkn : (k : K) ^ 2 * Ring.inverse (N : K) ≤ (n : K) ^ 2 * Ring.inverse (N : K) := by
      apply mul_le_mul_of_nonneg_right _ hNinv.le
      have : (k : K) ≤ n := by exact_mod_cast (by omega : k ≤ n)
      nlinarith [(Nat.cast_nonneg k : (0 : K) ≤ k)]
    have h1 : |a k * ratio N j k - a k * v ^ k| ≤ |a k| * ((n : K) ^ 2 * Ring.inverse (N : K)) := by
      rw [← mul_sub, abs_mul]; gcongr; exact he.trans hkn
    have := neg_abs_le (a k * ratio N j k - a k * v ^ k)
    linarith
  have hsum := sum_le_sum hterm
  rw [sum_sub_distrib, ← sum_mul] at hsum
  have hpow : ∑ k ∈ range (n + 1), a k * v ^ k = powPoly n a v := rfl
  rw [hpow] at hsum
  -- A n²/N < δ
  have hsmall : A * ((n : K) ^ 2 * Ring.inverse (N : K)) < δ := by
    have hlt : A * (n : K) ^ 2 < (N : K) * δ := by
      have hM' : A * (n : K) ^ 2 ≤ (M : K) * δ := by simpa [nsmul_eq_mul] using hM
      have hstep : (M : K) * δ < (N : K) * δ := by nlinarith
      exact lt_of_le_of_lt hM' hstep
    have hmul : (N : K) * (A * ((n : K) ^ 2 * Ring.inverse (N : K))) < (N : K) * δ := by
      calc (N : K) * (A * ((n : K) ^ 2 * Ring.inverse (N : K)))
          = A * (n : K) ^ 2 * ((N : K) * Ring.inverse (N : K)) := by ring
        _ = A * (n : K) ^ 2 := by rw [Ring.mul_inverse_cancel _ hNu, mul_one]
        _ < (N : K) * δ := hlt
    exact lt_of_mul_lt_mul_left hmul hNK.le
  linarith

/-- **Termination of the certificate search.** If `powPoly n a ≥ δ > 0` on
`[0, 1]`, some degree-`N` Bernstein certificate proves positivity there. -/
theorem exists_bernstein_certificate [Archimedean K] (n : ℕ) (a : ℕ → K) {δ : K}
    (hδ : 0 < δ) (hf : ∀ x : K, 0 ≤ x → x ≤ 1 → δ ≤ powPoly n a x) :
    ∃ N c, (∀ j ≤ N, 0 < c j) ∧ ∀ x, powPoly n a x = bernstein 0 1 N c x := by
  obtain ⟨N, hnN, hpos⟩ := bernstein_complete n a hδ hf
  exact ⟨N, elevate n N a, hpos, powPoly_eq_bernstein n N hnN a⟩

end Complete

end QOU.Core.TarskiSign
