import QOU.Transcendental.Core.GammaLocatedCut
import Mathlib.Analysis.SpecialFunctions.Gamma.Beta

/-!
# Euler reflection on located cuts

For `0 < s < 1` the Gauss–Euler sequences of `log Γ` at `s` and `1 − s` add up, as a located cut,
to `log π − log sin (π s)`: `Γ(s) Γ(1−s) = π / sin (π s)` with no `Γ` left in the limit. The
inputs are `GammaLocatedCut.logGamma_shift_convergesTo` at `m = 0` and Mathlib's real reflection
formula.

Literature: Euler (1749); Mathlib `Real.Gamma_mul_Gamma_one_sub`.
Archimedean step: T2 `gamma_reflection_convergesTo`.

No `[Coev E]`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.Zeta.GammaReflectionCut

open QOU.Core.CutLimit QOU.Transcendental.GammaLocatedCut

/-- **Reflection as a located cut.** -/
theorem gamma_reflection_convergesTo {s : ℝ} (h0 : 0 < s) (h1 : s < 1) :
    ConvergesTo
      (fun n : ℕ => Real.BohrMollerup.logGammaSeq s (n + 1)
        + Real.BohrMollerup.logGammaSeq (1 - s) (n + 1))
      (Real.log Real.pi - Real.log (Real.sin (Real.pi * s))) := by
  have hsin : 0 < Real.sin (Real.pi * s) :=
    Real.sin_pos_of_pos_of_lt_pi (by positivity) (by nlinarith [Real.pi_pos])
  have hid : Real.log (Real.Gamma s) + Real.log (Real.Gamma (1 - s))
      = Real.log Real.pi - Real.log (Real.sin (Real.pi * s)) := by
    have hG1 : 0 < Real.Gamma s := Real.Gamma_pos_of_pos h0
    have hG2 : 0 < Real.Gamma (1 - s) := Real.Gamma_pos_of_pos (by linarith)
    rw [← Real.log_mul hG1.ne' hG2.ne', Real.Gamma_mul_Gamma_one_sub,
      Real.log_div Real.pi_pos.ne' hsin.ne']
  have c1 := logGamma_shift_convergesTo (y := s) h0 h1.le 0
  have c2 := logGamma_shift_convergesTo (y := 1 - s) (by linarith) (by linarith) 0
  simp only [Finset.range_zero, Finset.sum_empty, zero_add, Nat.cast_zero, add_zero] at c1 c2
  rw [← hid]
  rw [convergesTo_iff_tendstoEps] at c1 c2 ⊢
  intro ε hε
  obtain ⟨N1, h1'⟩ := c1 (ε / 2) (by linarith)
  obtain ⟨N2, h2'⟩ := c2 (ε / 2) (by linarith)
  refine ⟨max N1 N2, fun n hn => ?_⟩
  have a1 := h1' n (le_trans (le_max_left _ _) hn)
  have a2 := h2' n (le_trans (le_max_right _ _) hn)
  rw [abs_lt] at a1 a2 ⊢
  constructor <;> linarith [a1.1, a1.2, a2.1, a2.2]

end QOU.Transcendental.Zeta.GammaReflectionCut
