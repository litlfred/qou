import Mathlib.Probability.Moments.MGFAnalytic
import Mathlib.Probability.Moments.ComplexMGF
import Mathlib.Analysis.Analytic.OfScalars
import QOU.Transcendental.Observations.QCltBerryEsseenCited

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The characteristic function of a law with uniform cumulant bounds

Let `μ` be a probability law on `ℝ` with `e^{tx}` integrable for every `t`, centred, with
`Var μ > 0`, satisfying the Féray–Méliot–Nikeghbali uniform cumulant bound
(`QCltBerryEsseenCited.UniformCumulantBound μ N D A`):
`|κ_r| ≤ N r^{r−2} (2D)^{r−1} A^r` for `r ≥ 2`.

* `eventually_hasSum_cgf`: near `0`, `cgf(t) = Σ (κ_n/n!) tⁿ` (Mathlib's
  `AnalyticAt.hasFPowerSeriesAt` applied to `analyticAt_cgf`).
* `abs_cc_le`: `|κ_n/n!| ≤ N/(2D)·(2eDA)ⁿ` for `n ≥ 2` (from `nⁿ/n! ≤ eⁿ`).
* `le_radius_ser`: the complex series `Σ (κ_n/n!) zⁿ` has radius `≥ 1/(2eDA)`.
* **`complexMGF_eq_exp_ser`**: `𝔼[e^{zX}] = exp(Σ (κ_n/n!) zⁿ)` on the whole disc
  `|z| < 1/(2eDA)`, by the identity theorem (both sides are analytic there and agree on a real
  neighbourhood of `0`).
* `complexMGF_eq_exp_quad`: for `|z| ≤ 1/(4eDA)`, `𝔼[e^{zX}] = exp(Var·z²/2 + R)` with
  `|R| ≤ (N/D)(2eDA|z|)³`.
* **`norm_charFun_sub_le`**: with `σ = √Var` and `C₀ = (N/D)(2eDA/σ)³`, for `|t| ≤ 1/(4C₀)`,
  `|φ_μ(t/σ) − e^{−t²/2}| ≤ C₀ |t|³ e^{−t²/4}`.

In FMN's normalisation `σ² = σ̃² N D` this is `C₀ = 8e³ A³ √D / (σ̃³ √N)`.

No `sorry`, no axiom, no empirical input.

-- Ref: [feray-meliot-nikeghbali2019] §4.1 (the cumulant hypothesis, `def:virtual`)

Archimedean step: T3 `eventually_hasSum_cgf`. The remaining 13 statement(s) of this file are one per module in the `QCltEsseenCharFun/` chain; import `QOU.Transcendental.Observations.QCltEsseenCharFun.NormCharFunSubLe` for all of them.

-/

namespace QOU.Observations.QCltEsseenCharFun

open MeasureTheory ProbabilityTheory Filter Topology
open QOU.Observations.QCltBerryEsseenCited

variable {μ : Measure ℝ}

/-- The `n`-th Taylor coefficient `κ_n / n!` of the cumulant generating function. -/
noncomputable def cc (μ : Measure ℝ) (n : ℕ) : ℝ := cumulant μ n / n.factorial

section Analytic

variable (hexp : ∀ t : ℝ, Integrable (fun x => Real.exp (t * x)) μ)
include hexp

theorem interior_integrableExpSet : interior (integrableExpSet id μ) = Set.univ := by
  have : integrableExpSet id μ = Set.univ := Set.eq_univ_of_forall fun t => hexp t
  rw [this, interior_univ]

theorem mem_interior (t : ℝ) : t ∈ interior (integrableExpSet id μ) := by
  rw [interior_integrableExpSet hexp]; trivial

/-- Near `0`, `cgf(t) = Σ κ_n tⁿ / n!`. -/
theorem eventually_hasSum_cgf :
    ∀ᶠ t in 𝓝 (0 : ℝ), HasSum (fun n => cc μ n * t ^ n) (cgf id μ t) := by
  have h := (analyticAt_cgf (mem_interior hexp 0)).hasFPowerSeriesAt
  filter_upwards [h.eventually_hasSum] with t ht
  simpa [FormalMultilinearSeries.ofScalars_apply_eq, cc, cumulant, mul_comm] using ht


end Analytic
end QOU.Observations.QCltEsseenCharFun
