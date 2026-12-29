import QOU.Transcendental.QCalculus.FigureEightResurgence.Defs

/-!
# The remainder at the saddle

One step of the chain in `FigureEightResurgence.lean`.

Expand `sinh` of the complex argument and compare real and imaginary parts.

Archimedean step: T3 expo_identity
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- The remainder of the exponent at the saddle in closed form. -/
theorem expo_identity {t s y w φ p c u : ℝ} (t0 : t ≠ 0) (hs : 0 < s) (w2 : w ^ 2 = t)
    (hφ : φ = t * s / Real.sinh (t * s)) (hp : p = Real.sinh (2 / 3 * s) / Real.sinh s)
    (hc : c = s * Real.cosh (2 / 3 * s) / Real.sinh s) (hu : u = 2 * y * w * s)
    (T : Real.sinh (t * s) ≠ 0) (S : Real.sinh s ≠ 0) :
    ((1 / t * ((2 / 3 - p) / s ^ 2) : ℝ) : ℂ) - expo t (-(2 / 3) + (2 * y * w : ℝ) * I) s -
      ((2 * y * w / t * ((1 - c) / s ^ 2) : ℝ) : ℂ) * I + ((2 * y ^ 2 * p : ℝ) : ℂ) =
      ((p * ((Real.cos u * φ - 1 + u ^ 2 / 2) / (t * s ^ 2)) : ℝ) : ℂ) +
        ((c * ((u - Real.sin u * φ) / (s * (t * s ^ 2))) : ℝ) : ℂ) * I := by
  have sh : sinh ((-(2 / 3) + (2 * y * w : ℝ) * I) * s) =
      ((-(Real.sinh (2 / 3 * s) * Real.cos u) : ℝ) : ℂ) + ((Real.cosh (2 / 3 * s) * Real.sin u : ℝ) : ℂ) * I := by
    rw [show ((-(2 / 3) + (2 * y * w : ℝ) * I) * s : ℂ) = -((2 / 3 * s : ℝ) : ℂ) + (u : ℂ) * I by
      rw [hu]; push_cast; ring, sinh_add, cosh_mul_I, sinh_mul_I, sinh_neg, cosh_neg]
    push_cast; ring
  have hS : (Real.sinh s : ℂ) ≠ 0 := by exact_mod_cast S
  have hT : (Real.sinh (t * s) : ℂ) ≠ 0 := by exact_mod_cast T
  have s0 : (s : ℂ) ≠ 0 := by exact_mod_cast hs.ne'
  have tc : (t : ℂ) ≠ 0 := by exact_mod_cast t0
  have yw : (y : ℂ) ^ 2 * w ^ 2 = y ^ 2 * t := by rw [← w2]; push_cast; ring
  rw [expo, sh, hφ, hp, hc]
  have uc : (u : ℂ) = 2 * y * w * s := by rw [hu]; push_cast; ring
  generalize Real.cos u = cu
  generalize Real.sin u = su
  generalize Real.sinh (2 / 3 * s) = a
  generalize Real.cosh (2 / 3 * s) = b
  generalize Real.sinh (t * s) = T' at *
  generalize Real.sinh s = S' at *
  push_cast
  rw [uc]
  field_simp
  linear_combination (-(6 * (a : ℂ) * s ^ 2 * T')) * yw

end QOU.QCalculus.FigureEightResurgence
