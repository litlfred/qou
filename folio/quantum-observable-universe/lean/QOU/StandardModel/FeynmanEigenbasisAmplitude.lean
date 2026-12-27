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
5. `|𝒜_eig(x)| = |tr_M(x)|`;
6. the Markov rules `tr(x σ_n) = z tr(x)` and `tr(x σ_n⁻¹) = (z − h) tr(x)`, `h = q − q⁻¹`;
7. the two-row sum has `⌊(n+1)/2⌋ + 1` terms (`n + 1` boxes).

`eigenbasisAmplitude_conventionD` is the conjunction, assembled from
`markov_identification_of_markovTrace`, `markovTrace_eq_two_row_sum`,
`ocneanuWeight_conventionD_eq_zero_of_three_rows`, `twoRow_weight_eq_y` and
`abs_amplitude_eq_abs_markovTrace`, the Markov axiom, `markovTrace_mul_σInv` and
`card_twoRow_diag`. Nothing new is assumed.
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


/-- **The inverse-generator Markov rule.** For a Markov trace at `z`,
`tr(x σ_n⁻¹) = (z − h) tr(x)` with `h = q − qi` and `σ_n⁻¹ = σ_n − h·1` (`σInv`). -/
theorem markovTrace_mul_σInv {K : Type*} [CommRing K] {q qi z : K}
    (T : HeckeCoset.MarkovTraceFamily K q qi z) (m : ℕ) (x : Hecke K q qi m) :
    T.tr (m + 1) (HeckeInclusion.heckeIncl K q qi m x * Hecke.σInv K q qi (m + 1) (Fin.last m))
      = (z - (q - qi)) * T.tr m x := by
  simp only [Hecke.σInv, mul_sub, mul_smul_comm, mul_one, map_sub, map_smul, T.tr_markov,
    T.tr_incl, smul_eq_mul]
  ring

/-- A Young diagram with empty third row is the two-row diagram of its first two row lengths. -/
theorem eq_twoRow_of_rowLen_two' (μ : YoungDiagram) (h2 : μ.rowLen 2 = 0) :
    μ = twoRow (μ.rowLen 0) (μ.rowLen 1) (μ.rowLen_anti 0 1 (by omega)) := by
  ext ⟨i, j⟩
  rw [YoungDiagram.mem_cells, YoungDiagram.mem_cells, mem_twoRow, YoungDiagram.mem_iff_lt_rowLen]
  constructor
  · intro hj
    rcases Nat.lt_or_ge i 2 with hi | hi
    · interval_cases i <;> simp [hj]
    · have := μ.rowLen_anti 2 i hi; omega
  · rintro (⟨rfl, h⟩ | ⟨rfl, h⟩) <;> exact h

/-- **The two-row sum has `⌊N/2⌋ + 1` terms**, `N = n + 1` the number of boxes: the diagrams of
size `N` with empty third row are the `twoRow (N − k) k`, `0 ≤ k ≤ ⌊N/2⌋`. -/
theorem card_twoRow_diag (n : ℕ) :
    (Finset.univ.filter (fun ν : Diag n => ν.1.rowLen 2 = 0)).card = (n + 1) / 2 + 1 := by
  have hcard : ∀ ν : Diag n, ν.1.rowLen 2 = 0 → ν.1.rowLen 0 + ν.1.rowLen 1 = n + 1 := by
    intro ν h
    have e := eq_twoRow_of_rowLen_two' ν.1 h
    have := ν.2
    rw [e, card_twoRow] at this
    exact this
  have hle : ∀ ν : Diag n, ν.1.rowLen 1 ≤ ν.1.rowLen 0 := fun ν => ν.1.rowLen_anti 0 1 (by omega)
  rw [← Finset.card_range ((n + 1) / 2 + 1)]
  refine Finset.card_bij (fun ν _ => ν.1.rowLen 1) ?_ ?_ ?_
  · intro ν hν
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hν
    have := hcard ν hν; have := hle ν
    simp only [Finset.mem_range]; omega
  · intro ν₁ h₁ ν₂ h₂ e
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at h₁ h₂
    have c₁ := hcard ν₁ h₁; have c₂ := hcard ν₂ h₂
    have e0 : ν₁.1.rowLen 0 = ν₂.1.rowLen 0 := by (try simp only at e); omega
    apply Subtype.ext
    rw [eq_twoRow_of_rowLen_two' ν₁.1 h₁, eq_twoRow_of_rowLen_two' ν₂.1 h₂]
    try simp only at e
    simp only [e0, e]
  · intro k hk
    simp only [Finset.mem_range] at hk
    have hkm : k ≤ n + 1 - k := by omega
    refine ⟨⟨twoRow (n + 1 - k) k hkm, by rw [card_twoRow]; omega⟩, ?_, ?_⟩
    · simp only [Finset.mem_filter, Finset.mem_univ, true_and]
      by_contra hne
      have hpos : 0 < (twoRow (n + 1 - k) k hkm).rowLen 2 := Nat.pos_of_ne_zero hne
      have hmem : (2, 0) ∈ twoRow (n + 1 - k) k hkm := by
        rw [← YoungDiagram.mem_cells, YoungDiagram.mem_cells, YoungDiagram.mem_iff_lt_rowLen]
        exact hpos
      rw [mem_twoRow] at hmem
      omega
    · exact rowLen_twoRow_one hkm

variable (q : ℝ) (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ)

/-- `lem:feynman-markov-identification` and `prop:feynman-categorical-trace` at convention D,
every claim at once: the amplitude identity, the two-row reduction, the three-row vanishing,
the closed two-row weight, the absolute-value form, the Markov rules for `σ_n` and
`σ_n⁻¹ = σ_n − h`, and the count `⌊(n+1)/2⌋ + 1` of contributing diagrams. -/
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
        (indexed n fun ν => (seminormalRep q hq0 hq2 n ν.2 x).trace)| = |T.tr n x| ∧
    (∀ (m : ℕ) (w : Hecke ℝ q q⁻¹ m),
      T.tr (m + 1) (HeckeInclusion.heckeIncl ℝ q q⁻¹ m w * Hecke.σ ℝ q q⁻¹ (m + 1) (Fin.last m))
        = q ^ 3 / (q ^ 2 + 1) * T.tr m w) ∧
    (∀ (m : ℕ) (w : Hecke ℝ q q⁻¹ m),
      T.tr (m + 1) (HeckeInclusion.heckeIncl ℝ q q⁻¹ m w * Hecke.σInv ℝ q q⁻¹ (m + 1) (Fin.last m))
        = (q ^ 3 / (q ^ 2 + 1) - (q - q⁻¹)) * T.tr m w) ∧
    (Finset.univ.filter (fun ν : Diag n => ν.1.rowLen 2 = 0)).card = (n + 1) / 2 + 1 :=
  ⟨markov_identification_of_markovTrace q hq0 hq2 n hq21 hgen T x,
   markovTrace_eq_two_row_sum q hq0 hq2 n hq21 hgen T x,
   fun μ h => ocneanuWeight_conventionD_eq_zero_of_three_rows q hq21 μ h,
   fun _ _ h => twoRow_ocneanuWeight_conventionD q hq0 hq21 hgen h,
   abs_amplitude_eq_abs_markovTrace q hq0 hq2 n hq21 hgen T x,
   T.tr_markov,
   markovTrace_mul_σInv T,
   card_twoRow_diag n⟩

end QOU.FeynmanPathIntegrals
