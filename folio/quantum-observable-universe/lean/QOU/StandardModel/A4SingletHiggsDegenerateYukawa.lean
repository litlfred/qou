/-
Round-3 draft (charm/strange research attack, 2026-12-25). Not part of the build.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases
import Mathlib.Data.Fin.VecNotation
import Mathlib.Data.Fintype.Basic

/-!
# A Higgs in a one-dimensional `A₄` character gives a degenerate Yukawa

Human statement. Let the three generations of `Q` and of `u^c` (or `d^c`) each span the
irreducible three-dimensional representation `3` of `A₄`, in the basis where the Klein
subgroup `V₄` acts diagonally by `s₁ = diag(1,-1,-1)`, `s₂ = diag(-1,1,-1)` and the 3-cycle `T`
permutes the basis cyclically. A Yukawa form `Y` whose Higgs lies in a one-dimensional
character `χ` (`χ(V₄) = 1`, `χ(T) = λ`) obeys `s₁ Y s₁ = Y`, `s₂ Y s₂ = Y` and
`Y (i+1) (j+1) = λ · Y i j`. Then:

1. `Y` is diagonal, with `Y 1 1 = λ · Y 0 0`, `Y 2 2 = λ² · Y 0 0` and `λ³ · Y 0 0 = Y 0 0`
   (`yukawa_singlet_diagonal`);
2. if `λ³ = 1`, every diagonal entry has the same cube (`yukawa_singlet_cubes_equal`): the three
   generations have one common mass, whatever the character;
3. two sectors with constant mass columns have every `2×2` minor zero
   (`constant_columns_minor_zero`), so by `OrderingFlipNeedsRankTwo` no ordering flip.

On Bring's curve the hypothesis "generations span `3`" is derived (holomorphic Lefschetz:
3-cycles of `A₄` act freely, involutions have two fixed points; round3.py §S2). Only `2` must be
cancellable (no characteristic-2 collapse).
-/

namespace QOU.StandardModel.A4SingletHiggsDegenerateYukawa

variable {R : Type*} [CommRing R]

/-- Klein signs. -/
def s1 : Fin 3 → R := ![1, -1, -1]
def s2 : Fin 3 → R := ![-1, 1, -1]

theorem yukawa_singlet_diagonal (Y : Fin 3 → Fin 3 → R) (lam : R)
    (h2 : ∀ x : R, 2 * x = 0 → x = 0)
    (hS1 : ∀ i j, s1 i * s1 j * Y i j = Y i j)
    (hS2 : ∀ i j, s2 i * s2 j * Y i j = Y i j)
    (hT : ∀ i j, Y (i + 1) (j + 1) = lam * Y i j) :
    (∀ i j, i ≠ j → Y i j = 0) ∧ Y 1 1 = lam * Y 0 0 ∧ Y 2 2 = lam ^ 2 * Y 0 0 ∧
      lam ^ 3 * Y 0 0 = Y 0 0 := by
  have k01 : Y 0 1 = 0 := h2 _ (by have h := hS1 0 1; simp [s1] at h; linear_combination -h)
  have k02 : Y 0 2 = 0 := h2 _ (by have h := hS1 0 2; simp [s1] at h; linear_combination -h)
  have k10 : Y 1 0 = 0 := h2 _ (by have h := hS1 1 0; simp [s1] at h; linear_combination -h)
  have k20 : Y 2 0 = 0 := h2 _ (by have h := hS1 2 0; simp [s1] at h; linear_combination -h)
  have k12 : Y 1 2 = 0 := h2 _ (by have h := hS2 1 2; simp [s2] at h; linear_combination -h)
  have k21 : Y 2 1 = 0 := h2 _ (by have h := hS2 2 1; simp [s2] at h; linear_combination -h)
  have off : ∀ i j, i ≠ j → Y i j = 0 := by
    intro i j hij
    fin_cases i <;> fin_cases j <;>
      first | exact (hij rfl).elim | exact k01 | exact k02 | exact k10 | exact k20 | exact k12 | exact k21
  have h11 : Y 1 1 = lam * Y 0 0 := by simpa using hT 0 0
  have h22 : Y 2 2 = lam * Y 1 1 := by simpa using hT 1 1
  have h00 : Y 0 0 = lam * Y 2 2 := by
    have := hT 2 2; simpa using this
  refine ⟨off, h11, ?_, ?_⟩
  · rw [h22, h11]; ring
  · linear_combination (-1 : R) * h00 - lam * h22 - lam ^ 2 * h11

theorem yukawa_singlet_cubes_equal (Y : Fin 3 → Fin 3 → R) (lam : R) (hlam : lam ^ 3 = 1)
    (h11 : Y 1 1 = lam * Y 0 0) (h22 : Y 2 2 = lam ^ 2 * Y 0 0) :
    Y 1 1 ^ 3 = Y 0 0 ^ 3 ∧ Y 2 2 ^ 3 = Y 0 0 ^ 3 := by
  constructor
  · rw [h11]; linear_combination Y 0 0 ^ 3 * hlam
  · rw [h22]; linear_combination (lam ^ 3 + 1) * Y 0 0 ^ 3 * hlam

/-- Constant mass columns (`up k = a`, `down k = b`) have all minors zero. -/
theorem constant_columns_minor_zero {ι : Type*} (up down : ι → R) (a b : R)
    (hu : ∀ k, up k = a) (hd : ∀ k, down k = b) (j k : ι) :
    up j * down k - up k * down j = 0 := by
  rw [hu, hu, hd, hd]; ring

end QOU.StandardModel.A4SingletHiggsDegenerateYukawa
