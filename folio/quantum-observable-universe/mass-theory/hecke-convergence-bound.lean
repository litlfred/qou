/-
  Hecke convergence bound: MAE(H_k) ≤ C · r^{-(k-3)}, stated symbolically.

  The error model is geometric in the Hecke level: the error at level
  `k ≥ 3` is `C · s^(k-3)`, where `C` is the error at `H₃` and `s = r⁻¹`
  is the per-level contraction factor.  Both are free symbols here; no
  fitted value of `C` or `r` enters any statement or proof (owner ruling
  2026-12-11, "Symbolic + remark (Recommended)").  The fitted values and
  their comparison with the numerical errors at H₃–H₅ are in
  `rem:hecke-convergence-bound-measured-comparison`.

  The previous file proved `predictedMAE 11 < 2e-8` from the fitted
  literals `C = 0.001`, `r = 4.0`; it is kept byte-identical in the
  Recycle Bin at
  `fsh-guts/retired-lean/measured-to-symbolic-2026-12-11/mass-theory/hecke-convergence-bound.lean`
  (fsh-guts commit 7726067ad).

  Scope: this formalises the geometric error model only.  The trace-
  truncation bound `|tr_M(W) − Σ_{λ∈A} W_λ tr_{ρ_λ}(W)| ≤ C · q^{−Δ}` of
  the remark's prose is not formalised here.

  Ref: [leitner2026] §5.10, rem:hecke-convergence-bound
-/

import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic

namespace QOU.BraidKnot

section Ring

variable {R : Type*} [CommRing R]

/-- The geometric error model at Hecke level `k`: `C · s^(k-3)`, with `C`
    the error at `H₃` and `s` the per-level contraction factor (`s = r⁻¹`
    when the rate `r` is a unit). -/
def predictedMAE (C s : R) (k : ℕ) : R :=
  C * s ^ (k - 3)

/-- The model starts at `C` on `H₃`. -/
theorem predictedMAE_three (C s : R) : predictedMAE C s 3 = C := by
  simp [predictedMAE]

/-- One Hecke level multiplies the model error by the contraction `s`. -/
theorem predictedMAE_succ (C s : R) {k : ℕ} (hk : 3 ≤ k) :
    predictedMAE C s (k + 1) = s * predictedMAE C s k := by
  unfold predictedMAE
  rw [show k + 1 - 3 = (k - 3) + 1 by omega, pow_succ]
  ring

/-- Ring form of `MAE(H_k) = C · r^{-(k-3)}`, with no fraction: if `r · s = 1`
    then `r^(k-3) · MAE(H_k) = C`. -/
theorem predictedMAE_mul_rate_pow (C r s : R) (hrs : r * s = 1) (k : ℕ) :
    r ^ (k - 3) * predictedMAE C s k = C := by
  unfold predictedMAE
  rw [mul_left_comm, ← mul_pow, hrs, one_pow, mul_one]

end Ring

/-- **Hecke convergence bound (symbolic).**  For any base error `C ≥ 0` and
    any rate `r > 1`, the model error `C · r^{-(k-3)}` falls below every
    positive floor `ε` from some Hecke level on.  Archimedean: it uses the
    order and the archimedean property of `ℝ`.

    Which level reaches a given measurement floor depends on the fitted
    `C` and `r`; that comparison is in
    `rem:hecke-convergence-bound-measured-comparison`, not here. -/
theorem hecke_convergence_bound (C r : ℝ) (hC : 0 ≤ C) (hr : 1 < r)
    (ε : ℝ) (hε : 0 < ε) :
    ∃ K : ℕ, ∀ k, K ≤ k → predictedMAE C r⁻¹ k < ε := by
  have hs0 : 0 ≤ r⁻¹ := inv_nonneg.mpr (by linarith)
  have hs1 : r⁻¹ < 1 := inv_lt_one_of_one_lt₀ hr
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one (show 0 < ε / (C + 1) by positivity) hs1
  refine ⟨n + 3, fun k hk => ?_⟩
  unfold predictedMAE
  have hpow : r⁻¹ ^ (k - 3) ≤ r⁻¹ ^ n :=
    pow_le_pow_of_le_one hs0 hs1.le (by omega)
  have hC1 : 0 < C + 1 := by linarith
  calc C * r⁻¹ ^ (k - 3) ≤ (C + 1) * r⁻¹ ^ n := by
        apply mul_le_mul (by linarith) hpow (pow_nonneg hs0 _) hC1.le
    _ < (C + 1) * (ε / (C + 1)) := mul_lt_mul_of_pos_left hn hC1
    _ = ε := by field_simp

end QOU.BraidKnot
