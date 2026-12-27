import QOU.Transcendental.MassTheory.CrewPartialTheta.BorelFormula.SummableBorel

/-!
# Resurgence of partial theta series: the explicit Borel transform: `five_halves_split`

A step of `BorelFormula`.

Archimedean step: T2 five_halves_split
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum MathlibExt.PartialTheta
open scoped Real

namespace QOU.MassTheory.CrewPartialTheta

variable {M k₁ k₂ : ℕ} {c : ℝ}

theorem five_halves_split {A : ℝ} (hA : 0 ≤ A) (u : ℂ) (h : 0 < (1 - u).re) :
    (A * (1 - u)) ^ (5 / 2 : ℂ) = ((A ^ (5 / 2 : ℝ) : ℝ) : ℂ) * (1 - u) ^ (5 / 2 : ℂ) := by
  have hu : 1 - u ≠ 0 := fun h0 => by simp [h0] at h
  rcases hA.eq_or_lt with rfl | hA'
  · rw [ofReal_zero, zero_mul, zero_cpow (by norm_num), Real.zero_rpow (by norm_num)]; simp
  have hA0 : (A : ℂ) ≠ 0 := by exact_mod_cast hA'.ne'
  rw [ofReal_cpow hA, cpow_def_of_ne_zero (mul_ne_zero hA0 hu), log_ofReal_mul hA' hu,
    cpow_def_of_ne_zero hA0, cpow_def_of_ne_zero hu, ← exp_add, ofReal_log hA]
  push_cast; ring_nf

end QOU.MassTheory.CrewPartialTheta
