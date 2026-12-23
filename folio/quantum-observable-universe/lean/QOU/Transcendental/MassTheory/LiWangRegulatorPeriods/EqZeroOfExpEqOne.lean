import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.SectionDefs

/-!
# `LiWangRegulatorPeriods`, step 2 of 51: `eq_zero_of_exp_eq_one`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T2 eq_zero_of_exp_eq_one
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Filter Topology Complex
open QOU.MathlibExt

/-- A small logarithm of 1 is zero. -/
theorem eq_zero_of_exp_eq_one {D : ℂ} (h : exp D = 1) (hD : ‖D‖ < 2 * Real.pi) : D = 0 := by
  obtain ⟨n, hn⟩ := Complex.exp_eq_one_iff.1 h
  have : n = 0 := by
    by_contra h0
    have h1 : (1 : ℝ) ≤ |(n : ℝ)| := by exact_mod_cast Int.one_le_abs h0
    have h2 : ‖D‖ = |(n : ℝ)| * (2 * Real.pi) := by
      rw [hn, norm_mul, Complex.norm_intCast, norm_mul, norm_mul, Complex.norm_I, Complex.norm_real,
        Real.norm_of_nonneg Real.pi_pos.le]; simp
    have := Real.pi_pos
    nlinarith
  rw [hn, this]; simp

end QOU.MassTheory.LiWangRegulatorPeriods
