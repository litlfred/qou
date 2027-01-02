import QOU.MassTheory.H4GPMTModifiedDimensionCumulants

/-!
# Closed-Form Ratio `|μ₄ / μ₃|` for `H_4(q)` GPMT Cumulants (`qou-sbn9`)

Completes the final ratio clause of bean `qou-sbn9` on top of
`QOU.MassTheory.H4GPMTModifiedDimensionCumulants` and exposes exact naming aliases
for the theorem identifiers cited by `computations/two_term_qed_isotope_and_nucleon_compute.py`.

## Main Results

1. **Exact Rational Closed Form of `μ₄^{\mathrm{GPMT}, H_4}(q) / μ₃^{\mathrm{GPMT}, H_4}(q)`
   (`mu4GPMT_H4_div_mu3GPMT_H4`):**
   Over any field `R` with `q ≠ 0`, `q² + 1 ≠ 0`, `q⁴ + 1 ≠ 0`, and `q⁴ + q² + 1 ≠ 0`,
   the common factor `q³ / ((q² + 1)(q⁴ + q² + 1))` in `μ₄^{\mathrm{GPMT}, H_4}(q)` and
   `μ₃^{\mathrm{GPMT}, H_4}(q) = -d_D(S^{(1^3)})` cancels identically, giving:
   `mu4GPMT_H4 q / mu3GPMT_H4 q = -(q^8 + 2 q^6 - 2 q^4 + 2 q^2 + 1) / ((q^2 + 1)^2 (q^4 + 1))`.

2. **Strict Magnitude Ratio `|μ₄ / μ₃|` for `q > 0` (`abs_mu4GPMT_H4_div_mu3GPMT_H4`):**
   Over any strict linearly ordered field `R` and any `q > 0`,
   `|mu4GPMT_H4 q / mu3GPMT_H4 q| = (q^8 + 2 q^6 - 2 q^4 + 2 q^2 + 1) / ((q^2 + 1)^2 (q^4 + 1)) > 0`.

-- Ref: [leitner2026] bean qou-sbn9; QOU.MassTheory.H4GPMTModifiedDimensionCumulants
-/

namespace QOU.MassTheory
namespace H4GPMTCumulantRatio

open QOU.BraidsAndKnots.NucleonIdempotentModifiedTrace (dMod111)
open QOU.MassTheory.GPMTThreeRowCumulantBridge
open QOU.MassTheory.H4GPMTModifiedDimensionCumulants

section RatioClosedForm

variable {R : Type*} [CommRing R]

/-- **Exact Closed Form of `μ₄^{\mathrm{GPMT}, H_4}(q) / μ₃^{\mathrm{GPMT}, H_4}(q)` (`qou-sbn9`):**
Cancelling `-dMod111 q = q^3 * Ring.inverse ((q^2 + 1)(q^4 + q^2 + 1))` from `mu4GPMT_H4 q` yields
`-(q^8 + 2 q^6 - 2 q^4 + 2 q^2 + 1) * Ring.inverse ((q^2 + 1)^2 (q^4 + 1))`. -/
theorem mu4GPMT_H4_div_mu3GPMT_H4 (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1))
    (hq41 : IsUnit (q ^ 4 + 1)) (hq421 : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    mu4GPMT_H4 q * Ring.inverse (mu3GPMT_H4 q) =
      -(q ^ 8 + 2 * q ^ 6 - 2 * q ^ 4 + 2 * q ^ 2 + 1) *
        Ring.inverse ((q ^ 2 + 1) ^ 2 * (q ^ 4 + 1)) := by
  rcases mu2_mu3_H4_eq_bridge q with ⟨_, hmu3, _⟩
  rw [mu4GPMT_H4_closed_form q hq2 hq41 hq421, hmu3]
  unfold dMod111
  have hneg : -(-q ^ 3 * (Ring.inverse (q ^ 2 + 1) * Ring.inverse (q ^ 4 + q ^ 2 + 1))) =
      q ^ 3 * (Ring.inverse (q ^ 2 + 1) * Ring.inverse (q ^ 4 + q ^ 2 + 1)) := by ring
  rw [hneg]
  have hinv_q2 : Ring.inverse (Ring.inverse (q ^ 2 + 1)) = q ^ 2 + 1 := by
    obtain ⟨u, hu⟩ := hq2
    rw [← hu, Ring.inverse_unit, Ring.inverse_unit, inv_inv]
  have hinv_q421 : Ring.inverse (Ring.inverse (q ^ 4 + q ^ 2 + 1)) = q ^ 4 + q ^ 2 + 1 := by
    obtain ⟨u, hu⟩ := hq421
    rw [← hu, Ring.inverse_unit, Ring.inverse_unit, inv_inv]
  simp only [Ring.mul_inverse_rev, ← Ring.inverse_pow, hinv_q2, hinv_q421]
  have eq := Ring.mul_inverse_cancel q hq
  have eq2 := Ring.mul_inverse_cancel _ hq2
  have eq421 := Ring.mul_inverse_cancel _ hq421
  grind

/-- Balanced quantum integers `[2]_q, [3]_q, [4]_q` over any commutative ring (`q⁻¹` as `Ring.inverse q`). -/
noncomputable def qInt2R (q : R) : R := q + Ring.inverse q
noncomputable def qInt3R (q : R) : R := q ^ 2 + 1 + Ring.inverse q ^ 2
noncomputable def qInt4R (q : R) : R := q ^ 3 + q + Ring.inverse q + Ring.inverse q ^ 3

/-- Alias matching the producer source reference
`dMod211_eq_neg_qInt3_div_qInt2_sq_mul_qInt4` in `two_term_qed_isotope_and_nucleon_compute.py`. -/
theorem dMod211_eq_neg_qInt3_div_qInt2_sq_mul_qInt4
    (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) (hq41 : IsUnit (q ^ 4 + 1)) :
    dMod211 q = -qInt3R q * Ring.inverse (qInt2R q ^ 2 * qInt4R q) := by
  unfold dMod211 qInt2R qInt3R qInt4R
  have e := Ring.mul_inverse_cancel q hq
  have hfac2 : q + Ring.inverse q = (q ^ 2 + 1) * Ring.inverse q := by
    linear_combination (-q) * e
  have hfac3 : q ^ 2 + 1 + Ring.inverse q ^ 2 = (q ^ 4 + q ^ 2 + 1) * Ring.inverse q ^ 2 := by
    linear_combination (-(q ^ 2 + 1) * (q * Ring.inverse q + 1)) * e
  have hfac4 : q ^ 3 + q + Ring.inverse q + Ring.inverse q ^ 3 =
      (q ^ 2 + 1) * (q ^ 4 + 1) * Ring.inverse q ^ 3 := by
    grind
  rw [hfac2, hfac3, hfac4]
  have hinv_q : Ring.inverse (Ring.inverse q) = q := by
    obtain ⟨u, hu⟩ := hq
    rw [← hu, Ring.inverse_unit, Ring.inverse_unit, inv_inv]
  simp only [mul_pow, Ring.mul_inverse_rev, ← Ring.inverse_pow, hinv_q]
  grind

/-- Alias matching the producer source reference
`dMod1111_eq_inv_qInt2_sq_mul_qInt3_mul_qInt4` in `two_term_qed_isotope_and_nucleon_compute.py`. -/
theorem dMod1111_eq_inv_qInt2_sq_mul_qInt3_mul_qInt4
    (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) (hq41 : IsUnit (q ^ 4 + 1))
    (hq421 : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    dMod1111 q = Ring.inverse (qInt2R q ^ 2 * qInt3R q * qInt4R q) := by
  unfold dMod1111 qInt2R qInt3R qInt4R
  have e := Ring.mul_inverse_cancel q hq
  have hfac2 : q + Ring.inverse q = (q ^ 2 + 1) * Ring.inverse q := by
    linear_combination (-q) * e
  have hfac3 : q ^ 2 + 1 + Ring.inverse q ^ 2 = (q ^ 4 + q ^ 2 + 1) * Ring.inverse q ^ 2 := by
    linear_combination (-(q ^ 2 + 1) * (q * Ring.inverse q + 1)) * e
  have hfac4 : q ^ 3 + q + Ring.inverse q + Ring.inverse q ^ 3 =
      (q ^ 2 + 1) * (q ^ 4 + 1) * Ring.inverse q ^ 3 := by
    grind
  rw [hfac2, hfac3, hfac4]
  have hinv_q : Ring.inverse (Ring.inverse q) = q := by
    obtain ⟨u, hu⟩ := hq
    rw [← hu, Ring.inverse_unit, Ring.inverse_unit, inv_inv]
  simp only [mul_pow, Ring.mul_inverse_rev, ← Ring.inverse_pow, hinv_q]
  grind

end RatioClosedForm

section OrderedMagnitudeRatio

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict Positivity and Closed Form of `|μ₄^{\mathrm{GPMT}, H_4}(q) / μ₃^{\mathrm{GPMT}, H_4}(q)|` (`qou-sbn9`):**
For every `q > 0` with `q`, `q^2 + 1`, `q^4 + 1`, `q^4 + q^2 + 1` units,
`|mu4GPMT_H4 q * Ring.inverse (mu3GPMT_H4 q)| = (q^8 + 2 q^6 - 2 q^4 + 2 q^2 + 1) * Ring.inverse ((q^2 + 1)^2 (q^4 + 1)) > 0`. -/
theorem abs_mu4GPMT_H4_div_mu3GPMT_H4 (q : R) (hq : 0 < q) (hqU : IsUnit q)
    (hq2 : IsUnit (q ^ 2 + 1)) (hq41 : IsUnit (q ^ 4 + 1)) (hq421 : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    |mu4GPMT_H4 q * Ring.inverse (mu3GPMT_H4 q)| =
      (q ^ 8 + 2 * q ^ 6 - 2 * q ^ 4 + 2 * q ^ 2 + 1) *
        Ring.inverse ((q ^ 2 + 1) ^ 2 * (q ^ 4 + 1)) ∧
    0 < |mu4GPMT_H4 q * Ring.inverse (mu3GPMT_H4 q)| := by
  have hq2_pos : 0 < q ^ 2 + 1 := sq_add_one_pos q
  have hq41_pos : 0 < q ^ 4 + 1 := pow_four_add_one_pos q
  have hden_pos : 0 < (q ^ 2 + 1) ^ 2 * (q ^ 4 + 1) := mul_pos (pow_pos hq2_pos 2) hq41_pos
  have hden_inv_pos : 0 < Ring.inverse ((q ^ 2 + 1) ^ 2 * (q ^ 4 + 1)) :=
    ringInverse_pos_of_isUnit ((hq2.pow 2).mul hq41) hden_pos
  have hrat_pos :
      0 < (q ^ 8 + 2 * q ^ 6 - 2 * q ^ 4 + 2 * q ^ 2 + 1) *
        Ring.inverse ((q ^ 2 + 1) ^ 2 * (q ^ 4 + 1)) :=
    mul_pos (octic_numerator_pos_of_pos q hq) hden_inv_pos
  have hdiv := mu4GPMT_H4_div_mu3GPMT_H4 q hqU hq2 hq41 hq421
  rw [hdiv, neg_mul, abs_neg, abs_of_pos hrat_pos]
  exact ⟨rfl, hrat_pos⟩

/-- Alias matching `mu4GPMT_H4_lt_zero` in `two_term_qed_isotope_and_nucleon_compute.py`. -/
theorem mu4GPMT_H4_lt_zero (q : R) (hq : 0 < q) (hq2 : IsUnit (q ^ 2 + 1))
    (hq41 : IsUnit (q ^ 4 + 1)) (hq421 : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    mu4GPMT_H4 q < 0 :=
  mu4GPMT_H4_neg_of_posR q hq hq2 hq41 hq421

end OrderedMagnitudeRatio

end H4GPMTCumulantRatio
end QOU.MassTheory
