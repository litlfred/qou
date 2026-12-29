import QOU.Transcendental.MassTheory.CrewPartialTheta.ThetaDual.EvenPeriodicRayDecay

/-!
# Resurgence of partial theta series: decay of the theta series on rays

A step of `Theorem12`.

Archimedean step: T2 summable_dualCoeff
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

/-- The dual coefficients are summable against `1/m`. -/
theorem summable_dualCoeff (N : ℕ) (g : ℤ → ℂ) (n : ℕ) :
    Summable fun m : ℕ => ‖dualCoeff N g m‖ / (m : ℝ) ^ (n + 1) := by
  obtain ⟨C, hC, hb⟩ := four_bound N g
  set K := ‖exp (π / 4 * I) / (Real.sqrt 2 * N)‖
  have hK : 0 ≤ K := norm_nonneg _
  have hi : Function.Injective fun n : ℕ => n * n := fun a b h => Nat.mul_self_inj.1 h
  refine (hi.summable_iff fun x hx => ?_).1 ?_
  · have : x.sqrt * x.sqrt ≠ x := fun h => hx ⟨_, h⟩
    simp [dualCoeff, sq, this]
  · have h1 : Summable fun l : ℕ => K * C * (1 / (l : ℝ) ^ 2) :=
      (Real.summable_one_div_nat_pow.2 one_lt_two).mul_left _
    refine h1.of_nonneg_of_le (fun _ => by simp only [Function.comp_def]; positivity) fun l => ?_
    simp only [Function.comp_def, dualCoeff, sq_sq, norm_mul]
    rcases Nat.eq_zero_or_pos l with rfl | hl
    · simp
    have hl' : (1 : ℝ) ≤ l := by exact_mod_cast hl
    have : (l : ℝ) ^ 2 ≤ ((l * l : ℕ) : ℝ) ^ (n + 1) := by
      push_cast; rw [← pow_two]
      exact le_self_pow₀ (one_le_pow₀ hl') (by omega)
    rw [mul_one_div]
    gcongr
    exact hb l

end MathlibExt.PartialTheta
