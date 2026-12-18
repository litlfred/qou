import QOU.Transcendental.Observations.QCltMarkovJonesSymmetric
import QOU.Transcendental.Observations.QCltMarkovBerryEsseen

/-!
# Berry–Esseen for the Temperley–Lieb generator sum at the Jones parameter, `δ ≥ 2`

`lawS_kolmogorov_of_spectral` (`QCltMarkovBerryEsseen`) is conditional on the cited
`FMNCorollary30` and on two spectral hypotheses about `S_n ∈ TL_{n+1}(δ)`: `hann` (split real
spectrum in `Λ`) and `hpos` (nonnegative spectral weights). For real `q > 0`, `δ = q + q⁻¹`
(equivalently any `δ ≥ 2`, `exists_q_of_two_le`) and `ε = δ⁻¹`, this file removes both, using the
symmetric spin-chain representation of `QCltMarkovJonesSymmetric`:

* `kolmogorov_of_moments`: any probability law with everywhere-finite mgf and moments
  `τ_n(S_n^k)` satisfies the bound (only `FMNCorollary30` assumed; `treeGraphBound` is proved).
* `exists_law_jones`: such a law exists — the spectral law of the matrix `sMat` of `S_n` under
  the weighted trace `trM`, finitely supported on the eigenvalues of `sMat`.
* **`jones_kolmogorov`**: for every `T : MarkovTower δ δ⁻¹` and `n ≥ 1` there is a probability
  law with moments `τ_n(S_n^k)` and
  `|ℙ[S_n/√(n v) ≤ a] − Φ(a)| ≤ 76.36·A³/(√(v/12))³·√(12/n)`, `v = 1 − δ⁻²`, `A = AB δ δ⁻¹`,
  assuming only `FMNCorollary30`. `jones_kolmogorov_of_two_le`: the same for every `δ ≥ 2`.
* `wS_nonneg_jones`: **`hpos` is a theorem** at these parameters — whenever `hann` holds for
  `S_n` in `TL_{n+1}(δ)`, every weight `τ_n(P_λ)` is `≥ 0` (necessity half of `exists_law_iff`
  applied to the law above). `lawS_kolmogorov_jones` is `lawS_kolmogorov_of_spectral` with
  `hpos` discharged.

## What is NOT proved

* `hann` for `S_n` **inside** `TL_{n+1}(δ)`: it would follow from faithfulness of the spin-chain
  representation, which is not proved here. It is not needed for `jones_kolmogorov`, whose law
  is built on the matrix side. Whenever `hann` holds, `QCltMarkovJonesLawS.lawS_eq_jones`
  proves `lawS T n Λ` **is** that law (for any `Λ'` annihilating `sMat`), and
  `lawS_kolmogorov_jones'` gives the bound for `lawS` itself; `hann` alone stays open.
* `FMNCorollary30` stays a cited hypothesis.
* `δ = 2cos(π/k) < 2` (the discrete Jones values) is not covered.

No `sorry`, no axiom, no empirical input.

-- Ref: [feray-meliot-nikeghbali2019] Corollary 30
-- Ref: [jones1983] https://doi.org/10.1007/BF01389127
-/

namespace QOU.Observations.QCltMarkovJonesPositivity

open Polynomial
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.Observations.QCltMarkovSecondMoment QOU.Observations.QCltMarkovSpectralMeasure
open QOU.Observations.QCltMarkovJonesSymmetric

open MeasureTheory ProbabilityTheory
open QOU.Observations.QCltMarkovCumulantsGeneral QOU.Observations.QCltBerryEsseenCited
open QOU.Observations.QCltMarkovCumulantsAllOrders QOU.Observations.QCltMarkovCumulantBound
open QOU.Observations.QCltMarkovTreeBound QOU.Observations.QCltMarkovTreeGraph

/-- **Berry–Esseen from the moments alone.** Any probability law on `ℝ` with an everywhere-finite
mgf whose moments are `τ_n(S_n^k)` satisfies the bound of `lawS_kolmogorov`, given only the
cited `FMNCorollary30` (the tree-graph bound is `treeGraphBound`). -/
theorem kolmogorov_of_moments (hFMN : FMNCorollary30) {δ ε : ℝ} (T : MarkovTower δ ε) {n : ℕ}
    (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (hexp : ∀ t : ℝ, Integrable (fun x => Real.exp (t * x)) μ)
    (hmom : ∀ k : ℕ, ∫ x, x ^ k ∂μ = mom T n k) (hn : 1 ≤ n) (hv : 0 < δ * ε - ε ^ 2)
    (a : ℝ) :
    |μ.real (Set.Iic (a * √(n * (δ * ε - ε ^ 2)))) - (gaussianReal 0 1).real (Set.Iic a)|
      ≤ (7636 / 100 : ℝ) * AB δ ε ^ 3 / (√((δ * ε - ε ^ 2) / 12)) ^ 3 * √(12 / n) := by
  have hN : (0 : ℝ) < n := by exact_mod_cast hn
  have hA : 0 < AB δ ε := lt_of_lt_of_le one_pos one_le_AB
  have hmean : ∫ x, x ∂μ = 0 := by
    have := hmom 1
    simp only [pow_one] at this
    rw [this, mom_one]
  have hvar : variance id μ = n * (δ * ε - ε ^ 2) := by
    rw [variance_eq_integral measurable_id.aemeasurable]
    simp only [id]
    rw [hmean]
    simp only [sub_zero]
    rw [hmom 2, mom_two]
  have hcum : UniformCumulantBound μ n 12 (AB δ ε) := by
    intro r hr
    rw [cumulant_eq_kap μ hexp r, show (fun k => ∫ x, x ^ k ∂μ) = mom T n from funext hmom]
    exact abs_kap_mom_le_fmn_of_treeGraphBound T (treeGraphBound T) n r hr
  have key := hFMN μ n 12 (AB δ ε) hN (by norm_num) hA
    ⟨1, one_pos, fun t _ => hexp t⟩ hmean (by rw [hvar]; positivity) hcum a
  rw [hvar] at key
  have hred : (n : ℝ) * (δ * ε - ε ^ 2) / (n * 12) = (δ * ε - ε ^ 2) / 12 := by
    field_simp
  rw [hred] at key
  exact key


/-- **Jones positivity, as a law.** For real `q > 0`, `δ = q + q⁻¹`, every Markov tower at
`(δ, δ⁻¹)` and every `n`, there is a finitely supported probability law on `ℝ` whose moments are
`τ_n(S_n^k)`. -/
theorem exists_law_jones {q : ℝ} (hq : 0 < q) {δ : ℝ} (hδ : δ = q + q⁻¹) (T : MarkovTower δ δ⁻¹)
    (n : ℕ) :
    ∃ μ : Measure ℝ, IsProbabilityMeasure μ ∧ (∀ t : ℝ, Integrable (fun x => Real.exp (t * x)) μ)
      ∧ (∀ k : ℕ, Integrable (fun x => x ^ k) μ) ∧ ∀ k : ℕ, ∫ x, x ^ k ∂μ = mom T n k := by
  obtain ⟨Λ, hann⟩ := exists_ann hq hδ (n := n)
  have hpos := fun l (hl : l ∈ Λ) => specWeight_nonneg hq hδ hann hl
  refine ⟨specMeasure (trM q δ n) (sMat hq hδ n) Λ,
    specMeasure_isProb _ hann (trM_one hq hδ) hpos, fun t => specMeasure_exp _ t,
    fun k => integrable_atomic _ _ _, fun k => ?_⟩
  rw [specMeasure_moment _ hann hpos, mom_eq_trM hq hδ T]

theorem jones_variance_pos {δ : ℝ} (hδ : 2 ≤ δ) : 0 < δ * δ⁻¹ - δ⁻¹ ^ 2 := by
  have h0 : δ ≠ 0 := by linarith
  rw [mul_inv_cancel₀ h0]
  have h1 : δ⁻¹ ≤ 1 / 2 := by
    rw [inv_eq_one_div]; exact div_le_div_of_nonneg_left zero_le_one (by norm_num) hδ
  have h2 : 0 < δ⁻¹ := inv_pos.2 (by linarith)
  nlinarith

/-- **Unconditional Berry–Esseen at the Jones parameter**, modulo the cited `FMNCorollary30`.
For real `q > 0`, `δ = q + q⁻¹` (so `δ ≥ 2`), `ε = δ⁻¹`, every Markov tower `T` and every
`n ≥ 1`, there is a probability law on `ℝ` with moments `τ_n(S_n^k)` whose distribution
function at scale `√(n v)`, `v = 1 − δ⁻²`, is within `76.36·A³/(√(v/12))³·√(12/n)` of `Φ`. -/
theorem jones_kolmogorov (hFMN : FMNCorollary30) {q : ℝ} (hq : 0 < q) {δ : ℝ}
    (hδ : δ = q + q⁻¹) (T : MarkovTower δ δ⁻¹) {n : ℕ} (hn : 1 ≤ n) :
    ∃ μ : Measure ℝ, IsProbabilityMeasure μ ∧
      (∀ t : ℝ, Integrable (fun x => Real.exp (t * x)) μ) ∧
      (∀ k : ℕ, ∫ x, x ^ k ∂μ = mom T n k) ∧
      ∀ a : ℝ, |μ.real (Set.Iic (a * √(n * (δ * δ⁻¹ - δ⁻¹ ^ 2))))
          - (gaussianReal 0 1).real (Set.Iic a)|
        ≤ (7636 / 100 : ℝ) * AB δ δ⁻¹ ^ 3 / (√((δ * δ⁻¹ - δ⁻¹ ^ 2) / 12)) ^ 3 * √(12 / n) := by
  obtain ⟨μ, hμ, hexp, -, hmom⟩ := exists_law_jones hq hδ T n
  exact ⟨μ, hμ, hexp, hmom, kolmogorov_of_moments hFMN T μ hexp hmom hn
    (jones_variance_pos (two_le_delta hq hq.ne'.isUnit (hδ.trans (by rw [Ring.inverse_eq_inv]))))⟩

/-- **`hpos` is discharged at the Jones parameter.** For real `q > 0`, `δ = q + q⁻¹`: whenever
`S_n ∈ TL_{n+1}(δ)` is annihilated by `Π_{λ∈Λ}(X − λ)`, every spectral weight `τ_n(P_λ)` is `≥ 0`
(by `specWeight_nonneg_of_law` applied to the law of `exists_law_jones`). -/
theorem wS_nonneg_jones {q : ℝ} (hq : 0 < q) {δ : ℝ} (hδ : δ = q + q⁻¹) (T : MarkovTower δ δ⁻¹)
    {n : ℕ} {Λ : Finset ℝ} (hann : aeval (S (δ := δ) δ⁻¹ n) (Lagrange.nodal Λ id) = 0) :
    ∀ l ∈ Λ, 0 ≤ wS T n Λ l := by
  obtain ⟨μ, -, -, hint, hmom⟩ := exists_law_jones hq hδ T n
  intro l hl
  exact specWeight_nonneg_of_law (T.τ n) hann μ hint hmom hl

/-- `lawS_kolmogorov_of_spectral` with `hpos` discharged: at `δ = q + q⁻¹`, `q > 0`, `ε = δ⁻¹`,
only the annihilation hypothesis `hann` and the cited `FMNCorollary30` remain. -/
theorem lawS_kolmogorov_jones (hFMN : FMNCorollary30) {q : ℝ} (hq : 0 < q) {δ : ℝ}
    (hδ : δ = q + q⁻¹) (T : MarkovTower δ δ⁻¹) {n : ℕ} {Λ : Finset ℝ}
    (hann : aeval (S (δ := δ) δ⁻¹ n) (Lagrange.nodal Λ id) = 0) (hn : 1 ≤ n) (a : ℝ) :
    |(lawS T n Λ).real (Set.Iic (a * √(n * (δ * δ⁻¹ - δ⁻¹ ^ 2))))
        - (gaussianReal 0 1).real (Set.Iic a)|
      ≤ (7636 / 100 : ℝ) * AB δ δ⁻¹ ^ 3 / (√((δ * δ⁻¹ - δ⁻¹ ^ 2) / 12)) ^ 3 * √(12 / n) :=
  QOU.Observations.QCltMarkovBerryEsseen.lawS_kolmogorov_of_spectral hFMN hann
    (wS_nonneg_jones hq hδ T hann) hn (jones_variance_pos (two_le_delta hq hq.ne'.isUnit
        (hδ.trans (by rw [Ring.inverse_eq_inv])))) a

/-- Every `δ ≥ 2` is `q + q⁻¹` for some real `q > 0`. -/
theorem exists_q_of_two_le {δ : ℝ} (hδ : 2 ≤ δ) : ∃ q : ℝ, 0 < q ∧ δ = q + q⁻¹ := by
  have hd : 0 ≤ δ ^ 2 - 4 := by nlinarith
  set r := √(δ ^ 2 - 4)
  have hr : r ^ 2 = δ ^ 2 - 4 := Real.sq_sqrt hd
  have hr0 : 0 ≤ r := Real.sqrt_nonneg _
  have hq : 0 < (δ + r) / 2 := by linarith
  refine ⟨(δ + r) / 2, hq, ?_⟩
  have hinv : ((δ + r) / 2)⁻¹ = (δ - r) / 2 :=
    eq_inv_of_mul_eq_one_right (by nlinarith) |>.symm
  rw [hinv]; ring

/-- **The same bound for every `δ ≥ 2`.** -/
theorem jones_kolmogorov_of_two_le (hFMN : FMNCorollary30) {δ : ℝ} (hδ : 2 ≤ δ)
    (T : MarkovTower δ δ⁻¹) {n : ℕ} (hn : 1 ≤ n) :
    ∃ μ : Measure ℝ, IsProbabilityMeasure μ ∧
      (∀ t : ℝ, Integrable (fun x => Real.exp (t * x)) μ) ∧
      (∀ k : ℕ, ∫ x, x ^ k ∂μ = mom T n k) ∧
      ∀ a : ℝ, |μ.real (Set.Iic (a * √(n * (δ * δ⁻¹ - δ⁻¹ ^ 2))))
          - (gaussianReal 0 1).real (Set.Iic a)|
        ≤ (7636 / 100 : ℝ) * AB δ δ⁻¹ ^ 3 / (√((δ * δ⁻¹ - δ⁻¹ ^ 2) / 12)) ^ 3 * √(12 / n) := by
  obtain ⟨q, hq, hδq⟩ := exists_q_of_two_le hδ
  exact jones_kolmogorov hFMN hq hδq T hn

end QOU.Observations.QCltMarkovJonesPositivity
