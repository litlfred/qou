import QOU.Transcendental.Observations.QCltEsseenSharpKernel

/-!
# `QCltEsseenSharpKernel`, step 2 of 13: `integral_half`

Split from `QOU.Transcendental.Observations.QCltEsseenSharpKernel` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 integral_half
-/

namespace QOU.Observations.QCltEsseenSharpKernel

open MeasureTheory Real Complex Set
open scoped FourierTransform
variable {T : ℝ}

/-- `∫₀ᵀ e^{ity}(1 − t/T) dt` for `y ≠ 0`. -/
theorem integral_half (hT : 0 < T) {y : ℝ} (hy : y ≠ 0) :
    ∫ t in (0 : ℝ)..T, cexp (t * y * I) * ((1 - t / T : ℝ) : ℂ)
      = (1 - cexp (T * y * I)) / (T * y ^ 2) - 1 / (y * I) := by
  have hy' : (y : ℂ) ≠ 0 := by exact_mod_cast hy
  have hT' : (T : ℂ) ≠ 0 := by exact_mod_cast hT.ne'
  set G : ℝ → ℂ := fun t => cexp (t * y * I) * ((1 - t / T) / (y * I) - 1 / (T * y ^ 2))
  have hG : ∀ t : ℝ, HasDerivAt G (cexp (t * y * I) * ((1 - t / T : ℝ) : ℂ)) t := by
    intro t
    have h1 : HasDerivAt (fun s : ℝ => (s : ℂ) * y * I) (y * I) t := by
      simpa using ((hasDerivAt_id t).ofReal_comp.mul_const (y : ℂ)).mul_const I
    have h2 : HasDerivAt (fun s : ℝ => ((1 - s / T) / (y * I) - 1 / (T * y ^ 2) : ℂ))
        (-(1 / T) / (y * I)) t := by
      have := (((hasDerivAt_id t).ofReal_comp.div_const (T : ℂ)).const_sub 1).div_const
        ((y : ℂ) * I)
      simpa using this.sub_const (1 / ((T : ℂ) * y ^ 2))
    convert h1.cexp.mul h2 using 1
    push_cast
    field_simp
    ring_nf
    rw [I_sq]
    ring
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (fun t _ => hG t)
    (by apply Continuous.intervalIntegrable; fun_prop)]
  simp only [G, ofReal_zero, zero_mul, Complex.exp_zero]
  field_simp
  ring

end QOU.Observations.QCltEsseenSharpKernel
