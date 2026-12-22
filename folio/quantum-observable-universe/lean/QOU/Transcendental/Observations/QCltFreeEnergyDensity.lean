import QOU.Transcendental.Observations.QCltFreeEnergyDensity.TermLe
import QOU.Transcendental.Observations.QCltCumulantSeries
import QOU.Transcendental.Observations.QCltMarkovSpectralMeasure
import QOU.Transcendental.Observations.QCltMarkovSpectralMeasure.LevelOneLawIffJones
import QOU.Observations.QCltMarkovTreeGraph
import Mathlib.Analysis.Normed.Group.Tannery

/-!
# From affine truncated cumulants to the log of `τ_n(e^{tS_n})`, and its density in `n`

Bean `qou-4r7y`: *"truncated cumulant sums are affine (`kap_affine_sharp`); the passage to
the full log of the transfer-matrix sum is open."* This file closes that passage for a real
Markov tower `T : MarkovTower δ ε` and `S_n = Σ_i (e_i − ε)`, on the explicit disc
`|t| < ρ(δ, ε) := 1/(24 e A)`, `A = AB δ ε` (the tree-graph constant). The radius does not
depend on `n`.

The analytic identity on the disc is not new here: it is `QCltEsseenCharFun.complexMGF_eq_exp_ser`
(read on the real axis in `QCltCumulantSeries.hasSum_cc_cgf`). What this file adds is the
specialisation to `lawS` and the limit in `n`.

## Results

* `hasSum_kap_cgf_lawS`: under the spectral hypotheses `hann`, `hpos` of
  `QCltMarkovSpectralMeasure` at level `n`, for `|t| < ρ`
  `Σ_r κ_r(S_n) t^r / r! = log ∫ e^{tx} d(lawS_n)`, the log of `τ_n(e^{tS_n})`
  (`lawS_n` has moments `τ_n(S_n^k)`). Every cumulant is a Markov-trace cumulant `kap`.
* `tendsto_density_series`: **no law needed.** For `|t| < ρ`,
  `(1/n) Σ_r κ_r(S_n) t^r / r!  →  Σ_r c_r t^r / r!`  as `n → ∞`,
  where `c_r` is the slope of the affine law `κ_r(S_n) = n c_r + d_r` (`kap_affine`).
  The proof is Tannery's theorem (dominated convergence for series): each `κ_r(S_n)/n`
  is eventually `c_r + d_r/n`, and the tree-graph bound `|κ_r(S_n)|/n ≤ r^{r−2} 24^{r−1} A^r`
  dominates uniformly in `n` by a geometric series.
* `tendsto_cgf_div_lawS`: if the spectral hypotheses hold at every level, then
  `(1/n) log τ_n(e^{tS_n}) → Σ_r c_r t^r / r!` for `|t| < ρ`: the log of the trace of
  `e^{tS_n}` has a density in `n`, and that density is the slope series. With `t = −β` this
  is the free-energy density of `exp(−β S_n)`.

## What is NOT proved

* Nothing about `|t| ≥ ρ`. The radius `1/(24 e A)` is what the tree-graph bound gives; it
  is not claimed to be sharp, and no phase transition or its absence is claimed beyond it.
* No closed form of the slope series `Σ c_r t^r / r!` (the top-window slopes are the
  tangent-number conjecture C1 of bean `qou-qc3e`, part (D) open).
* `hann`/`hpos` at every level are hypotheses here, exactly as in `QCltMarkovSpectralMeasure`;
  `QCltMarkovJonesFaithful` discharges them for `δ = q + q⁻¹ ≥ 2`, `ε = 1/δ`, but that
  specialisation is not wired in this file.

No `sorry`, no axiom, no empirical input.

This file is split into a chain under `QCltFreeEnergyDensity/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; the steps after it import it, so import the chain end for the whole file.
Names and namespaces are unchanged.

-/

namespace QOU.Transcendental.Observations.QCltFreeEnergyDensity
open MeasureTheory ProbabilityTheory Real Filter Topology Polynomial
open scoped Nat
open QOU.Transcendental.Observations.QCltCumulantSeries QOU.Observations.QCltEsseenCharFun
open QOU.Observations.QCltMarkovSpectralMeasure QOU.Observations.QCltBerryEsseenCited
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.Observations.QCltMarkovSecondMoment QOU.Observations.QCltMarkovCumulantsGeneral
open QOU.Observations.QCltMarkovCumulantsAllOrders QOU.Observations.QCltMarkovCumulantBound
open QOU.Observations.QCltMarkovTreeGraph
variable {δ ε : ℝ} (T : MarkovTower δ ε)

theorem AB_pos : 0 < AB δ ε := lt_of_lt_of_le one_pos one_le_AB

theorem kap_eq_slope (r n : ℕ) (hn : r ≤ n + 1) :
    kap (mom T n) r = n * slope T r + offset T r :=
  (kap_affine T r).choose_spec.choose_spec n hn

theorem abs_term_le (n : ℕ) (hn : 1 ≤ n) (t : ℝ) (r : ℕ) :
    |kap (mom T n) r * t ^ r / (r ! : ℝ) / n| ≤ dom δ ε t r := by
  have hfac : (0 : ℝ) < r ! := by exact_mod_cast Nat.factorial_pos r
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  unfold dom
  split_ifs with hr
  · rw [abs_div, abs_div, abs_mul, abs_pow, abs_of_pos hfac, abs_of_pos hn',
      div_div, div_le_div_iff₀ (by positivity) hfac]
    have hb := abs_kap_mom_le_fmn T n r hr
    have hb' : |kap (mom T n) r| * |t| ^ r ≤
        n * (r : ℝ) ^ (r - 2) * (2 * 12) ^ (r - 1) * AB δ ε ^ r * |t| ^ r :=
      mul_le_mul_of_nonneg_right hb (by positivity)
    nlinarith [hb', hfac]
  · have hr' : r = 0 ∨ r = 1 := by omega
    rcases hr' with rfl | rfl
    · simp [kap_zero]
    · simp [kap_one, mom_one]
end QOU.Transcendental.Observations.QCltFreeEnergyDensity
