import QOU.StandardModel.MarkovIdentificationInstance
import QOU.MassTheory.TwoRowBratteliWeights

/-!
# The eigenbasis amplitude at convention D, all claims in one statement

`lem:feynman-markov-identification` and `prop:feynman-categorical-trace` state, at convention D
(`z = q³/(q²+1)`, `q` real and not a root of unity, `q² + 1 ≠ 0`):

1. the Ocneanu-weighted sum of seminormal block traces (the eigenbasis amplitude `𝒜_eig(x)`)
   equals the Markov trace `tr_M(x)`;
2. only diagrams with at most two rows contribute, so `tr_M(x)` is the weighted sum over the
   two-row diagrams;
3. the Ocneanu weight of a diagram with three or more rows is zero;
4. the weight of the two-row diagram `(m, k)` is `[m − k + 1]_q / [2]_q^{m+k}`;
5. `|𝒜_eig(x)| = |tr_M(x)|`.

`eigenbasisAmplitude_conventionD` is the conjunction, assembled from
`markov_identification_of_markovTrace`, `markovTrace_eq_two_row_sum`,
`ocneanuWeight_conventionD_eq_zero_of_three_rows`, `twoRow_weight_eq_y` and
`abs_amplitude_eq_abs_markovTrace`. Nothing new is assumed.
-/

namespace QOU.FeynmanPathIntegrals

open QOU.SchurWeyl QOU.SchurWeyl.SeminormalRep QOU.Mass.TwoRowBratteliWeights

/-- The two-row Ocneanu weight at convention D over `ℝ`, in field form:
`w_(m,k) = [m − k + 1]_q / [2]_q^{m+k}` (`twoRow_weight_eq_y` with the unit hypotheses
discharged). -/
theorem twoRow_ocneanuWeight_conventionD (q : ℝ) (hq0 : q ≠ 0) (hq21 : q ^ 2 + 1 ≠ 0)
    (hgen : ∀ i : ℕ, 0 < i → (q ^ 2 : ℝ) ^ i ≠ 1) {m k : ℕ} (h : k ≤ m) :
    ocneanuWeight q (q ^ 3 / (q ^ 2 + 1)) (twoRow m k h) = y q m k := by
  have hq2 : q ^ 2 - 1 ≠ 0 := sub_ne_zero.2 (by simpa using hgen 1 one_pos)
  have key := twoRow_weight_eq_y q (isUnit_iff_ne_zero.2 hq0) (isUnit_iff_ne_zero.2 hq21)
    (isUnit_iff_ne_zero.2 hq2)
    (fun i hi => isUnit_iff_ne_zero.2 (sub_ne_zero.2 (Ne.symm (hgen i hi)))) h
  simpa [div_eq_mul_inv, Ring.inverse_eq_inv'] using key

variable (q : ℝ) (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ)

/-- `lem:feynman-markov-identification` and `prop:feynman-categorical-trace` at convention D,
every claim at once: the amplitude identity, the two-row reduction, the three-row vanishing,
the closed two-row weight, and the absolute-value form. -/
theorem eigenbasisAmplitude_conventionD (hq21 : q ^ 2 + 1 ≠ 0)
    (hgen : ∀ i : ℕ, 0 < i → (q ^ 2 : ℝ) ^ i ≠ 1)
    (T : HeckeCoset.MarkovTraceFamily ℝ q q⁻¹ (q ^ 3 / (q ^ 2 + 1)))
    (x : Hecke ℝ q q⁻¹ n) :
    amplitudeEigenbasis (Fintype.card (Diag n))
        (indexed n fun ν => ocneanuWeight q (q ^ 3 / (q ^ 2 + 1)) ν.1)
        (indexed n fun ν => (seminormalRep q hq0 hq2 n ν.2 x).trace) = T.tr n x ∧
    T.tr n x = ∑ ν ∈ Finset.univ.filter (fun ν : Diag n => ν.1.rowLen 2 = 0),
      ocneanuWeight q (q ^ 3 / (q ^ 2 + 1)) ν.1 * (seminormalRep q hq0 hq2 n ν.2 x).trace ∧
    (∀ μ : YoungDiagram, 0 < μ.rowLen 2 → ocneanuWeight q (q ^ 3 / (q ^ 2 + 1)) μ = 0) ∧
    (∀ (m k : ℕ) (h : k ≤ m), ocneanuWeight q (q ^ 3 / (q ^ 2 + 1)) (twoRow m k h) = y q m k) ∧
    |amplitudeEigenbasis (Fintype.card (Diag n))
        (indexed n fun ν => ocneanuWeight q (q ^ 3 / (q ^ 2 + 1)) ν.1)
        (indexed n fun ν => (seminormalRep q hq0 hq2 n ν.2 x).trace)| = |T.tr n x| :=
  ⟨markov_identification_of_markovTrace q hq0 hq2 n hq21 hgen T x,
   markovTrace_eq_two_row_sum q hq0 hq2 n hq21 hgen T x,
   fun μ h => ocneanuWeight_conventionD_eq_zero_of_three_rows q hq21 μ h,
   fun _ _ h => twoRow_ocneanuWeight_conventionD q hq0 hq21 hgen h,
   abs_amplitude_eq_abs_markovTrace q hq0 hq2 n hq21 hgen T x⟩

end QOU.FeynmanPathIntegrals
