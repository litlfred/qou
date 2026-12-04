import Mathlib.Algebra.Order.Field.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity

/-!
# One trace on `H₃(q)` for both Q_β gaps: the electron anchor bounds the chirality expectation

Two Q_β routes in the corpus read one block-weighted trace on `H₃(q)`,
`τ = y₃·χ₍₃₎ + y₂₁·χ₍₂,₁₎ + y₁₁₁·χ₍₁³₎`:

* the ε route uses the chirality expectation `τ(J) = y₃ − y₁₁₁`
  (`QBetaChiralityReduction`);
* the 9-strand route uses the electron anchor `τ_e = τ(σ₁σ₂σ₁)` (the ruled unit of
  `cal1_unique`).

## Results

* `chi21_w0_eq_zero` (field): on the 2-dimensional representation with eigenvalues `q, −q⁻¹`
  the generators satisfy the braid and Hecke relations and `tr(σ₁σ₂σ₁) = 0`. So neither
  quantity sees `y₂₁`.
* `tauE_sub_tauJ` (commutative ring): `τ_e − q³·τ(J) = (q³ − q⁻³)·y₁₁₁`, where
  `τ_e = q³·y₃ − q⁻³·y₁₁₁`.
* `tauE_ge_tauJ` (ordered field, `1 ≤ q`): if `0 ≤ y₁₁₁`, then `q³·τ(J) ≤ τ_e`.
  Equality holds on `y₁₁₁ = 0`, which is convention D.
* `shared_trace_needs_negative_sign_block`: if the two values asked of one trace satisfy
  `τ_e < q³·τ(J)`, the sign-block weight is negative, so the trace is not a state.

## Scope

No measured value enters any statement. The comparison with what Q_β would need, and the
four target pairs (all of which have `τ_e < q³·τ(J)`), are in
`docs/audits/2026-12-04-qbeta-shared-trace-rule-findings.md` and
`computations/qbeta/qbeta_shared_trace_rule_probe.py`, outside the proofs.
-/

namespace QOU.Confinement.QBetaSharedTraceRule

open Matrix

section Rep

variable {K : Type*} [Field K]

/-- First generator of the 2-dimensional representation of `H₃(q)`. -/
def S1 (q qi : K) : Matrix (Fin 2) (Fin 2) K := !![q, 0; 1, -qi]

/-- Second generator of the 2-dimensional representation of `H₃(q)`. -/
def S2 (q qi : K) : Matrix (Fin 2) (Fin 2) K := !![-qi, 1; 0, q]

private lemma qi_eq (q qi : K) (hqi : q * qi = 1) : q ≠ 0 ∧ qi = q⁻¹ :=
  ⟨left_ne_zero_of_mul_eq_one hqi, eq_inv_of_mul_eq_one_right hqi⟩

theorem braid_rel (q qi : K) (hqi : q * qi = 1) :
    S1 q qi * S2 q qi * S1 q qi = S2 q qi * S1 q qi * S2 q qi := by
  obtain ⟨hq, rfl⟩ := qi_eq q qi hqi
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [S1, S2, Matrix.mul_apply, Fin.sum_univ_two] <;> (try field_simp) <;> (try ring_nf) <;> (try simp)

theorem hecke_rel_S1 (q qi : K) (hqi : q * qi = 1) :
    S1 q qi * S1 q qi = (q - qi) • S1 q qi + 1 := by
  obtain ⟨hq, rfl⟩ := qi_eq q qi hqi
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [S1, Matrix.mul_apply, Fin.sum_univ_two] <;> field_simp <;> ring

theorem hecke_rel_S2 (q qi : K) (hqi : q * qi = 1) :
    S2 q qi * S2 q qi = (q - qi) • S2 q qi + 1 := by
  obtain ⟨hq, rfl⟩ := qi_eq q qi hqi
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [S2, Matrix.mul_apply, Fin.sum_univ_two] <;> field_simp <;> ring

/-- **`χ₍₂,₁₎(σ₁σ₂σ₁) = 0`.** -/
theorem chi21_w0_eq_zero (q qi : K) (hqi : q * qi = 1) :
    (S1 q qi * S2 q qi * S1 q qi).trace = 0 := by
  simp [S1, S2, Matrix.trace, Fin.sum_univ_two]
  linear_combination (qi - q) * hqi

end Rep

section Ring

variable {R : Type*} [CommRing R]

/-- The electron anchor of a block-weighted trace (`χ₍₃₎ = q³`, `χ₍₂,₁₎ = 0`, `χ₍₁³₎ = −q⁻³`). -/
def tauE (q qi y₃ y₁₁₁ : R) : R := q ^ 3 * y₃ - qi ^ 3 * y₁₁₁

/-- The chirality expectation of a block-weighted trace. -/
def tauJ (y₃ y₁₁₁ : R) : R := y₃ - y₁₁₁

/-- **The two Q_β readings of one trace differ by the sign-block weight.** -/
theorem tauE_sub_tauJ (q qi y₃ y₁₁₁ : R) :
    tauE q qi y₃ y₁₁₁ - q ^ 3 * tauJ y₃ y₁₁₁ = (q ^ 3 - qi ^ 3) * y₁₁₁ := by
  unfold tauE tauJ; ring

end Ring

section Ordered

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

theorem qi_cube_le_q_cube (q qi : K) (hqi : q * qi = 1) (hq : 1 ≤ q) :
    qi ^ 3 ≤ q ^ 3 := by
  have hq0 : 0 < q := by linarith
  have hqi0 : 0 < qi := by
    by_contra h
    push_neg at h
    nlinarith
  have hqi1 : qi ≤ 1 := by nlinarith
  have : qi ≤ q := le_trans hqi1 hq
  exact pow_le_pow_left₀ hqi0.le this 3

/-- **On a positive trace the electron anchor is at least `q³` times the chirality
expectation.** Equality on `y₁₁₁ = 0` (convention D). -/
theorem tauE_ge_tauJ (q qi y₃ y₁₁₁ : K) (hqi : q * qi = 1) (hq : 1 ≤ q)
    (hy : 0 ≤ y₁₁₁) :
    q ^ 3 * tauJ y₃ y₁₁₁ ≤ tauE q qi y₃ y₁₁₁ := by
  have h := tauE_sub_tauJ q qi y₃ y₁₁₁
  have hc := qi_cube_le_q_cube q qi hqi hq
  have : 0 ≤ (q ^ 3 - qi ^ 3) * y₁₁₁ := mul_nonneg (by linarith) hy
  linarith

/-- **Joint exclusion.** If one trace is asked for a chirality expectation `a` and an electron
anchor `b` with `b < q³·a`, its sign-block weight is negative. -/
theorem shared_trace_needs_negative_sign_block (q qi y₃ y₁₁₁ a b : K)
    (hqi : q * qi = 1) (hq : 1 ≤ q)
    (ha : tauJ y₃ y₁₁₁ = a) (hb : tauE q qi y₃ y₁₁₁ = b) (hlt : b < q ^ 3 * a) :
    y₁₁₁ < 0 := by
  by_contra h
  push_neg at h
  have := tauE_ge_tauJ q qi y₃ y₁₁₁ hqi hq h
  rw [ha, hb] at this
  linarith

end Ordered

end QOU.Confinement.QBetaSharedTraceRule
