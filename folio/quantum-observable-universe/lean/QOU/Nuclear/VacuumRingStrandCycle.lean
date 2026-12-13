/-
Copyright (c) 2026 QOU authors. Released under CC BY 4.0.

# Strand tree versus strand cycle in the vacuum ring, smallest case (three strands)

Bonds are Temperley–Lieb cup–caps `e = q − σ` (owner ruling 2026-12-07). The Markov trace on
`TL₃` with loop value `d = q + q⁻¹` is the weighted sum over standard modules
`tr(X) = d⁻³ · ([4]_q · χ₃(X) + [2]_q · χ₁(X))`
[Goodman–de la Harpe–Jones, *Coxeter graphs and towers of algebras*, §2.8; Jones 1983].
Here `χ₃` is the one-dimensional module (every `eᵢ` acts by `0`) and `χ₁` the two-dimensional
link-state module, written out below.

We prove, ring-first over any commutative ring with `q * qi = 1`:

* the two matrices satisfy the `TL₃` relations with loop value `d`;
* the strand **tree** `e₀ e₁` has trace numerator `T = d` (so `tr = d⁻²`);
* the strand **cycle** `e₀ e₁ (σ₁ e₀ σ₁⁻¹)` has `T = −qi³ · d` (so `tr = −q⁻³ d⁻²`), and its mirror
  `e₀ e₁ (σ₁⁻¹ e₀ σ₁)` has `T = −q³ · d`.

So closing the cycle adds no factor `d⁻¹`; it multiplies by `−q^{∓3}`. This is the `n = 3` case of the
nine-strand probe `computations/probes/port_cap_channel_weighted/tl_strand_graph_test.py`.
It is a finite check, not the general rule for strand graphs, which stays open.
-/
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

namespace QOU.Nuclear.VacuumRingStrandCycle

open Matrix

variable {R : Type*} [CommRing R] (q qi : R)

/-- Loop value `d = [2]_q`. -/
def loopD : R := q + qi

/-- `e₀` on the link-state module `W₁` (basis: cup at `01`, cup at `12`). -/
def E0 : Matrix (Fin 2) (Fin 2) R := !![q + qi, 1; 0, 0]

/-- `e₁` on `W₁`. -/
def E1 : Matrix (Fin 2) (Fin 2) R := !![0, 0; 1, q + qi]

/-- `σ₁ = q − e₁`, written out (see `S1_eq`). -/
def S1 : Matrix (Fin 2) (Fin 2) R := !![q, 0; -1, -qi]

/-- `σ₁⁻¹ = q⁻¹ − e₁`, written out (see `S1inv_eq`). -/
def S1inv : Matrix (Fin 2) (Fin 2) R := !![qi, 0; -1, -q]

theorem S1_eq : S1 q qi = q • (1 : Matrix (Fin 2) (Fin 2) R) - E1 q qi := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [S1, E1]

theorem S1inv_eq : S1inv q qi = qi • (1 : Matrix (Fin 2) (Fin 2) R) - E1 q qi := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [S1inv, E1]

theorem E0_sq : E0 q qi * E0 q qi = loopD q qi • E0 q qi := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [E0, loopD, Matrix.mul_apply, Fin.sum_univ_two]

theorem E1_sq : E1 q qi * E1 q qi = loopD q qi • E1 q qi := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [E1, loopD, Matrix.mul_apply, Fin.sum_univ_two]

theorem E0_E1_E0 : E0 q qi * E1 q qi * E0 q qi = E0 q qi := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [E0, E1, Matrix.mul_apply, Fin.sum_univ_two]

theorem E1_E0_E1 : E1 q qi * E0 q qi * E1 q qi = E1 q qi := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [E0, E1, Matrix.mul_apply, Fin.sum_univ_two]

theorem S1_mul_S1inv (hq : q * qi = 1) : S1 q qi * S1inv q qi = 1 := by
  rw [Matrix.one_fin_two]
  simp [S1, S1inv, hq, mul_comm qi q]

/-- Markov-trace numerator `T` of a word that contains a cup–cap, so `χ₃ = 0`:
`T = [2]_q · χ₁`, and `tr = T / d³`. -/
def traceNum (X : Matrix (Fin 2) (Fin 2) R) : R := loopD q qi * X.trace

/-- Strand tree: `T(e₀ e₁) = d`. -/
theorem traceNum_tree : traceNum q qi (E0 q qi * E1 q qi) = loopD q qi := by
  simp [traceNum, E0, E1, loopD, Matrix.trace_fin_two]

/-- Strand cycle, positive band: `T(e₀ e₁ σ₁ e₀ σ₁⁻¹) = −qi³ · d`. -/
theorem traceNum_cycle_pos (hq : q * qi = 1) :
    traceNum q qi (E0 q qi * E1 q qi * (S1 q qi * E0 q qi * S1inv q qi)) =
      -(qi ^ 3) * loopD q qi := by
  simp only [traceNum, E0, E1, S1, S1inv, loopD, Matrix.trace_fin_two, Matrix.mul_fin_two,
    Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.empty_val', Matrix.cons_val_fin_one, Matrix.head_cons, Matrix.head_fin_const]
  linear_combination (-qi * (q + qi)) * hq

/-- Strand cycle, negative band: `T(e₀ e₁ σ₁⁻¹ e₀ σ₁) = −q³ · d`. -/
theorem traceNum_cycle_neg (hq : q * qi = 1) :
    traceNum q qi (E0 q qi * E1 q qi * (S1inv q qi * E0 q qi * S1 q qi)) =
      -(q ^ 3) * loopD q qi := by
  simp only [traceNum, E0, E1, S1, S1inv, loopD, Matrix.trace_fin_two, Matrix.mul_fin_two,
    Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.empty_val', Matrix.cons_val_fin_one, Matrix.head_cons, Matrix.head_fin_const]
  linear_combination (-q * (q + qi)) * hq

end QOU.Nuclear.VacuumRingStrandCycle
