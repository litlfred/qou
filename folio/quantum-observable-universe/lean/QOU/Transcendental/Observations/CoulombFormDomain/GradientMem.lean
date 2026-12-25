import QOU.Transcendental.Observations.CoulombFormDomain.GradPairSnd

/-!
# CoulombFormDomain: `gradient_mem`

One archimedean statement of `QOU.Transcendental.Observations.CoulombFormDomain`.

Archimedean step: T3 gradient_mem
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombFormDomain

open MeasureTheory Set Polynomial Filter InnerProductSpace
open QOU.Observations.CoulombRadialLadder QOU.Observations.CoulombFormAlgebra
open QOU.Transcendental.Observations.CoulombRadialIntegralReal

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable {ℓ : ℕ} {β κ : ℝ}

/-- **Gradients of S states are in the form space** (`ℓ = 0` here is orbital number `1`): the
functions `r^{ν−1} e^{−pr} P` belong to the form space of `ν = ℓ + 2`. -/
theorem gradient_mem {p : ℝ} (hp : 0 < p) (P : ℝ[X]) :
    gradPair ℓ β κ hp P ∈ formSpace (ℓ + 1) β κ := by
  intro q hq Q
  rw [gradPair_fst, gradPair_snd, inner_smul_right]
  congr 1
  refine parts hp hq _ _ _ _ ?_ (by simp [pow_succ, mul_assoc, mul_coeff_zero])
  simp only [dualPoly, lowPoly, derivative_mul, derivative_X_pow, C_add, C_sub, C_mul, C_1,
    Nat.add_sub_cancel, Nat.cast_add, Nat.cast_one, map_natCast, map_ofNat]
  ring

end QOU.Transcendental.Observations.CoulombFormDomain
