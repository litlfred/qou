import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Polynomial.Degree.Operations
import Mathlib.Algebra.Polynomial.Monic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
# Generation Quantum Dimension, `√q` Descent into the Vacuum Ring `K`, and `[3]_q [5]_q` Separation

Formalizes Phases 4b/4c and Test 5D item 5 of `docs/audits/2027-01-02-fsc-phase5-synthesis.md`.

Over any commutative ring `R` with `q * qi = 1` and `δ = q + qi`, the quantum dimension of the
15-state Standard Model generation `𝒢 \ {ν_R}` is

    dim_q(𝒢 \ {ν_R}) = 1 + [3]_q [2]_q + 2 [3]_q + [2]_q
                     = (q + 1 + q⁻¹)(q² + q + 1 + q⁻¹ + q⁻²)
                     = (δ + 1)(δ² + δ - 1)
                     = δ³ + 2 δ² - 1 ∈ K.

Setting `u² = q` (`u = √q`), this factors as `[3]_u [5]_u`. By contrast, evaluating `[3]_q [5]_q`
at the un-rooted parameter `q` differs by a strictly nonzero polynomial:

    [3]_q [5]_q - dim_q(𝒢 \ {ν_R}) = δ² (δ - 2) (δ + 1) (δ² + δ - 1),
    q⁶ ([3]_q [5]_q - dim_q(𝒢 \ {ν_R})) = (q - 1)² (q² + 1)² (q² + q + 1) (q⁴ + q³ + q² + q + 1).

## Main results (pure `[CommRing R]`, zero `Matrix`, zero `Field`)

* `dimQGen_eq_laurent_product`: `dimQGen q qi = (q + 1 + qi)(q² + q + 1 + qi + qi²)`.
* `dimQGen_eq_delta_factored` & `dimQGen_eq_delta_poly`: descent into `ℤ[δ]`,
  `dimQGen q qi = (δ + 1)(δ² + δ - 1) = δ³ + 2 δ² - 1`.
* `dimQGen_eq_sqrt_q_product`: if `u * ui = 1, u² = q, ui² = qi`, then
  `dimQGen q qi = qIntBal u ui 3 * qIntBal u ui 5`.
* `qInt3_mul_qInt5_sub_dimQGen_delta` & `qInt3_mul_qInt5_sub_dimQGen_cleared`: exact
  factorizations of `[3]_q [5]_q - dimQGen q qi`.
* `dimQGen_lt_qInt3_mul_qInt5_of_pos`: in any strictly ordered commutative ring, for every
  `0 < q` with `q ≠ 1`, `dimQGen q qi < [3]_q [5]_q` (in particular `[3]_q [5]_q ≠ dimQGen q qi`).
* `qInt3_mul_qInt5_ne_dimQGen_domain`: over any integral domain, non-vanishing whenever
  `q ≠ 1` and the cyclotomic factors `q² + 1, q² + q + 1, q⁴ + q³ + q² + q + 1` are nonzero.
* `diffPoly_monic_deg_ne_zero`: in `R[X]` over any `[CommRing R] [Nontrivial R]`, the cleared
  difference polynomial is monic of degree `12` and hence nonzero.

## Base ring (§7c)

Generic `[CommRing R]` throughout; zero `Matrix`, zero `Field`, zero `ℝ`, zero `sorry`.

-- Ref: `docs/audits/2027-01-02-fsc-phase5-synthesis.md` §5 (item 5)
-/

namespace QOU.StandardModel.FscGenerationQDimSqrtQDescent

open Finset Polynomial

section RingIdentities

variable {R : Type*} [CommRing R]

/-- Balanced quantum integer `[n]_q = ∑_{k=0}^{n-1} q^{n-1-k} qi^k` over `[CommRing R]`. -/
def qIntBal (q qi : R) (n : ℕ) : R :=
  ∑ k ∈ range n, q ^ (n - 1 - k) * qi ^ k

theorem qIntBal_two (q qi : R) : qIntBal q qi 2 = q + qi := by
  simp [qIntBal, Finset.sum_range_succ]

theorem qIntBal_three (q qi : R) (hqi : q * qi = 1) :
    qIntBal q qi 3 = q ^ 2 + 1 + qi ^ 2 := by
  simp only [qIntBal, Finset.sum_range_succ, Finset.sum_range_zero]
  linear_combination hqi

theorem qIntBal_five (q qi : R) (hqi : q * qi = 1) :
    qIntBal q qi 5 = q ^ 4 + q ^ 2 + 1 + qi ^ 2 + qi ^ 4 := by
  simp only [qIntBal, Finset.sum_range_succ, Finset.sum_range_zero]
  linear_combination (q ^ 2 + qi ^ 2 + q * qi + 1) * hqi

/-- Quantum dimension of the 15-state SM generation `𝒢 \ {ν_R}`:
`1 + [3]_q [2]_q + 2 [3]_q + [2]_q`. -/
def dimQGen (q qi : R) : R :=
  1 + qIntBal q qi 3 * qIntBal q qi 2 + 2 * qIntBal q qi 3 + qIntBal q qi 2

/-- **Laurent product form:**
`dim_q(𝒢 \ {ν_R}) = (q + 1 + qi)(q² + q + 1 + qi + qi²)`. -/
theorem dimQGen_eq_laurent_product (q qi : R) (hqi : q * qi = 1) :
    dimQGen q qi = (q + 1 + qi) * (q ^ 2 + q + 1 + qi + qi ^ 2) := by
  unfold dimQGen
  rw [qIntBal_two, qIntBal_three q qi hqi]
  linear_combination -2 * hqi

/-- **Vacuum-ring descent (factored in `δ = q + qi`):**
`dim_q(𝒢 \ {ν_R}) = (δ + 1)(δ² + δ - 1)`. -/
theorem dimQGen_eq_delta_factored (q qi : R) (hqi : q * qi = 1) :
    dimQGen q qi = (q + qi + 1) * ((q + qi) ^ 2 + (q + qi) - 1) := by
  rw [dimQGen_eq_laurent_product q qi hqi]
  linear_combination -2 * (q + qi + 1) * hqi

/-- **Vacuum-ring descent (expanded in `δ = q + qi`):**
`dim_q(𝒢 \ {ν_R}) = δ³ + 2 δ² - 1 ∈ K`. -/
theorem dimQGen_eq_delta_poly (q qi : R) (hqi : q * qi = 1) :
    dimQGen q qi = (q + qi) ^ 3 + 2 * (q + qi) ^ 2 - 1 := by
  rw [dimQGen_eq_delta_factored q qi hqi]
  ring

/-- **Parameter-doubling descent identity:** for any `u, ui : R` with `u * ui = 1`,
evaluating `dim_q(𝒢 \ {ν_R})` at `q = u², qi = ui²` equals `[3]_u [5]_u`. -/
theorem dimQGen_sq_eq_qInt3_mul_qInt5 (u ui : R) (hui : u * ui = 1) :
    dimQGen (u ^ 2) (ui ^ 2) = qIntBal u ui 3 * qIntBal u ui 5 := by
  have hu2 : u ^ 2 * ui ^ 2 = 1 := by rw [← mul_pow, hui, one_pow]
  rw [dimQGen_eq_laurent_product (u ^ 2) (ui ^ 2) hu2, qIntBal_three u ui hui, qIntBal_five u ui hui]
  ring

/-- **Exact difference in `δ = q + qi`:**
`[3]_q [5]_q - dim_q(𝒢 \ {ν_R}) = δ² (δ - 2) (δ + 1) (δ² + δ - 1)`. -/
theorem qInt3_mul_qInt5_sub_dimQGen_delta (q qi : R) (hqi : q * qi = 1) :
    qIntBal q qi 3 * qIntBal q qi 5 - dimQGen q qi =
      (q + qi) ^ 2 * (q + qi - 2) * (q + qi + 1) * ((q + qi) ^ 2 + (q + qi) - 1) := by
  have h3 : qIntBal q qi 3 = (q + qi) ^ 2 - 1 := by
    rw [qIntBal_three q qi hqi]
    linear_combination -2 * hqi
  have h5 : qIntBal q qi 5 = (q + qi) ^ 4 - 3 * (q + qi) ^ 2 + 1 := by
    rw [qIntBal_five q qi hqi]
    linear_combination (-4 * q ^ 2 - 4 * qi ^ 2 - 6 * q * qi) * hqi
  rw [h3, h5, dimQGen_eq_delta_poly q qi hqi]
  ring

/-- **Cleared polynomial difference in `q`:**
`q⁶ ([3]_q [5]_q - dim_q(𝒢 \ {ν_R})) = (q - 1)² (q² + 1)² (q² + q + 1) (q⁴ + q³ + q² + q + 1)`. -/
theorem qInt3_mul_qInt5_sub_dimQGen_cleared (q qi : R) (hqi : q * qi = 1) :
    q ^ 6 * (qIntBal q qi 3 * qIntBal q qi 5 - dimQGen q qi) =
      (q - 1) ^ 2 * (q ^ 2 + 1) ^ 2 * (q ^ 2 + q + 1) * (q ^ 4 + q ^ 3 + q ^ 2 + q + 1) := by
  rw [qInt3_mul_qInt5_sub_dimQGen_delta q qi hqi]
  have h1 : q * (q + qi) = q ^ 2 + 1 := by linear_combination hqi
  have h2 : q * (q + qi - 2) = (q - 1) ^ 2 := by linear_combination hqi
  have h3 : q * (q + qi + 1) = q ^ 2 + q + 1 := by linear_combination hqi
  have h4 : q ^ 2 * ((q + qi) ^ 2 + (q + qi) - 1) = q ^ 4 + q ^ 3 + q ^ 2 + q + 1 := by
    linear_combination (2 * q ^ 2 + q + q * qi + 1) * hqi
  calc q ^ 6 * ((q + qi) ^ 2 * (q + qi - 2) * (q + qi + 1) * ((q + qi) ^ 2 + (q + qi) - 1))
      = (q * (q + qi - 2)) * (q * (q + qi)) ^ 2 * (q * (q + qi + 1)) *
          (q ^ 2 * ((q + qi) ^ 2 + (q + qi) - 1)) := by ring
    _ = _ := by rw [h1, h2, h3, h4]

/-- **Strict separation in any strictly ordered commutative ring:** for every `0 < q` with
`q ≠ 1` and `q * qi = 1`, `dim_q(𝒢 \ {ν_R}) < [3]_q [5]_q` (in particular they are unequal). -/
theorem dimQGen_lt_qInt3_mul_qInt5_of_pos [LinearOrder R] [IsStrictOrderedRing R]
    (q qi : R) (hqi : q * qi = 1) (hq0 : 0 < q) (hq1 : q ≠ 1) :
    dimQGen q qi < qIntBal q qi 3 * qIntBal q qi 5 := by
  have hcleared := qInt3_mul_qInt5_sub_dimQGen_cleared q qi hqi
  have hq6 : (0 : R) < q ^ 6 := pow_pos hq0 6
  have hqm1 : (0 : R) < (q - 1) ^ 2 := sq_pos_of_ne_zero (sub_ne_zero.mpr hq1)
  have hq21 : (0 : R) < (q ^ 2 + 1) ^ 2 := sq_pos_of_ne_zero (ne_of_gt (by positivity))
  have h3 : (0 : R) < q ^ 2 + q + 1 := by positivity
  have h5 : (0 : R) < q ^ 4 + q ^ 3 + q ^ 2 + q + 1 := by positivity
  have hrhs : (0 : R) <
      (q - 1) ^ 2 * (q ^ 2 + 1) ^ 2 * (q ^ 2 + q + 1) * (q ^ 4 + q ^ 3 + q ^ 2 + q + 1) :=
    mul_pos (mul_pos (mul_pos hqm1 hq21) h3) h5
  rw [← hcleared] at hrhs
  have hpos : (0 : R) < qIntBal q qi 3 * qIntBal q qi 5 - dimQGen q qi :=
    pos_of_mul_pos_right hrhs hq6.le
  linarith

/-- **Domain separation (`[CommRing R] [IsDomain R]`):** `[3]_q [5]_q ≠ dim_q(𝒢 \ {ν_R})`
whenever `q ≠ 1` and the cyclotomic factors `q² + 1, q² + q + 1, q⁴ + q³ + q² + q + 1` do not
vanish. -/
theorem qInt3_mul_qInt5_ne_dimQGen_domain [IsDomain R] (q qi : R) (hqi : q * qi = 1)
    (hq1 : q ≠ 1) (h2 : q ^ 2 + 1 ≠ 0) (h3 : q ^ 2 + q + 1 ≠ 0)
    (h5 : q ^ 4 + q ^ 3 + q ^ 2 + q + 1 ≠ 0) :
    qIntBal q qi 3 * qIntBal q qi 5 ≠ dimQGen q qi := by
  intro heq
  have h0 : q ^ 6 * (qIntBal q qi 3 * qIntBal q qi 5 - dimQGen q qi) = 0 := by
    rw [heq, sub_self, mul_zero]
  rw [qInt3_mul_qInt5_sub_dimQGen_cleared q qi hqi] at h0
  have hne : (q - 1) ^ 2 * (q ^ 2 + 1) ^ 2 * (q ^ 2 + q + 1) * (q ^ 4 + q ^ 3 + q ^ 2 + q + 1) ≠ 0 :=
    mul_ne_zero (mul_ne_zero (mul_ne_zero (pow_ne_zero 2 (sub_ne_zero.mpr hq1))
      (pow_ne_zero 2 h2)) h3) h5
  exact hne h0

end RingIdentities

section PolynomialNonZero

/-- Cleared difference polynomial `q⁶ ([3]_q [5]_q - dim_q(𝒢 \ {ν_R})) ∈ R[X]`. -/
noncomputable def diffPoly (R : Type*) [CommRing R] : R[X] :=
  (X - 1) ^ 2 * (X ^ 2 + 1) ^ 2 * (X ^ 2 + X + 1) * (X ^ 4 + X ^ 3 + X ^ 2 + X + 1)

/-- The cleared difference polynomial is monic of degree `12`, hence strictly nonzero in `R[X]`
over EVERY nontrivial commutative ring `R`. -/
theorem diffPoly_monic_deg_ne_zero (R : Type*) [CommRing R] [Nontrivial R] :
    (diffPoly R).Monic ∧ (diffPoly R).natDegree = 12 ∧ diffPoly R ≠ 0 := by
  have hm1 : ((X : R[X]) - 1).Monic := Polynomial.monic_X_sub_C 1
  have hm2 : ((X : R[X]) ^ 2 + 1).Monic := by
    refine (Polynomial.monic_X_pow 2).add_of_left ?_
    rw [Polynomial.degree_one, Polynomial.degree_X_pow]; exact WithBot.coe_lt_coe.mpr (by omega)
  have hm3 : ((X : R[X]) ^ 2 + X + 1).Monic := by
    have hX1 : ((X : R[X]) + 1).degree < ((X : R[X]) ^ 2).degree := by
      rw [Polynomial.degree_X_pow]
      exact (Polynomial.degree_add_le _ _).trans_lt (max_lt (by rw [Polynomial.degree_X]; exact WithBot.coe_lt_coe.mpr (by omega))
        (by rw [Polynomial.degree_one]; exact WithBot.coe_lt_coe.mpr (by omega)))
    simpa [add_assoc] using (Polynomial.monic_X_pow (R := R) 2).add_of_left hX1
  have hm5 : ((X : R[X]) ^ 4 + X ^ 3 + X ^ 2 + X + 1).Monic := by
    have htail : ((X : R[X]) ^ 3 + X ^ 2 + X + 1).degree < ((X : R[X]) ^ 4).degree := by
      rw [Polynomial.degree_X_pow]
      refine (Polynomial.degree_add_le _ _).trans_lt (max_lt ?_ (by rw [Polynomial.degree_one]; exact WithBot.coe_lt_coe.mpr (by omega)))
      refine (Polynomial.degree_add_le _ _).trans_lt (max_lt ?_ (by rw [Polynomial.degree_X]; exact WithBot.coe_lt_coe.mpr (by omega)))
      refine (Polynomial.degree_add_le _ _).trans_lt (max_lt ?_ ?_)
      · rw [Polynomial.degree_X_pow]; exact WithBot.coe_lt_coe.mpr (by omega)
      · rw [Polynomial.degree_X_pow]; exact WithBot.coe_lt_coe.mpr (by omega)
    simpa [add_assoc] using (Polynomial.monic_X_pow (R := R) 4).add_of_left htail
  have hm : (diffPoly R).Monic :=
    (((hm1.pow 2).mul (hm2.pow 2)).mul hm3).mul hm5
  have hd1 : ((X : R[X]) - 1).natDegree = 1 := Polynomial.natDegree_X_sub_C 1
  have hd2 : ((X : R[X]) ^ 2 + 1).natDegree = 2 := by
    rw [Polynomial.natDegree_add_eq_left_of_natDegree_lt (by simp), Polynomial.natDegree_X_pow]
  have hd3 : ((X : R[X]) ^ 2 + X + 1).natDegree = 2 := by
    rw [add_assoc, Polynomial.natDegree_add_eq_left_of_natDegree_lt, Polynomial.natDegree_X_pow]
    have : ((X : R[X]) + 1).natDegree ≤ 1 := by
      exact (Polynomial.natDegree_add_le _ _).trans (by simp)
    rw [Polynomial.natDegree_X_pow]; omega
  have hd5 : ((X : R[X]) ^ 4 + X ^ 3 + X ^ 2 + X + 1).natDegree = 4 := by
    rw [add_assoc, add_assoc, add_assoc, Polynomial.natDegree_add_eq_left_of_natDegree_lt,
      Polynomial.natDegree_X_pow]
    have hle : ((X : R[X]) ^ 3 + (X ^ 2 + (X + 1))).natDegree ≤ 3 := by
      refine (Polynomial.natDegree_add_le _ _).trans (max_le (by simp) ?_)
      refine (Polynomial.natDegree_add_le _ _).trans (max_le (by simp) ?_)
      exact (Polynomial.natDegree_add_le _ _).trans (by simp)
    rw [Polynomial.natDegree_X_pow]; omega
  have hd : (diffPoly R).natDegree = 12 := by
    unfold diffPoly
    rw [(((hm1.pow 2).mul (hm2.pow 2)).mul hm3).natDegree_mul hm5,
      ((hm1.pow 2).mul (hm2.pow 2)).natDegree_mul hm3,
      (hm1.pow 2).natDegree_mul (hm2.pow 2),
      hm1.natDegree_pow, hm2.natDegree_pow, hd1, hd2, hd3, hd5]
  exact ⟨hm, hd, hm.ne_zero⟩

end PolynomialNonZero

end QOU.StandardModel.FscGenerationQDimSqrtQDescent
