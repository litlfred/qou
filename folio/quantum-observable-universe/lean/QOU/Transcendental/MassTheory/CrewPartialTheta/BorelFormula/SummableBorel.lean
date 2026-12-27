import QOU.Transcendental.MassTheory.CrewPartialTheta.Source

/-!
# Resurgence of partial theta series: the explicit Borel transform: `summable_borel`

A step of `BorelFormula`.

Archimedean step: T2 summable_borel
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum MathlibExt.PartialTheta
open scoped Real

namespace QOU.MassTheory.CrewPartialTheta

variable {M k₁ k₂ : ℕ} {c : ℝ}

theorem summable_borel {b : ℕ} (hM : 0 < M) (hb : 0 < b) (g : ℤ → ℂ) (p : ℂ) :
    Summable fun l : ℕ => medCoeff M g l * (3 / 2 / pole M b l) *
      (1 - p / pole M b l) ^ ((-(5 / 2) : ℝ) : ℂ) := by
  have hi : Function.Injective fun n : ℕ => n * n := fun a b h => Nat.mul_self_inj.1 h
  have hα : (step M b : ℂ) ≠ 0 := by exact_mod_cast (step_pos hM hb).ne'
  have h1 := (summable_kerSum (kerCoeff_zero M g) hα
    (kernel_bound (5 / 2) (by norm_num)) (summable_kerCoeff M g) p).comp_injective hi
  refine h1.congr fun l => ?_
  have h2 : ((pole M b l : ℝ) : ℂ) = step M b * (l * l : ℕ) := by rw [pole_eq]; push_cast; ring
  simp only [Function.comp, kerCoeff, sq_sq, medCoeff, h2]
  rcases Nat.eq_zero_or_pos l with rfl | hl
  · simp
  have hl' : (l : ℂ) ≠ 0 := by exact_mod_cast hl.ne'
  have h0' : (step M b : ℂ) ≠ 0 := by exact_mod_cast (step_pos hM hb).ne'
  have hp : (π : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  congr 1
  push_cast
  field_simp; ring

end QOU.MassTheory.CrewPartialTheta
