import QOU.Nuclear.NucleusFlavourTerm
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# The `A`-nucleon flavour term with `ℓ = Real.log` (archimedean)

Behind the transcendental boundary (bean `qou-dk7p`): the generic results of
`QOU.Nuclear.NucleusFlavourTerm` hold for any logarithm-like map; this module instantiates
`ℓ = Real.log`, so the nucleon cell is `δ = 2E₀·log q`, the `K`-weight cell of ruling A.

Per-theorem strangler (shard S1-nuclear): the β-step reading at `Real.log` is
`flavourMass_beta_step E₀ logLike_real_log hq W X hcell hn c c' h`, which gives
`flavourMass E₀ Real.log (tauNuc W c X) − flavourMass E₀ Real.log (tauNuc W c' X) = 2E₀·log q`.
The named copy `flavourMass_beta_step_log` is in the fsh-guts bin.

Archimedean step: T2 logLike_real_log
-/

namespace QOU.Nuclear.NucleusFlavourTerm

open Matrix

/-- `Real.log` is logarithm-like. -/
theorem logLike_real_log : LogLike (Real.log : ℝ → ℝ) :=
  fun _ _ hx hy => Real.log_mul hx hy

end QOU.Nuclear.NucleusFlavourTerm
