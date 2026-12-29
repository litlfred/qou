import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Series.EvExistsNe

/-!
# Convergence of the theta constants: `exp_sgn`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `exp_sgn`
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

/-- The theta constant of genus 4 with characteristics `e`, `h` at the period matrix `τP`. -/
def thetaP (e h : Fin 4 → ℤ) (τ : ℂ) : ℂ :=
  ∑' n : Fin 4 → ℤ, cexp (π * I * ∑ i, ∑ j, (n i + e i / 2) * (τ * polT i j) * (n j + e j / 2) +
    π * I * ∑ i, h i * n i)

/-- The theta constant of one variable with characteristics `ε`, `δ`. -/
def theta (ε δ : ℤ) (τ : ℂ) : ℂ :=
  ∑' n : ℤ, cexp (π * I * (n + ε / 2) ^ 2 * τ + π * I * (δ * n))

theorem exp_sgn (k : ℤ) : cexp (π * I * k) = sgn k := by
  rw [mul_comm, Complex.exp_int_mul, Complex.exp_pi_mul_I, sgn]
  rcases Int.emod_two_eq_zero_or_one k with h | h
  · rw [if_pos h, (Int.even_iff.2 h).neg_one_zpow]; norm_num
  · rw [if_neg (by omega), (Int.odd_iff.2 h).neg_one_zpow]; norm_num

end

end MathlibExt.BringSchottkyZeros
