import HeckeTemperleyLieb.PlancherelFirstMoment.ConstantTerm

/-!
# The exact Plancherel correlation of the hook sum with the squared contents

The main result is `sum_hook_content`: for every `m`, summing over the diagrams `μ` with
`n = m + 3` boxes,

`6 · Σ_μ (f^μ)² · (hook sum) · (Σ c² - n(n-1)/2) = 2 n (n-1) (n-2) · momentSum m`,

where `momentSum m` is an explicit alternating sum of `m + 1` integers.
-/

namespace QOU.PlancherelFirstMoment

open Finset Function LaurentPolynomial YoungDiagram QOU.Mathlib

/-! ## The binomial sum in one index -/

theorem vandermonde_one (i : ℕ) :
    ∑ k ∈ range (i + 1), i.choose k * (i + 3).choose (i - k) = (2 * i + 3).choose i := by
  rw [show 2 * i + 3 = i + (i + 3) by ring, Nat.add_choose_eq,
    Finset.Nat.sum_antidiagonal_eq_sum_range_succ fun a b => i.choose a * (i + 3).choose b]

theorem vandermonde_two (i : ℕ) :
    ∑ k ∈ range (i + 1), i.choose k * (if i - k = 0 then 0 else (i + 1).choose (i - k - 1)) =
      if i = 0 then 0 else (2 * i + 1).choose (i - 1) := by
  cases i with
  | zero => simp
  | succ i =>
    rw [sum_range_succ, if_pos (by omega), mul_zero, add_zero, if_neg (Nat.succ_ne_zero i),
      show 2 * (i + 1) + 1 = (i + 1) + (i + 1 + 1) by ring, Nat.add_sub_cancel, Nat.add_choose_eq,
      Finset.Nat.sum_antidiagonal_eq_sum_range_succ fun a b =>
        (i + 1).choose a * (i + 1 + 1).choose b]
    refine sum_congr rfl fun k hk => ?_
    have := mem_range.1 hk
    rw [if_neg (by omega), show i + 1 - k - 1 = i - k by omega]

theorem twoSum_eq {R : Type*} [CommRing R] (m : ℕ) (s : R) :
    twoSum m s = ∑ i ∈ range (m + 1),
      (m.choose i : R) * (-s) ^ i * (m + 3).descFactorial (m - i) *
        ((2 * i + 3).choose i -
          s * ((if i = 0 then 0 else (2 * i + 1).choose (i - 1) : ℕ) : R)) := by
  have flip := sum_range_diag_flip (m + 1) fun j l =>
    (m.choose j : R) * (m - j).choose l * (-s) ^ (j + l) * (m + 3).descFactorial (m - j - l) *
      ((l + j + 3).choose l - s * if l = 0 then 0 else ((l + j + 1).choose (l - 1) : R))
  have e : twoSum m s = ∑ j ∈ range (m + 1), ∑ l ∈ range (m + 1 - j),
      (m.choose j : R) * (m - j).choose l * (-s) ^ (j + l) * (m + 3).descFactorial (m - j - l) *
        ((l + j + 3).choose l - s * if l = 0 then 0 else ((l + j + 1).choose (l - 1) : R)) := by
    refine sum_congr rfl fun j hj => ?_
    rw [show m - j + 1 = m + 1 - j by have := mem_range.1 hj; omega]
  rw [e, ← flip]
  refine sum_congr rfl fun i hi => ?_
  have hi' := mem_range.1 hi
  rw [← vandermonde_one, ← vandermonde_two]
  push_cast
  rw [mul_sum, ← sum_sub_distrib, mul_sum]
  refine sum_congr rfl fun k hk => ?_
  have hk' := mem_range.1 hk
  have h1 : (m.choose k : R) * (m - k).choose (i - k) = m.choose i * i.choose k := by
    rw [← Nat.cast_mul, ← Nat.cast_mul,
      Nat.choose_mul (show i ≤ m by omega) (show k ≤ i by omega)]
  rw [h1, show k + (i - k) = i by omega, show m - k - (i - k) = m - i by omega,
    show i - k + k = i by omega]
  split_ifs <;> ring

/-- The explicit alternating sum. -/
def momentSum (m : ℕ) : ℤ :=
  2 * ∑ i ∈ range (m + 1), (m.choose i : ℤ) * (-1) ^ i * (m + 3).descFactorial (m - i) *
    ((2 * i + 3).choose i * (3 * i.centralBinom - (i + 1).centralBinom) -
      (if i = 0 then 0 else (2 * i + 1).choose (i - 1) : ℕ) *
        (3 * (i + 1).centralBinom - (i + 2).centralBinom))

theorem constTerm_twoSum (m : ℕ) :
    constTerm (2 * (3 - sVar) * twoSum m sVar) = momentSum m := by
  rw [twoSum_eq, mul_sum, map_sum, momentSum, mul_sum]
  refine sum_congr rfl fun i _ => ?_
  generalize (if i = 0 then 0 else (2 * i + 1).choose (i - 1) : ℕ) = b
  have e : 2 * (3 - sVar) * ((m.choose i : ℤ[T;T⁻¹]) * (-sVar) ^ i *
      ((m + 3).descFactorial (m - i) : ℕ) * (((2 * i + 3).choose i : ℕ) - sVar * (b : ℤ[T;T⁻¹]))) =
      C (2 * ((m.choose i : ℤ) * (-1) ^ i * (m + 3).descFactorial (m - i)) *
          (2 * i + 3).choose i * 3) *
          sVar ^ i -
        C (2 * ((m.choose i : ℤ) * (-1) ^ i * (m + 3).descFactorial (m - i)) *
          ((2 * i + 3).choose i + 3 * b)) * sVar ^ (i + 1) +
        C (2 * ((m.choose i : ℤ) * (-1) ^ i * (m + 3).descFactorial (m - i)) * b) *
          sVar ^ (i + 2) := by
    simp only [map_mul, map_add, map_pow, map_neg, map_one, map_natCast, map_ofNat]
    rw [neg_pow sVar]
    ring
  rw [e, map_add, map_sub, constTerm_C_mul, constTerm_C_mul, constTerm_C_mul, constTerm_sVar_pow,
    constTerm_sVar_pow, constTerm_sVar_pow]
  push_cast
  ring

/-! ## Values along the beta-numbers -/

section Values

variable {R : Type*} [CommRing R] {N : ℕ}

theorem cur_zero_beta {q q' : R} (h : q * q' = 1) (f : (Fin N → ℕ) → R) (μ : YoungDiagram)
    (hN : μ.cells.card ≤ N) :
    cur q q' 0 f (beta μ) =
      -(q' - 1) * (∑ x ∈ μ.cells, q' ^ N * q ^ (x.2 + N - x.1)) * f (beta μ) := by
  have w : ∀ x, q' ^ N * q ^ x = q' ^ N +
      ∑ y ∈ range x, -(q' - 1) * (q' ^ N * q ^ (y + 1)) := by
    intro x
    induction x with
    | zero => simp
    | succ x ih =>
      rw [sum_range_succ, ← add_assoc, ← ih, pow_succ]
      linear_combination (q' ^ N * q ^ x) * h
  have key := sum_beta (fun z => -(q' - 1) * (q' ^ N * q ^ z)) μ hN
  simp only [cur, if_true, Pi.sub_apply, Pi.smul_apply, smul_eq_mul, raise_zero_apply]
  rw [mul_sum, ← key, ← sub_mul]
  congr 1
  rw [sum_congr rfl fun i _ => w (beta μ i), sum_congr rfl fun r _ => w r, sum_add_distrib,
    sum_add_distrib]
  simp

theorem cont_row_lt {μ : YoungDiagram} {x : ℕ × ℕ} (hx : x ∈ μ.cells) : x.1 < μ.cells.card := by
  by_contra h
  have h0 := rowLen_eq_zero (μ := μ) (r := x.1) (by omega)
  have : x ∈ μ := hx
  rw [show x = (x.1, x.2) from rfl, mem_iff_lt_rowLen, h0] at this
  omega

theorem contentOp_beta (f : (Fin N → ℕ) → R) (μ : YoungDiagram) (hN : μ.cells.card ≤ N) :
    contentOp f (beta μ) = ((∑ x ∈ μ.cells, cont x ^ 2 : ℤ) : R) * f (beta μ) := by
  rw [contentOp, sum_beta (fun z => boxContent N z ^ 2) μ hN]
  congr 1
  rw [Int.cast_sum]
  refine sum_congr rfl fun x hx => ?_
  have := cont_row_lt hx
  rw [boxContent, cont, show x.2 + N - x.1 = x.2 + (N - x.1) by omega]
  push_cast [Nat.cast_sub (show x.1 ≤ N by omega)]
  ring

/-- The dimension functions and the power sums are defined over the integers. -/
theorem map_power {S : Type*} [CommRing S] (φ : R →+* S) (r : ℕ) (f : (Fin N → ℕ) → R) :
    (φ ∘ power r f) = power r (φ ∘ f) := by
  funext l
  simp only [comp_apply, power, raise_apply, map_sum]
  refine sum_congr rfl fun i _ => ?_
  split_ifs <;> simp

theorem map_dimFun {S : Type*} [CommRing S] (φ : R →+* S) (n : ℕ) :
    (φ ∘ (dimFun n : (Fin N → ℕ) → R)) = dimFun n := by
  induction n with
  | zero =>
    funext l
    show φ (Matrix.det _) = Matrix.det _
    rw [RingHom.map_det]
    congr 1
    ext i j
    simp only [RingHom.mapMatrix_apply, Matrix.map_apply]
    split_ifs <;> simp
  | succ n ih => rw [dimFun_succ, map_power, ih, ← dimFun_succ]

end Values

theorem contentGen_eq (N : ℕ) (μ : YoungDiagram) (hN : μ.cells.card ≤ N) :
    ∑ x ∈ μ.cells, (T (-1) : ℤ[T;T⁻¹]) ^ N * T 1 ^ (x.2 + N - x.1) = contentGen μ := by
  refine sum_congr rfl fun x hx => ?_
  have := cont_row_lt hx
  rw [T_pow, T_pow, ← T_add, cont]
  congr 1; omega

theorem contentGenInv_eq (N : ℕ) (μ : YoungDiagram) (hN : μ.cells.card ≤ N) :
    ∑ x ∈ μ.cells, (T 1 : ℤ[T;T⁻¹]) ^ N * T (-1) ^ (x.2 + N - x.1) = contentGenInv μ := by
  refine sum_congr rfl fun x hx => ?_
  have := cont_row_lt hx
  rw [T_pow, T_pow, ← T_add, cont]
  congr 1; omega

theorem T_sub_one_ne_zero {c : ℤ} (hc : c ≠ 0) : (T c - 1 : ℤ[T;T⁻¹]) ≠ 0 := by
  intro h
  have := congrArg constTerm h
  rw [map_sub, constTerm_T, if_neg hc, ← T_zero, constTerm_T, if_pos rfl, map_zero] at this
  norm_num at this

/-- The 3-cycle function: `power 3` of the dimension function of degree `m`. -/
def cycleFun (N m : ℕ) (μ : YoungDiagram) : ℤ := power 3 (dimFun m) (beta μ : Fin N → ℕ)

theorem cycleFun_cast (N m : ℕ) (μ : YoungDiagram) :
    power 3 (dimFun m) (beta μ : Fin N → ℕ) = (C (cycleFun N m μ) : ℤ[T;T⁻¹]) := by
  have := congrFun (map_power (N := N) (C : ℤ →+* ℤ[T;T⁻¹]) 3 (dimFun m)) (beta μ)
  rw [map_dimFun] at this
  exact this.symm

theorem power_dimFun_homog {R : Type*} [CommRing R] (N m : ℕ) :
    Homog (m + 3) (power 3 (dimFun m) : (Fin N → ℕ) → R) := Homog.raise (dimFun_homog m) _ 3

/-- One content generating function against the 3-cycle function. -/
theorem sum_contentGen (N m : ℕ) (hN : m + 3 < N) :
    ∑ μ : {μ : YoungDiagram // μ.cells.card = m + 3},
      C ((numStandardYoungTableaux μ.1 : ℤ) * cycleFun N m μ.1) * contentGen μ.1 =
        -(sVar * (3 - sVar) * oneSum m sVar) := by
  have h := corr_diag_power (N := N) T_mul_T_neg m hN
  have hom := power_dimFun_homog (R := ℤ[T;T⁻¹]) N m
  change corr (m + 3) (cur _ _ 0 (power 3 (dimFun m))) = _ at h
  rw [corr_eq_sum (m + 3) hN _ (hom.cur 0).alt] at h
  refine mul_left_cancel₀ (T_sub_one_ne_zero (show (-1 : ℤ) ≠ 0 by norm_num)) ?_
  rw [mul_neg, sVar, ← h, mul_sum, ← sum_neg_distrib]
  refine sum_congr rfl fun μ _ => ?_
  rw [cur_zero_beta T_mul_T_neg _ _ (by rw [μ.2]; omega), contentGen_eq N _ (by rw [μ.2]; omega),
    cycleFun_cast, map_mul, map_natCast]
  ring

/-- A pair of content generating functions against the 3-cycle function. -/
theorem sum_contentGen_contentGenInv (N m : ℕ) (hN : m + 3 < N) :
    ∑ μ : {μ : YoungDiagram // μ.cells.card = m + 3},
      C ((numStandardYoungTableaux μ.1 : ℤ) * cycleFun N m μ.1) *
        (contentGen μ.1 * contentGenInv μ.1) =
        2 * (3 - sVar) * (twoSum m sVar - oneSum m sVar) := by
  have h := corr_diag_diag_power (N := N) T_mul_T_neg m hN
  have hom := power_dimFun_homog (R := ℤ[T;T⁻¹]) N m
  have h' : (T (-1) : ℤ[T;T⁻¹]) * T 1 = 1 := by rw [mul_comm, T_mul_T_neg]
  change corr (m + 3) (cur _ _ 0 (cur _ _ 0 (power 3 (dimFun m)))) = _ at h
  rw [corr_eq_sum (m + 3) hN _ ((hom.cur 0).cur 0).alt] at h
  refine mul_left_cancel₀ (mul_ne_zero (T_sub_one_ne_zero (show (1 : ℤ) ≠ 0 by norm_num))
    (T_sub_one_ne_zero (show (-1 : ℤ) ≠ 0 by norm_num))) ?_
  rw [sVar, ← h, mul_sum]
  refine sum_congr rfl fun μ _ => ?_
  rw [cur_zero_beta T_mul_T_neg _ _ (by rw [μ.2]; omega), contentGen_eq N _ (by rw [μ.2]; omega),
    cur_zero_beta h' _ _ (by rw [μ.2]; omega), contentGenInv_eq N _ (by rw [μ.2]; omega),
    cycleFun_cast, map_mul, map_natCast]
  ring

/-- **The hook sum against the 3-cycle function.** -/
theorem sum_dim_hook_cycle (N m : ℕ) (hN : m + 3 < N) :
    ∑ μ : {μ : YoungDiagram // μ.cells.card = m + 3},
      (numStandardYoungTableaux μ.1 : ℤ) * cycleFun N m μ.1 * cellSum μ.1 = momentSum m := by
  have h1 := congrArg constTerm (sum_contentGen_contentGenInv N m hN)
  have h2 := congrArg absMoment (sum_contentGen N m hN)
  rw [map_sum] at h1 h2
  rw [map_neg, mul_assoc, absMoment_sVar_mul] at h2
  have e : 2 * (3 - sVar) * (twoSum m sVar - oneSum m sVar) =
      2 * (3 - sVar) * twoSum m sVar - C 2 * ((3 - sVar) * oneSum m sVar) := by
    rw [show (C (2 : ℤ) : ℤ[T;T⁻¹]) = 2 from rfl]; ring
  rw [e, map_sub, constTerm_twoSum, constTerm_C_mul] at h1
  have h3 : ∑ μ : {μ : YoungDiagram // μ.cells.card = m + 3},
      (numStandardYoungTableaux μ.1 : ℤ) * cycleFun N m μ.1 * cellSum μ.1 =
      ∑ μ : {μ : YoungDiagram // μ.cells.card = m + 3},
        constTerm (C ((numStandardYoungTableaux μ.1 : ℤ) * cycleFun N m μ.1) *
          (contentGen μ.1 * contentGenInv μ.1)) +
      ∑ μ : {μ : YoungDiagram // μ.cells.card = m + 3},
        absMoment (C ((numStandardYoungTableaux μ.1 : ℤ) * cycleFun N m μ.1) *
          contentGen μ.1) := by
    rw [← sum_add_distrib]
    refine sum_congr rfl fun μ _ => ?_
    rw [constTerm_C_mul, absMoment_C_mul, cellSum_eq]; ring
  rw [h3, h1, h2]; ring

/-- **The exact correlation of the hook sum with the squared contents**, for every `n = m + 3`. -/
theorem sum_hook_content (m : ℕ) :
    ∑ μ : {μ : YoungDiagram // μ.cells.card = m + 3},
      (numStandardYoungTableaux μ.1 : ℤ) ^ 2 * cellSum μ.1 *
        (6 * ∑ x ∈ μ.1.cells, cont x ^ 2 - 3 * (m + 3) * (m + 2)) =
      2 * (m + 3) * (m + 2) * (m + 1) * momentSum m := by
  rw [← sum_dim_hook_cycle (m + 4) m (by omega), mul_sum]
  refine sum_congr rfl fun μ _ => ?_
  have h := congrFun (contentOp_dimFun (R := ℤ) (N := m + 4) m) (beta μ.1)
  simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul] at h
  rw [contentOp_beta _ _ (by rw [μ.2]; omega), dimFun_beta (m + 3) (by omega) μ.1 μ.2] at h
  rw [cycleFun]
  simp only [Int.cast_id] at h
  linear_combination (numStandardYoungTableaux μ.1 : ℤ) * cellSum μ.1 * h

end QOU.PlancherelFirstMoment
