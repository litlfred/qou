import Mathlib.Analysis.Calculus.LocalExtr.Basic
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Polynomial
import Mathlib.Algebra.Polynomial.Div

/-!
# Positivity, not bar symmetry, gives the second-order error (N64, #14178, T9–T11)

A kinetic generator built from a Jucys–Murphy element `J` is `f(J)`, `f` a real Laurent
polynomial with `f(1) = 0`; on a box of content `c` its rate is `f(q^{2c})`. Clearing
denominators gives a polynomial `g`. The error-order clause of N64 asks that `g` vanish to
second order at `1` (no `O(a)` term under the N65 Reading `q = e^{a/ξ}`).

* `sq_dvd_of_nonneg` (T9): if the rate is nonnegative on `z > 0` (every content, every real
  `q > 0`: a contractive heat semigroup) and vanishes at the vacuum, then `(X − 1)² ∣ g`.
* `unsym_example` (T10): `(z − 1)²`, the rate of `(J − 1)²`, is nonnegative, vanishes at `1`,
  and is not bar-symmetric. So bar symmetry is sufficient for the error order but not forced by
  positivity, and not needed for it.
* `deriv_eq_zero_of_bar_invariant` (T11): a rate invariant under `z ↦ z⁻¹` has zero derivative
  at `1`. Bar symmetry is the reflection route to the same conclusion.

Archimedean (ordered reals) by necessity: positivity is an order statement. No measured value
enters. Preregistration: `computations/probes/n64_long_wavelength/PREREGISTRATION-3.md`.
-/

namespace QOU.Units.HeckeKineticPositivity

open Polynomial

/-- **T9.** A polynomial rate that is nonnegative on `z > 0` and vanishes at `1` vanishes there
to second order. -/
theorem sq_dvd_of_nonneg (g : ℝ[X]) (hpos : ∀ z : ℝ, 0 < z → 0 ≤ g.eval z)
    (h1 : g.eval 1 = 0) : (X - C 1) ^ 2 ∣ g := by
  have hmin : IsLocalMin (fun z => g.eval z) 1 := by
    filter_upwards [Ioi_mem_nhds (by norm_num : (0 : ℝ) < 1)] with z hz
    rw [h1]; exact hpos z hz
  have hd : g.derivative.eval 1 = 0 := hmin.hasDerivAt_eq_zero (g.hasDerivAt 1)
  obtain ⟨h, rfl⟩ := dvd_iff_isRoot.mpr h1
  have hh : h.IsRoot 1 := by
    simpa [derivative_mul] using hd
  obtain ⟨k, rfl⟩ := dvd_iff_isRoot.mpr hh
  exact ⟨k, by ring⟩

/-- **T10.** The rate of `(J − 1)²` is nonnegative and vanishes at the vacuum, but is not
bar-symmetric. -/
theorem unsym_example :
    (∀ z : ℝ, 0 < z → 0 ≤ (z - 1) ^ 2) ∧ ((1 : ℝ) - 1) ^ 2 = 0 ∧
      ((2 : ℝ) - 1) ^ 2 ≠ ((2 : ℝ)⁻¹ - 1) ^ 2 :=
  ⟨fun z _ => sq_nonneg _, by norm_num, by norm_num⟩

/-- **T11.** A rate invariant under the bar reflection `z ↦ z⁻¹` has zero first derivative at
the vacuum. -/
theorem deriv_eq_zero_of_bar_invariant (f : ℝ → ℝ) (f' : ℝ) (hf : HasDerivAt f f' 1)
    (hbar : ∀ z : ℝ, 0 < z → f z⁻¹ = f z) : f' = 0 := by
  have hinv : HasDerivAt (fun z : ℝ => z⁻¹) (-1) 1 := by
    simpa using hasDerivAt_inv (one_ne_zero : (1 : ℝ) ≠ 0)
  have hf' : HasDerivAt f f' ((fun z : ℝ => z⁻¹) 1) := by simpa using hf
  have hcomp : HasDerivAt (fun z => f z⁻¹) (f' * -1) 1 := hf'.comp 1 hinv
  have heq : (fun z => f z⁻¹) =ᶠ[nhds 1] f := by
    filter_upwards [Ioi_mem_nhds (by norm_num : (0 : ℝ) < 1)] with z hz
    exact hbar z hz
  have := (hcomp.congr_of_eventuallyEq heq.symm).unique hf
  linarith

end QOU.Units.HeckeKineticPositivity
