import QOU.Transcendental.BraidsAndKnots.KZHalfMonodromy.HasDerivAtRho

/-!
# `KZHalfMonodromy`, step 3 of 11: `log_neg_div`

Split from `QOU.Transcendental.BraidsAndKnots.KZHalfMonodromy` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidsAndKnots.KZHalfMonodromy`. Names and namespaces are unchanged.

Archimedean step: `log_neg_div`
-/

set_option autoImplicit false

namespace QOU.KZ.KZHalfMonodromy
open Set Filter Topology QOU.KZ.FuchsianFormal QOU.KZ.FuchsianAnalytic QOU.KZ.KZComplex
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]

/-- **Logarithm of `−z/(1−z)`** in the upper half plane. -/
theorem log_neg_div {z : ℂ} (hz : 0 < z.im) :
    Complex.log (-z / (1 - z)) = Complex.log z - Real.pi * Complex.I - Complex.log (1 - z) := by
  have hz0 : z ≠ 0 := fun h => by simp [h] at hz
  have hz1 : 1 - z ≠ 0 := fun h => by
    have : z = 1 := by linear_combination -h
    simp [this] at hz
  set w := Complex.log z - Real.pi * Complex.I - Complex.log (1 - z)
  have hexp : Complex.exp w = -z / (1 - z) := by
    simp only [w, Complex.exp_sub, Complex.exp_log hz0, Complex.exp_log hz1,
      Complex.exp_pi_mul_I]
    ring
  have ha0 : 0 ≤ Complex.arg z := Complex.arg_nonneg_iff.mpr hz.le
  have haπ : Complex.arg z < Real.pi := Complex.arg_lt_pi_iff.mpr (Or.inr hz.ne')
  have hb : Complex.arg (1 - z) < 0 := Complex.arg_neg_iff.mpr (by simp; exact hz)
  have hb' : -Real.pi < Complex.arg (1 - z) := Complex.neg_pi_lt_arg _
  have him : w.im = Complex.arg z - Real.pi - Complex.arg (1 - z) := by
    simp [w, Complex.log_im]
  rw [← hexp, Complex.log_exp] <;> rw [him] <;> linarith

end QOU.KZ.KZHalfMonodromy
