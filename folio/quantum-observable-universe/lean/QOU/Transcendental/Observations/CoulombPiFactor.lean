import Mathlib.Analysis.Real.Pi.Irrational
import Mathlib.Algebra.Polynomial.Eval.Defs

/-!
# The factor `π` in the Coulomb coefficient and in the per-loop measure

The vacuum ring with symbolic loop value `δ` is `ℤ[δ]`, and an element of its fraction field is a quotient
`p(δ)/g(δ)`.  At a rational value of `δ` where `g` does not vanish its value is rational.

1. `ratio_ne_rat_div_pi`: so no such quotient equals a non-zero rational multiple of `1/π`.
2. `perLoop_not_vacuum`: in particular the per-loop measure `1/(8π)` is not an element of `ℚ(δ)`.
3. `coulomb_needs_pi`: the massless Green function of a charge at rest has leading coefficient
   `ρ/(4π)` when the squared charge over the field stiffness is `ρ` (`StaticStarGreen`).  If `ρ` and `ħc`
   are in `ℚ(δ)`, this coefficient is not `ħc` divided by a non-zero element `N` of `ℚ(δ)`.  So the
   squared charge has to contain the factor `4π` (`charge_with_pi`).

These are statements about identities in `δ`.  No measured value enters.  Bean qou-okca, qou-rgiz.

Archimedean step: T3 ratio_ne_rat_div_pi
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombPiFactor

open Polynomial Real

/-- The real value at `x` of the quotient `p/g` of integer polynomials. -/
noncomputable def ratio (p g : ℤ[X]) (x : ℚ) : ℝ := (aeval x p : ℚ) / (aeval x g : ℚ)

theorem ratio_ne_rat_div_pi (p g : ℤ[X]) (x r : ℚ) (hr : r ≠ 0) : ratio p g x ≠ r / π := by
  intro h
  have hπ := pi_ne_zero
  have hr' : (r : ℝ) ≠ 0 := by exact_mod_cast hr
  refine irrational_pi ⟨r / (aeval x p / aeval x g), ?_⟩
  rw [ratio] at h
  push_cast
  rw [h]; field_simp

/-- **The per-loop measure `1/(8π)` is not in `ℚ(δ)`.** -/
theorem perLoop_not_vacuum (p g : ℤ[X]) (x : ℚ) : ratio p g x ≠ 1 / (8 * π) := by
  have := ratio_ne_rat_div_pi p g x (1 / 8) (by norm_num)
  intro h; apply this; rw [h]; push_cast; field_simp

/-- **A squared charge in `ℚ(δ)` does not give the Coulomb scale.**  With `ρ`, `h`, `N` the values at a
rational `δ` of elements of `ℚ(δ)`, and `ρ ≠ 0`, `N ≠ 0`, the coefficient `ρ/(4π)` is not `h/N`. -/
theorem coulomb_needs_pi (ρ h N : ℚ) (hρ : ρ ≠ 0) : (ρ : ℝ) / (4 * π) ≠ h / N := by
  intro e
  refine irrational_pi ⟨ρ / (4 * (h / N)), ?_⟩
  have hρ' : (ρ : ℝ) ≠ 0 := by exact_mod_cast hρ
  have hπ := pi_ne_zero
  push_cast
  rw [← e]; field_simp

/-- **With the factor `4π` in the squared charge the scale can hold:** `4π h/N` over `4π` is `h/N`. -/
theorem charge_with_pi (h N : ℝ) : 4 * π * (h / N) / (4 * π) = h / N := by
  have hπ := pi_ne_zero
  field_simp

end QOU.Transcendental.Observations.CoulombPiFactor
