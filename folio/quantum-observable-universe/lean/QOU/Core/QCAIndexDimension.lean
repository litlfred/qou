/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Nat
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-!
# The GNVW index from the support-algebra dimension equations

Gross, Nesme, Vogts and Werner \cite{gross-nesme-vogts-werner2012}, §7.2, define the index
of a nearest-neighbour quantum cellular automaton `α` on a chain of full matrix algebras
`A_y ≅ M_{d(y)}`. Grouping cells in pairs `(2x, 2x+1)`, they take the support algebras
`R_y ≅ M_{r(y)}` of `α(A_{2x} ⊗ A_{2x+1})` and prove the two decompositions (their (25), (27))

* `α(A_{2x} ⊗ A_{2x+1}) = R_{2x} ⊗ R_{2x+1}`, so `d(2x) d(2x+1) = r(2x) r(2x+1)`;
* `R_{2x+1} ⊗ R_{2x+2} = A_{2x+1} ⊗ A_{2x+2}`, so `r(2x+1) r(2x+2) = d(2x+1) d(2x+2)`.

From these two dimension equations alone, their (28) follows: the ratio
`r(2x)/d(2x) = d(2x+1)/r(2x+1) = r(2x+2)/d(2x+2)` does not depend on where the chain is cut,
and this ratio is `ind α`.

This file formalises that dimension-counting step. The structure `IndexData` carries the
two dimension equations as hypotheses; deriving them from support algebras of an
automorphism of the quasi-local algebra is a later step and is not done here. Ratios are
stated by cross-multiplication in `ℕ`, so there are no fractions.

## Main results

* `IndexData.cross_even`: `r(2x) · d(2y) = r(2y) · d(2x)` for all cuts `x, y` (eq. (28)).
* `IndexData.cross_odd`: the odd form `r(2x) · r(2y+1) = d(2x) · d(2y+1)`.
* `IndexData.shift`: the shift on a chain of `M_d` cells, `r(2x) = d²`, `r(2x+1) = 1`, has
  index `d`: `r(2x) = d · d(2x)`.
* `IndexData.identity`: the identity, `r = d`, has index `1`.
* `IndexData.tensor`: on the tensor product of two automata the dimensions multiply, and
  the index of the product is the product of the indices (Theorem 9.3, `α ⊗ α'` part).

Bean `qou-ng5f` (owner scope 2026-12-27: library only).
-/

namespace QOU.Core.QCAIndexDimension

/-- Dimension data of a nearest-neighbour QCA on a chain, in the GNVW pairing: cell
dimensions `d y` and support-algebra dimensions `r y`, all positive, satisfying the two
dimension equations (26) and (27) of \cite{gross-nesme-vogts-werner2012}. -/
structure IndexData where
  /-- `A_y ≅ M_{d y}`. -/
  d : ℤ → ℕ
  /-- `R_y ≅ M_{r y}`. -/
  r : ℤ → ℕ
  d_pos : ∀ y, 0 < d y
  r_pos : ∀ y, 0 < r y
  /-- Eq. (26): `α(A_{2x} ⊗ A_{2x+1}) = R_{2x} ⊗ R_{2x+1}`. -/
  block : ∀ x : ℤ, d (2 * x) * d (2 * x + 1) = r (2 * x) * r (2 * x + 1)
  /-- Eq. (27): `R_{2x+1} ⊗ R_{2x+2} = A_{2x+1} ⊗ A_{2x+2}`. -/
  overlap : ∀ x : ℤ, r (2 * x + 1) * r (2 * x + 2) = d (2 * x + 1) * d (2 * x + 2)

namespace IndexData

variable (D : IndexData)

/-- One step of eq. (28): `r(2x)/d(2x) = r(2x+2)/d(2x+2)`. -/
theorem cross_step (x : ℤ) : D.r (2 * x) * D.d (2 * (x + 1)) = D.r (2 * (x + 1)) * D.d (2 * x) := by
  have h1 := D.block x
  have h2 := D.overlap x
  have hpos : 0 < D.r (2 * x + 1) * D.d (2 * x + 1) :=
    Nat.mul_pos (D.r_pos _) (D.d_pos _)
  have e : 2 * (x + 1) = 2 * x + 2 := by ring
  rw [e]
  apply Nat.eq_of_mul_eq_mul_left hpos
  calc D.r (2 * x + 1) * D.d (2 * x + 1) * (D.r (2 * x) * D.d (2 * x + 2))
      = (D.r (2 * x) * D.r (2 * x + 1)) * (D.d (2 * x + 1) * D.d (2 * x + 2)) := by ring
    _ = (D.d (2 * x) * D.d (2 * x + 1)) * (D.r (2 * x + 1) * D.r (2 * x + 2)) := by
        rw [← h1, h2]
    _ = D.r (2 * x + 1) * D.d (2 * x + 1) * (D.r (2 * x + 2) * D.d (2 * x)) := by ring

/-- Comparing every even cut with cut `0`. -/
theorem cross_zero (x : ℤ) : D.r (2 * x) * D.d 0 = D.r 0 * D.d (2 * x) := by
  induction x using Int.induction_on with
  | zero => simp
  | succ n ih =>
    have hs := D.cross_step n
    have hpos : 0 < D.d (2 * n) := D.d_pos _
    apply Nat.eq_of_mul_eq_mul_left hpos
    calc D.d (2 * n) * (D.r (2 * (n + 1)) * D.d 0)
        = (D.r (2 * (n + 1)) * D.d (2 * n)) * D.d 0 := by ring
      _ = (D.r (2 * n) * D.d (2 * (n + 1))) * D.d 0 := by rw [hs]
      _ = (D.r (2 * n) * D.d 0) * D.d (2 * (n + 1)) := by ring
      _ = (D.r 0 * D.d (2 * n)) * D.d (2 * (n + 1)) := by rw [ih]
      _ = D.d (2 * n) * (D.r 0 * D.d (2 * (n + 1))) := by ring
  | pred n ih =>
    have hs := D.cross_step (-(n : ℤ) - 1)
    have e : -(n : ℤ) - 1 + 1 = -(n : ℤ) := by ring
    rw [e] at hs
    have hpos : 0 < D.d (2 * -(n : ℤ)) := D.d_pos _
    apply Nat.eq_of_mul_eq_mul_left hpos
    calc D.d (2 * -(n : ℤ)) * (D.r (2 * (-(n : ℤ) - 1)) * D.d 0)
        = (D.r (2 * (-(n : ℤ) - 1)) * D.d (2 * -(n : ℤ))) * D.d 0 := by ring
      _ = (D.r (2 * -(n : ℤ)) * D.d (2 * (-(n : ℤ) - 1))) * D.d 0 := by rw [hs]
      _ = (D.r (2 * -(n : ℤ)) * D.d 0) * D.d (2 * (-(n : ℤ) - 1)) := by ring
      _ = (D.r 0 * D.d (2 * -(n : ℤ))) * D.d (2 * (-(n : ℤ) - 1)) := by rw [ih]
      _ = D.d (2 * -(n : ℤ)) * (D.r 0 * D.d (2 * (-(n : ℤ) - 1))) := by ring

/-- **Cut independence (eq. (28)).** `r(2x)/d(2x) = r(2y)/d(2y)` for every pair of cuts. -/
theorem cross_even (x y : ℤ) : D.r (2 * x) * D.d (2 * y) = D.r (2 * y) * D.d (2 * x) := by
  have hx := D.cross_zero x
  have hy := D.cross_zero y
  have hpos : 0 < D.d 0 := D.d_pos _
  apply Nat.eq_of_mul_eq_mul_left hpos
  calc D.d 0 * (D.r (2 * x) * D.d (2 * y))
      = (D.r (2 * x) * D.d 0) * D.d (2 * y) := by ring
    _ = (D.r 0 * D.d (2 * x)) * D.d (2 * y) := by rw [hx]
    _ = (D.r 0 * D.d (2 * y)) * D.d (2 * x) := by ring
    _ = (D.r (2 * y) * D.d 0) * D.d (2 * x) := by rw [hy]
    _ = D.d 0 * (D.r (2 * y) * D.d (2 * x)) := by ring

/-- The odd form of eq. (28): `r(2x)/d(2x) = d(2y+1)/r(2y+1)` for every pair of cuts. -/
theorem cross_odd (x y : ℤ) : D.r (2 * x) * D.r (2 * y + 1) = D.d (2 * x) * D.d (2 * y + 1) := by
  have hb := D.block y
  have hc := D.cross_even x y
  have hpos : 0 < D.d (2 * y) := D.d_pos _
  apply Nat.eq_of_mul_eq_mul_left hpos
  calc D.d (2 * y) * (D.r (2 * x) * D.r (2 * y + 1))
      = (D.r (2 * x) * D.d (2 * y)) * D.r (2 * y + 1) := by ring
    _ = (D.r (2 * y) * D.d (2 * x)) * D.r (2 * y + 1) := by rw [hc]
    _ = D.d (2 * x) * (D.r (2 * y) * D.r (2 * y + 1)) := by ring
    _ = D.d (2 * x) * (D.d (2 * y) * D.d (2 * y + 1)) := by rw [hb]
    _ = D.d (2 * y) * (D.d (2 * x) * D.d (2 * y + 1)) := by ring

/-- `ind α = n / m`, stated without fractions: `r(2x) · m = n · d(2x)` at one (hence every)
even cut. -/
def HasIndex (n m : ℕ) : Prop := ∀ x : ℤ, D.r (2 * x) * m = n * D.d (2 * x)

/-- The index is determined by a single cut: by `cross_even` it then holds at every cut. -/
theorem hasIndex_of_cut {n m : ℕ} (x₀ : ℤ) (h : D.r (2 * x₀) * m = n * D.d (2 * x₀)) :
    D.HasIndex n m := by
  intro x
  have hc := D.cross_even x x₀
  have hpos : 0 < D.d (2 * x₀) := D.d_pos _
  apply Nat.eq_of_mul_eq_mul_left hpos
  calc D.d (2 * x₀) * (D.r (2 * x) * m)
      = (D.r (2 * x) * D.d (2 * x₀)) * m := by ring
    _ = (D.r (2 * x₀) * D.d (2 * x)) * m := by rw [hc]
    _ = (D.r (2 * x₀) * m) * D.d (2 * x) := by ring
    _ = (n * D.d (2 * x₀)) * D.d (2 * x) := by rw [h]
    _ = D.d (2 * x₀) * (n * D.d (2 * x)) := by ring

/-- The dimension data of the shift `σ_d` on a chain of `M_d` cells (GNVW §7.2):
`d(y) = d`, `r(2x) = d²`, `r(2x+1) = 1`. -/
def shift (d : ℕ) (hd : 0 < d) : IndexData where
  d := fun _ => d
  r := fun y => if y % 2 = 0 then d * d else 1
  d_pos := fun _ => hd
  r_pos := fun y => by split_ifs <;> positivity
  block := fun x => by
    have h1 : (2 * x) % 2 = 0 := by omega
    have h2 : (2 * x + 1) % 2 ≠ 0 := by omega
    rw [if_pos h1, if_neg h2, Nat.mul_one]
  overlap := fun x => by
    have h2 : (2 * x + 1) % 2 ≠ 0 := by omega
    have h3 : (2 * x + 2) % 2 = 0 := by omega
    rw [if_neg h2, if_pos h3, Nat.one_mul]

/-- **`ind σ_d = d`.** -/
theorem shift_hasIndex (d : ℕ) (hd : 0 < d) : (shift d hd).HasIndex d 1 := by
  intro x
  have h1 : (2 * x) % 2 = 0 := by omega
  show (if (2 * x) % 2 = 0 then d * d else 1) * 1 = d * d
  rw [if_pos h1, Nat.mul_one]

/-- The dimension data of the identity: `r = d`. -/
def identity (d : ℤ → ℕ) (hd : ∀ y, 0 < d y) : IndexData where
  d := d
  r := d
  d_pos := hd
  r_pos := hd
  block := fun _ => rfl
  overlap := fun _ => rfl

/-- **`ind id = 1`.** -/
theorem identity_hasIndex (d : ℤ → ℕ) (hd : ∀ y, 0 < d y) : (identity d hd).HasIndex 1 1 := by
  intro x
  simp [identity]

/-- Dimension data of `α ⊗ α'`: cell and support dimensions multiply. -/
def tensor (D D' : IndexData) : IndexData where
  d := fun y => D.d y * D'.d y
  r := fun y => D.r y * D'.r y
  d_pos := fun y => Nat.mul_pos (D.d_pos y) (D'.d_pos y)
  r_pos := fun y => Nat.mul_pos (D.r_pos y) (D'.r_pos y)
  block := fun x => by
    have h := D.block x
    have h' := D'.block x
    calc D.d (2 * x) * D'.d (2 * x) * (D.d (2 * x + 1) * D'.d (2 * x + 1))
        = (D.d (2 * x) * D.d (2 * x + 1)) * (D'.d (2 * x) * D'.d (2 * x + 1)) := by ring
      _ = (D.r (2 * x) * D.r (2 * x + 1)) * (D'.r (2 * x) * D'.r (2 * x + 1)) := by rw [h, h']
      _ = D.r (2 * x) * D'.r (2 * x) * (D.r (2 * x + 1) * D'.r (2 * x + 1)) := by ring
  overlap := fun x => by
    have h := D.overlap x
    have h' := D'.overlap x
    calc D.r (2 * x + 1) * D'.r (2 * x + 1) * (D.r (2 * x + 2) * D'.r (2 * x + 2))
        = (D.r (2 * x + 1) * D.r (2 * x + 2)) * (D'.r (2 * x + 1) * D'.r (2 * x + 2)) := by ring
      _ = (D.d (2 * x + 1) * D.d (2 * x + 2)) * (D'.d (2 * x + 1) * D'.d (2 * x + 2)) := by
          rw [h, h']
      _ = D.d (2 * x + 1) * D'.d (2 * x + 1) * (D.d (2 * x + 2) * D'.d (2 * x + 2)) := by ring

/-- **`ind (α ⊗ α') = ind α · ind α'`** (GNVW Theorem 9.3, tensor part). -/
theorem tensor_hasIndex {D D' : IndexData} {n m n' m' : ℕ} (h : D.HasIndex n m)
    (h' : D'.HasIndex n' m') : (tensor D D').HasIndex (n * n') (m * m') := by
  intro x
  have e := h x
  have e' := h' x
  show D.r (2 * x) * D'.r (2 * x) * (m * m') = n * n' * (D.d (2 * x) * D'.d (2 * x))
  calc D.r (2 * x) * D'.r (2 * x) * (m * m')
      = (D.r (2 * x) * m) * (D'.r (2 * x) * m') := by ring
    _ = (n * D.d (2 * x)) * (n' * D'.d (2 * x)) := by rw [e, e']
    _ = n * n' * (D.d (2 * x) * D'.d (2 * x)) := by ring

end IndexData

end QOU.Core.QCAIndexDimension
