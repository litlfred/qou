import QOU.Transcendental.MathlibExt.IdealVolumeDilogarithm.IdealIntegralEqCrossIntegral

/-!
# The ideal volume integral is a multiple of the Bloch–Wigner function, step 7 of 12: `crossIntegral_conj`

The overview is in `QOU.Transcendental.MathlibExt.IdealVolumeDilogarithm`.

Archimedean step: T3 `MathlibExt.GeneralLinear.crossIntegral_conj`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms IdealSimplex PlaneConfiguration Filter Topology

open QOU.Archimedean

/-- Complex conjugation changes the sign. -/
theorem crossIntegral_conj (z : ℂ) : crossIntegral ((starRingEnd ℂ) z) = -crossIntegral z := by
  have m : vertexValues ![rankOne ![1, 0], rankOne ![0, 1], rankOne ![(starRingEnd ℂ) z, 1], rankOne ![1, 1]] =
      vertexValues ![rankOne ![1, 0], rankOne ![0, 1], rankOne ![z, 1], rankOne ![1, 1]] := by
    funext i
    fin_cases i <;> simp [vertexValues, detForm, polarForm, rankOne, Complex.normSq_apply]
  rw [crossIntegral, crossIntegral, idealIntegral, idealIntegral, tetraIntegral, tetraIntegral, m, ← neg_mul]
  congr 1
  simp [det4, rankOne]

end MathlibExt.GeneralLinear
