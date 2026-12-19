/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.QuarkMassConditionalConjectures

/-!
# The `q`-Clebsch `-q^{±4}[3]_q` is the `q`-traceless `B − L` weight

`conj:heavy-quark-yukawa-boundary-locks` takes the Georgi–Jarlskog Clebsch to be
`g = -q^{±4}[3]_q`. Classically the Clebsch `-3` is the lepton entry of the traceless
`B − L` generator `diag(1, 1, 1, -3)` of `su(4)` on the fundamental
(`HeavyQuarkGeorgiJarlskogClebsch.georgi_jarlskog_BL_trace_zero`).

For `U_q(sl₄)` the trace that kills the adjoint is the quantum trace. On the
fundamental it weights the four weight vectors by `q^{2ρ} = (q³, q, q⁻¹, q⁻³)`.
Fix the three quark entries at `1` and put the lepton entry `λ` at an end of the
weight chain. Then `q`-tracelessness forces `λ = -q^{4}[3]_q` (lepton at the
`q⁻³` end) or `λ = -q^{-4}[3]_q` (lepton at the `q³` end). These are the two signs
of the exponent that the conjecture allows. A lepton in a middle slot gives a different
Laurent polynomial with the same classical value `-3` (`middle_slot_value`).

This derives the value of `g` from the hypothesis that the Clebsch is the
`q`-traceless `B − L` weight. It does not prove the boundary locks themselves.

Everything is over a generic `[CommRing R]` with `q * qinv = 1`; no division.
-/

set_option autoImplicit false

namespace QOU.StandardModel.QTracelessBLClebsch

open QOU.StandardModel.QuarkMassConditionalConjectures

variable {R : Type*} [CommRing R]

/-- Quantum trace of `diag(a₁, a₂, a₃, a₄)` on the fundamental of `U_q(sl₄)`:
`q³a₁ + q a₂ + q⁻¹a₃ + q⁻³a₄`. -/
def qTrace4 (q qinv a₁ a₂ a₃ a₄ : R) : R :=
  q ^ 3 * a₁ + q * a₂ + qinv * a₃ + qinv ^ 3 * a₄

/-- The quantum trace of `diag(1, 1, 1, λ)` is `q⁻³ (λ + q⁴[3]_q)`. -/
theorem qTrace4_lepton_last (q qinv lam : R) (h : q * qinv = 1) :
    qTrace4 q qinv 1 1 1 lam = qinv ^ 3 * (lam + q ^ 4 * qThree q qinv) := by
  unfold qTrace4 qThree
  linear_combination
    (-((q ^ 3 + q) * (1 + q * qinv + (q * qinv) ^ 2)
      + qinv * (1 + q * qinv + (q * qinv) ^ 2 + (q * qinv) ^ 3))) * h

/-- The quantum trace of `diag(λ, 1, 1, 1)` is `q³ (λ + q⁻⁴[3]_q)`. -/
theorem qTrace4_lepton_first (q qinv lam : R) (h : q * qinv = 1) :
    qTrace4 q qinv lam 1 1 1 = q ^ 3 * (lam + qinv ^ 4 * qThree q qinv) := by
  unfold qTrace4 qThree
  linear_combination
    (-((qinv ^ 3 + qinv) * (1 + q * qinv + (q * qinv) ^ 2)
      + q * (1 + q * qinv + (q * qinv) ^ 2 + (q * qinv) ^ 3))) * h

private theorem cube_unit (q qinv : R) (h : q * qinv = 1) : q ^ 3 * qinv ^ 3 = 1 := by
  calc q ^ 3 * qinv ^ 3 = (q * qinv) ^ 3 := by ring
    _ = 1 := by rw [h]; ring

/-- Lepton at the `q⁻³` end: `diag(1, 1, 1, λ)` is `q`-traceless exactly when
`λ = -q⁴[3]_q`. -/
theorem lepton_last_iff (q qinv lam : R) (h : q * qinv = 1) :
    qTrace4 q qinv 1 1 1 lam = 0 ↔ lam = -(q ^ 4 * qThree q qinv) := by
  rw [qTrace4_lepton_last q qinv lam h]
  constructor
  · intro ht
    have : lam + q ^ 4 * qThree q qinv = 0 := by
      calc lam + q ^ 4 * qThree q qinv
          = q ^ 3 * (qinv ^ 3 * (lam + q ^ 4 * qThree q qinv)) := by
            rw [← mul_assoc, cube_unit q qinv h, one_mul]
        _ = 0 := by rw [ht, mul_zero]
    linear_combination this
  · intro hl
    rw [hl]; ring

/-- Lepton at the `q³` end: `diag(λ, 1, 1, 1)` is `q`-traceless exactly when
`λ = -q⁻⁴[3]_q`. -/
theorem lepton_first_iff (q qinv lam : R) (h : q * qinv = 1) :
    qTrace4 q qinv lam 1 1 1 = 0 ↔ lam = -(qinv ^ 4 * qThree q qinv) := by
  rw [qTrace4_lepton_first q qinv lam h]
  constructor
  · intro ht
    have : lam + qinv ^ 4 * qThree q qinv = 0 := by
      calc lam + qinv ^ 4 * qThree q qinv
          = qinv ^ 3 * (q ^ 3 * (lam + qinv ^ 4 * qThree q qinv)) := by
            rw [← mul_assoc, mul_comm (qinv ^ 3), cube_unit q qinv h, one_mul]
        _ = 0 := by rw [ht, mul_zero]
    linear_combination this
  · intro hl
    rw [hl]; ring

/-- The two end slots give exactly the two values the conjecture allows for `g`
(field `clebsch_eq` of `HeavyQuarkYukawaBoundaryLocks`). -/
theorem end_slot_values_are_qClebsch (q qinv lam : R) (h : q * qinv = 1) :
    (qTrace4 q qinv 1 1 1 lam = 0 ∨ qTrace4 q qinv lam 1 1 1 = 0) ↔
      (lam = -(q ^ 4 * qThree q qinv) ∨ lam = -(qinv ^ 4 * qThree q qinv)) := by
  rw [lepton_last_iff q qinv lam h, lepton_first_iff q qinv lam h]

/-- Lepton in the second slot: the quantum trace is `q (λ + q² + q⁻² + q⁻⁴)`, so
`q`-tracelessness gives `λ = -(q² + q⁻² + q⁻⁴)`. As a Laurent polynomial this differs
from both `-q^{±4}[3]_q`; all three agree at `q = 1`, where each is `-3`. -/
theorem middle_slot_value (q qinv lam : R) (h : q * qinv = 1) :
    qTrace4 q qinv 1 lam 1 1 = q * (lam + q ^ 2 + qinv ^ 2 + qinv ^ 4) := by
  unfold qTrace4
  linear_combination (-(qinv + qinv ^ 3)) * h

/-- At `q = 1` both end values are the classical Georgi–Jarlskog Clebsch `-3`. -/
theorem end_values_at_one :
    -((1 : ℤ) ^ 4 * qThree (1 : ℤ) 1) = -3 := by
  norm_num [qThree]

end QOU.StandardModel.QTracelessBLClebsch
