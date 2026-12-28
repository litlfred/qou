/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.IntegralSplittingInvariants
import QOU.BringsSurface.S5CharacterDerivation

set_option autoImplicit false

/-!
# The seven irreducible representations of `S₅` by integer matrices

All seven lie in the functions `f : Fin 5 × Fin 5 → ℤ` with the action `(g f) x = f (g⁻¹ x)`, up to the sign character:

* `[5]`: the multiples of the indicator function of the diagonal;
* `[4,1]`: the functions on the diagonal with the sum `0`;
* `[3,2]`: the symmetric functions that vanish on the diagonal and have the sum `0` in each row;
* `[3,1²]`: the antisymmetric functions with the sum `0` in each row;
* `[1⁵]`, `[2,1³]`, `[2²,1]`: the first three times the sign.

Each lattice has a basis that is dual to the values at some points of `Fin 5 × Fin 5`, so the matrix coefficients are values of the
translated
basis functions. `splitting` is the resulting `IntegralSplitting` of `S₅`, and `chi_eq` identifies the characters with the character table.
-/

namespace QOU.BraidKnotOctonion.S5Splitting

open Equiv Equiv.Perm MathlibExt QOU.Brings.S5CharacterDerivation

/-- The ranks of the four lattices. -/
def rk : Fin 4 → ℕ := ![1, 4, 5, 6]

/-- The points at which the coordinates are the values. -/
def pt (t : Fin 4) (i : ℕ) : Fin 5 × Fin 5 :=
  ((![[(0, 0)], [(0, 0), (1, 1), (2, 2), (3, 3)], [(0, 1), (0, 2), (0, 3), (1, 2), (1, 3)],
    [(0, 1), (0, 2), (0, 3), (1, 2), (1, 3), (2, 3)]] : Fin 4 → List (Fin 5 × Fin 5)) t).getD i (0, 0)

/-- The values of the basis functions, row by row. -/
def tab : Fin 4 → List (List ℤ) :=
  ![[[1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1]],
    [[1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1],
     [0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1],
     [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1],
     [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, -1]],
    [[0, 1, 0, 0, -1, 1, 0, 0, 0, -1, 0, 0, 0, -1, 1, 0, 0, -1, 0, 1, -1, -1, 1, 1, 0],
     [0, 0, 1, 0, -1, 0, 0, 0, 0, 0, 1, 0, 0, -1, 0, 0, 0, -1, 0, 1, -1, 0, 0, 1, 0],
     [0, 0, 0, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 1, 0, -1, 0, 0, -1, 0, 1, 0, 0],
     [0, 0, 0, 0, 0, 0, 0, 1, 0, -1, 0, 1, 0, -1, 0, 0, 0, -1, 0, 1, 0, -1, 0, 1, 0],
     [0, 0, 0, 0, 0, 0, 0, 0, 1, -1, 0, 0, 0, -1, 1, 0, 1, -1, 0, 0, 0, -1, 1, 0, 0]],
    [[0, 1, 0, 0, -1, -1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, -1, 0, 0, 0],
     [0, 0, 1, 0, -1, 0, 0, 0, 0, 0, -1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0, -1, 0, 0],
     [0, 0, 0, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 1, 1, 0, 0, -1, 0],
     [0, 0, 0, 0, 0, 0, 0, 1, 0, -1, 0, -1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 1, -1, 0, 0],
     [0, 0, 0, 0, 0, 0, 0, 0, 1, -1, 0, 0, 0, 0, 0, 0, -1, 0, 0, 1, 0, 1, 0, -1, 0],
     [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, -1, 0, 0, -1, 0, 1, 0, 0, 1, -1, 0]]]

/-- The basis functions. -/
def bas (t : Fin 4) (i : ℕ) (x : Fin 5 × Fin 5) : ℤ := ((tab t).getD i []).getD (5 * x.1.val + x.2.val) 0

/-- The action on the points. -/
def mv (g : Perm (Fin 5)) (x : Fin 5 × Fin 5) : Fin 5 × Fin 5 := (g x.1, g x.2)

theorem bas_pt : ∀ t : Fin 4, ∀ i j : Fin (rk t), bas t i (pt t j) = if j = i then 1 else 0 := by decide

/-- The translates of the basis functions lie in the lattice. -/
def Good (g : Perm (Fin 5)) : Prop :=
  ∀ t : Fin 4, ∀ i : Fin (rk t), ∀ x, bas t i (mv g x) = ∑ j : Fin (rk t), bas t j x * bas t i (mv g (pt t j))

instance (g : Perm (Fin 5)) : Decidable (Good g) := by unfold Good; infer_instance

set_option maxRecDepth 20000 in
theorem good_swap : ∀ k : Fin 4, Good (swap k.castSucc k.succ) := by decide +kernel

theorem good_mul {g h : Perm (Fin 5)} (hg : Good g) (hh : Good h) : Good (g * h) := fun t i x => by
  have e : ∀ y, mv (g * h) y = mv g (mv h y) := fun _ => rfl
  simp only [e, hg t i (mv h x), hh t _ x, hg t i (mv h _), Finset.sum_mul, Finset.mul_sum]
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun k _ => by ring

theorem good_one : Good 1 := fun t i x => by
  have h : ∀ t : Fin 4, ∀ i : Fin (rk t), ∀ x, bas t i x = ∑ j : Fin (rk t), bas t j x * bas t i (pt t j) := by decide +kernel
  exact h t i x

theorem good (g : Perm (Fin 5)) : Good g := by
  have h : g ∈ Submonoid.closure (Set.range fun i : Fin 4 => swap i.castSucc i.succ) := by
    rw [mclosure_swap_castSucc_succ]; trivial
  induction h using Submonoid.closure_induction with
  | mem x hx => obtain ⟨k, rfl⟩ := hx; exact good_swap k
  | one => exact good_one
  | mul x y _ _ hx hy => exact good_mul hx hy

/-- The lattice of each of the seven representations, in the order `[5], [1⁵], [4,1], [2,1³], [3,2], [2²,1], [3,1²]`. -/
def typ : Fin 7 → Fin 4 := ![0, 0, 1, 1, 2, 2, 3]

/-- Whether the action is multiplied by the sign. -/
def tw (r : Fin 7) (g : Perm (Fin 5)) : ℤ := if r = 1 ∨ r = 3 ∨ r = 5 then sgnZ g else 1

theorem tw_mul (r : Fin 7) (g h : Perm (Fin 5)) : tw r (g * h) = tw r g * tw r h := by
  unfold tw sgnZ; split_ifs <;> simp

/-- The matrix coefficients. -/
def coef (r : Fin 7) (g : Perm (Fin 5)) (j i : Fin (rk (typ r))) : ℤ := tw r g * bas (typ r) i (mv g⁻¹ (pt (typ r) j))

set_option maxRecDepth 20000 in
theorem coef_trace : ∀ g : Perm (Fin 5), ∀ r : Fin 7, ∑ i, coef r g i i = dchi r g := by decide +kernel

set_option maxRecDepth 20000 in
theorem dchi_sum : ∀ g : Perm (Fin 5), g ≠ 1 → ∑ r : Fin 7, (rk (typ r) : ℤ) * dchi r g = 0 := by decide +kernel

/-- **The seven representations** of `S₅`. -/
def splitting : IntegralSplitting (Perm (Fin 5)) (Fin 7) where
  d r := rk (typ r)
  c := coef
  c_one r i j := by
    unfold coef
    have h1 : tw r 1 = 1 := by unfold tw sgnZ; simp
    rw [h1, one_mul, inv_one]
    exact bas_pt (typ r) j i
  c_mul r g h k i := by
    unfold coef
    have e : mv (g * h)⁻¹ (pt (typ r) k) = mv h⁻¹ (mv g⁻¹ (pt (typ r) k)) := by rw [mul_inv_rev]; rfl
    rw [e, good h⁻¹ (typ r) i, tw_mul, Finset.mul_sum]
    exact Finset.sum_congr rfl fun j _ => by ring
  sum_sq := by rw [Fintype.card_perm]; decide
  char_eq_zero g hg := by simp only [coef_trace]; exact dchi_sum g hg

/-- The characters are those of the character table. -/
theorem chi_eq (r : Fin 7) (g : Perm (Fin 5)) : splitting.chi r g = dchi r g := coef_trace g r

end QOU.BraidKnotOctonion.S5Splitting
