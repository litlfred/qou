import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Series.ThetaPEq

/-!
# Convergence of the theta constants: `theta_eq`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `theta_eq`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology PowerSeries BringSiegelFixedLine BringSchottkyRelation
  MathlibExt.BringSchottkyCoefficients
open MathlibExt.SingularModuli
open scoped Real

namespace MathlibExt.BringSchottkyZeros

noncomputable section

variable {f g : PowerSeries ℤ} {F G : ℂ → ℂ}

theorem theta_eq (ε δ : ℤ) {m : ℤ} (hm : 0 < m) (τ : ℂ) : theta ε δ (m * τ) =
    ∑' n : ℤ, (sgn (δ * n) : ℂ) * par 4 τ ^ (m * (2 * n + ε) ^ 2).toNat := by
  refine tsum_congr fun n => ?_
  have hq : 0 ≤ m * (2 * n + ε) ^ 2 := by positivity
  have e : (((m * (2 * n + ε) ^ 2).toNat : ℕ) : ℂ) = ((m * (2 * n + ε) ^ 2 : ℤ) : ℂ) := by
    exact_mod_cast congrArg (Int.cast : ℤ → ℂ) (Int.toNat_of_nonneg hq)
  rw [← exp_sgn, par, ← Complex.exp_nat_mul, ← Complex.exp_add, e]
  congr 1
  push_cast
  ring

end

end MathlibExt.BringSchottkyZeros
