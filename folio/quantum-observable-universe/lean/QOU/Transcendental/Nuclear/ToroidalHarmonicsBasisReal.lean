import QOU.Nuclear.ToroidalHarmonicsBasis
import Mathlib.Analysis.Calculus.Deriv.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic

/-
Copyright (c) 2026 The QOU Authors. All rights reserved.
-/

set_option autoImplicit false

/-!
# Analytic / Archimedean Companion for `QOU.Nuclear.ToroidalHarmonicsBasis`

Behind-the-boundary (`QOU/Transcendental/`) companion to `QOU.Nuclear.ToroidalHarmonicsBasis`
(bean `qou-dk7p`): holds the `Real.log` coordinate `ToroidalHarmonicEta`, the `deriv`-based
real differential operators `ToroidalOperator` and `ToroidalMarkovWOperator`, the real-sinh
ODE placeholders (`qou-p3pl`), and the continuous Fourier-angle `intervalIntegral`
counterpart to `laurent_fourier_orthogonality`.
-/

namespace QOU.QBeta

/-- The toroidal coordinate `η = log q` (`q = e^η`). -/
noncomputable def ToroidalHarmonicEta (q : ℝ) : ℝ :=
  Real.log q

/-- The real toroidal Legendre operator of half-integer degree `n − 1/2`. -/
noncomputable def ToroidalOperator (n : ℝ) (y : ℝ → ℝ) (x : ℝ) : ℝ :=
  (1 - x ^ 2) * deriv (deriv y) x - 2 * x * deriv y x + (n ^ 2 - 1 / 4) * y x

/-- The real second-order `w`-operator obtained from `ToroidalOperator` under `x = 1/(2w) − 1`. -/
noncomputable def ToroidalMarkovWOperator (n : ℝ) (f : ℝ → ℝ) (w : ℝ) : ℝ :=
  (16 * w ^ 3 - 4 * w ^ 2) * deriv (deriv f) w + 16 * w ^ 2 * deriv f w
    + (4 * n ^ 2 - 1) * f w

/-- Real specialization of `f_map_mode_projection` with denominator `(Real.sinh η)^2`. -/
theorem f_map_mode_projection_real (n m : ℝ) (h_gap : m = 1 / 2) :
    ∀ η > 0, (m ^ 2 - (1 / 4 : ℝ)) / (Real.sinh η) ^ 2 = 0 := by
  intro η _hη
  exact f_map_mode_projection n m (Real.sinh η) h_gap

/-- Continuous Fourier-angle integral of `sin θ` over `[-π, π]` vanishes by oddness
(archimedean `intervalIntegral` counterpart to `laurent_fourier_orthogonality`). -/
theorem fourier_sin_integral_symm_zero :
    ∫ θ in (-Real.pi)..Real.pi, Real.sin θ = 0 := by
  rw [integral_sin]
  simp [Real.cos_neg]

end QOU.QBeta
