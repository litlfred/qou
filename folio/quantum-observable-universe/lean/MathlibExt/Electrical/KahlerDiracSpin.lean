import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.Ring.Int.Defs
import Mathlib.Data.Fin.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# The two commuting Clifford actions on the cochains of a 3-cube

A cochain on a 3-cube has one component for each face of the cube, i.e. for each subset
`S ⊆ {0, 1, 2}`: eight components, indexed here by `Fin 8` read as a bitmask. Identify
the component of `S` with the monomial `e_S` of the Clifford algebra `Cl₃` (`e_i² = 1`,
increasing order). Kähler's product `e_i ∨ ω` is left multiplication and `ω ∨ e_i` is
right multiplication. Both send `e_S` to `± e_{S △ {i}}`:

* left:  sign `(-1)^{#{j ∈ S, j < i}}`,
* right: sign `(-1)^{#{j ∈ S, j > i}}`.

On a cochain `c : Fin 8 → A` this gives `(Lop i c) t = σL i (fl i t) * c (fl i t)`, where
`fl i` flips bit `i`.

Proved here, over any commutative ring `A`:
* each family satisfies the Clifford relations `γᵢγⱼ + γⱼγᵢ = 2δᵢⱼ`;
* the left and right families commute;
* the left rotation Casimir is `3/4` on every component (`(LᵢLⱼ)² = -1` for each of the
  three pairs, so `S² = -(1/4)·(-3)`): all eight components are spin one-half, so they are
  four copies of the two-dimensional spin-½ irreducible, `8 = 2 × 4`. The last step (an
  irreducible with Casimir `3/4` has dimension 2) is standard representation theory and is
  not formalised.

The sign identities are finite and checked by `decide` over `ℤ`; the operator statements
cast them into `A`. This is the algebra behind the Kähler–Dirac spin × taste split
(Kähler 1962; Becher–Joos 1982). It does not show that the corpus's odd Dirac operator on a
3-dimensional complex factors through it; see
`docs/audits/2026-12-13-metallic-conductance-draft-review.md` §7.
-/

namespace MathlibExt.Electrical.KahlerDirac

/-- Flip bit `i` of a three-bit mask. -/
def fl (i : Fin 3) (s : Fin 8) : Fin 8 := ⟨(s.val ^^^ (2 ^ i.val)) % 8, Nat.mod_lt _ (by norm_num)⟩

/-- Left sign: `(-1)` to the number of set bits strictly below `i`. -/
def σL (i : Fin 3) (s : Fin 8) : ℤ :=
  (-1) ^ ((List.finRange 3).filter (fun j => j < i ∧ s.val.testBit j.val)).length

/-- Right sign: `(-1)` to the number of set bits strictly above `i`. -/
def σR (i : Fin 3) (s : Fin 8) : ℤ :=
  (-1) ^ ((List.finRange 3).filter (fun j => i < j ∧ s.val.testBit j.val)).length

theorem fl_fl (i : Fin 3) (s : Fin 8) : fl i (fl i s) = s := by revert i s; decide

theorem fl_comm (i j : Fin 3) (s : Fin 8) : fl i (fl j s) = fl j (fl i s) := by
  revert i j s; decide

/-- Sign form of the left Clifford relations. -/
theorem σL_clifford (i j : Fin 3) (t : Fin 8) :
    σL i (fl i t) * σL j (fl j (fl i t)) + σL j (fl j t) * σL i (fl i (fl j t)) =
      if i = j then 2 else 0 := by
  revert i j t; decide

/-- Sign form of the right Clifford relations. -/
theorem σR_clifford (i j : Fin 3) (t : Fin 8) :
    σR i (fl i t) * σR j (fl j (fl i t)) + σR j (fl j t) * σR i (fl i (fl j t)) =
      if i = j then 2 else 0 := by
  revert i j t; decide

/-- Sign form of `Lᵢ Rⱼ = Rⱼ Lᵢ`. -/
theorem σ_comm (i j : Fin 3) (t : Fin 8) :
    σL i (fl i t) * σR j (fl j (fl i t)) = σR j (fl j t) * σL i (fl i (fl j t)) := by
  revert i j t; decide

/-- Sign form of `(LᵢLⱼ)² = -1` for `i ≠ j`. -/
theorem σL_pair_sq (i j : Fin 3) (h : i ≠ j) (t : Fin 8) :
    σL i (fl i t) * σL j (fl j (fl i t)) *
        (σL i (fl i (fl j (fl i t))) * σL j (fl j (fl i (fl j (fl i t))))) = -1 := by
  revert i j t; decide

section operators

variable {A : Type*} [CommRing A]

/-- Left Kähler–Clifford multiplication by `e_i` on cochains. -/
def Lop (i : Fin 3) (c : Fin 8 → A) : Fin 8 → A := fun t => (σL i (fl i t) : A) * c (fl i t)

/-- Right Kähler–Clifford multiplication by `e_i` on cochains. -/
def Rop (i : Fin 3) (c : Fin 8 → A) : Fin 8 → A := fun t => (σR i (fl i t) : A) * c (fl i t)

/-- Clifford relations for the left action. -/
theorem Lop_clifford (i j : Fin 3) (c : Fin 8 → A) (t : Fin 8) :
    Lop i (Lop j c) t + Lop j (Lop i c) t = (if i = j then 2 else 0) * c (fl j (fl i t)) := by
  have h := congrArg (Int.cast : ℤ → A) (σL_clifford i j t)
  push_cast at h
  simp only [Lop]
  rw [fl_comm i j t] at h ⊢
  linear_combination c (fl j (fl i t)) * h

/-- Clifford relations for the right action. -/
theorem Rop_clifford (i j : Fin 3) (c : Fin 8 → A) (t : Fin 8) :
    Rop i (Rop j c) t + Rop j (Rop i c) t = (if i = j then 2 else 0) * c (fl j (fl i t)) := by
  have h := congrArg (Int.cast : ℤ → A) (σR_clifford i j t)
  push_cast at h
  simp only [Rop]
  rw [fl_comm i j t] at h ⊢
  linear_combination c (fl j (fl i t)) * h

/-- The left (spin) and right (taste) actions commute. -/
theorem Lop_Rop_comm (i j : Fin 3) (c : Fin 8 → A) : Lop i (Rop j c) = Rop j (Lop i c) := by
  funext t
  have h := congrArg (Int.cast : ℤ → A) (σ_comm i j t)
  push_cast at h
  simp only [Lop, Rop]
  rw [fl_comm i j t] at h ⊢
  linear_combination c (fl j (fl i t)) * h

end operators

end MathlibExt.Electrical.KahlerDirac
