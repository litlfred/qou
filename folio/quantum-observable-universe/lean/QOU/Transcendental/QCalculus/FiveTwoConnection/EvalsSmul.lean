import QOU.Transcendental.MathlibExt.ConvergentSeries.EvalsMonomial
import QOU.Transcendental.MathlibExt.ConvergentSeries.EvalsMul
import QOU.Transcendental.MathlibExt.ConvergentSeries.EvalsAdd

/-!
# The value of a multiple of a power series

One step of the chain in `FiveTwoConnection.lean`.

Archimedean step: T3 evals_smul
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoConnection

open Complex Set Filter Topology
open ConvergentSeries

/-- A linear combination of two power series. -/
theorem evals_smul {ρ M N : ℝ} {κ v w : ℂ} {p q : PowerSeries ℂ} (hρ : 0 ≤ ρ) (hκ : ‖κ‖ ≤ ρ) (hp : Evals ρ κ p M v)
    (hq : Evals ρ κ q N w) (c d : ℂ) :
    Evals ρ κ (PowerSeries.C c * p + PowerSeries.C d * q) (‖c‖ * M + ‖d‖ * N) (c * v + d * w) := by
  have m := evals_monomial ρ κ c 0
  have m' := evals_monomial ρ κ d 0
  simp only [pow_zero, mul_one] at m m'
  exact evals_add hρ (evals_mul hρ hκ m hp) (evals_mul hρ hκ m' hq)

end QOU.QCalculus.FiveTwoConnection
