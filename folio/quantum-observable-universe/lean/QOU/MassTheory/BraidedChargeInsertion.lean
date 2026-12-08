/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.Ring

/-!
# QOU.MassTheory.BraidedChargeInsertion — the non-adjacent charge pair, carried by a crossing

On the proton `(2,1)` weight space of `(C²)^{⊗3}` (basis `e₁e₁e₂, e₁e₂e₁, e₂e₁e₁`) the static
pair operators `9Q₁₂, 9Q₂₃, 9Q₁₃` sum to `0`, so the all-pairs charge insertion against the
Borromean word `V³ = (σ₁σ₂⁻¹)³` vanishes. In a braided category the non-adjacent pair is carried
next to its partner by a crossing: `Q₁₃^{1±} = σ₁^{±1} Q₂₃ σ₁^{∓1}` and
`Q₁₃^{2±} = σ₂^{∓1} Q₁₂ σ₂^{±1}`. This file computes `tr(Q₁₃^{br} V³)` for all four in closed form,
and the bar-symmetric average of the braided all-pairs insertion.

The matrices are written out here with the same entries as `NucleonWeightSpaceTraces` (`σ₁, σ₂`)
and `NucleonWeightSpaceTwoTerm` (`σ₂⁻¹`, `Q₁₂, Q₂₃` in ninth-units), so the file does not depend
on their build state. `q⁻¹` is `Ring.inverse q`; every theorem is over a commutative ring with
`q` a unit. No numerical value enters.
-/

namespace QOU.MassTheory.BraidedChargeInsertion

open Matrix

variable {R : Type*} [CommRing R]

/-- `σ₁` on `(2,1)`. -/
noncomputable def s1 (q : R) : Matrix (Fin 3) (Fin 3) R :=
  !![q, 0, 0; 0, 0, 1; 0, 1, q - Ring.inverse q]
/-- `σ₁⁻¹` on `(2,1)`. -/
noncomputable def s1i (q : R) : Matrix (Fin 3) (Fin 3) R :=
  !![Ring.inverse q, 0, 0; 0, -(q - Ring.inverse q), 1; 0, 1, 0]
/-- `σ₂` on `(2,1)`. -/
noncomputable def s2 (q : R) : Matrix (Fin 3) (Fin 3) R :=
  !![0, 1, 0; 1, q - Ring.inverse q, 0; 0, 0, q]
/-- `σ₂⁻¹` on `(2,1)`. -/
noncomputable def s2i (q : R) : Matrix (Fin 3) (Fin 3) R :=
  !![-(q - Ring.inverse q), 1, 0; 1, 0, 0; 0, 0, Ring.inverse q]
/-- `9Q₁₂` on `(2,1)`. -/
def q12 : Matrix (Fin 3) (Fin 3) R := !![4, 0, 0; 0, -2, 0; 0, 0, -2]
/-- `9Q₂₃` on `(2,1)`. -/
def q23 : Matrix (Fin 3) (Fin 3) R := !![-2, 0, 0; 0, -2, 0; 0, 0, 4]
/-- `9Q₁₃` (static) on `(2,1)`. -/
def q13 : Matrix (Fin 3) (Fin 3) R := !![-2, 0, 0; 0, 4, 0; 0, 0, -2]
/-- `V³ = (σ₁σ₂⁻¹)³`. -/
noncomputable def v3 (q : R) : Matrix (Fin 3) (Fin 3) R :=
  (s1 q * s2i q) * (s1 q * s2i q) * (s1 q * s2i q)

/-- The static all-pairs sum vanishes on `(2,1)`. -/
theorem static_allPairs : (q12 + q23 + q13 : Matrix (Fin 3) (Fin 3) R) = 0 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [q12, q23, q13] <;> norm_num

theorem trace_q13_1p (q : R) (hq : IsUnit q) :
    trace ((s1 q * q23 * s1i q) * v3 q) =
      2 * (q - 1) ^ 3 * (q + 1) ^ 3 * (q ^ 6 + 2) * Ring.inverse q ^ 6 := by
  have h := Ring.mul_inverse_cancel q hq
  simp [q23, v3, s1, s1i, s2i, Matrix.trace_fin_three, Matrix.mul_apply, Fin.sum_univ_three]
  grind

theorem trace_q13_1m (q : R) (hq : IsUnit q) :
    trace ((s1i q * q23 * s1 q) * v3 q) =
      2 * (q - 1) ^ 3 * (q + 1) ^ 3 * (q ^ 6 - 3 * q ^ 4 - 1) * Ring.inverse q ^ 6 := by
  have h := Ring.mul_inverse_cancel q hq
  simp [q23, v3, s1, s1i, s2i, Matrix.trace_fin_three, Matrix.mul_apply, Fin.sum_univ_three]
  grind

theorem trace_q13_2p (q : R) (hq : IsUnit q) :
    trace ((s2i q * q12 * s2 q) * v3 q) =
      2 * (q - 1) ^ 3 * (q + 1) ^ 3 * (q ^ 6 + 3 * q ^ 2 - 1) * Ring.inverse q ^ 6 := by
  have h := Ring.mul_inverse_cancel q hq
  simp [q12, v3, s1, s2, s2i, Matrix.trace_fin_three, Matrix.mul_apply, Fin.sum_univ_three]
  grind

theorem trace_q13_2m (q : R) (hq : IsUnit q) :
    trace ((s2 q * q12 * s2i q) * v3 q) =
      -2 * (q - 1) ^ 3 * (q + 1) ^ 3 * (2 * q ^ 6 + 1) * Ring.inverse q ^ 6 := by
  have h := Ring.mul_inverse_cancel q hq
  simp [q12, v3, s1, s2, s2i, Matrix.trace_fin_three, Matrix.mul_apply, Fin.sum_univ_three]
  grind

theorem trace_qAdj (q : R) (hq : IsUnit q) :
    trace ((q12 + q23) * v3 q) =
      -2 * (q - 1) ^ 4 * (q + 1) ^ 4 * (q ^ 4 + q ^ 2 + 1) * Ring.inverse q ^ 6 := by
  have h := Ring.mul_inverse_cancel q hq
  simp [q12, q23, v3, s1, s2i, Matrix.trace_fin_three, Matrix.mul_apply, Fin.sum_univ_three]
  grind

/-- **Bar-symmetric braided all-pairs insertion.** Four times the averaged insertion
`4(Q₁₂ + Q₂₃) + Σ Q₁₃^{br}` traced against `V³` is `−6 (q−1)⁴ (q+1)⁴ (q²+1)² q⁻⁶`: it vanishes to
fourth order in `q − 1`, where each single braided form vanishes only to third order. -/
theorem trace_braidedAllPairs_avg (q : R) (hq : IsUnit q) :
    4 * trace ((q12 + q23) * v3 q) + trace ((s1 q * q23 * s1i q) * v3 q)
      + trace ((s1i q * q23 * s1 q) * v3 q) + trace ((s2i q * q12 * s2 q) * v3 q)
      + trace ((s2 q * q12 * s2i q) * v3 q) =
      -6 * (q - 1) ^ 4 * (q + 1) ^ 4 * (q ^ 2 + 1) ^ 2 * Ring.inverse q ^ 6 := by
  rw [trace_qAdj q hq, trace_q13_1p q hq, trace_q13_1m q hq, trace_q13_2p q hq,
    trace_q13_2m q hq]
  ring

end QOU.MassTheory.BraidedChargeInsertion
