import Mathlib.Probability.Distributions.Gaussian.Real
import QOU.Transcendental.MathlibExt.LevyContinuity
import QOU.Transcendental.Probability.QPlancherelCharFun

/-!
# Central limit theorem for the q-Plancherel measure

Let `0 < q < 1`, let `λ` have law `M_{n,q}`, and write `pᵢ = (1 - q) qⁱ`, `i ≥ 0`.

For all real `t₀, …, t_{k-1}`, the law of `∑ᵢ tᵢ (λᵢ - n pᵢ) / √n` converges weakly to the centred
Gaussian law of variance `∑ pᵢ tᵢ² - (∑ pᵢ tᵢ)²` (`tendsto_rowLaw`). All linear combinations
converge, which is the Cramér–Wold form of joint convergence of the rescaled rows to a Gaussian
vector with covariance `δᵢⱼ pᵢ - pᵢ pⱼ`. For one row the variance is `pᵢ (1 - pᵢ)`
(`tendsto_rowLaw_single`).

The proof compares `λ`, the insertion shape of a word of `n` independent geometric letters, with
the letter counts, which are multinomial. The difference is `O(log n)` in mean.

Archimedean step: T3 tendsto_rowLaw

Reference: V. Féray, P.-L. Méliot, *Asymptotics of q-Plancherel measures*, arXiv 1001.2180v2.
-/

set_option autoImplicit false

open Finset Filter Topology MeasureTheory ProbabilityTheory QOU.Mathlib

namespace QOU.QPlancherelProcess

/-- The law of `∑ᵢ tᵢ (λᵢ - n pᵢ) / √n` under the q-Plancherel measure. -/
noncomputable def rowLawMeasure (q : ℝ) (k : ℕ) (t : ℕ → ℝ) (n : ℕ) : Measure ℝ :=
  ∑ μ : Level n, ENNReal.ofReal (qPlancherel q μ.1) • Measure.dirac (rowDev q k t μ / √n)

theorem isProbabilityMeasure_rowLawMeasure {q : ℝ} (h0 : 0 < q) (k : ℕ) (t : ℕ → ℝ) (n : ℕ) :
    IsProbabilityMeasure (rowLawMeasure q k t n) := by
  constructor
  simp only [rowLawMeasure, Measure.finset_sum_apply, Measure.smul_apply, measure_univ,
    smul_eq_mul, mul_one]
  rw [← ENNReal.ofReal_sum_of_nonneg fun μ _ => qPlancherel_nonneg h0 μ, sum_qPlancherel h0,
    ENNReal.ofReal_one]

/-- The law of `∑ᵢ tᵢ (λᵢ - n pᵢ) / √n`, as a probability measure. -/
noncomputable def rowLaw {q : ℝ} (h0 : 0 < q) (k : ℕ) (t : ℕ → ℝ) (n : ℕ) :
    ProbabilityMeasure ℝ :=
  ⟨rowLawMeasure q k t n, isProbabilityMeasure_rowLawMeasure h0 k t n⟩

theorem charFun_rowLawMeasure {q : ℝ} (h0 : 0 < q) (k : ℕ) (t : ℕ → ℝ) (n : ℕ) (s : ℝ) :
    charFun (rowLawMeasure q k t n) s = ∑ μ : Level n, qPlancherel q μ.1 •
      Complex.exp ((rowDev q k (fun i => s * t i) μ / √n : ℝ) * Complex.I) := by
  rw [charFun_apply_real, rowLawMeasure, integral_finset_sum_measure fun μ _ =>
    (integrable_dirac (by finiteness)).smul_measure ENNReal.ofReal_ne_top]
  refine sum_congr rfl fun μ _ => ?_
  rw [integral_smul_measure, integral_dirac, ENNReal.toReal_ofReal (qPlancherel_nonneg h0 μ)]
  have e : rowDev q k (fun i => s * t i) μ = s * rowDev q k t μ := by
    rw [rowDev, rowDev, mul_sum]
    exact sum_congr rfl fun i _ => by ring
  rw [e, mul_div_assoc, Complex.ofReal_mul]

/-- **Central limit theorem for the q-Plancherel measure.** -/
-- Ref: [feray-meliot2012] §4
theorem tendsto_rowLaw {q : ℝ} (h0 : 0 < q) (h1 : q < 1) (k : ℕ) (t : ℕ → ℝ) :
    Tendsto (rowLaw h0 k t) atTop
      (𝓝 ⟨gaussianReal 0 (rowVar q k t).toNNReal, inferInstance⟩) := by
  refine ProbabilityMeasure.tendsto_of_tendsto_charFun fun s => ?_
  simp only [rowLaw, ProbabilityMeasure.coe_mk, charFun_rowLawMeasure h0]
  refine (tendsto_mean_exp_rowDev h0 h1 k fun i => s * t i).trans (le_of_eq ?_)
  have e : rowVar q k (fun i => s * t i) = s ^ 2 * rowVar q k t := by
    have e1 : ∑ i ∈ range k, letterWeight q i * (s * t i) =
        s * ∑ i ∈ range k, letterWeight q i * t i := by
      rw [mul_sum]; exact sum_congr rfl fun i _ => by ring
    have e2 : ∑ i ∈ range k, letterWeight q i * (s * t i) ^ 2 =
        s ^ 2 * ∑ i ∈ range k, letterWeight q i * t i ^ 2 := by
      rw [mul_sum]; exact sum_congr rfl fun i _ => by ring
    rw [rowVar, rowVar, e1, e2]
    ring
  have hv : ((rowVar q k t).toNNReal : ℂ) = (rowVar q k t : ℂ) := by
    exact_mod_cast congrArg Complex.ofReal (Real.coe_toNNReal _ (rowVar_nonneg h0 h1 k t))
  rw [charFun_gaussianReal, hv, e]
  congr 2
  push_cast
  ring

/-- **One row**: `(λᵢ - n pᵢ) / √n` converges in law to the centred Gaussian law of variance
`pᵢ (1 - pᵢ)`, `pᵢ = (1 - q) qⁱ`. -/
-- Ref: [feray-meliot2012] §4
theorem tendsto_rowLaw_single {q : ℝ} (h0 : 0 < q) (h1 : q < 1) (i : ℕ) :
    Tendsto (rowLaw h0 (i + 1) fun j => if j = i then 1 else 0) atTop
      (𝓝 ⟨gaussianReal 0 ((1 - q) * q ^ i * (1 - (1 - q) * q ^ i)).toNNReal, inferInstance⟩) := by
  have h := tendsto_rowLaw h0 h1 (i + 1) fun j => if j = i then 1 else 0
  have e : rowVar q (i + 1) (fun j => if j = i then 1 else 0) =
      (1 - q) * q ^ i * (1 - (1 - q) * q ^ i) := by
    simp [rowVar, letterWeight]
    ring
  rwa [e] at h

/-- The variable in `tendsto_rowLaw_single` is `λᵢ - n pᵢ`. -/
theorem rowDev_single (q : ℝ) (i : ℕ) {n : ℕ} (μ : Level n) :
    rowDev q (i + 1) (fun j => if j = i then 1 else 0) μ =
      (μ.1.rowLen i : ℝ) - n * ((1 - q) * q ^ i) := by
  simp [rowDev, letterWeight]

end QOU.QPlancherelProcess
