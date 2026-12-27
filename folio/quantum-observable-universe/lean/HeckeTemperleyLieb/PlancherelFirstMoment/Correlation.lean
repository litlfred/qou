import HeckeTemperleyLieb.PlancherelFirstMoment.Current

/-!
# Correlations with the 3-cycle operator

`power 3` applied to the dimension function of degree `m` is, up to a scalar, the dimension
function of degree `m + 3` times the eigenvalue of the class sum of 3-cycles. We compute its
correlations with one diagonal operator (`corr_diag_power`) and with a pair of diagonal operators
with inverse parameters (`corr_diag_diag_power`). Both are polynomials in
`s = (q - 1) * (q' - 1) = 2 - q - q'`.
-/

namespace QOU.PlancherelFirstMoment

open Finset Function

variable {R : Type*} [CommRing R] {N : ℕ} {q q' : R}

theorem iterate_one_add (a : ℕ) (f g : (Fin N → ℕ) → R) :
    (power 1)^[a] (f + g) = (power 1)^[a] f + (power 1)^[a] g := by
  induction a with
  | zero => rfl
  | succ a ih => rw [iterate_succ_apply', ih, power, raise_add]; simp [iterate_succ_apply']

/-- Moving a power of `power 1` out of a weighted raising operator. -/
theorem cur_iterate (h : q * q' = 1) (k m : ℕ) (f : (Fin N → ℕ) → R) :
    cur q q' k ((power 1)^[m] f) =
      ∑ j ∈ range (m + 1),
        m.choose j • ((1 - q') ^ j • (power 1)^[m - j] (cur q q' (k + j) f)) := by
  have step : ∀ k g, cur q q' k (power 1 g) =
      power 1 (cur q q' k g) + (1 - q') • cur q q' (k + 1) (g : (Fin N → ℕ) → R) := by
    intro k g
    simpa using cur_power h k 0 g
  induction m generalizing k with
  | zero => simp
  | succ m ih =>
    rw [sum_choose_succ_nsmul
        (fun j i => (1 - q') ^ j • (power 1)^[i] (cur q q' (k + j) f)) m,
      iterate_succ_apply', step, ih, ih, smul_sum]
    congr 1
    · unfold power
      rw [raise_sum]
      refine sum_congr rfl fun j hj => ?_
      have e : m + 1 - j = (m - j) + 1 := by have := mem_range.1 hj; omega
      rw [← Nat.cast_smul_eq_nsmul R, ← Nat.cast_smul_eq_nsmul R, raise_smul, raise_smul, e,
        iterate_succ_apply']
    · refine sum_congr rfl fun j _ => ?_
      rw [smul_comm (1 - q'), smul_smul, ← pow_succ', show k + 1 + j = k + (j + 1) by omega]

theorem cur_sum {ι : Type*} (k : ℕ) (s : Finset ι) (g : ι → (Fin N → ℕ) → R) :
    cur q q' k (∑ i ∈ s, g i) = ∑ i ∈ s, cur q q' k (g i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [cur_zero_fun]
  | insert a s ha ih => rw [sum_insert ha, sum_insert ha, cur_add, ih]

theorem corr_nsmul (n a : ℕ) (g : (Fin N → ℕ) → R) : corr n (a • g) = a * corr n g := by
  rw [← Nat.cast_smul_eq_nsmul R, corr_smul]

theorem corr_diag_cur (h : q * q' = 1) (r k : ℕ) (hN : r + 1 < N) :
    corr k (cur q q' 0 (cur q' q (r + 2) (vac : (Fin N → ℕ) → R))) = 0 := by
  rw [cur_zero_cur h (r + 1), cur_vac, cur_zero_fun, zero_add, corr_smul,
    corr_power r k vac_homog (by omega), mul_zero]

/-- The binomial sum for one operator. -/
def oneSum (m : ℕ) (s : R) : R :=
  ∑ j ∈ range (m + 1), (m.choose j : R) * (-s) ^ j * (m + 3).descFactorial (m - j)

/-- The binomial sum for two operators. -/
def twoSum (m : ℕ) (s : R) : R :=
  ∑ j ∈ range (m + 1), ∑ l ∈ range (m - j + 1),
    (m.choose j : R) * (m - j).choose l * (-s) ^ (j + l) * (m + 3).descFactorial (m - j - l) *
      ((l + j + 3).choose l - s * if l = 0 then 0 else ((l + j + 1).choose (l - 1) : R))

theorem corr_cur_three (h : q * q' = 1) (m : ℕ) (hN : m + 3 < N) :
    corr (m + 3) (cur q q' 3 ((power 1)^[m] (vac : (Fin N → ℕ) → R))) =
      (q - 1) ^ 2 * oneSum m ((q - 1) * (q' - 1)) := by
  rw [cur_iterate h, corr_sum, oneSum, mul_sum]
  refine sum_congr rfl fun j hj => ?_
  have hj' := mem_range.1 hj
  have hom : Homog (3 + j) (cur q q' (3 + j) (vac : (Fin N → ℕ) → R)) := by
    simpa using vac_homog.cur (N := N) (q := q) (q' := q') (3 + j)
  rw [corr_nsmul, corr_smul, corr_iterate_one _ _ hom (by omega),
    show m + 3 - (m - j) = j + 2 + 1 by omega, show 3 + j = j + 2 + 1 by omega,
    corr_cur h (j + 2) (by omega), neg_mul_eq_mul_neg, mul_pow, neg_sub, pow_add]
  ring

/-- **One diagonal operator against the 3-cycle operator.** -/
theorem corr_diag_power (h : q * q' = 1) (m : ℕ) (hN : m + 3 < N) :
    corr (m + 3) (cur q q' 0 (power 3 ((power 1)^[m] (vac : (Fin N → ℕ) → R)))) =
      (q' - 1) * ((q - 1) * (q' - 1) * (3 - (q - 1) * (q' - 1)) *
        oneSum m ((q - 1) * (q' - 1))) := by
  have hom : Homog m ((power 1)^[m] (vac : (Fin N → ℕ) → R)) := by
    simpa using vac_homog.iterate_one (N := N) (R := R) m
  rw [cur_power h 0 2, corr_add, corr_smul,
    corr_power 1 _ (hom.cur (q := q) (q' := q') 0) (by omega), zero_add,
    show 0 + (2 + 1) = 3 from rfl, corr_cur_three h m hN]
  generalize (oneSum m _ : R) = z
  linear_combination (-3 * z * (q' - 1) * (q - 1)) * h

theorem corr_diag_cur_three (h : q * q' = 1) (m : ℕ) (hN : m + 3 < N) :
    (1 - q ^ 3) * corr (m + 3) (cur q q' 0 (cur q' q 3 ((power 1)^[m] (vac : (Fin N → ℕ) → R)))) =
      (q - 1) * (q' - 1) * (3 - (q - 1) * (q' - 1)) *
        (twoSum m ((q - 1) * (q' - 1)) - oneSum m ((q - 1) * (q' - 1))) := by
  have h' : q' * q = 1 := by rw [mul_comm, h]
  have key : (1 - q ^ 3) * (q' - 1) ^ 3 =
      ((q - 1) * (q' - 1)) ^ 2 * (3 - (q - 1) * (q' - 1)) := by
    linear_combination (-3 * (q' - 1) ^ 2 * (q - 1)) * h
  rw [cur_iterate h', cur_sum, corr_sum, twoSum, oneSum, ← sum_sub_distrib, mul_sum, mul_sum]
  refine sum_congr rfl fun j hj => ?_
  have hj' := mem_range.1 hj
  have hom : Homog (3 + j) (cur q' q (3 + j) (vac : (Fin N → ℕ) → R)) := by
    simpa using vac_homog.cur (N := N) (q := q') (q' := q) (3 + j)
  have e3 : 3 + j = j + 1 + 2 := by omega
  rw [← Nat.cast_smul_eq_nsmul R, cur_smul, cur_smul, corr_smul, corr_smul, cur_iterate h,
    corr_sum, sum_range_succ' _ (m - j), sum_range_succ' _ (m - j)]
  have zero : corr (m + 3) ((m - j).choose 0 • ((1 - q') ^ 0 • (power 1)^[m - j - 0]
      (cur q q' (0 + 0) (cur q' q (3 + j) (vac : (Fin N → ℕ) → R))))) = 0 := by
    rw [corr_nsmul, corr_smul, corr_iterate_one _ _ (hom.cur (0 + 0)) (by omega), e3,
      corr_diag_cur h (j + 1) _ (by omega)]
    ring
  rw [zero, add_zero]
  have one : ((m.choose j : R) * (m - j).choose 0 * (-((q - 1) * (q' - 1))) ^ (j + 0) *
      (m + 3).descFactorial (m - j - 0) * ((0 + j + 3).choose 0 - (q - 1) * (q' - 1) *
        if 0 = 0 then 0 else ((0 + j + 1).choose (0 - 1) : R))) =
      m.choose j * (-((q - 1) * (q' - 1))) ^ j * (m + 3).descFactorial (m - j) := by simp
  rw [one, add_sub_cancel_right]
  simp only [mul_sum]
  refine sum_congr rfl fun l hl => ?_
  have hl' := mem_range.1 hl
  rw [corr_nsmul, corr_smul, corr_iterate_one _ _ (hom.cur (0 + (l + 1))) (by omega),
    show 0 + (l + 1) = l + 1 by omega, show 3 + j = j + 2 + 1 by omega,
    show m + 3 - (m - j - (l + 1)) = l + (j + 2) + 2 by omega,
    corr_cur_cur h l (j + 2) (by omega), if_neg (Nat.succ_ne_zero l), Nat.add_sub_cancel,
    show l + 1 + j + 3 = l + (j + 2) + 2 by omega, show l + 1 + j + 1 = l + (j + 2) by omega]
  generalize (((l + (j + 2) + 2).choose (l + 1) : R) - (q - 1) * (q' - 1) *
    ((l + (j + 2)).choose l : R)) = z
  generalize ((m + 3).descFactorial _ : R) = d
  have e1 : (1 - q) ^ j = (-1) ^ j * (q - 1) ^ j := by rw [← mul_pow]; ring
  have e2 : (1 - q') ^ (l + 1) = (-1) ^ (l + 1) * (q' - 1) ^ (l + 1) := by rw [← mul_pow]; ring
  rw [e1, e2, neg_pow ((q - 1) * (q' - 1)), mul_pow, pow_add (-1 : R), pow_add (q - 1),
    pow_add (q' - 1) j]
  linear_combination ((m.choose j : R) * (m - j).choose (l + 1) * (-1) ^ j * (-1) ^ (l + 1) *
    (q - 1) ^ j * (q - 1) ^ l * (q' - 1) ^ j * (q' - 1) ^ l * d * z) * key

/-- **A pair of diagonal operators against the 3-cycle operator.** -/
theorem corr_diag_diag_power (h : q * q' = 1) (m : ℕ) (hN : m + 3 < N) :
    corr (m + 3) (cur q q' 0 (cur q' q 0 (power 3 ((power 1)^[m] (vac : (Fin N → ℕ) → R))))) =
      (q - 1) * (q' - 1) * (2 * (3 - (q - 1) * (q' - 1)) *
        (twoSum m ((q - 1) * (q' - 1)) - oneSum m ((q - 1) * (q' - 1)))) := by
  have h' : q' * q = 1 := by rw [mul_comm, h]
  set f := (power 1)^[m] (vac : (Fin N → ℕ) → R) with hf
  have hom : Homog m f := by simpa using vac_homog.iterate_one (N := N) (R := R) m
  have a := corr_diag_cur_three h m hN
  have b := corr_diag_cur_three h' m hN
  rw [mul_comm (q' - 1) (q - 1)] at b
  have hom' : Homog m (cur q' q 0 f) := by simpa using hom.cur (q := q') (q' := q) 0
  have c := congrArg (corr (m + 3)) (cur_zero_cur h' 2 f)
  rw [corr_add, corr_smul, corr_power 1 _ hom (by omega), mul_zero, add_zero] at c
  rw [cur_power h' 0 2, cur_add, cur_smul, corr_add, corr_smul, cur_power h 0 2, corr_add,
    corr_smul, corr_power 1 _ (hom'.cur (q := q) (q' := q') 0) (by omega), zero_add, ← c]
  linear_combination a + b

end QOU.PlancherelFirstMoment
