import QOU.Transcendental.Zeta.HasseConvergence.DifferentiableHasse
import QOU.Transcendental.Zeta.HasseConvergence
import QOU.Core.NewtonDifference
import QOU.Transcendental.Core.EulerTransform
import QOU.Transcendental.Zeta.SondowBound
import QOU.Transcendental.Core.HasseControl
import MathlibExt.HasseNewtonZeta
import QOU.Transcendental.Zeta.HasseNegativeIntegers
import Mathlib.NumberTheory.LSeries.MellinEqDirichlet
import Mathlib.NumberTheory.LSeries.HurwitzZetaValues
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Analysis.Complex.LocallyUniformLimit
import Mathlib.Analysis.Normed.Module.Connected
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# `HasseConvergence`, step 9 of 9: `hasseZetaIdentity`

Split from `QOU.Transcendental.Zeta.HasseConvergence` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `HasseConvergence.lean`, which holds step 1.

Archimedean step: T2 hasseZetaIdentity
-/

namespace QOU.Transcendental.Zeta.HasseConvergence
open Finset MeasureTheory Set Filter

/-- **Hasse (1930), Sondow (1994)**: for every `s ≠ 1`,
`Σ_n 2^{−n−1} Σ_{k ≤ n} (−1)^k C(n,k) (k+1)^{−s} = (1 − 2^{1−s}) ζ(s)`. Both sides are
holomorphic on `ℂ \ {1}`, which is connected, and they agree for `Re s > 1`. -/
theorem hasseZetaIdentity : HasseZetaIdentity := by
  intro s hs
  have hU : IsPreconnected ({1}ᶜ : Set ℂ) :=
    (isConnected_compl_singleton_of_one_lt_rank (by simp) _).isPreconnected
  have hopen : IsOpen ({1}ᶜ : Set ℂ) := isOpen_compl_singleton
  have hf : AnalyticOnNhd ℂ (fun s => ∑' n : ℕ, (1 / 2 : ℂ) ^ (n + 1) * delta n s) {1}ᶜ :=
    differentiable_hasse.differentiableOn.analyticOnNhd hopen
  have hg : AnalyticOnNhd ℂ (fun s => (1 - 2 ^ (1 - s)) * riemannZeta s) {1}ᶜ := by
    refine DifferentiableOn.analyticOnNhd (fun z hz => ?_) hopen
    exact ((differentiableAt_const _).sub ((differentiableAt_const _).sub
      differentiableAt_id |>.const_cpow (Or.inl two_ne_zero))).mul
      (differentiableAt_riemannZeta hz) |>.differentiableWithinAt
  have hev : (fun s => ∑' n : ℕ, (1 / 2 : ℂ) ^ (n + 1) * delta n s) =ᶠ[nhds (2 : ℂ)]
      fun s => (1 - 2 ^ (1 - s)) * riemannZeta s := by
    have : {s : ℂ | 1 < s.re} ∈ nhds (2 : ℂ) :=
      (isOpen_lt continuous_const Complex.continuous_re).mem_nhds (by norm_num)
    filter_upwards [this] with z hz using (hasSum_hasse_zeta hz).tsum_eq
  have := hf.eqOn_of_preconnected_of_eventuallyEq hg hU (by norm_num) hev hs
  beta_reduce at this
  rw [← this]
  exact (hasseConvergesEverywhere s).hasSum

end QOU.Transcendental.Zeta.HasseConvergence
