import Mathlib.Tactic.Ring

/-!
# The algebraic part of the Sturmian diagonal step (l = 1), over a commutative ring

For the l = 1 radial function `(a r + b r^2) e^{-r}` the diagonal step is
`(H0 - E0) g = (a - 2b + 2b r) e^{-r}` (proved over the reals in
`QOU.Transcendental.Molecular.SturmianDiagonalStep`). Dividing by `e^{-r}` and multiplying by `r`,
the ladder relation `(H0 - E0) S_n = (n - 1) S_n / r` reads, without any division, as the
polynomial identity `r (a - 2b + 2b r) = (n - 1) (a r + b r^2)` for the two coefficient pairs used
by the polarizability: `(a, b) = (1, 0)` for `S_2` (n - 1 = 1) and `(4, -2)` for `S_3` (n - 1 = 2).
No measured value enters. Scope (a), bean qou-zf5a.
-/

namespace QOU.Core.SturmianStepAlgebra

variable {R : Type*} [CommRing R]

/-- n = 2: `r (1 - 2*0 + 2*0*r) = 1 * (1*r + 0*r^2)`. -/
theorem ladder_n2 (r : R) : r * (1 - 2 * 0 + 2 * 0 * r) = 1 * (1 * r + 0 * r ^ 2) := by ring

/-- n = 3: `r (4 - 2*(-2) + 2*(-2)*r) = 2 * (4*r + (-2)*r^2)`. -/
theorem ladder_n3 (r : R) :
    r * (4 - 2 * (-2) + 2 * (-2) * r) = 2 * (4 * r + (-2) * r ^ 2) := by ring

end QOU.Core.SturmianStepAlgebra
