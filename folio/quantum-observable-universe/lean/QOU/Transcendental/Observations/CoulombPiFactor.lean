import Mathlib.Analysis.Real.Pi.Irrational
import Mathlib.Algebra.Polynomial.Eval.Defs

/-!
# The factor `π` in the Coulomb coefficient and in the per-loop measure

The vacuum ring with symbolic loop value `δ` is `ℤ[δ]`, and an element of its fraction field is a quotient
`p(δ)/g(δ)`.  At a rational value of `δ` its value is rational, so it is never a non-zero rational multiple
of `1/π` (`rat_div_pi_not_vacuum`).  Two readings:

1. `a = 1/8`: the per-loop measure `1/(8π)` is not an element of `ℚ(δ)`.
2. `a = ρ/4`: the massless Green function of a charge at rest has leading coefficient `ρ/(4π)` when the
   squared charge over the field stiffness is `ρ` (`StaticStarGreen`).  If `ρ ≠ 0` and `ħc` are in `ℚ(δ)`,
   this coefficient is not `ħc` divided by an element of `ℚ(δ)`.  So the squared charge has to contain `4π`.

These are statements about identities in `δ`.  No measured value enters.  Bean qou-okca, qou-rgiz.

Archimedean step: T3 rat_div_pi_not_vacuum
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombPiFactor

open Polynomial Real

/-- The real value at `x` of the quotient `p/g` of integer polynomials. -/
noncomputable def ratio (p g : ℤ[X]) (x : ℚ) : ℝ := (aeval x p : ℚ) / (aeval x g : ℚ)

/-- **A non-zero rational multiple of `1/π` is not in `ℚ(δ)`.** -/
theorem rat_div_pi_not_vacuum (p g : ℤ[X]) (x a : ℚ) (ha : a ≠ 0) : ratio p g x ≠ a / π := by
  intro h
  have hπ := pi_ne_zero
  have ha' : (a : ℝ) ≠ 0 := by exact_mod_cast ha
  refine irrational_pi ⟨a / (aeval x p / aeval x g), ?_⟩
  rw [ratio] at h
  push_cast
  rw [h]; field_simp

end QOU.Transcendental.Observations.CoulombPiFactor
