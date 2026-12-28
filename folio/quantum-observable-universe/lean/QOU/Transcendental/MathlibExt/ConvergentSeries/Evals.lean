import QOU.Transcendental.MathlibExt.ConvergentSeries.Conv

/-!
# Values of power series, with a bound for the sum of the absolute values

Archimedean step: none.
-/

set_option autoImplicit false

namespace ConvergentSeries

open PowerSeries

/-- The power series `p` converges absolutely for `|κ| ≤ ρ`, with `∑ |pₙ| ρⁿ ≤ M`, and its value at `κ` is `v`. -/
def Evals (ρ : ℝ) (κ : ℂ) (p : ℂ⟦X⟧) (M : ℝ) (v : ℂ) : Prop :=
  (∃ S ≤ M, HasSum (fun n => ‖coeff n p‖ * ρ ^ n) S) ∧ HasSum (fun n => coeff n p * κ ^ n) v

end ConvergentSeries
