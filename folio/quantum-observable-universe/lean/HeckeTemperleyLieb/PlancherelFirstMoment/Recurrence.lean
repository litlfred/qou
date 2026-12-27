import HeckeTemperleyLieb.PlancherelFirstMoment.Formula
import Mathlib.Tactic.FieldSimp

/-!
# A recurrence for the first moment

`moment n = momentSum (n - 3) · n(n-1)(n-2) / (3 · n!)` is a binomial transform
`Σ_k C(n,k) · coeff k` of a hypergeometric sequence. From this we derive a linear recurrence of
order four with polynomial coefficients (`moment_recurrence`), stated for the forward differences.
-/

namespace QOU.PlancherelFirstMoment

open Finset

/-! ## Binomial transforms -/

/-- The binomial transform. -/
def binTrans (a : ℕ → ℚ) (n : ℕ) : ℚ := ∑ k ∈ range (n + 1), (n.choose k : ℚ) * a k

/-- The operator on coefficients that corresponds to multiplication by `n`. -/
def mulN (a : ℕ → ℚ) : ℕ → ℚ := fun k => k * (a k + a (k - 1))

theorem binTrans_succ (a : ℕ → ℚ) (n : ℕ) :
    binTrans a (n + 1) = binTrans a n + binTrans (fun k => a (k + 1)) n := by
  have h : binTrans a n = ∑ k ∈ range (n + 1), (n.choose (k + 1) : ℚ) * a (k + 1) + a 0 := by
    rw [binTrans, sum_range_succ', sum_range_succ _ n, Nat.choose_succ_self]
    simp
  rw [h, binTrans, binTrans, sum_range_succ']
  simp only [Nat.choose_succ_succ', Nat.choose_zero_right, Nat.cast_add, add_mul,
    sum_add_distrib]
  push_cast
  ring

theorem binTrans_mulN (a : ℕ → ℚ) (n : ℕ) : n * binTrans a n = binTrans (mulN a) n := by
  unfold binTrans mulN
  have h1 : ∀ k ∈ range (n + 1), (n : ℚ) * (n.choose k * a k) =
      n.choose k * (k * a k) + (n.choose (k + 1) * ((k + 1 : ℕ) : ℚ)) * a k := by
    intro k hk
    have hk' := mem_range.1 hk
    have := Nat.choose_succ_right_eq n k
    have h2 : (n.choose (k + 1) * ((k + 1 : ℕ) : ℚ)) = n.choose k * ((n - k : ℕ) : ℚ) := by
      exact_mod_cast this
    rw [h2, Nat.cast_sub (by omega)]
    ring
  rw [mul_sum, sum_congr rfl h1, sum_add_distrib]
  have h3 : ∑ k ∈ range (n + 1), (n.choose (k + 1) * ((k + 1 : ℕ) : ℚ)) * a k =
      ∑ k ∈ range (n + 1), (n.choose k : ℚ) * (k * a (k - 1)) := by
    rw [sum_range_succ, sum_range_succ' (n := n)]
    simp only [Nat.choose_succ_self, Nat.add_sub_cancel]
    push_cast
    simp [mul_assoc]
  rw [h3, ← sum_add_distrib]
  exact sum_congr rfl fun k _ => by ring

theorem binTrans_add (a b : ℕ → ℚ) (n : ℕ) :
    binTrans a n + binTrans b n = binTrans (fun k => a k + b k) n := by
  simp only [binTrans, ← sum_add_distrib, mul_add]

theorem binTrans_smul (c : ℚ) (a : ℕ → ℚ) (n : ℕ) :
    c * binTrans a n = binTrans (fun k => c * a k) n := by
  simp only [binTrans, mul_sum, mul_left_comm]

/-! ## The hypergeometric coefficients -/

/-- The hypergeometric factor, shifted so that `hyp i` belongs to `k = i + 3`. -/
def hyp : ℕ → ℚ
  | 0 => 1
  | i + 1 => hyp i * (-4 * (2 * i + 1) * (2 * i + 3)) / ((i + 3) * (i + 1) * (i + 4))

/-- The coefficients of the first moment in the binomial basis. -/
def coeff : ℕ → ℚ
  | 0 => 0
  | 1 => 0
  | 2 => 0
  | i + 3 => -(1 / 9) * hyp i * (i ^ 2 - 7 * i - 6)

/-- The first moment, as a binomial transform. -/
def moment (n : ℕ) : ℚ := binTrans coeff n

/-- The two binomial coefficients in `momentSum`, in terms of `hyp`. -/
theorem choose_central_eq (i : ℕ) :
    ((2 * i + 3).choose i : ℚ) * i.centralBinom * (-1) ^ i =
      hyp i * i.factorial * ((2 * i + 3) * (i + 1) ^ 2 * (i + 2)) / 6 := by
  have hA : ∀ i : ℕ, ((2 * i + 3).choose i : ℚ) * (i.factorial * (i + 3).factorial) =
      (2 * i + 3).factorial := by
    intro i
    have := Nat.choose_mul_factorial_mul_factorial (show i ≤ 2 * i + 3 by omega)
    rw [show 2 * i + 3 - i = i + 3 by omega, mul_assoc] at this
    exact_mod_cast this
  induction i with
  | zero => norm_num [hyp]
  | succ i ih =>
    have hc : ((i : ℚ) + 1) * (i + 1).centralBinom = 2 * (2 * i + 1) * i.centralBinom := by
      exact_mod_cast Nat.succ_mul_centralBinom_succ i
    have h1 := hA i
    have h2 := hA (i + 1)
    have hf : ((2 * (i + 1) + 3).factorial : ℚ) =
        (2 * i + 5) * (2 * i + 4) * (2 * i + 3).factorial := by
      rw [show 2 * (i + 1) + 3 = (2 * i + 3) + 1 + 1 by ring, Nat.factorial_succ,
        Nat.factorial_succ]; push_cast; ring
    have hg : ((i + 1 + 3).factorial : ℚ) = (i + 4) * (i + 3).factorial := by
      rw [show i + 1 + 3 = (i + 3) + 1 by ring, Nat.factorial_succ]; push_cast; ring
    have hi : ((i + 1).factorial : ℚ) = (i + 1) * i.factorial := by
      rw [Nat.factorial_succ]; push_cast; ring
    rw [hf, hg, hi, ← h1] at h2
    have p1 : (i.factorial : ℚ) ≠ 0 := by positivity
    have p2 : ((i + 3).factorial : ℚ) ≠ 0 := by positivity
    have hA' : ((2 * (i + 1) + 3).choose (i + 1) : ℚ) * ((i + 1) * (i + 4)) =
        (2 * i + 5) * (2 * i + 4) * (2 * i + 3).choose i := by
      refine mul_right_cancel₀ (mul_ne_zero p1 p2) ?_
      linear_combination h2
    have q1 : ((i : ℚ) + 1) ≠ 0 := by positivity
    have q2 : ((i : ℚ) + 4) ≠ 0 := by positivity
    have q3 : ((i : ℚ) + 3) ≠ 0 := by positivity
    have eA : ((2 * (i + 1) + 3).choose (i + 1) : ℚ) =
        (2 * i + 5) * (2 * i + 4) * (2 * i + 3).choose i / ((i + 1) * (i + 4)) := by
      rw [eq_div_iff (by positivity)]; exact hA'
    have eC : ((i + 1).centralBinom : ℚ) = 2 * (2 * i + 1) * i.centralBinom / (i + 1) := by
      rw [eq_div_iff q1]; linear_combination hc
    rw [eA, eC, hyp, hi, pow_succ]
    have ih' : ((2 * i + 3).choose i : ℚ) * i.centralBinom * (-1) ^ i * 6 =
        hyp i * i.factorial * ((2 * i + 3) * (i + 1) ^ 2 * (i + 2)) := by
      rw [ih]; ring
    push_cast
    have e : (2 * (i : ℚ) + 5) * (2 * i + 4) * (2 * i + 3).choose i / ((i + 1) * (i + 4)) *
        (2 * (2 * i + 1) * i.centralBinom / (i + 1)) * ((-1) ^ i * -1) =
        ((2 * i + 3).choose i * i.centralBinom * (-1) ^ i * 6) *
          ((2 * i + 5) * (2 * i + 4) / ((i + 1) * (i + 4)) *
            (2 * (2 * i + 1) / (i + 1)) * -1 / 6) := by
      ring
    rw [e, ih']
    field_simp
    ring

theorem choose_two_eq (i : ℕ) :
    (((if i = 0 then 0 else (2 * i + 1).choose (i - 1) : ℕ)) : ℚ) * ((2 * i + 3) * (2 * i + 2)) =
      (2 * i + 3).choose i * (i * (i + 3)) := by
  cases i with
  | zero => simp
  | succ i =>
    rw [if_neg (Nat.succ_ne_zero i), Nat.add_sub_cancel]
    have h1 := Nat.choose_mul_factorial_mul_factorial (show i ≤ 2 * (i + 1) + 1 by omega)
    have h2 := Nat.choose_mul_factorial_mul_factorial (show i + 1 ≤ 2 * (i + 1) + 3 by omega)
    rw [show 2 * (i + 1) + 1 - i = i + 3 by omega] at h1
    rw [show 2 * (i + 1) + 3 - (i + 1) = (i + 3) + 1 by omega,
      show 2 * (i + 1) + 3 = (2 * (i + 1) + 1) + 1 + 1 by ring, Nat.factorial_succ (i + 3),
      Nat.factorial_succ i, Nat.factorial_succ (2 * (i + 1) + 1 + 1),
      Nat.factorial_succ (2 * (i + 1) + 1), ← h1] at h2
    have p : (0 : ℚ) < i.factorial * (i + 3).factorial := by positivity
    have h2' := congrArg (Nat.cast : ℕ → ℚ) h2
    push_cast at h2' ⊢
    refine mul_right_cancel₀ p.ne' ?_
    rw [show 2 * (i + 1) + 3 = (2 * (i + 1) + 1) + 1 + 1 by ring]
    linear_combination -h2'

/-- The summand of `momentSum`, in terms of `hyp`. -/
theorem summand_eq (i : ℕ) :
    (-1 : ℚ) ^ i * ((2 * i + 3).choose i * (3 * i.centralBinom - (i + 1).centralBinom) -
      ((if i = 0 then 0 else (2 * i + 1).choose (i - 1) : ℕ) : ℚ) *
        (3 * (i + 1).centralBinom - (i + 2).centralBinom)) =
      -(hyp i * i.factorial * (i ^ 2 - 7 * i - 6)) / 6 := by
  have h1 := choose_central_eq i
  have h2 := choose_two_eq i
  have hc : ((i : ℚ) + 1) * (i + 1).centralBinom = 2 * (2 * i + 1) * i.centralBinom := by
    exact_mod_cast Nat.succ_mul_centralBinom_succ i
  have hd : ((i : ℚ) + 2) * (i + 2).centralBinom = 2 * (2 * i + 3) * (i + 1).centralBinom := by
    have := Nat.succ_mul_centralBinom_succ (i + 1)
    have := congrArg (Nat.cast : ℕ → ℚ) this
    push_cast at this
    linear_combination this
  generalize ((if i = 0 then 0 else (2 * i + 1).choose (i - 1) : ℕ) : ℚ) = b at *
  generalize ((2 * i + 3).choose i : ℚ) = a at *
  generalize (i.centralBinom : ℚ) = c at *
  have q1 : ((i : ℚ) + 1) ≠ 0 := by positivity
  have q2 : ((i : ℚ) + 2) ≠ 0 := by positivity
  have q3 : (2 * (i : ℚ) + 3) ≠ 0 := by positivity
  have eC : ((i + 1).centralBinom : ℚ) = 2 * (2 * i + 1) * c / (i + 1) := by
    rw [eq_div_iff q1]; linear_combination hc
  have eD : ((i + 2).centralBinom : ℚ) = 2 * (2 * i + 3) * (2 * (2 * i + 1) * c / (i + 1)) /
      (i + 2) := by
    rw [eq_div_iff q2, ← eC]; linear_combination hd
  have eB : b = a * (i * (i + 3)) / ((2 * i + 3) * (2 * i + 2)) := by
    rw [eq_div_iff (by positivity)]; exact h2
  have eH : hyp i * i.factorial = a * c * (-1) ^ i * 6 / ((2 * i + 3) * (i + 1) ^ 2 * (i + 2)) := by
    rw [eq_div_iff (by positivity), h1]; ring
  rw [eC, eD, eB, eH]
  field_simp
  ring

theorem moment_eq (m : ℕ) :
    moment (m + 3) * (3 * (m + 3).factorial) = (m + 3) * (m + 2) * (m + 1) * momentSum m := by
  have h1 : moment (m + 3) = ∑ i ∈ range (m + 1), ((m + 3).choose (i + 3) : ℚ) * coeff (i + 3) := by
    rw [moment, binTrans, show m + 3 + 1 = (m + 1) + 1 + 1 + 1 by ring, sum_range_succ',
      sum_range_succ', sum_range_succ']
    simp [coeff]
  rw [h1, momentSum]
  push_cast
  rw [sum_mul, mul_sum, mul_sum]
  refine sum_congr rfl fun i hi => ?_
  have hi' := mem_range.1 hi
  have hs := summand_eq i
  push_cast at hs
  have e : ((m + 3).choose (i + 3) : ℚ) * (m + 3).factorial =
      (m + 3) * (m + 2) * (m + 1) * (m.choose i * (m + 3).descFactorial (m - i)) * i.factorial := by
    have a1 := Nat.choose_mul_factorial_mul_factorial (show i + 3 ≤ m + 3 by omega)
    have a2 := Nat.choose_mul_factorial_mul_factorial (show i ≤ m by omega)
    have a3 := Nat.factorial_mul_descFactorial (show m - i ≤ m + 3 by omega)
    rw [show m + 3 - (i + 3) = m - i by omega] at a1
    rw [show m + 3 - (m - i) = i + 3 by omega] at a3
    have a4 : (m + 3).factorial = (m + 3) * (m + 2) * (m + 1) * m.factorial := by
      rw [Nat.factorial_succ, Nat.factorial_succ, Nat.factorial_succ]; ring
    have p : 0 < (i + 3).factorial * (m - i).factorial := by positivity
    have key : (m + 3).choose (i + 3) * (m + 3).factorial =
        (m + 3) * (m + 2) * (m + 1) * (m.choose i * (m + 3).descFactorial (m - i)) *
          i.factorial := by
      refine Nat.eq_of_mul_eq_mul_right p ?_
      calc _ = ((m + 3).choose (i + 3) * (i + 3).factorial * (m - i).factorial) *
            (m + 3).factorial := by ring
        _ = ((m + 3) * (m + 2) * (m + 1) * m.factorial) * (m + 3).factorial := by rw [a1, ← a4]
        _ = (m + 3) * (m + 2) * (m + 1) * (m.choose i * i.factorial * (m - i).factorial) *
            ((i + 3).factorial * (m + 3).descFactorial (m - i)) := by rw [a2, a3]
        _ = _ := by ring
    exact_mod_cast key
  rw [coeff]
  linear_combination (-(1 / 3) * hyp i * (i ^ 2 - 7 * i - 6)) * e -
    2 * (m + 3) * (m + 2) * (m + 1) * (m.choose i * (m + 3).descFactorial (m - i)) * hs

/-! ## The recurrence -/

theorem hyp_succ (i : ℕ) :
    hyp (i + 1) = hyp i * (-4 * (2 * i + 1) * (2 * i + 3)) / ((i + 3) * (i + 1) * (i + 4)) := rfl

/-- The forward differences of the moment. -/
def diff (j n : ℕ) : ℚ := binTrans (fun k => coeff (k + j)) n

theorem diff_zero (n : ℕ) : diff 0 n = moment n := rfl

theorem diff_succ (j n : ℕ) : diff j (n + 1) = diff j n + diff (j + 1) n := by
  rw [diff, binTrans_succ, diff, diff]
  congr 2
  funext k
  rw [show k + 1 + j = k + (j + 1) by ring]

/-- The coefficients of the `j`-th forward difference. -/
def shift (j : ℕ) : ℕ → ℚ := fun k => coeff (k + j)

/-- Repeated multiplication by `n`, on coefficients. -/
def mulPow : ℕ → (ℕ → ℚ) → ℕ → ℚ
  | 0, a => a
  | r + 1, a => mulN (mulPow r a)

theorem pow_mul_diff (r j n : ℕ) : (n : ℚ) ^ r * diff j n = binTrans (mulPow r (shift j)) n := by
  induction r with
  | zero => rw [pow_zero, one_mul]; rfl
  | succ r ih => rw [pow_succ', mul_assoc, ih, binTrans_mulN]; rfl

/-- The coefficients of the recurrence. -/
def recCoeff (k : ℕ) : ℚ :=
  (180) * mulPow 2 (shift 0) k + (300) * mulPow 1 (shift 0) k + (-480) * mulPow 0 (shift 0) k +
  (-144) * mulPow 3 (shift 1) k + (-156) * mulPow 2 (shift 1) k + (508) * mulPow 1 (shift 1) k +
  (-240) * mulPow 0 (shift 1) k + (48) * mulPow 4 (shift 2) k + (60) * mulPow 3 (shift 2) k +
  (-172) * mulPow 2 (shift 2) k + (32) * mulPow 1 (shift 2) k + (96) * mulPow 0 (shift 2) k +
  (48) * mulPow 4 (shift 3) k + (192) * mulPow 3 (shift 3) k + (84) * mulPow 2 (shift 3) k +
  (-340) * mulPow 1 (shift 3) k + (-240) * mulPow 0 (shift 3) k + (3) * mulPow 5 (shift 4) k +
  (27) * mulPow 4 (shift 4) k + (71) * mulPow 3 (shift 4) k + (13) * mulPow 2 (shift 4) k +
  (-154) * mulPow 1 (shift 4) k + (-120) * mulPow 0 (shift 4) k

theorem recCoeff_eq_zero (k : ℕ) : recCoeff k = 0 := by
  match k with
  | 0 => norm_num [recCoeff, mulPow, mulN, shift, coeff, hyp]
  | 1 => norm_num [recCoeff, mulPow, mulN, shift, coeff, hyp]
  | 2 => norm_num [recCoeff, mulPow, mulN, shift, coeff, hyp]
  | 3 => norm_num [recCoeff, mulPow, mulN, shift, coeff, hyp]
  | 4 => norm_num [recCoeff, mulPow, mulN, shift, coeff, hyp]
  | i + 5 =>
    have c0 : coeff (i + 3) = -(1 / 9) * hyp i * (i ^ 2 - 7 * i - 6) := rfl
    have c1 : coeff (i + 4) = -(1 / 9) * hyp (i + 1) *
        (((i + 1 : ℕ) : ℚ) ^ 2 - 7 * ((i + 1 : ℕ) : ℚ) - 6) := rfl
    have c2 : coeff (i + 5) = -(1 / 9) * hyp (i + 2) *
        (((i + 2 : ℕ) : ℚ) ^ 2 - 7 * ((i + 2 : ℕ) : ℚ) - 6) := rfl
    have c3 : coeff (i + 6) = -(1 / 9) * hyp (i + 3) *
        (((i + 3 : ℕ) : ℚ) ^ 2 - 7 * ((i + 3 : ℕ) : ℚ) - 6) := rfl
    have c4 : coeff (i + 7) = -(1 / 9) * hyp (i + 4) *
        (((i + 4 : ℕ) : ℚ) ^ 2 - 7 * ((i + 4 : ℕ) : ℚ) - 6) := rfl
    have c5 : coeff (i + 8) = -(1 / 9) * hyp (i + 5) *
        (((i + 5 : ℕ) : ℚ) ^ 2 - 7 * ((i + 5 : ℕ) : ℚ) - 6) := rfl
    have c6 : coeff (i + 9) = -(1 / 9) * hyp (i + 6) *
        (((i + 6 : ℕ) : ℚ) ^ 2 - 7 * ((i + 6 : ℕ) : ℚ) - 6) := rfl
    obtain ⟨x, hx⟩ : ∃ x : ℚ, x = i := ⟨_, rfl⟩
    have hx0 : 0 ≤ x := by rw [hx]; positivity
    obtain ⟨y, h0⟩ : ∃ y : ℚ, hyp i = y *
        (((x + 3) * (x + 1) * (x + 4)) * ((x + 4) * (x + 2) * (x + 5)) *
        ((x + 5) * (x + 3) * (x + 6)) * ((x + 6) * (x + 4) * (x + 7)) *
        ((x + 7) * (x + 5) * (x + 8)) * ((x + 8) * (x + 6) * (x + 9))) := by
      refine ⟨hyp i / (((x + 3) * (x + 1) * (x + 4)) *
        ((x + 4) * (x + 2) * (x + 5)) *
        ((x + 5) * (x + 3) * (x + 6)) *
        ((x + 6) * (x + 4) * (x + 7)) *
        ((x + 7) * (x + 5) * (x + 8)) *
        ((x + 8) * (x + 6) * (x + 9))), ?_⟩
      rw [div_mul_cancel₀]
      positivity
    have h1 : hyp (i + 1) = y *
        ((-4 * (2 * x + 1) * (2 * x + 3)) * ((x + 4) * (x + 2) * (x + 5)) *
        ((x + 5) * (x + 3) * (x + 6)) * ((x + 6) * (x + 4) * (x + 7)) *
        ((x + 7) * (x + 5) * (x + 8)) * ((x + 8) * (x + 6) * (x + 9))) := by
      rw [hyp_succ i, h0]
      push_cast
      rw [← hx, div_eq_iff (by positivity)]
      ring
    have h2 : hyp (i + 2) = y *
        ((-4 * (2 * x + 1) * (2 * x + 3)) * (-4 * (2 * x + 3) * (2 * x + 5)) *
        ((x + 5) * (x + 3) * (x + 6)) * ((x + 6) * (x + 4) * (x + 7)) *
        ((x + 7) * (x + 5) * (x + 8)) * ((x + 8) * (x + 6) * (x + 9))) := by
      rw [hyp_succ (i + 1), h1]
      push_cast
      rw [← hx, div_eq_iff (by positivity)]
      ring
    have h3 : hyp (i + 3) = y *
        ((-4 * (2 * x + 1) * (2 * x + 3)) * (-4 * (2 * x + 3) * (2 * x + 5)) *
        (-4 * (2 * x + 5) * (2 * x + 7)) * ((x + 6) * (x + 4) * (x + 7)) *
        ((x + 7) * (x + 5) * (x + 8)) * ((x + 8) * (x + 6) * (x + 9))) := by
      rw [hyp_succ (i + 2), h2]
      push_cast
      rw [← hx, div_eq_iff (by positivity)]
      ring
    have h4 : hyp (i + 4) = y *
        ((-4 * (2 * x + 1) * (2 * x + 3)) * (-4 * (2 * x + 3) * (2 * x + 5)) *
        (-4 * (2 * x + 5) * (2 * x + 7)) * (-4 * (2 * x + 7) * (2 * x + 9)) *
        ((x + 7) * (x + 5) * (x + 8)) * ((x + 8) * (x + 6) * (x + 9))) := by
      rw [hyp_succ (i + 3), h3]
      push_cast
      rw [← hx, div_eq_iff (by positivity)]
      ring
    have h5 : hyp (i + 5) = y *
        ((-4 * (2 * x + 1) * (2 * x + 3)) * (-4 * (2 * x + 3) * (2 * x + 5)) *
        (-4 * (2 * x + 5) * (2 * x + 7)) * (-4 * (2 * x + 7) * (2 * x + 9)) *
        (-4 * (2 * x + 9) * (2 * x + 11)) * ((x + 8) * (x + 6) * (x + 9))) := by
      rw [hyp_succ (i + 4), h4]
      push_cast
      rw [← hx, div_eq_iff (by positivity)]
      ring
    have h6 : hyp (i + 6) = y *
        ((-4 * (2 * x + 1) * (2 * x + 3)) * (-4 * (2 * x + 3) * (2 * x + 5)) *
        (-4 * (2 * x + 5) * (2 * x + 7)) * (-4 * (2 * x + 7) * (2 * x + 9)) *
        (-4 * (2 * x + 9) * (2 * x + 11)) * (-4 * (2 * x + 11) * (2 * x + 13))) := by
      rw [hyp_succ (i + 5), h5]
      push_cast
      rw [← hx, div_eq_iff (by positivity)]
      ring
    simp only [recCoeff, mulPow, mulN, shift, add_assoc, Nat.reduceAdd, Nat.add_one_sub_one]
    simp only [c0, c1, c2, c3, c4, c5, c6]
    rw [h6, h5, h4, h3, h2, h1, h0]
    push_cast
    rw [← hx]
    ring

/-- **The recurrence of order four.** -/
theorem moment_recurrence (n : ℕ) :
    (n + 1 : ℚ) * (n + 3) * (n + 4) * (3 * n ^ 2 + 3 * n - 10) * diff 4 n =
      -(60 * (n - 1) * (3 * n + 8) * diff 0 n -
        4 * (36 * n ^ 3 + 39 * n ^ 2 - 127 * n + 60) * diff 1 n +
        4 * (12 * n ^ 4 + 15 * n ^ 3 - 43 * n ^ 2 + 8 * n + 24) * diff 2 n +
        4 * (12 * n ^ 4 + 48 * n ^ 3 + 21 * n ^ 2 - 85 * n - 60) * diff 3 n) := by
  have key : binTrans recCoeff n = 0 := by
    simp [binTrans, recCoeff_eq_zero]
  have e : binTrans recCoeff n =
      (180) * binTrans (mulPow 2 (shift 0)) n + (300) * binTrans (mulPow 1 (shift 0)) n +
      (-480) * binTrans (mulPow 0 (shift 0)) n + (-144) * binTrans (mulPow 3 (shift 1)) n +
      (-156) * binTrans (mulPow 2 (shift 1)) n + (508) * binTrans (mulPow 1 (shift 1)) n +
      (-240) * binTrans (mulPow 0 (shift 1)) n + (48) * binTrans (mulPow 4 (shift 2)) n +
      (60) * binTrans (mulPow 3 (shift 2)) n + (-172) * binTrans (mulPow 2 (shift 2)) n +
      (32) * binTrans (mulPow 1 (shift 2)) n + (96) * binTrans (mulPow 0 (shift 2)) n +
      (48) * binTrans (mulPow 4 (shift 3)) n + (192) * binTrans (mulPow 3 (shift 3)) n +
      (84) * binTrans (mulPow 2 (shift 3)) n + (-340) * binTrans (mulPow 1 (shift 3)) n +
      (-240) * binTrans (mulPow 0 (shift 3)) n + (3) * binTrans (mulPow 5 (shift 4)) n +
      (27) * binTrans (mulPow 4 (shift 4)) n + (71) * binTrans (mulPow 3 (shift 4)) n +
      (13) * binTrans (mulPow 2 (shift 4)) n + (-154) * binTrans (mulPow 1 (shift 4)) n +
      (-120) * binTrans (mulPow 0 (shift 4)) n := by
    simp only [binTrans_smul, binTrans_add]
    rfl
  rw [e] at key
  simp only [← pow_mul_diff] at key
  linear_combination key

end QOU.PlancherelFirstMoment
