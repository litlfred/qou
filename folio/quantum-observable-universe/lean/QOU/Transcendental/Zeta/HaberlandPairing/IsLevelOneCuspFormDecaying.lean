import QOU.Transcendental.MathlibExt.UpperPrimitive.DecayingBound
import QOU.Transcendental.Zeta.HaberlandPairing

/-!
# A cusp form times a power of the variable still decays exponentially

Step of Haberland's formula, `QOU.Transcendental.Zeta.HaberlandPairing.HaberlandFormula`.

Archimedean step: T3 IsLevelOneCuspForm.decaying
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.Haberland
open Complex MeasureTheory Set Filter Topology ComplexConjugate Polynomial PeriodPolynomial
open UpperPrimitive

variable {w : ℕ} {f g : ℂ → ℂ}

/-- A cusp form times a power of the variable still decays exponentially. -/
theorem IsLevelOneCuspForm.decaying {k : ℕ} {f : ℂ → ℂ} (hf : IsLevelOneCuspForm k f) (n : ℕ) :
    Decaying fun z => f z * z ^ n := by
  obtain ⟨hd, -, -, C, hC⟩ := hf
  refine ⟨hd.mul (by fun_prop), fun R => ⟨|C| * (n.factorial * Real.exp |R|), fun z hz hi => ?_⟩⟩
  have h1 : ‖z‖ ≤ |R| + z.im := by
    refine (norm_le_abs_re_add_abs_im z).trans ?_
    rw [abs_of_pos (by linarith : 0 < z.im)]
    linarith [le_abs_self R]
  have h2 : ‖z‖ ^ n ≤ n.factorial * Real.exp (|R| + z.im) := by
    refine (pow_le_pow_left₀ (norm_nonneg _) h1 n).trans ?_
    have := Real.pow_div_factorial_le_exp (|R| + z.im) (by positivity) n
    rwa [div_le_iff₀ (by positivity), mul_comm] at this
  have h3 : ‖f z‖ ≤ |C| * Real.exp (-2 * z.im) := by
    refine (hC z hi).trans ?_
    gcongr
    · exact le_abs_self C
    · nlinarith [Real.two_le_pi]
  rw [norm_mul, norm_pow]
  calc ‖f z‖ * ‖z‖ ^ n
      ≤ |C| * Real.exp (-2 * z.im) * (n.factorial * Real.exp (|R| + z.im)) := by gcongr
    _ = _ := by
      rw [show -z.im = -2 * z.im + z.im by ring, Real.exp_add, Real.exp_add]; ring

end QOU.Transcendental.Zeta.Haberland
