import QOU.Transcendental.Observations.QCltEsseenKolmogorov
import QOU.Transcendental.Observations.QCltMarkovJonesFaithfulReal
import QOU.Transcendental.Observations.QCltMarkovJonesRoot
import QOU.Transcendental.Observations.QCltMarkovJonesRoot.WSNonnegRoot

/-!
# Berry–Esseen-type bounds for the Temperley–Lieb generator sum, without `FMNCorollary30`

`QCltEsseenKolmogorov.kolmogorov_atomic` applied to the finitely supported laws of `S_n`.
Every theorem here is a counterpart of one that takes the cited `hFMN : FMNCorollary30`; the
bound `kolBound δ ε n = 59·((24eA)³/(12 v^{3/2} √n))^{1/3}`, `A = AB δ ε`, `v = δε − ε²`,
replaces `76.36·A³/(√(v/12))³·√(12/n)`, and is `O(n^{−1/6})`.

* `kolmogorov_of_moments_atomic`: any law `Σ_λ w_λ δ_λ` with moments `τ_n(S_n^k)`
  (counterpart of `QCltMarkovJonesPositivity.kolmogorov_of_moments`).
* `jones_kolmogorov_proved`: `δ = q + q⁻¹`, `q > 0` (counterpart of `jones_kolmogorov`).
* **`lawS_kolmogorov_proved`**: `lawS T n Λ` itself, `δ = q + q⁻¹` (counterpart of
  `QCltMarkovJonesFaithful.lawS_kolmogorov_unconditional`).
* `kolmogorov_graph_proved`, **`jones_kolmogorov_root_proved`**: `δ = 2cos(π/k)`, `k ≥ 4`
  (counterparts of `QCltMarkovJonesRoot.kolmogorov_graph`, `jones_kolmogorov_root`).

The `n^{−1/2}` versions (`*_sharp`, bound `kolBoundSharp`) are in `QCltEsseenSharpMarkov`.

No `sorry`, no axiom, no empirical input.

-- Ref: [jones1983] https://doi.org/10.1007/BF01389127

Archimedean step: T3 `kolmogorov_of_moments_atomic`. The remaining 4 statement(s) of this file are one per module in the `QCltEsseenMarkov/` chain; import `QOU.Transcendental.Observations.QCltEsseenMarkov.JonesKolmogorovRootProved` for all of them.

-/

namespace QOU.Observations.QCltEsseenMarkov

open Polynomial MeasureTheory ProbabilityTheory Real Set
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.Observations.QCltBerryEsseenCited QOU.Observations.QCltMarkovSpectralMeasure
open QOU.Observations.QCltMarkovCumulantsGeneral QOU.Observations.QCltMarkovCumulantBound
open QOU.Observations.QCltMarkovTreeBound QOU.Observations.QCltMarkovTreeGraph
open QOU.Observations.QCltEsseenCharFun QOU.Observations.QCltEsseenKolmogorov
open QOU.Observations.QCltMarkovSecondMoment

/-- The proved Kolmogorov bound for the Markov-trace law at level `n`:
`59 · ((24eA)³ / (12 v^{3/2} √n))^{1/3}`, `A = AB δ ε`, `v = δε − ε²`. It is
`59·24e·A/(12^{1/3} √v) · n^{−1/6}`. -/
noncomputable def kolBound (δ ε : ℝ) (n : ℕ) : ℝ :=
  59 * ((24 * Real.exp 1 * AB δ ε) ^ 3 / (12 * √(δ * ε - ε ^ 2) ^ 3 * √(n : ℝ)))
    ^ (1 / 3 : ℝ)

/-- **Berry–Esseen-type bound from the moments alone, proved.** Any finitely supported law
`Σ_λ w_λ δ_λ` (`w ≥ 0`) whose moments are `τ_n(S_n^k)` satisfies
`|ℙ[X ≤ a√(nv)] − Φ(a)| ≤ kolBound δ ε n` for `n ≥ 1`, `v = δε − ε² > 0`. No cited
hypothesis: this replaces `QCltMarkovJonesPositivity.kolmogorov_of_moments` (at a weaker,
`n^{−1/6}`, rate). -/
theorem kolmogorov_of_moments_atomic {δ ε : ℝ} (T : MarkovTower δ ε) {n : ℕ} {Λ : Finset ℝ}
    {w : ℝ → ℝ} (hw : ∀ l ∈ Λ, 0 ≤ w l) (hmom : ∀ k : ℕ, ∫ x, x ^ k ∂(atomic Λ w) = mom T n k)
    (hn : 1 ≤ n) (hv : 0 < δ * ε - ε ^ 2) (a : ℝ) :
    |(atomic Λ w).real (Iic (a * √(n * (δ * ε - ε ^ 2)))) - (gaussianReal 0 1).real (Iic a)|
      ≤ kolBound δ ε n := by
  have h1 : ∑ l ∈ Λ, w l = 1 := by
    have := hmom 0
    simp only [pow_zero] at this
    rw [integral_atomic Λ w hw, mom_zero] at this
    simpa using this
  haveI := isProbabilityMeasure_atomic hw h1
  have hN : (0 : ℝ) < n := by exact_mod_cast hn
  have hA : 0 < AB δ ε := lt_of_lt_of_le one_pos one_le_AB
  have hexp : ∀ t : ℝ, Integrable (fun x => Real.exp (t * x)) (atomic Λ w) :=
    fun t => integrable_atomic Λ w _
  have hmean : ∫ x, x ∂(atomic Λ w) = 0 := by
    have := hmom 1
    simp only [pow_one] at this
    rw [this, mom_one]
  have hvar : variance id (atomic Λ w) = n * (δ * ε - ε ^ 2) := by
    rw [variance_eq_integral measurable_id.aemeasurable]
    simp only [id]
    rw [hmean]
    simp only [sub_zero]
    rw [hmom 2, mom_two]
  have hcum : UniformCumulantBound (atomic Λ w) n 12 (AB δ ε) := by
    intro r hr
    rw [cumulant_eq_kap _ hexp r, show (fun k => ∫ x, x ^ k ∂(atomic Λ w)) = mom T n from
      funext hmom]
    exact abs_kap_mom_le_fmn_of_treeGraphBound T (treeGraphBound T) n r hr
  have key := kolmogorov_atomic hw h1 hN (by norm_num) hA hmean (by rw [hvar]; positivity)
    hcum a
  rw [hvar] at key
  refine key.trans (le_of_eq ?_)
  rw [kolBound]
  congr 2
  rw [C0, hvar, Real.sqrt_mul hN.le]
  have hsN := Real.sq_sqrt hN.le
  have hsN0 := Real.sqrt_pos.2 hN
  have hsv0 := Real.sqrt_pos.2 hv
  field_simp
  rw [hsN]
  ring


end QOU.Observations.QCltEsseenMarkov
