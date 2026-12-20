import Mathlib.Analysis.Calculus.LocalExtr.Basic
import Mathlib.Analysis.Calculus.Deriv.Polynomial
import Mathlib.Algebra.Polynomial.Div

/-!
# Positivity, not bar symmetry, gives the second-order error (N64, #14178, T9)

A kinetic generator built from a Jucys–Murphy element `J` is `f(J)`, `f` a real Laurent
polynomial with `f(1) = 0`. On a box of content `c` its rate is `f(q^{2c})`, and clearing
denominators gives a polynomial `g`. The error-order clause of N64 asks that `g` vanish to
second order at `1`: no `O(a)` term under the N65 Reading `q = e^{a/ξ}`.

If the rate is nonnegative for every content and every real `q > 0` (a contractive heat
semigroup), then `g ≥ 0` on `z > 0`. So the vacuum `z = 1` is a local minimum, which is the
hypothesis of `sq_dvd_of_localMin`. That theorem is the one archimedean step of this module.

Its companions:
* T10: `(J − 1)²` is a positive, non-bar-symmetric example. It is
  `QOU.Units.HeckeLongWavelength.unsym_example`, an algebraic statement kept outside the
  boundary.
* T11: bar invariance also kills the first derivative.
  `QOU.Units.HeckeKineticPositivity.deriv_eq_zero_of_bar_invariant`, in `BarInvariantDeriv`.

No measured value enters. Preregistration:
`computations/probes/n64_long_wavelength/PREREGISTRATION-3.md`.
-/

namespace QOU.Units.HeckeKineticPositivity

open Polynomial

/-- **T9.** A polynomial rate with a local minimum at the vacuum `1`, where it vanishes,
vanishes there to second order. -/
theorem sq_dvd_of_localMin (g : ℝ[X]) (hmin : ∀ᶠ z in nhds (1 : ℝ), g.eval 1 ≤ g.eval z)
    (h1 : g.eval 1 = 0) : (X - C 1) ^ 2 ∣ g := by
  have hd : g.derivative.eval 1 = 0 :=
    IsLocalMin.hasDerivAt_eq_zero (f := fun z => g.eval z) hmin (g.hasDerivAt 1)
  obtain ⟨h, rfl⟩ := dvd_iff_isRoot.mpr h1
  have hh : h.IsRoot 1 := by
    simpa [derivative_mul] using hd
  obtain ⟨k, rfl⟩ := dvd_iff_isRoot.mpr hh
  exact ⟨k, by ring⟩

end QOU.Units.HeckeKineticPositivity
