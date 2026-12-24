import QOU.MassTheory.MTower.MassiveKenyonChain
import Mathlib.Tactic
import Mathlib.Data.Real.Basic

/-!
# The colour ladder as a massive Kenyon chain — evaluation layer (`ℝ`)

**Algebraic part, moved out of `QOU.Transcendental.MassTheory.MTower.MassiveKenyonChainReal`** (per-theorem strangler,
`skills/local/qou-lean-rules.md` §7e). Every declaration keeps its old name and namespace.

Archimedean half (§7c) of `QOU/MassTheory/MTower/MassiveKenyonChain.lean`, for
`prop:colour-ladder-massive-kenyon-chain`. At `q = e^λ`: `m² = [2] − 2 = 4 sinh²(λ/2)`
(`mass_sq_sinh`) and `[n] = sinh(nλ)/sinh λ` (`qIntBal_sinh`). For `Q = q² > 1` the exact error
terms of the generic file are bounded geometrically: `(Q + 1)/Q^{k+2}` for the squared coupling
(`coupling_rate_bound`) and `(Q + 1)/Q^{k+1}` for the diagonal (`diag_rate_bound`).

No `sorry`, no axiom.
-/

namespace QOU.MassTheory.MTower.MassiveKenyonChain

open MathlibExt.Electrical.Ladder

/-- **Explicit rate for the coupling.** For `Q > 1`,
`|tan²(β_k/2) − 1/Q| = (Q² − 1)/(Q(Q^{k+2} − 1)) ≤ (Q + 1)/Q^{k+2}`. -/
theorem coupling_rate_bound (Q : ℝ) (hQ : 1 < Q) (k : ℕ) :
    (Q ^ 2 - 1) / (Q * (Q ^ (k + 2) - 1)) ≤ (Q + 1) / Q ^ (k + 2) := by
  have hP : Q ≤ Q ^ (k + 2) := by
    calc Q = Q ^ 1 := (pow_one Q).symm
      _ ≤ Q ^ (k + 2) := pow_le_pow_right₀ hQ.le (by omega)
  have hP1 : 0 < Q ^ (k + 2) - 1 := by linarith
  have hQ0 : 0 < Q := by linarith
  rw [div_le_div_iff₀ (mul_pos hQ0 hP1) (by positivity)]
  nlinarith [mul_nonneg (by linarith : (0 : ℝ) ≤ Q + 1) (sub_nonneg.mpr hP)]

/-- **Explicit rate for the diagonal.** For `Q > 1`,
`|diag_k − (1 + 1/Q)| = (Q² − 1)/(Q(Q^{k+1} − 1)) ≤ (Q + 1)/Q^{k+1}`. -/
theorem diag_rate_bound (Q : ℝ) (hQ : 1 < Q) (k : ℕ) :
    (Q ^ 2 - 1) / (Q * (Q ^ (k + 1) - 1)) ≤ (Q + 1) / Q ^ (k + 1) := by
  have hP : Q ≤ Q ^ (k + 1) := by
    calc Q = Q ^ 1 := (pow_one Q).symm
      _ ≤ Q ^ (k + 1) := pow_le_pow_right₀ hQ.le (by omega)
  have hP1 : 0 < Q ^ (k + 1) - 1 := by linarith
  have hQ0 : 0 < Q := by linarith
  rw [div_le_div_iff₀ (mul_pos hQ0 hP1) (by positivity)]
  nlinarith [mul_nonneg (by linarith : (0 : ℝ) ≤ Q + 1) (sub_nonneg.mpr hP)]

end QOU.MassTheory.MTower.MassiveKenyonChain
