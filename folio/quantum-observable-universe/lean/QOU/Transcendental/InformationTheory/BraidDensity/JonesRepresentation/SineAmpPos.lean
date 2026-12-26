import QOU.Transcendental.InformationTheory.BraidDensity.SpecialUnitary
import QOU.Transcendental.InformationTheory.BraidDensity.FourStrands
import QOU.InformationTheory.FLWJonesWenzlDensity
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.Circle

/-!
# sineAmp pos

One step of `JonesRepresentation.lean`.

Archimedean step: T3 `sineAmp_pos`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory QOU.MathlibExt.Braid

/-! ## The amplitudes -/

section Amplitudes

variable (r : ℕ)

/-- The entries `sin (π (c + 1) / r)` of the Perron vector. -/
noncomputable def sineAmp (c : ℕ) : ℝ := Real.sin (Real.pi * c / r)

theorem sineAmp_pos {c : ℕ} (h : 0 < c) (h' : c < r) : 0 < sineAmp r c := by
  have hr : (0 : ℝ) < r := by exact_mod_cast h.trans h'
  have hc : (0 : ℝ) < c := by exact_mod_cast h
  have hc' : (c : ℝ) < r := by exact_mod_cast h'
  refine Real.sin_pos_of_pos_of_lt_pi (by positivity) ?_
  rw [div_lt_iff₀ hr]; exact mul_lt_mul_of_pos_left hc' Real.pi_pos

end Amplitudes

end QOU.PathTower
