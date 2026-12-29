import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Complex.RealDeriv
import QOU.MassTheory.BlochRigidity.ComplexAlgebra
import QOU.Core.BlochRigidityAlgebra

/-!
# Bloch–Suslin rigidity: analytic proposition D1 (chain rule)

For `φ : ℂ → ℝ` smooth on `{0,1}ᶜ` (Proposition R) write `dφ_z(w) = Re(ω(z) w)` and
`dω_z(w) = α(z) w + γ(z) w̄`. `γ` is real by symmetry of the second derivative
(`gamma_im`).

* `first_identity`: differentiating the five-term relation in `y` gives a complex identity
  in `ω` at the three non-trivial arguments.
* `mixed_identity`: differentiating that in `x` and keeping the antilinear part gives
  the three-term identity in `γ` that `mixed_eq_mul_im` (pure algebra) needs.
* `gamma_normSq_eq_mul_im`: hence `Re γ(z) · |z|² |1-z|² = k · Im z`.

The only analytic inputs are Mathlib's chain, product and quotient rules, uniqueness of the
derivative, and `ContDiffAt.isSymmSndFDerivAt`. All the algebra lives in `Algebra.lean`,
`ComplexAlgebra.lean` and `QOU.Core.BlochRigidityAlgebra` (the five-term arguments).

Archimedean step: T1 `mixed_identity` (T1: analyticity in a continuous variable, here the
symmetry of the second real derivative; the rest of the file is meant to be restated on cuts).

Archimedean step: T3 `fderiv_eq_re`. The remaining 12 statement(s) of this file are one per module in the `Derivative/` chain; import `QOU.Transcendental.MassTheory.BlochRigidity.Derivative.GammaNormSqEqMulIm` for all of them.

-/

open Complex
open QOU.Core.BlochRigidityAlgebra (mem_compl_zero_one)

namespace QOU.Archimedean.BlochRigidity

/-- The complex form of the differential: `dφ_z(w) = Re(ω_φ(z) w)`. -/
noncomputable def omega (φ : ℂ → ℝ) (z : ℂ) : ℂ :=
  (fderiv ℝ φ z 1 : ℂ) - I * (fderiv ℝ φ z I : ℂ)

theorem fderiv_eq_re (φ : ℂ → ℝ) (z w : ℂ) : fderiv ℝ φ z w = (omega φ z * w).re :=
  rlinear_functional_eq_re (fderiv ℝ φ z).toLinearMap w

end QOU.Archimedean.BlochRigidity
