import QOU.Transcendental.MathlibExt.RothContradiction.LeIndexRationalOfLog
import QOU.Transcendental.MathlibExt.RothContradiction

/-!
# `RothContradiction`, step 4 of 6: `log_taylorConst`

Split from `QOU.Transcendental.MathlibExt.RothContradiction` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 log_taylorConst
-/

namespace MvPolynomial

open Finset

variable {m : ℕ}

/-- **What a parameter choice has to beat, term by term.**  `log(taylorConst)` splits into four
named costs: the box count (twice — once for `P`'s support, once for its translate), the height of
`P`, the translation cost `(2B)^{Σr}`, and the peeling cost `2^{Σr}`.

Writing it out is the point of the exercise.  In the additive form of Roth's inequality the whole
left side is `2·log(box) + log H + Σr·log(4B) + Σ_h r_h·log q_h`, and every one of those terms
scales with `Σ_h r_h` except `log H`.  So the normalisation cannot be one-sided: `r_h·log q_h ≥ L`
alone bounds the right side from below but leaves `Σ_h r_h·log q_h` on the left unbounded above,
and a parameter record that carries only the lower bound cannot discharge this.  That is a
constraint on the record, discovered by writing the decomposition rather than by assuming it. -/
theorem log_taylorConst (r : Fin m → ℕ) {H B : ℝ} (hH : 0 < H) (hB : 0 < B) :
    Real.log (taylorConst r H B)
      = 2 * Real.log (((∏ h, (r h + 1) : ℕ)) : ℝ) + Real.log H
        + ((∑ h, r h : ℕ) : ℝ) * Real.log (2 * B)
        + ((∑ h, r h : ℕ) : ℝ) * Real.log 2 := by
  have hbox : (0 : ℝ) < ((∏ h, (r h + 1) : ℕ) : ℝ) := by
    have : 0 < ∏ h, (r h + 1) := Finset.prod_pos (fun h _ => Nat.succ_pos _)
    exact_mod_cast this
  have h2B : (0 : ℝ) < 2 * B := by linarith
  have hboxne : ((∏ h, (r h + 1) : ℕ) : ℝ) ≠ 0 := ne_of_gt hbox
  have hHne : H ≠ 0 := ne_of_gt hH
  have hpowne : ((2 : ℝ) * B) ^ (∑ h, r h) ≠ 0 := pow_ne_zero _ (ne_of_gt h2B)
  have h2ne : ((2 : ℝ)) ^ (∑ h, r h) ≠ 0 := by positivity
  rw [taylorConst,
    Real.log_mul (by exact mul_ne_zero hboxne (mul_ne_zero hboxne (mul_ne_zero hHne hpowne))) h2ne,
    Real.log_mul hboxne (mul_ne_zero hboxne (mul_ne_zero hHne hpowne)),
    Real.log_mul hboxne (mul_ne_zero hHne hpowne),
    Real.log_mul hHne hpowne,
    Real.log_pow, Real.log_pow]
  ring

end MvPolynomial
