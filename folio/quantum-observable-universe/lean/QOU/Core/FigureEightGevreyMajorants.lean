/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Core.FigureEightFormalSaddleChecks
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-!
# Gevrey majorants for the `4₁` saddle series, step 2: the inverse series and `G′`

Owner, 2026-12-07: "Keep going lean proof what you can". This continues the tan majorant of
`FigureEightFormalSaddleChecks` (`|T_n| ≤ 1`) through the next stage of the construction,
`G′ = −2(√3 + T)/(1 − √3 T)`.

On `ℚ(√3)` use `ν(a + b√3) = |a| + 2|b|`. Since `3 ≤ 4`, it is subadditive and
submultiplicative (`nu_add_le`, `nu_mul_le`), and it dominates the archimedean absolute value
because `√3 < 2`. That last fact is not used here; `ν` is a rational majorant.

* `sinv_bound`: if `f₀ = 1` and `ν(f_n) ≤ 2` for `n ≥ 1`, then the series inverse satisfies
  `ν(g_k) ≤ 3^k` for every `k`. This is the majorant `(1 − x)/(1 − 3x)`.

* `gPrime_bound`: `ν(G′_k) ≤ 5·3^k` for every `k`.
* `todd_bound`: `|B_k/k!| ≤ 3^k`; `g_bound`: `ν(G_j) ≤ 5·3^{j−1}/j`.

Next steps, not done here: the exponential recursion, then the
Gaussian sum, which brings the `k!`. The radius `1/3` is explicit and smaller than the true
radius `π/6` of `G′`, as a Gevrey bound is allowed to be.
-/

set_option autoImplicit false

namespace QOU.Core.FigureEightGevreyMajorants

open QOU.Core.FigureEightFormalSaddleSeries QOU.Core.FigureEightFormalSaddleChecks Q3
open Finset

/-- The rational majorant `ν(a + b√3) = |a| + 2|b|`. -/
def nu (x : Q3) : ℚ := |x.a| + 2 * |x.b|

theorem nu_nonneg (x : Q3) : 0 ≤ nu x := by unfold nu; positivity

theorem nu_add_le (x y : Q3) : nu (add x y) ≤ nu x + nu y := by
  unfold nu add
  have h1 := abs_add_le x.a y.a
  have h2 := abs_add_le x.b y.b
  simp only
  linarith

theorem nu_neg (x : Q3) : nu (neg x) = nu x := by simp [nu, neg, abs_neg]

theorem nu_zero : nu zero = 0 := by simp [nu, zero]

theorem nu_one : nu one = 1 := by simp [nu, one]

theorem nu_mul_le (x y : Q3) : nu (mul x y) ≤ nu x * nu y := by
  unfold nu mul
  simp only
  have h1 : |x.a * y.a + 3 * (x.b * y.b)| ≤ |x.a| * |y.a| + 3 * (|x.b| * |y.b|) := by
    calc _ ≤ |x.a * y.a| + |3 * (x.b * y.b)| := abs_add_le _ _
      _ = _ := by rw [abs_mul, abs_mul, abs_mul, abs_of_pos (by norm_num : (0 : ℚ) < 3)]
  have h2 : |x.a * y.b + x.b * y.a| ≤ |x.a| * |y.b| + |x.b| * |y.a| := by
    calc _ ≤ |x.a * y.b| + |x.b * y.a| := abs_add_le _ _
      _ = _ := by rw [abs_mul, abs_mul]
  have hb : 0 ≤ |x.b| * |y.b| := by positivity
  nlinarith [abs_nonneg x.a, abs_nonneg y.a, abs_nonneg x.b, abs_nonneg y.b]

/-- `ν` of a list sum is at most the sum of `ν`s. -/
theorem nu_lsum_le (F : ℕ → Q3) (k : ℕ) :
    nu (lsum ((List.range k).map F)) ≤ ∑ i ∈ range k, nu (F i) := by
  induction k with
  | zero => simp [lsum, nu_zero]
  | succ k ih =>
    rw [List.range_succ, List.map_append, sum_range_succ]
    have hsplit : lsum (List.map F (List.range k) ++ [F k]) = add (lsum (List.map F (List.range k))) (F k) := by
      have : ∀ l : List Q3, lsum (l ++ [F k]) = add (lsum l) (F k) := by
        intro l
        induction l with
        | nil => simp [lsum, add, zero]
        | cons x l ihl =>
          simp only [List.cons_append, lsum, List.foldr] at ihl ⊢
          rw [ihl]
          simp only [add]
          congr 1 <;> ring
      exact this _
    simp only [List.map_cons, List.map_nil]
    rw [hsplit]
    exact (nu_add_le _ _).trans (by linarith)

/-- `Σ_{i<k} 2·3^i = 3^k − 1`. -/
theorem geom_two_three (k : ℕ) : ∑ i ∈ range k, (2 : ℚ) * 3 ^ i = 3 ^ k - 1 := by
  induction k with
  | zero => simp
  | succ k ih => rw [sum_range_succ, ih, pow_succ]; ring

/-! ## The series inverse -/

theorem at'_append_eq {l : List Q3} {x : Q3} {i : ℕ} (hi : i = l.length) :
    at' (l ++ [x]) i = x := by
  subst hi; exact at'_append_length

theorem sinv_succ (n : ℕ) (f : List Q3) :
    sinv (n + 1) f =
      if n = 0 then [inv (at' f 0)]
      else sinv n f ++ [neg (mul (at' (sinv n f) 0)
        (lsum ((List.range n).map fun i => mul (at' f (i + 1)) (at' (sinv n f) (n - 1 - i)))))] := by
  unfold sinv
  rw [List.range_succ, List.foldl_append]
  rfl

theorem sinv_length (n : ℕ) (f : List Q3) : (sinv n f).length = n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [sinv_succ]
    split_ifs with h
    · subst h; rfl
    · simp [ih]

theorem sinv_stable {f : List Q3} {i m : ℕ} (hi : i < m) :
    at' (sinv m f) i = at' (sinv (i + 1) f) i := by
  induction m with
  | zero => omega
  | succ m ih =>
    rcases Nat.lt_succ_iff_lt_or_eq.mp hi with h | h
    · rw [sinv_succ]
      split_ifs with h0
      · omega
      · rw [at'_append_of_lt (by rw [sinv_length]; exact h), ih h]
    · subst h; rfl

theorem sinv_zero {f : List Q3} (hf0 : at' f 0 = one) : at' (sinv 1 f) 0 = one := by
  rw [sinv_succ, if_pos rfl, hf0]
  decide +kernel

/-- **The inverse majorant.** If `f₀ = 1` and `ν(f_n) ≤ 2` for `n ≥ 1`, then `ν(g_k) ≤ 3^k`. -/
theorem sinv_bound {f : List Q3} (hf0 : at' f 0 = one) (hf : ∀ n, 1 ≤ n → nu (at' f n) ≤ 2) :
    ∀ k, nu (at' (sinv (k + 1) f) k) ≤ 3 ^ k := by
  intro k
  induction k using Nat.strong_induction_on with
  | _ k ih =>
    rcases Nat.eq_zero_or_pos k with h0 | hpos
    · subst h0; rw [sinv_zero hf0, nu_one]; norm_num
    · rw [sinv_succ, if_neg (by omega), at'_append_eq (by rw [sinv_length]), nu_neg]
      have hg0 : at' (sinv k f) 0 = one := by rw [sinv_stable hpos, sinv_zero hf0]
      rw [hg0]
      refine (nu_mul_le _ _).trans ?_
      rw [nu_one, one_mul]
      refine (nu_lsum_le _ k).trans ?_
      have hterm : ∀ i ∈ range k,
          nu (mul (at' f (i + 1)) (at' (sinv k f) (k - 1 - i))) ≤ 2 * 3 ^ (k - 1 - i) := by
        intro i hi
        have hi' := mem_range.mp hi
        refine (nu_mul_le _ _).trans ?_
        rw [sinv_stable (by omega)]
        exact mul_le_mul (hf (i + 1) (by omega)) (ih _ (by omega)) (nu_nonneg _) (by norm_num)
      refine (sum_le_sum hterm).trans ?_
      have hrefl : ∑ i ∈ range k, (2 : ℚ) * 3 ^ (k - 1 - i) = ∑ i ∈ range k, (2 : ℚ) * 3 ^ i :=
        sum_range_reflect (fun i => (2 : ℚ) * 3 ^ i) k
      rw [hrefl, geom_two_three]
      linarith

/-! ## `G′ = −2(√3 + T)/(1 − √3 T)` -/

theorem at'_map_range {F : ℕ → Q3} {n i : ℕ} (hi : i < n) : at' ((List.range n).map F) i = F i := by
  simp [at', List.getD_eq_getElem?_getD, List.getElem?_map, List.getElem?_range hi]

theorem at'_map_range_ge {F : ℕ → Q3} {n i : ℕ} (hi : n ≤ i) : at' ((List.range n).map F) i = zero := by
  have h : (List.range n)[i]? = none := List.getElem?_eq_none (by simpa using hi)
  simp [at', List.getD_eq_getElem?_getD, List.getElem?_map, h]

theorem at'_smulSeries {n k : ℕ} (f g : List Q3) (hk : k < n) :
    at' (smulSeries n f g) k = lsum ((List.range (k + 1)).map fun i => mul (at' f i) (at' g (k - i))) := by
  unfold smulSeries
  exact at'_map_range hk

theorem tan_at {n i : ℕ} (hi : i < n) : at' (tanCoeffs n) i = tanAt i := tanCoeffs_stable' hi

theorem nu_tanAt (i : ℕ) : nu (tanAt i) ≤ 1 := by
  have h := tan_bound i
  unfold nu; rw [h.1]; simpa using h.2

theorem tanAt_zero : tanAt 0 = zero := by decide +kernel

/-- `ν(√3 x) ≤ 2 ν(x)`-type bound used for the denominator. -/
theorem nu_sqrt3_mul (x : Q3) : nu (mul ⟨0, 1⟩ x) ≤ 2 * nu x := by
  refine (nu_mul_le _ _).trans ?_
  have : nu ⟨0, 1⟩ = 2 := by simp [nu]
  rw [this]

/-- **The `G′` majorant.** `ν(G′_k) ≤ 5 · 3^k` for every `k` (radius `1/3`). -/
theorem gPrime_bound {n k : ℕ} (hk : k < n) : nu (at' (gPrime n) k) ≤ 5 * 3 ^ k := by
  set T := tanCoeffs n with hT
  set num : List Q3 := (List.range n).map fun i =>
    smul (-2) (add (if i = 0 then ⟨0, 1⟩ else zero) (at' T i)) with hnum
  set den : List Q3 := (List.range n).map fun i =>
    add (if i = 0 then one else zero) (neg (mul ⟨0, 1⟩ (at' T i))) with hden
  have hG : gPrime n = smulSeries n num (sinv n den) := rfl
  have hden0 : at' den 0 = one := by
    rw [hden, at'_map_range (by omega), if_pos rfl, hT, tan_at (by omega), tanAt_zero]
    decide +kernel
  have hdenn : ∀ i, 1 ≤ i → nu (at' den i) ≤ 2 := by
    intro i hi
    rcases lt_or_ge i n with h | h
    · rw [hden, at'_map_range h, if_neg (by omega), hT, tan_at h]
      refine (nu_add_le _ _).trans ?_
      rw [nu_zero, zero_add, nu_neg]
      exact (nu_sqrt3_mul _).trans (by linarith [nu_tanAt i])
    · rw [hden, at'_map_range_ge h, nu_zero]; norm_num
  have hg : ∀ j, j < n → nu (at' (sinv n den) j) ≤ 3 ^ j := by
    intro j hj
    rw [sinv_stable hj]
    exact sinv_bound hden0 hdenn j
  have hnum0 : nu (at' num 0) ≤ 4 := by
    rw [hnum, at'_map_range (by omega), if_pos rfl, hT, tan_at (by omega), tanAt_zero]
    decide +kernel
  have hnumi : ∀ i, 1 ≤ i → i < n → nu (at' num i) ≤ 2 := by
    intro i hi hin
    rw [hnum, at'_map_range hin, if_neg (by omega), hT, tan_at hin]
    unfold nu smul add zero
    have h := tan_bound i
    simp only [zero_add, h.1, mul_zero, abs_zero, add_zero, abs_mul]
    have := h.2
    norm_num
    linarith
  rw [hG, at'_smulSeries _ _ hk]
  refine (nu_lsum_le _ _).trans ?_
  rw [sum_range_succ']
  have hterm : ∀ i ∈ range k,
      nu (mul (at' num (i + 1)) (at' (sinv n den) (k - (i + 1)))) ≤ 2 * 3 ^ (k - 1 - i) := by
    intro i hi
    have hi' := mem_range.mp hi
    refine (nu_mul_le _ _).trans ?_
    rw [show k - (i + 1) = k - 1 - i by omega]
    exact mul_le_mul (hnumi (i + 1) (by omega) (by omega)) (hg _ (by omega)) (nu_nonneg _)
      (by norm_num)
  have h0 : nu (mul (at' num 0) (at' (sinv n den) (k - 0))) ≤ 4 * 3 ^ k := by
    refine (nu_mul_le _ _).trans ?_
    rw [Nat.sub_zero]
    exact mul_le_mul hnum0 (hg k hk) (nu_nonneg _) (by norm_num)
  have hs := sum_le_sum hterm
  have hrefl : ∑ i ∈ range k, (2 : ℚ) * 3 ^ (k - 1 - i) = ∑ i ∈ range k, (2 : ℚ) * 3 ^ i :=
    sum_range_reflect (fun i => (2 : ℚ) * 3 ^ i) k
  rw [hrefl, geom_two_three] at hs
  linarith

/-! ## Todd coefficients and `G` -/

theorem nu_smul (r : ℚ) (x : Q3) : nu (smul r x) = |r| * nu x := by
  simp only [nu, smul, abs_mul]; ring

theorem expShift_length (n : ℕ) : (expShiftCoeffs n).length = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [expShiftCoeffs, ih]

theorem expShift_succ (n : ℕ) : expShiftCoeffs (n + 1) = expShiftCoeffs n ++
    [if n = 0 then one else smul (1 / ((n + 1 : ℕ) : ℚ)) (at' (expShiftCoeffs n) (n - 1))] := rfl

theorem expShift_stable {i m : ℕ} (hi : i < m) :
    at' (expShiftCoeffs m) i = at' (expShiftCoeffs (i + 1)) i := by
  induction m with
  | zero => omega
  | succ m ih =>
    rcases Nat.lt_succ_iff_lt_or_eq.mp hi with h | h
    · rw [expShift_succ m, at'_append_of_lt (by rw [expShift_length]; exact h), ih h]
    · subst h; rfl

/-- `c_i = 1/(i+1)!` is rational with `0 ≤ c_i ≤ 1`. -/
theorem expShift_small : ∀ i, (at' (expShiftCoeffs (i + 1)) i).b = 0 ∧
    0 ≤ (at' (expShiftCoeffs (i + 1)) i).a ∧ (at' (expShiftCoeffs (i + 1)) i).a ≤ 1 := by
  intro i
  induction i with
  | zero => decide +kernel
  | succ i ih =>
    have e : at' (expShiftCoeffs (i + 1 + 1)) (i + 1) =
        smul (1 / ((i + 1 + 1 : ℕ) : ℚ)) (at' (expShiftCoeffs (i + 1)) i) := by
      rw [expShift_succ (i + 1), at'_append_eq (by rw [expShift_length]), if_neg (by omega),
        Nat.add_sub_cancel]
    rw [e]
    obtain ⟨hb, ha0, ha1⟩ := ih
    refine ⟨by simp [smul, hb], ?_, ?_⟩
    · simp only [smul]; positivity
    · simp only [smul]
      have hpos : (0 : ℚ) < ((i + 1 + 1 : ℕ) : ℚ) := by positivity
      have h1 : 1 / ((i + 1 + 1 : ℕ) : ℚ) ≤ 1 := by
        rw [div_le_one hpos]; exact_mod_cast (by omega : 1 ≤ i + 1 + 1)
      calc 1 / ((i + 1 + 1 : ℕ) : ℚ) * (at' (expShiftCoeffs (i + 1)) i).a ≤ 1 * 1 :=
            mul_le_mul h1 ha1 ha0 (by norm_num)
        _ = 1 := by norm_num

/-- **Todd majorant.** `|B_k/k!| ≤ 3^k` (crude; the truth is `≈ 2/(2π)^k`). -/
theorem todd_bound {n k : ℕ} (hk : k < n) : nu (at' (toddCoeffs n) k) ≤ 3 ^ k := by
  unfold toddCoeffs
  rw [sinv_stable hk]
  have hf0 : at' (expShiftCoeffs n) 0 = one := by
    rw [expShift_stable (by omega)]; decide +kernel
  have hf : ∀ i, 1 ≤ i → nu (at' (expShiftCoeffs n) i) ≤ 2 := by
    intro i _
    rcases lt_or_ge i n with h | h
    · rw [expShift_stable h]
      obtain ⟨hb, ha0, ha1⟩ := expShift_small i
      unfold nu; rw [hb, abs_of_nonneg ha0]; simp only [abs_zero, mul_zero, add_zero]; linarith
    · have h' : (expShiftCoeffs n)[i]? = none :=
        List.getElem?_eq_none (by rw [expShift_length]; exact h)
      have : at' (expShiftCoeffs n) i = zero := by
        simp [at', List.getD_eq_getElem?_getD, h']
      rw [this, nu_zero]; norm_num
  exact sinv_bound hf0 hf k

/-- **`G` majorant.** `ν(G_j) ≤ 5·3^{j−1}/j` for `1 ≤ j < n`. -/
theorem g_bound {n j : ℕ} (hj1 : 1 ≤ j) (hjn : j < n) :
    nu (at' (gCoeffs n) j) ≤ 5 * 3 ^ (j - 1) / j := by
  unfold gCoeffs
  rw [at'_map_range hjn, if_neg (by omega), nu_smul]
  have hpos : (0 : ℚ) < j := by exact_mod_cast hj1
  rw [abs_of_pos (by positivity : (0 : ℚ) < 1 / (j : ℚ))]
  have := gPrime_bound (n := n) (k := j - 1) (by omega)
  calc 1 / (j : ℚ) * nu (at' (gPrime n) (j - 1)) ≤ 1 / j * (5 * 3 ^ (j - 1)) := by gcongr
    _ = 5 * 3 ^ (j - 1) / j := by ring

end QOU.Core.FigureEightGevreyMajorants
