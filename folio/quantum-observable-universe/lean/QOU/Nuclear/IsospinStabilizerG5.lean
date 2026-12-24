import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FinCases

/-!
# `QOU.Nuclear.IsospinStabilizerG5` — the maximal-stabilizer argument for gap G5 (issue #11207)

Michel's theorem makes a point with maximal (isolated) stabilizer critical for every invariant
energy.  On two isospin-½ nucleons the state with the largest stabilizer is the isospin singlet.
This file proves, over any commutative ring, the two facts that decide what that argument can and
cannot say about G5 (which isospin state a nucleus sits in).

## What is proved

1. `tensorAct_singlet`: every `g ⊗ g` multiplies the singlet by `det g`, so every `g` with
   `det g = 1` fixes it.  The singlet's stabilizer is the whole of `SL₂`.
2. `tensorAct_swap`: `g ⊗ g` commutes with the swap `P`, so `H(a, b) = a + b P` is an invariant
   operator for every `a, b`.
3. `invariantH_singlet`, `invariantH_triplet`: the singlet and the triplet vector `|pp⟩` are
   eigenvectors of every `H(a, b)`, with eigenvalues `a − b` and `a + b`.  This is the criticality
   Michel and Palais give.
4. `singlet_lower_iff`, `invariantH_singlet_below_iff` (operator form), `both_orders_occur`: the singlet lies below the triplet iff `0 < b`, and
   both signs of `b` give invariant operators.  So maximal stabilizer gives criticality, never the
   ground state: the order is the sign of the exchange coupling (gap A), not a symmetry fact.

## What is NOT proved here

* The p-shell table (`computations/probes/g5_isospin_stabilizer/`): the stabilizer selects no
  isospin that Wigner's most-symmetric spatial diagram plus Pauli has not already selected, ties
  the two Pauli-allowed s-wave channels `(S,T) = (1,0)` and `(0,1)`, and at `T_z ≠ 0` gives the
  isospin factor stabilizer `U(1)` for every `T`.  That is a computation, recorded in
  `docs/audits/2026-12-04-g5-isospin-stabilizer.md`.
* Anything in MeV.  No measured value enters.

Refs: L. Michel, C. R. Acad. Sci. Paris 272 (1971) 433–436;
R. Palais, Comm. Math. Phys. 69 (1979) 19–30; [leitner2026] chapter "nuclear interactions", G5.
-/

namespace QOU.Nuclear.IsospinStabilizerG5

open Matrix

variable {R : Type*} [CommRing R]

/-- A two-nucleon isospin vector: amplitudes `v i j` on `|i⟩ ⊗ |j⟩`, `0 = p`, `1 = n`. -/
abbrev TwoIso (R : Type*) := Fin 2 → Fin 2 → R

/-- The action of `g ⊗ g`. -/
def tensorAct (g : Matrix (Fin 2) (Fin 2) R) (v : TwoIso R) : TwoIso R :=
  fun i j => ∑ k, ∑ l, g i k * g j l * v k l

/-- The swap (exchange) operator `P`. -/
def swap (v : TwoIso R) : TwoIso R := fun i j => v j i

/-- The isospin singlet `|pn⟩ − |np⟩`. -/
def singlet : TwoIso R := fun i j => if i = 0 ∧ j = 1 then 1 else if i = 1 ∧ j = 0 then -1 else 0

/-- The triplet vector `|pp⟩` (`T = 1`, `T_z = +1`). -/
def tripletPP : TwoIso R := fun i j => if i = 0 ∧ j = 0 then 1 else 0

/-- The general invariant operator on two isospins, `a + b P`. -/
def invariantH (a b : R) (v : TwoIso R) : TwoIso R := fun i j => a * v i j + b * swap v i j

/-- `g ⊗ g` multiplies the singlet by `det g`: the singlet's stabilizer is all of `SL₂`. -/
theorem tensorAct_singlet (g : Matrix (Fin 2) (Fin 2) R) :
    tensorAct g singlet = fun i j => g.det * singlet i j := by
  funext i j
  fin_cases i <;> fin_cases j <;>
    simp [tensorAct, singlet, Fin.sum_univ_two, Matrix.det_fin_two] <;> ring

/-- Every `g` with `det g = 1` fixes the singlet. -/
theorem singlet_fixed_of_det_one (g : Matrix (Fin 2) (Fin 2) R) (hg : g.det = 1) :
    tensorAct g singlet = singlet := by
  rw [tensorAct_singlet, hg]; funext i j; simp

/-- The triplet vector `|pp⟩` is NOT fixed by every `SL₂` element: the swap matrix
`[[0,1],[-1,0]]` (det 1) sends it to `|nn⟩`. -/
theorem tripletPP_not_fixed [Nontrivial R] :
    tensorAct !![(0 : R), 1; -1, 0] tripletPP ≠ tripletPP := by
  intro h
  have := congrFun (congrFun h 0) 0
  simp [tensorAct, tripletPP, Fin.sum_univ_two] at this

/-- `g ⊗ g` commutes with the swap. -/
theorem tensorAct_swap (g : Matrix (Fin 2) (Fin 2) R) (v : TwoIso R) :
    tensorAct g (swap v) = swap (tensorAct g v) := by
  funext i j
  simp only [tensorAct, swap, Fin.sum_univ_two]
  ring

/-- `H(a, b)` commutes with every `g ⊗ g`: it is an invariant operator. -/
theorem invariantH_comm (a b : R) (g : Matrix (Fin 2) (Fin 2) R) (v : TwoIso R) :
    tensorAct g (invariantH a b v) = invariantH a b (tensorAct g v) := by
  funext i j
  simp only [tensorAct, invariantH, swap, Fin.sum_univ_two]
  ring

/-- The singlet is an eigenvector of every invariant `H(a, b)`, eigenvalue `a − b`. -/
theorem invariantH_singlet (a b : R) :
    invariantH a b singlet = fun i j => (a - b) * singlet i j := by
  funext i j
  fin_cases i <;> fin_cases j <;> simp [invariantH, swap, singlet] <;> ring

/-- `|pp⟩` is an eigenvector of every invariant `H(a, b)`, eigenvalue `a + b`. -/
theorem invariantH_triplet (a b : R) :
    invariantH a b tripletPP = fun i j => (a + b) * tripletPP i j := by
  funext i j
  fin_cases i <;> fin_cases j <;> simp [invariantH, swap, tripletPP]

section Order

variable {F : Type*} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F]

/-- The singlet lies strictly below the triplet iff the exchange coupling `b` is positive. -/
theorem singlet_lower_iff (a b : F) : a - b < a + b ↔ 0 < b := by
  constructor <;> intro h <;> linarith

/-- Both orders occur among invariant operators: `b = 1` puts the singlet lowest, `b = −1` puts
it highest.  Maximal stabilizer gives criticality, not the ground state. -/
theorem both_orders_occur (a : F) :
    (a - 1 < a + 1) ∧ (a + -1 < a - -1) := by
  constructor <;> linarith

/-- **Operator form.**  For the invariant operator `H(a, b)`, the singlet and `|pp⟩` are
eigenvectors with eigenvalues `eS`, `eT` (forced to be `a − b`, `a + b` by evaluating at one
nonzero amplitude), and the singlet eigenvalue is the lower one iff `0 < b`. -/
theorem invariantH_singlet_below_iff (a b : F) :
    (∃ eS eT : F, invariantH a b singlet = (fun i j => eS * singlet i j) ∧
      invariantH a b tripletPP = (fun i j => eT * tripletPP i j) ∧ eS < eT) ↔ 0 < b := by
  constructor
  · rintro ⟨eS, eT, hS, hT, hlt⟩
    have h1 := congrFun (congrFun hS 0) 1
    have h2 := congrFun (congrFun hT 0) 0
    simp [invariantH, swap, singlet, tripletPP] at h1 h2
    linarith
  · intro hb
    exact ⟨a - b, a + b, invariantH_singlet a b, invariantH_triplet a b, by linarith⟩

end Order

end QOU.Nuclear.IsospinStabilizerG5
