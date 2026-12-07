import QOU.Transcendental.Core.GammaLocatedCut
import Mathlib.Analysis.SpecialFunctions.Gamma.Beta

/-!
# Gauss multiplication for `n = 2` (Legendre duplication) on located cuts

For `0 < s ≤ 1/2` the Gauss–Euler sequences satisfy
`logΓseq(s) + logΓseq(s + ½) − logΓseq(2s) → (1 − 2s) log 2 + ½ log π` as a located cut, i.e.
`Γ(s) Γ(s+½) = 2^{1−2s} √π Γ(2s)` with no `Γ` left in the limit. The general `n` is the named
class `CriticalStripInputs.GaussMultiplicationCut`; its constant `(n−1)/2 · log (2π)` is the
Stirling–Wallis constant (`StirlingWallisCut`).

Literature: Legendre (1809), Gauss (1812); Mathlib `Real.Gamma_mul_Gamma_add_half`.
Archimedean step: T2 `gamma_duplication_convergesTo`.

No `[Coev E]`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.Zeta.GammaDuplicationCut

open QOU.Core.CutLimit QOU.Transcendental.GammaLocatedCut

/-- **Duplication as a located cut.** -/
theorem gamma_duplication_convergesTo {s : ℝ} (h0 : 0 < s) (h1 : s ≤ 1 / 2) :
    ConvergesTo
      (fun n : ℕ => Real.BohrMollerup.logGammaSeq s (n + 1)
        + Real.BohrMollerup.logGammaSeq (s + 1 / 2) (n + 1)
        - Real.BohrMollerup.logGammaSeq (2 * s) (n + 1))
      ((1 - 2 * s) * Real.log 2 + Real.log Real.pi / 2) := by
  have hid : Real.log (Real.Gamma s) + Real.log (Real.Gamma (s + 1 / 2))
      - Real.log (Real.Gamma (2 * s)) = (1 - 2 * s) * Real.log 2 + Real.log Real.pi / 2 := by
    have hG1 : 0 < Real.Gamma s := Real.Gamma_pos_of_pos h0
    have hG2 : 0 < Real.Gamma (s + 1 / 2) := Real.Gamma_pos_of_pos (by linarith)
    have hG3 : 0 < Real.Gamma (2 * s) := Real.Gamma_pos_of_pos (by linarith)
    have hsq : 0 < √Real.pi := Real.sqrt_pos.2 Real.pi_pos
    have hD := congrArg Real.log (Real.Gamma_mul_Gamma_add_half s)
    rw [Real.log_mul hG1.ne' hG2.ne', Real.log_mul (by positivity) hsq.ne',
      Real.log_mul hG3.ne' (by positivity), Real.log_rpow (by norm_num),
      Real.log_sqrt Real.pi_pos.le] at hD
    linarith
  have c1 := logGamma_shift_convergesTo (y := s) h0 (by linarith) 0
  have c2 := logGamma_shift_convergesTo (y := s + 1 / 2) (by linarith) (by linarith) 0
  have c3 := logGamma_shift_convergesTo (y := 2 * s) (by linarith) (by linarith) 0
  simp only [Finset.range_zero, Finset.sum_empty, zero_add, Nat.cast_zero, add_zero] at c1 c2 c3
  rw [← hid]
  rw [convergesTo_iff_tendstoEps] at c1 c2 c3 ⊢
  intro ε hε
  obtain ⟨N1, h1'⟩ := c1 (ε / 3) (by linarith)
  obtain ⟨N2, h2'⟩ := c2 (ε / 3) (by linarith)
  obtain ⟨N3, h3'⟩ := c3 (ε / 3) (by linarith)
  refine ⟨max N1 (max N2 N3), fun n hn => ?_⟩
  have a1 := h1' n (le_trans (le_max_left _ _) hn)
  have a2 := h2' n (le_trans (le_trans (le_max_left _ _) (le_max_right _ _)) hn)
  have a3 := h3' n (le_trans (le_trans (le_max_right _ _) (le_max_right _ _)) hn)
  rw [abs_lt] at a1 a2 a3 ⊢
  constructor <;> linarith [a1.1, a1.2, a2.1, a2.2, a3.1, a3.2]

end QOU.Transcendental.Zeta.GammaDuplicationCut
