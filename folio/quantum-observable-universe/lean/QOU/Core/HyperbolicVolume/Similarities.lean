import Mathlib.LinearAlgebra.Determinant
import Mathlib.LinearAlgebra.Complex.FiniteDimensional
import Mathlib.RingTheory.Complex
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# The similarities of `ℂ × ℝ`

`(z, t) ↦ (A z, s t)` for a real-linear automorphism `A` of `ℂ` and `s > 0`, with determinant
`det A · s`. Multiplication by `μ ≠ 0` has determinant `|μ|²` (the norm of `ℂ / ℝ`), and
`z ↦ −z̄` has determinant `±1` because it is an involution.
-/

namespace QOU.HyperbolicVolume

open scoped ComplexConjugate

/-- `(z, t) ↦ (A z, s t)`. -/
noncomputable def linL (A : ℂ ≃ₗ[ℝ] ℂ) {s : ℝ} (hs : 0 < s) : (ℂ × ℝ) ≃ₗ[ℝ] (ℂ × ℝ) :=
  A.prodCongr (LinearEquiv.smulOfNeZero ℝ ℝ s hs.ne')

theorem linL_apply (A : ℂ ≃ₗ[ℝ] ℂ) {s : ℝ} (hs : 0 < s) (x : ℂ × ℝ) :
    linL A hs x = (A x.1, s * x.2) := rfl

theorem det_linL (A : ℂ ≃ₗ[ℝ] ℂ) {s : ℝ} (hs : 0 < s) :
    LinearMap.det (linL A hs : (ℂ × ℝ) →ₗ[ℝ] (ℂ × ℝ)) = LinearMap.det (A : ℂ →ₗ[ℝ] ℂ) * s := by
  have : (linL A hs : (ℂ × ℝ) →ₗ[ℝ] (ℂ × ℝ)) =
      (A : ℂ →ₗ[ℝ] ℂ).prodMap (s • LinearMap.id) := by
    ext x <;> simp [linL_apply]
  rw [this, LinearMap.det_prodMap, LinearMap.det_smul, LinearMap.det_id, Module.finrank_self]
  ring

/-- `z ↦ μ z`. -/
noncomputable def mulE (μ : ℂ) (hμ : μ ≠ 0) : ℂ ≃ₗ[ℝ] ℂ :=
  (LinearEquiv.smulOfNeZero ℂ ℂ μ hμ).restrictScalars ℝ

theorem det_mulE (μ : ℂ) (hμ : μ ≠ 0) :
    LinearMap.det (mulE μ hμ : ℂ →ₗ[ℝ] ℂ) = Complex.normSq μ := by
  rw [← Algebra.norm_complex_apply, Algebra.norm_apply]
  congr 1

/-- `z ↦ −z̄`. -/
noncomputable def negConj : ℂ ≃ₗ[ℝ] ℂ := Complex.conjAe.toLinearEquiv.trans (LinearEquiv.neg ℝ)

theorem negConj_negConj (z : ℂ) : negConj (negConj z) = z := by
  simp [negConj]

/-- `z ↦ −z̄` is an involution, so its determinant squares to `1`. -/
theorem det_negConj_sq : LinearMap.det (negConj : ℂ →ₗ[ℝ] ℂ) ^ 2 = 1 := by
  have h : (negConj : ℂ →ₗ[ℝ] ℂ) * (negConj : ℂ →ₗ[ℝ] ℂ) = 1 :=
    LinearMap.ext fun z => negConj_negConj z
  rw [sq, ← map_mul, h, map_one]

theorem det_negConj : |LinearMap.det (negConj : ℂ →ₗ[ℝ] ℂ)| = 1 ^ 2 := by
  rw [one_pow, ← abs_one, ← sq_eq_sq_iff_abs_eq_abs, det_negConj_sq, one_pow]

end QOU.HyperbolicVolume
