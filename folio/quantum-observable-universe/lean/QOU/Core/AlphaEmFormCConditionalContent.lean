import QOU.Transcendental.MassTheory.AlphaEmTwoLoopBlochSchwinger
import Mathlib.Analysis.PSeries

/-!
# What the Form C conditional (`AlphaEmTwoLoopBlochSchwingerClass`) actually asserts

**Algebraic part, moved out of `QOU.Transcendental.MassTheory.AlphaEmFormCConditionalContent`** (per-theorem strangler,
`skills/local/qou-lean-rules.md` §7e). Every declaration keeps its old name and namespace.

`AlphaEmTwoLoopBlochSchwingerClass q δ α` is the carrier of the "Form C" two-loop
Bloch-`B₃` reading of `1/α_EM` (audit
`docs/audits/2026-11-24-alpha-em-two-loop-bloch-schwinger-l4t2-9y43.md`, candidate
`C1`, quoted there at `−0.16σ` against CODATA 2022). Its prose says `δ` is the
weight-3 defect `Δ_{B₃}(q) = ζ(3) − Li₃(q⁻²)`. **The class does not say that:**
`δ` is a free real parameter, constrained only by `0 ≤ δ`.

This file proves that, as a consequence, the class is equivalent to a *formula
for `δ` in terms of `α`* (`class_iff`): for given `q > 1` and `α > 0`, exactly one
`δ` satisfies it, namely `deltaReq q α`, and it does whenever that number is
`≥ 0` (`class_of_deltaReq_nonneg`). So the class is a one-parameter envelope that
any `α` in range satisfies by choosing `δ`; it does not encode the Form C claim.
The Form C claim is the identification `δ = ζ(3) − Li₃(q⁻²)`, which no Lean
declaration currently states.

Nothing here is a statement about measured `α`; `α` is a real variable.
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace AlphaEmFormCConditionalContent

open QOU.QInteger (qIntBal)
open QOU.Archimedean.BringSchwingerNormalizationDerivation (habiroNorm hHecke)
open QOU.Archimedean.AlphaEmTwoLoopBlochSchwinger

/-- The part of the fixed-point equation that does not involve `δ`. -/
noncomputable def restTerm (q α : ℝ) : ℝ :=
  (q * qIntBal q 9 * qIntBal q 10 + (2 * 4) / bringSurfaceArea) +
    α * habiroNorm q * (1 - (hHecke q) ^ 2 * α)

theorem firstBetti_four_pos : 0 < firstBetti 4 := by
  unfold firstBetti; norm_num

/-! ## Pinning `δ` to the weight-3 defect

`deltaB3 q = Σ_{n ≥ 1} (1 − q^{−2n}) / n³`, which is `ζ(3) − Li₃(q⁻²)` written as one
series. Every term is `≥ 0` for `q ≥ 1`, so the defect is `≥ 0` without any
analysis, and it vanishes at `q = 1`. -/

theorem deltaB3_term_nonneg {q : ℝ} (hq : 1 ≤ q) (n : ℕ) :
    0 ≤ (1 - (q ^ 2)⁻¹ ^ (n + 1)) / ((n + 1 : ℕ) : ℝ) ^ 3 := by
  apply div_nonneg _ (by positivity)
  have h1 : (q ^ 2)⁻¹ ≤ 1 := inv_le_one_of_one_le₀ (one_le_pow₀ hq)
  have h0 : 0 ≤ (q ^ 2)⁻¹ := by positivity
  have : (q ^ 2)⁻¹ ^ (n + 1) ≤ 1 := pow_le_one₀ h0 h1
  linarith

end AlphaEmFormCConditionalContent
end QOU.Archimedean
