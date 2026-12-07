import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.Module

namespace QOU.BraidsAndKnots.WeakDoublet

/-- Temperley–Lieb braid identity over a generic commutative ring `R` acting on an
`R`-algebra `A`: for `σ₁ = a + b X`, `σ₂ = a + b Y` with `X²=δX`, `Y²=δY`, `XYX=τX`,
`YXY=τY`, the braid difference is `b (a²+abδ+b²τ) (X − Y)`. -/
theorem tl_braid_difference {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (a b δ τ : R) (X Y : A)
    (hX : X * X = δ • X) (hY : Y * Y = δ • Y)
    (hXYX : X * Y * X = τ • X) (hYXY : Y * X * Y = τ • Y) :
    (a • (1 : A) + b • X) * (a • (1 : A) + b • Y) * (a • (1 : A) + b • X)
      - (a • (1 : A) + b • Y) * (a • (1 : A) + b • X) * (a • (1 : A) + b • Y)
    = (b * (a ^ 2 + a * b * δ + b ^ 2 * τ)) • (X - Y) := by
  have e1 : X * (Y * X) = τ • X := by rw [← mul_assoc]; exact hXYX
  have e2 : Y * (X * Y) = τ • Y := by rw [← mul_assoc]; exact hYXY
  simp only [mul_add, add_mul, smul_add, mul_smul_comm, smul_mul_assoc, smul_smul,
    mul_one, one_mul, mul_assoc, hX, hY, e1, e2, smul_sub]
  module

end QOU.BraidsAndKnots.WeakDoublet
