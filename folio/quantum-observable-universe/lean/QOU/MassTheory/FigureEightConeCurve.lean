import QOU.MassTheory.FourOneAPolynomialFromGluing

/-!
# The cone path on the A-polynomial curve of the figure-eight knot, over any commutative ring

Dividing `A41 L M` by `M⁴ L` gives `L + L⁻¹ = M⁴ + M⁻⁴ − M² − M⁻² − 2`. So for units `M`, `X` the
point `(−X, M)` lies on the curve exactly when `X + X⁻¹ = 2 + (M² + M⁻²) − (M⁴ + M⁻⁴)`. The
inverses are carried as witnesses, so no division is used.
-/

set_option autoImplicit false

namespace QOU.Mass.FigureEightConeCurve

open QOU.Mass.FourOneAPolynomialFromGluing

variable {R : Type*} [CommRing R]

/-- `A41 (−X) M` is `M⁴ X` times the defect of `X + X⁻¹ = 2 + (M² + M⁻²) − (M⁴ + M⁻⁴)`. -/
theorem A41_neg_eq {M Mi X Xi : R} (hM : M * Mi = 1) (hX : X * Xi = 1) :
    A41 (-X) M
      = M ^ 4 * X * (X + Xi - (2 + (M ^ 2 + Mi ^ 2) - (M ^ 4 + Mi ^ 4))) := by
  have h2 : M ^ 2 * Mi ^ 2 = 1 := by rw [← mul_pow, hM, one_pow]
  have h4 : M ^ 4 * Mi ^ 4 = 1 := by rw [← mul_pow, hM, one_pow]
  unfold A41
  linear_combination (-M ^ 4) * hX + X * M ^ 2 * h2 - X * h4

/-- For units `M` and `X`, the point `(−X, M)` lies on the curve exactly when
`X + X⁻¹ = 2 + (M² + M⁻²) − (M⁴ + M⁻⁴)`. -/
theorem A41_neg_eq_zero_iff {M Mi X Xi : R} (hM : M * Mi = 1) (hX : X * Xi = 1) :
    A41 (-X) M = 0 ↔ X + Xi = 2 + (M ^ 2 + Mi ^ 2) - (M ^ 4 + Mi ^ 4) := by
  have h4 : Mi ^ 4 * M ^ 4 = 1 := by rw [← mul_pow, mul_comm Mi, hM, one_pow]
  rw [A41_neg_eq hM hX]
  constructor
  · intro h
    linear_combination (Mi ^ 4 * Xi) * h
      - (X + Xi - (2 + (M ^ 2 + Mi ^ 2) - (M ^ 4 + Mi ^ 4))) * (X * Xi * h4 + hX)
  · intro h
    rw [h, sub_self, mul_zero]

end QOU.Mass.FigureEightConeCurve
