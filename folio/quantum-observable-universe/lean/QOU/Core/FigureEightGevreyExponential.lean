/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Core.FigureEightGevreyVertices

/-!
# Gevrey majorants for the `4₁` saddle series, step 4a: the exponential recursion

Owner, 2026-12-07: "Do both lean and paper at the same time". This puts the list recursion
`expCoeffs` in coefficient form, the input of the induction of
`docs/audits/2026-12-07-41-gevrey-one-majorant-proof.md`, §2.

* `at'_pmul`: `(f·g)_d = Σ_{i ≤ d} f_i g_{d−i}` for every `d`.
* `eAt K n`: the `n`-th exponential coefficient `e_n`; `expCoeffs_getD` says the list
  recursion stores it at index `n` from then on.
* `eAt_succ_at`: `e_{n+1,d} = Σ_{i ≤ n} ((i+1)/(n+1))·Σ_{t ≤ d} p_{i+1,t}·e_{n−i,d−t}`.
* `nu_eAt_succ_le`: the same with `ν` on every factor, as an inequality.

Every statement is exact over `ℚ(√3)`.
-/

set_option autoImplicit false

namespace QOU.Core.FigureEightGevreyExponential

open QOU.Core.FigureEightFormalSaddleSeries QOU.Core.FigureEightFormalSaddleChecks
open QOU.Core.FigureEightGevreyMajorants QOU.Core.FigureEightGevreyVertices Q3
open Finset

/-! ## Algebra of `Q3` needed here -/

theorem mul_zero' (x : Q3) : mul x zero = zero := by simp [mul, zero]

theorem zero_mul' (x : Q3) : mul zero x = zero := by simp [mul, zero]

theorem add_zero' (x : Q3) : add x zero = x := by cases x; simp [add, zero]

theorem lsum_append_single (l : List Q3) (x : Q3) : lsum (l ++ [x]) = add (lsum l) x := by
  induction l with
  | nil => simp [lsum, add, zero]
  | cons y l ih =>
    simp only [List.cons_append, lsum, List.foldr] at ih ⊢
    rw [ih]
    simp only [add]
    congr 1 <;> ring

theorem lsum_map_zero (k : ℕ) (F : ℕ → Q3) (h : ∀ i, i < k → F i = zero) :
    lsum ((List.range k).map F) = zero := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [List.range_succ, List.map_append, List.map_singleton, lsum_append_single,
      ih (fun i hi => h i (by omega)), h k (by omega), add_zero']

/-! ## Products and folds in coefficient form -/

theorem at'_map_smul (c : ℚ) (l : List Q3) (d : ℕ) :
    at' (l.map (smul c)) d = smul c (at' l d) := by
  rcases lt_or_ge d l.length with h | h
  · simp [at', List.getD_eq_getElem?_getD, List.getElem?_map, List.getElem?_eq_getElem h]
  · rw [at'_ge (by simpa using h), at'_ge h, smul_zero']

/-- `(f·g)_d = Σ_{i ≤ d} f_i g_{d−i}`, for every `d`. -/
theorem at'_pmul (f g : List Q3) (d : ℕ) :
    at' (pmul f g) d = lsum ((List.range (d + 1)).map fun i => mul (at' f i) (at' g (d - i))) := by
  unfold pmul
  split_ifs with h0
  · rw [at'_ge (by simp)]
    refine (lsum_map_zero _ _ fun i _ => ?_).symm
    rcases h0 with h | h
    · rw [at'_ge (by omega), zero_mul']
    · rw [at'_ge (l := g) (by omega), mul_zero']
  · rcases lt_or_ge d (f.length + g.length - 1) with h | h
    · exact at'_smulSeries f g h
    · rw [at'_ge (by simp [smulSeries]; omega)]
      refine (lsum_map_zero _ _ fun i _ => ?_).symm
      rcases lt_or_ge i f.length with hi | hi
      · rw [at'_ge (l := g) (by omega), mul_zero']
      · rw [at'_ge hi, zero_mul']

/-- A fold of `padd` is the sum of the coefficients. -/
theorem at'_foldl_padd (F : ℕ → List Q3) (k d : ℕ) :
    at' ((List.range k).foldl (fun acc i => padd acc (F i)) []) d =
      lsum ((List.range k).map fun i => at' (F i) d) := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [List.range_succ, List.foldl_append, List.foldl_cons, List.foldl_nil, at'_padd, ih,
      List.map_append, List.map_singleton, lsum_append_single]

/-! ## The stored exponential coefficients -/

theorem expCoeffs_length (K n : ℕ) : (expCoeffs K n).length = n + 1 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [expCoeffs, ih]

/-- `e_n`, the `n`-th coefficient of `exp(Σ p_m ε^m)`, a polynomial in `y`. -/
def eAt (K n : ℕ) : List Q3 := (expCoeffs K n).getD n []

theorem expCoeffs_getD (K : ℕ) {i n : ℕ} (hi : i ≤ n) : (expCoeffs K n).getD i [] = eAt K i := by
  induction n with
  | zero => obtain rfl : i = 0 := by omega
            rfl
  | succ n ih =>
    rcases Nat.lt_succ_iff_lt_or_eq.mp (Nat.lt_succ_of_le hi) with h | h
    · have hlen : i < (expCoeffs K n).length := by rw [expCoeffs_length]; omega
      show (expCoeffs K n ++ _).getD i [] = _
      rw [List.getD_eq_getElem?_getD, List.getElem?_append_left hlen, ← List.getD_eq_getElem?_getD,
        ih (by omega)]
    · subst h; rfl

theorem eAt_zero (K : ℕ) : eAt K 0 = [one] := rfl

/-- **The recursion in coefficient form.**
`e_{n+1,d} = Σ_{i ≤ n} ((i+1)/(n+1)) · Σ_{t ≤ d} p_{i+1,t} · e_{n−i,d−t}`. -/
theorem eAt_succ_at (K n d : ℕ) :
    at' (eAt K (n + 1)) d =
      lsum ((List.range (n + 1)).map fun i =>
        smul (((i + 1 : ℕ) : ℚ) / ((n + 1 : ℕ) : ℚ))
          (lsum ((List.range (d + 1)).map fun t =>
            mul (at' (pTerm K (i + 1)) t) (at' (eAt K (n - i)) (d - t))))) := by
  have hE : eAt K (n + 1) = (List.range (n + 1)).foldl (fun acc i =>
      padd acc ((pmul (pTerm K (i + 1)) ((expCoeffs K n).getD (n + 1 - (i + 1)) [])).map
        (smul (((i + 1 : ℕ) : ℚ) / ((n + 1 : ℕ) : ℚ))))) [] := by
    show (expCoeffs K n ++ [_]).getD (n + 1) [] = _
    rw [List.getD_eq_getElem?_getD, List.getElem?_append_right (by rw [expCoeffs_length]),
      expCoeffs_length, Nat.sub_self]
    rfl
  rw [hE, at'_foldl_padd]
  congr 1
  refine List.map_congr_left fun i hi => ?_
  have hi' : i < n + 1 := List.mem_range.mp hi
  rw [at'_map_smul, at'_pmul, show n + 1 - (i + 1) = n - i by omega,
    expCoeffs_getD K (by omega)]

/-- **The recursion as a `ν` inequality.** -/
theorem nu_eAt_succ_le (K n d : ℕ) :
    nu (at' (eAt K (n + 1)) d) ≤
      ∑ i ∈ range (n + 1), (((i + 1 : ℕ) : ℚ) / ((n + 1 : ℕ) : ℚ)) *
        ∑ t ∈ range (d + 1), nu (at' (pTerm K (i + 1)) t) * nu (at' (eAt K (n - i)) (d - t)) := by
  rw [eAt_succ_at]
  refine (nu_lsum_le _ _).trans (sum_le_sum fun i _ => ?_)
  rw [nu_smul, abs_of_nonneg (by positivity)]
  gcongr
  refine (nu_lsum_le _ _).trans (sum_le_sum fun t _ => nu_mul_le _ _)

end QOU.Core.FigureEightGevreyExponential
