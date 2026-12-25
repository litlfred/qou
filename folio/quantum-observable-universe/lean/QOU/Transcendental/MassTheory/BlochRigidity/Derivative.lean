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

/-- Antilinear part of a real-linear map `ℂ → ℂ`, evaluated through `c` and `I c`. -/
theorem anti_eval (M : ℂ →ₗ[ℝ] ℂ) (c : ℂ) :
    M c + I * M (I * c) = (M 1 + I * M I) * (starRingEnd ℂ) c := by
  rw [rlinear_eq_add_conj M c, rlinear_eq_add_conj M (I * c)]
  simp only [map_mul, conj_I]
  have h3 : I ^ 3 = -I := by rw [pow_succ, I_sq]; ring
  ring_nf
  rw [h3]
  ring_nf
  rw [I_sq]
  ring


/-- The five arguments of the five-term relation stay in `{0,1}ᶜ`. -/
theorem args_ne {x y : ℂ} (hx0 : x ≠ 0) (hx1 : x ≠ 1) (hy0 : y ≠ 0) (hy1 : y ≠ 1)
    (hxy : x ≠ y) :
    y / x ≠ 0 ∧ y / x ≠ 1 ∧ y / x * ((1 - x) / (1 - y)) ≠ 0 ∧
      y / x * ((1 - x) / (1 - y)) ≠ 1 ∧ (1 - x) / (1 - y) ≠ 0 ∧ (1 - x) / (1 - y) ≠ 1 := by
  simpa only [div_eq_mul_inv] using QOU.Core.BlochRigidityAlgebra.args_ne
    (inv_mul_cancel₀ hx0) (inv_mul_cancel₀ (sub_ne_zero.2 (Ne.symm hy1))) hx1 hy0 hxy


/-- The middle argument in the form used below. -/
theorem flip_eq {x y : ℂ} (hx0 : x ≠ 0) (hy0 : y ≠ 0) (hy1 : y ≠ 1) :
    (1 - x⁻¹) / (1 - y⁻¹) = y / x * ((1 - x) / (1 - y)) := by
  have h1y' : 1 - y⁻¹ ≠ 0 := sub_ne_zero.2 (fun h => hy1 (inv_eq_one.1 h.symm))
  simpa only [div_eq_mul_inv] using QOU.Core.BlochRigidityAlgebra.flip_eq
    (inv_mul_cancel₀ hx0) (inv_mul_cancel₀ hy0) (inv_mul_cancel₀ (sub_ne_zero.2 (Ne.symm hy1)))
    (inv_mul_cancel₀ h1y')



end QOU.Archimedean.BlochRigidity
    ContinuousLinearMap.toSpanSingleton_apply,
