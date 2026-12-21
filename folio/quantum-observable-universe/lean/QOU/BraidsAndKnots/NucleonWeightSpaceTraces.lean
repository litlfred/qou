import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.Data.Matrix.Mul
import Mathlib.Tactic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases
import QOU.Core.BraidWordIntertwine

/-!
# The proton and neutron weight spaces carry isomorphic braid actions

Level-2 Jimbo braiding on `(C²)^{⊗3}`, `h = q - q⁻¹`. The weight space of weight `(2,1)`
(two `e₁`, one `e₂`; basis `e₁e₁e₂, e₁e₂e₁, e₂e₁e₁`) and the weight space of weight `(1,2)`
(basis `e₁e₂e₂, e₂e₁e₂, e₂e₂e₁`) are preserved by `σ₁ = Ř ⊗ 1` and `σ₂ = 1 ⊗ Ř`.
On them the generators act by the 3×3 matrices `A₁, A₂` and `B₁, B₂` below.

This file gives an explicit invertible `P` with `P Aᵢ = Bᵢ P`. So the plain trace of every
braid word is the same on the two weight spaces. Consequence: the quantum trace restricted to
the two weight spaces differs only by the scalar by which `K^{⊗3}` acts. This is the
permutation-module half of the level-2 weight-space result (np-splitting audit §13–§15).
No numerical value enters.
-/

namespace QOU.BraidsAndKnots.NucleonWeightSpaceTraces

open Matrix

section Defs

/-! The matrices are defined over any commutative ring, with `q⁻¹` read as `Ring.inverse q`
(over a field this is `q⁻¹`, by the simp lemma `Ring.inverse_eq_inv'`). The theorems below
are stated over a commutative ring with `q` a unit (owner ruling 2026-12-07: no fractions). -/

variable {R : Type*} [CommRing R]

/-- `σ₁` on the `(2,1)` weight space. -/
noncomputable def A₁ (q : R) : Matrix (Fin 3) (Fin 3) R :=
  !![q, 0, 0; 0, 0, 1; 0, 1, q - Ring.inverse q]
/-- `σ₂` on the `(2,1)` weight space. -/
noncomputable def A₂ (q : R) : Matrix (Fin 3) (Fin 3) R :=
  !![0, 1, 0; 1, q - Ring.inverse q, 0; 0, 0, q]
/-- `σ₁` on the `(1,2)` weight space. -/
noncomputable def B₁ (q : R) : Matrix (Fin 3) (Fin 3) R :=
  !![0, 1, 0; 1, q - Ring.inverse q, 0; 0, 0, q]
/-- `σ₂` on the `(1,2)` weight space. -/
noncomputable def B₂ (q : R) : Matrix (Fin 3) (Fin 3) R :=
  !![q, 0, 0; 0, 0, 1; 0, 1, q - Ring.inverse q]

/-- The intertwiner. -/
noncomputable def P (q : R) : Matrix (Fin 3) (Fin 3) R :=
  !![Ring.inverse q ^ 2, Ring.inverse q, 0; Ring.inverse q, 0, Ring.inverse q; 0, Ring.inverse q, 1]

/-- A braid word in `σ₁, σ₂` (`true` = `σ₁`), evaluated in any monoid. -/
def word {A : Type*} [Monoid A] (X Y : A) : List Bool → A
  | [] => 1
  | b :: w => (if b then X else Y) * word X Y w

theorem word_eq_wordM {A : Type*} [Monoid A] (X Y : A) (w : List Bool) :
    word X Y w = QOU.Core.BraidWordIntertwine.wordM X Y w := by
  induction w with
  | nil => rfl
  | cons b w ih => simp only [word, QOU.Core.BraidWordIntertwine.wordM, ih]

end Defs

variable {R : Type*} [CommRing R]

theorem intertwine₁ (q : R) (hq : IsUnit q) : P q * A₁ q = B₁ q * P q := by
  have h := Ring.mul_inverse_cancel q hq
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [P, A₁, B₁, Matrix.mul_apply, Fin.sum_univ_three] <;> grind

theorem intertwine₂ (q : R) (hq : IsUnit q) : P q * A₂ q = B₂ q * P q := by
  have h := Ring.mul_inverse_cancel q hq
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [P, A₂, B₂, Matrix.mul_apply, Fin.sum_univ_three] <;> grind

theorem det_P (q : R) (hq : IsUnit q) :
    (P q).det = -(q ^ 2 + 1) * Ring.inverse q ^ 4 := by
  have h := Ring.mul_inverse_cancel q hq
  simp [P, Matrix.det_fin_three]; grind

theorem intertwine_word (q : R) (hq : IsUnit q) (w : List Bool) :
    P q * word (A₁ q) (A₂ q) w = word (B₁ q) (B₂ q) w * P q := by
  rw [word_eq_wordM, word_eq_wordM]
  exact QOU.Core.BraidWordIntertwine.intertwine_wordM (intertwine₁ q hq) (intertwine₂ q hq) w

/-- **Equal plain traces.** For `q` and `q² + 1` units, every braid word has the same
trace on the neutron-type `(2,1)` and the proton-type `(1,2)` weight spaces (`d = e₁`, owner
ruling 2026-12-05). -/
theorem trace_word_eq (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) (w : List Bool) :
    trace (word (A₁ q) (A₂ q) w) = trace (word (B₁ q) (B₂ q) w) := by
  have hdet : IsUnit (P q).det := by
    rw [det_P q hq]
    exact (hq2.neg.mul (hq.ringInverse.pow 4))
  have hP : IsUnit (P q) := (Matrix.isUnit_iff_isUnit_det _).2 hdet
  rw [word_eq_wordM, word_eq_wordM]
  exact QOU.Core.BraidWordIntertwine.trace_wordM_eq Matrix.trace Matrix.trace_mul_comm hP
    (intertwine₁ q hq) (intertwine₂ q hq) w

/-- **Quantum-trace ratio of the two nucleon weight spaces.** `K^{⊗3}`, `K = diag(q, q⁻¹)`, acts
on the `(2,1)` weight space (two `e₁`) by the scalar `q` and on the `(1,2)` weight space by
`q⁻¹`. With equal plain traces (`trace_word_eq`) the two quantum traces differ by exactly
`q²`, for every braid word. -/
theorem quantumTrace_ratio (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) (w : List Bool) :
    q * trace (word (A₁ q) (A₂ q) w) =
      q ^ 2 * (Ring.inverse q * trace (word (B₁ q) (B₂ q) w)) := by
  rw [trace_word_eq q hq hq2 w, ← mul_assoc, sq, mul_assoc q q, Ring.mul_inverse_cancel q hq,
    mul_one]

/-- Quantum trace of the braid word `w` on the neutron weight space `(2,1)`, where `K^{⊗3}`
acts by `q`. -/
noncomputable def qtrNeutron (q : R) (w : List Bool) : R :=
  q * trace (word (A₁ q) (A₂ q) w)

/-- Quantum trace of the braid word `w` on the proton weight space `(1,2)`, where `K^{⊗3}`
acts by `q⁻¹`. -/
noncomputable def qtrProton (q : R) (w : List Bool) : R :=
  Ring.inverse q * trace (word (B₁ q) (B₂ q) w)

/-- The neutron and proton quantum traces differ by the factor `q²`, for every word. -/
theorem qtrNeutron_eq (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) (w : List Bool) :
    qtrNeutron q w = q ^ 2 * qtrProton q w :=
  quantumTrace_ratio q hq hq2 w

end QOU.BraidsAndKnots.NucleonWeightSpaceTraces
