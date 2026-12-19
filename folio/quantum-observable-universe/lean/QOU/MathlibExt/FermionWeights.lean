/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Data.List.Basic
import Mathlib.Algebra.Order.Group.Int
import Mathlib.Data.Int.Interval

/-!
# Exterior powers on weight lists: fermion statistics in the Hilbert-series count

Tier A (`MathlibExt`) staging file; no `QOU.*` import, no physical input.

A Hilbert-series count of operators treats bosonic fields by symmetric powers and fermionic
fields by exterior powers (Henning, Lu, Melia, Murayama, arXiv:1512.03433, §2; the graded
plethystic exponential).  This file supplies the exterior-power half on weight lists, for the
group `SU(2)_l × SU(2)_r × SU(2)_W × U(1)` (Lorentz `SU(2) × SU(2)`, weak isospin, hypercharge),
with the Weyl functional of that product (the constant term of `f · ∏ (1 - z_i^{-2})`, four
terms; see `WeylAlternant.lean` for the general statement).

Weights are `(2j_l, 2j_r, 2t_3, 2Y)`.  Checked by `decide`, on the lepton-doublet and Higgs
sector `{L, L̄, H, H̄}` only, with no derivatives: the operators of mass dimension five are exactly
two, the Weinberg operator `(LH)(LH)` and its conjugate.  This is a finite check on a sub-sector,
not a count over the full field content.
-/

set_option autoImplicit false
namespace FermionWeights

/-- Weights `(2j_l, 2j_r, 2t_3, 2Y)`. -/
abbrev Wt := ℤ × ℤ × ℤ × ℤ

def add (a b : Wt) : Wt := (a.1 + b.1, a.2.1 + b.2.1, a.2.2.1 + b.2.2.1, a.2.2.2 + b.2.2.2)

/-- Weights of a tensor product. -/
def tens (l m : List Wt) : List Wt := l.flatMap fun a => m.map (add a)

/-- Weights of `Sym^n`: choose the multiplicity of the first weight and recurse. -/
def symW : List Wt → ℕ → List Wt
  | [], n => if n = 0 then [(0, 0, 0, 0)] else []
  | v :: vs, n =>
      (List.range (n + 1)).flatMap fun k =>
        (symW vs (n - k)).map fun b => add b (k * v.1, k * v.2.1, k * v.2.2.1, k * v.2.2.2)

/-- Weights of `Λ^n`: each weight is used at most once (Pauli). -/
def altW : List Wt → ℕ → List Wt
  | [], n => if n = 0 then [(0, 0, 0, 0)] else []
  | _ :: vs, 0 => altW vs 0
  | v :: vs, n + 1 => altW vs (n + 1) ++ (altW vs n).map (add v)

def mult (l : List Wt) (w : Wt) : ℤ := (l.count w : ℕ)

/-- Weyl functional of `SU(2)³ × U(1)`: eight signed multiplicities. -/
def haar (l : List Wt) : ℤ :=
  mult l (0, 0, 0, 0) - mult l (2, 0, 0, 0) - mult l (0, 2, 0, 0) - mult l (0, 0, 2, 0)
    + mult l (2, 2, 0, 0) + mult l (2, 0, 2, 0) + mult l (0, 2, 2, 0) - mult l (2, 2, 2, 0)

/-- Lepton doublet: left-handed Weyl spinor, weak doublet, `Y = -1/2`. -/
def L : List Wt := [(1, 0, 1, -1), (1, 0, -1, -1), (-1, 0, 1, -1), (-1, 0, -1, -1)]
/-- Its conjugate: right-handed, `Y = +1/2`. -/
def Lbar : List Wt := [(0, 1, 1, 1), (0, 1, -1, 1), (0, -1, 1, 1), (0, -1, -1, 1)]
/-- Higgs doublet, `Y = +1/2`. -/
def H : List Wt := [(0, 0, 1, 1), (0, 0, -1, 1)]
/-- Its conjugate. -/
def Hbar : List Wt := [(0, 0, 1, -1), (0, 0, -1, -1)]

/-- Sanity checks: `Λ²` of a spinor doublet `(2,1,2)` is `(3,1,1) ⊕ (1,1,3)`, no singlet;
`Λ⁴(L)` is one-dimensional; `Λ⁵(L)` is empty. -/
theorem altW_checks :
    haar (altW L 2) = 0 ∧ (altW L 4).length = 1 ∧ (altW L 5).length = 0 := by decide

/-- The Weinberg operator: one invariant in `Λ²(L) ⊗ Sym²(H)`. -/
theorem weinberg_count : haar (tens (altW L 2) (symW H 2)) = 1 := by decide +kernel

/-- Operators of mass dimension five in the sector `{L, L̄, H, H̄}`, no derivatives: two fermions
and two scalars (`3/2 + 3/2 + 1 + 1`), or five scalars.  Total: two (Weinberg and conjugate). -/
def dim5Sector : ℤ :=
  ((List.range 3).flatMap fun a => (List.range 3).map fun c =>
      haar (tens (tens (altW L a) (altW Lbar (2 - a))) (tens (symW H c) (symW Hbar (2 - c))))).sum
  + ((List.range 6).map fun c => haar (tens (symW H c) (symW Hbar (5 - c)))).sum

theorem dim5Sector_eq : dim5Sector = 2 := by decide +kernel

end FermionWeights
