import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Polynomial.Degree.Operations
import Mathlib.Algebra.Polynomial.Monic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# 9th-Curve Non-Uniformity Destroys `[10]_q`

Formalizes Test 4A-ii of `docs/audits/2027-01-02-fsc-phase4-bridge-synthesis.md`
(`docs/audits/scripts/fsc_phase4_bridge_audit.py` §4A-ii) and Test 5D item 2 of
`docs/audits/2027-01-02-fsc-phase5-synthesis.md`.

On the 9-curve Bring chain with uniform interior weight `t` on edges `1–7` and closing-edge
weight `t89` on edge `8–9`, the chain determinant is

    D_9(t, t89) = D_8(t) + t^8 · t89 = (∑_{k=0}^8 t^k) + t^8 · t89.

* At uniform `t89 = t = q²`: `D_9(q², q²) = ∑_{k=0}^9 q^{2k} = q⁹ · [10]_q`.
* At doubled-charge `t89 = t² = q⁴` (from the 9th closing curve `c_9` carrying doubled
  hypercharge `10m`): `D_9(q², q⁴) = (q⁴ + 1)(q^{16} + q^{10} + q⁸ + q² + 1)`, which is
  NOT divisible by `q⁹ · [10]_q = ∑_{k=0}^9 q^{2k}` in `R[X]` over ANY nontrivial commutative
  ring `R` (explicit Euclidean division identities in both `t` and `q`, including the exact
  degree-9 remainder `X⁹ - X⁷` of `X⁹ · D_9(X², X⁴)` modulo `q⁹ · [10]_q`).

## Base ring (§7c)

Generic `[CommRing R]` (with `[Nontrivial R]` for non-divisibility); zero `Matrix`, zero `Field`,
zero `ℝ`, zero `sorry`.

-- Ref: `docs/audits/2027-01-02-fsc-phase4-bridge-synthesis.md` §2.2; `docs/audits/2027-01-02-fsc-phase5-synthesis.md` §5
-/

namespace QOU.StandardModel.FscNinthCurveNonUniformity

open Finset Polynomial

section Algebraic

variable {R : Type*} [CommRing R]

/-- Uniform `n`-curve chain determinant `D_n(t) = ∑_{k=0}^n t^k`. -/
def chainDet (n : ℕ) (t : R) : R :=
  ∑ k ∈ range (n + 1), t ^ k

/-- 9-curve chain determinant with non-uniform final edge weight `t89`:
`D_9(t, t89) = D_8(t) + t⁸ · t89`. -/
def chainDetNonUniform (t t89 : R) : R :=
  chainDet 8 t + t ^ 8 * t89

/-- At uniform `t89 = t`, `D_9(t, t) = D_9(t)`. -/
theorem chainDetNonUniform_uniform (t : R) :
    chainDetNonUniform t t = chainDet 9 t := by
  unfold chainDetNonUniform chainDet
  symm
  rw [Finset.sum_range_succ]
  ring

/-- Exact factorization in `t` at doubled closing weight `t89 = t²`:
`D_9(t, t²) = (t² + 1)(t⁸ + t⁵ + t⁴ + t + 1)`. -/
theorem chainDetNonUniform_sq_factor (t : R) :
    chainDetNonUniform t (t ^ 2) = (t ^ 2 + 1) * (t ^ 8 + t ^ 5 + t ^ 4 + t + 1) := by
  unfold chainDetNonUniform chainDet
  simp only [Finset.sum_range_succ, Finset.sum_range_zero]
  ring

/-- Exact factorization in `q` at `t = q², t89 = q⁴`:
`D_9(q², q⁴) = (q⁴ + 1)(q^{16} + q^{10} + q⁸ + q² + 1)`. -/
theorem chainDetNonUniform_q_factor (q : R) :
    chainDetNonUniform (q ^ 2) (q ^ 4) =
      (q ^ 4 + 1) * (q ^ 16 + q ^ 10 + q ^ 8 + q ^ 2 + 1) := by
  have h := chainDetNonUniform_sq_factor (q ^ 2)
  have hq : (q ^ 2) ^ 2 = q ^ 4 := by ring
  rw [hq] at h
  rw [h]
  ring

/-- Cleared uniform boundary shift identity: `D_9(t) - t · D_8(t) = 1`. -/
theorem chainDet_succ_sub_mul (n : ℕ) (t : R) :
    chainDet (n + 1) t - t * chainDet n t = 1 := by
  unfold chainDet
  rw [Finset.sum_range_succ', Finset.mul_sum]
  simp only [pow_zero, pow_succ', add_sub_cancel_left]

/-- Cleared non-uniform shift: `D_9(t, t89) - t · D_8(t) = 1 + t⁸ (t89 - t)`. -/
theorem chainDetNonUniform_sub_mul (t t89 : R) :
    chainDetNonUniform t t89 - t * chainDet 8 t = 1 + t ^ 8 * (t89 - t) := by
  have h := chainDet_succ_sub_mul 8 t
  rw [← chainDetNonUniform_uniform] at h
  unfold chainDetNonUniform at h ⊢
  linear_combination h

end Algebraic

section PolynomialNonDivisibility

variable (R : Type*) [CommRing R]

/-- Uniform 9-curve determinant polynomial in `t`: `D_9(X) = ∑_{k=0}^9 X^k ∈ R[X]`. -/
noncomputable def d9UnifPolyT : R[X] :=
  ∑ k ∈ range 10, X ^ k

/-- Doubled-charge 9-curve determinant polynomial in `t`: `D_9(X, X²) = ∑_{k=0}^8 X^k + X^{10}`. -/
noncomputable def d9DoubledPolyT : R[X] :=
  (∑ k ∈ range 9, X ^ k) + X ^ 10

/-- Remainder polynomial in `t`: `rem_t(X) = (∑_{k=0}^8 X^k) + 1 = X⁸ + ⋯ + X + 2`. -/
noncomputable def remPolyT : R[X] :=
  (∑ k ∈ range 9, X ^ k) + 1

/-- Cleared `[10]_q` polynomial in `q`: `q⁹ · [10]_q = ∑_{k=0}^9 X^{2k} ∈ R[X]`. -/
noncomputable def q10PolyQ : R[X] :=
  ∑ k ∈ range 10, X ^ (2 * k)

/-- Doubled-charge 9-curve determinant polynomial in `q`:
`D_9(X², X⁴) = (∑_{k=0}^8 X^{2k}) + X^{20} ∈ R[X]`. -/
noncomputable def d9DoubledPolyQ : R[X] :=
  (∑ k ∈ range 9, X ^ (2 * k)) + X ^ 20

/-- Remainder polynomial in `q` for `D_9(X², X⁴) mod q10PolyQ`:
`rem_q(X) = (∑_{k=0}^8 X^{2k}) + 1 = X^{16} + X^{14} + ⋯ + X² + 2`. -/
noncomputable def remPolyQ : R[X] :=
  (∑ k ∈ range 9, X ^ (2 * k)) + 1

/-- Exact Euclidean division identity in `t` over `R[X]`:
`D_9(X, X²) = (X - 1) · D_9(X) + remPolyT`. -/
theorem d9DoubledPolyT_euclid :
    d9DoubledPolyT R = (X - 1) * d9UnifPolyT R + remPolyT R := by
  unfold d9DoubledPolyT d9UnifPolyT remPolyT
  simp only [Finset.sum_range_succ, Finset.sum_range_zero]
  ring

/-- Exact Euclidean division identity in `q` over `R[X]`:
`D_9(X², X⁴) = (X² - 1) · q10PolyQ + remPolyQ`. -/
theorem d9DoubledPolyQ_euclid :
    d9DoubledPolyQ R = (X ^ 2 - 1) * q10PolyQ R + remPolyQ R := by
  unfold d9DoubledPolyQ q10PolyQ remPolyQ
  simp only [Finset.sum_range_succ, Finset.sum_range_zero]
  ring

/-- **Exact degree-9 Euclidean division identity** (matching Phase 4 audit §2.2):
`X⁹ · D_9(X², X⁴) = (X^{11} - X⁹ + X⁷) · (q⁹ [10]_q) + (X⁹ - X⁷)` in `R[X]`. -/
theorem x9_mul_d9DoubledPolyQ_euclid :
    X ^ 9 * d9DoubledPolyQ R = (X ^ 11 - X ^ 9 + X ^ 7) * q10PolyQ R + (X ^ 9 - X ^ 7) := by
  unfold d9DoubledPolyQ q10PolyQ
  simp only [Finset.sum_range_succ, Finset.sum_range_zero]
  ring

end PolynomialNonDivisibility

section NontrivialNonDivisibility

variable (R : Type*) [CommRing R] [Nontrivial R]

private theorem sum_pow_step_monic_deg (s m : ℕ) (hs : 0 < s) :
    (∑ k ∈ range (m + 1), (X : R[X]) ^ (s * k)).Monic ∧
      (∑ k ∈ range (m + 1), (X : R[X]) ^ (s * k)).natDegree = s * m := by
  induction m with
  | zero =>
      simp [Polynomial.monic_one]
  | succ k ih =>
      rw [Finset.sum_range_succ]
      have hlt : (∑ i ∈ range (k + 1), (X : R[X]) ^ (s * i)).natDegree
          < ((X : R[X]) ^ (s * (k + 1))).natDegree := by
        rw [ih.2, Polynomial.natDegree_X_pow]
        nlinarith
      have hlt_deg : (∑ i ∈ range (k + 1), (X : R[X]) ^ (s * i)).degree
          < ((X : R[X]) ^ (s * (k + 1))).degree := by
        rw [Polynomial.degree_eq_natDegree ih.1.ne_zero,
          Polynomial.degree_eq_natDegree (Polynomial.monic_X_pow _).ne_zero]
        exact WithBot.coe_lt_coe.mpr hlt
      refine ⟨(Polynomial.monic_X_pow (s * (k + 1))).add_of_right hlt_deg, ?_⟩
      rw [add_comm, Polynomial.natDegree_add_eq_left_of_natDegree_lt hlt, Polynomial.natDegree_X_pow]

theorem d9UnifPolyT_monic_deg :
    (d9UnifPolyT R).Monic ∧ (d9UnifPolyT R).natDegree = 9 := by
  simpa [d9UnifPolyT] using sum_pow_step_monic_deg R 1 9 one_pos

theorem q10PolyQ_monic_deg :
    (q10PolyQ R).Monic ∧ (q10PolyQ R).natDegree = 18 := by
  simpa [q10PolyQ] using sum_pow_step_monic_deg R 2 9 (by norm_num)

theorem remPolyT_monic_deg :
    (remPolyT R).Monic ∧ (remPolyT R).natDegree = 8 := by
  have hbase := sum_pow_step_monic_deg R 1 8 one_pos
  have h1 : ((1 : R[X])).natDegree < (∑ k ∈ range 9, (X : R[X]) ^ (1 * k)).natDegree := by
    rw [hbase.2, Polynomial.natDegree_one]; omega
  have h1d : ((1 : R[X])).degree < (∑ k ∈ range 9, (X : R[X]) ^ (1 * k)).degree := by
    rw [Polynomial.degree_one, Polynomial.degree_eq_natDegree hbase.1.ne_zero, hbase.2]
    exact WithBot.coe_lt_coe.mpr (by omega)
  refine ⟨by simpa [remPolyT] using hbase.1.add_of_left h1d, ?_⟩
  simpa [remPolyT] using (Polynomial.natDegree_add_eq_left_of_natDegree_lt h1).trans hbase.2

theorem remPolyQ_monic_deg :
    (remPolyQ R).Monic ∧ (remPolyQ R).natDegree = 16 := by
  have hbase := sum_pow_step_monic_deg R 2 8 (by norm_num)
  have h1 : ((1 : R[X])).natDegree < (∑ k ∈ range 9, (X : R[X]) ^ (2 * k)).natDegree := by
    rw [hbase.2, Polynomial.natDegree_one]; omega
  have h1d : ((1 : R[X])).degree < (∑ k ∈ range 9, (X : R[X]) ^ (2 * k)).degree := by
    rw [Polynomial.degree_one, Polynomial.degree_eq_natDegree hbase.1.ne_zero, hbase.2]
    exact WithBot.coe_lt_coe.mpr (by omega)
  refine ⟨by simpa [remPolyQ] using hbase.1.add_of_left h1d, ?_⟩
  simpa [remPolyQ] using (Polynomial.natDegree_add_eq_left_of_natDegree_lt h1).trans hbase.2

theorem rem_deg9_monic_deg :
    ((X : R[X]) ^ 9 - X ^ 7).Monic ∧ ((X : R[X]) ^ 9 - X ^ 7).natDegree = 9 := by
  have hlt : ((X : R[X]) ^ 7).natDegree < ((X : R[X]) ^ 9).natDegree := by
    simp
  have hltd : (-((X : R[X]) ^ 7)).degree < ((X : R[X]) ^ 9).degree := by
    rw [Polynomial.degree_neg, Polynomial.degree_X_pow, Polynomial.degree_X_pow]
    exact WithBot.coe_lt_coe.mpr (by omega)
  refine ⟨by simpa [sub_eq_add_neg] using (Polynomial.monic_X_pow (R := R) 9).add_of_left hltd, ?_⟩
  rw [sub_eq_add_neg, Polynomial.natDegree_add_eq_left_of_natDegree_lt (by simp),
    Polynomial.natDegree_X_pow]

omit [Nontrivial R] in
/-- Helper: a monic polynomial `p` cannot divide `q * p + r` when `r ≠ 0` and
`r.natDegree < p.natDegree`. -/
private theorem not_dvd_of_euclid_rem {p q r : R[X]} (hp : p.Monic) (hr0 : r ≠ 0)
    (hrdeg : r.natDegree < p.natDegree) : ¬ (p ∣ q * p + r) := by
  intro hdvd
  have hpr : p ∣ r := by
    have hsub := dvd_sub hdvd (dvd_mul_left p q)
    simpa [add_sub_cancel_left] using hsub
  obtain ⟨c, hc⟩ := hpr
  have hc0 : c ≠ 0 := by
    intro h0; rw [h0, mul_zero] at hc; exact hr0 hc
  have hdeg : r.natDegree = p.natDegree + c.natDegree := by
    rw [hc, hp.natDegree_mul' hc0]
  omega

/-- **Non-divisibility in `t` over every nontrivial commutative ring `R`:**
`D_9(t)` does NOT divide `D_9(t, t²)` in `R[t]`. -/
theorem not_d9UnifPolyT_dvd_d9DoubledPolyT :
    ¬ (d9UnifPolyT R ∣ d9DoubledPolyT R) := by
  rw [d9DoubledPolyT_euclid]
  have ⟨hm, hd⟩ := d9UnifPolyT_monic_deg R
  have ⟨hrm, hrd⟩ := remPolyT_monic_deg R
  exact not_dvd_of_euclid_rem R hm hrm.ne_zero (by omega)

/-- **Non-divisibility in `q` over every nontrivial commutative ring `R`:**
`q⁹ · [10]_q` does NOT divide `D_9(q², q⁴)` in `R[q]`. -/
theorem not_q10PolyQ_dvd_d9DoubledPolyQ :
    ¬ (q10PolyQ R ∣ d9DoubledPolyQ R) := by
  rw [d9DoubledPolyQ_euclid]
  have ⟨hm, hd⟩ := q10PolyQ_monic_deg R
  have ⟨hrm, hrd⟩ := remPolyQ_monic_deg R
  exact not_dvd_of_euclid_rem R hm hrm.ne_zero (by omega)

/-- **Degree-9 remainder non-divisibility over every nontrivial commutative ring `R`:**
`q⁹ · [10]_q` does NOT divide `q⁹ · D_9(q², q⁴)` in `R[q]` (remainder `X⁹ - X⁷` of degree 9). -/
theorem not_q10PolyQ_dvd_x9_mul_d9DoubledPolyQ :
    ¬ (q10PolyQ R ∣ X ^ 9 * d9DoubledPolyQ R) := by
  rw [x9_mul_d9DoubledPolyQ_euclid]
  have ⟨hm, hd⟩ := q10PolyQ_monic_deg R
  have ⟨hrm, hrd⟩ := rem_deg9_monic_deg R
  exact not_dvd_of_euclid_rem R hm hrm.ne_zero (by omega)

end NontrivialNonDivisibility

end QOU.StandardModel.FscNinthCurveNonUniformity
