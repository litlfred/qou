import MathlibExt.PermFourSum
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module

/-!
# The flags of a tetrahedron for a cocycle of four points

Let `R` be a function of four points with the five-term relation. For points `E` on the edges, `F` on the faces and `O` in a tetrahedron `V`, the
signed sum of `R` over the flags `V a, E a b, F d, O` is `R V` and four terms of the faces. The five-term relations are used only for tuples in one fixed
order, so `R` need not be alternating.
-/

set_option autoImplicit false

namespace MathlibExt.FlagTetrahedron

open Equiv Finset MathlibExt.PermFourSum

variable {A M : Type*} [AddCommGroup M]

/-- The five-term relation. -/
def Five (R : A → A → A → A → M) (i j k l m : A) : Prop :=
  R j k l m - R i k l m + R i j l m - R i j k m + R i j k l = 0

/-- The term of the face `a, b, c` opposite `d`. -/
def faceTerm (R : A → A → A → A → M) (V : Fin 4 → A) (E : Fin 4 → Fin 4 → A) (F : Fin 4 → A) (a b c d : Fin 4) : M :=
  R (V a) (V b) (V c) (F d) - R (V b) (V c) (E b c) (F d) + R (V a) (V c) (E a c) (F d) - R (V a) (V b) (E a b) (F d)

/-- **The sum over the flags of a tetrahedron.** -/
theorem sum_flags {R : A → A → A → A → M} {V : Fin 4 → A} {E : Fin 4 → Fin 4 → A} {F : Fin 4 → A} {O : A} (hE : ∀ a b, E a b = E b a)
    (h1 : Five R (V 0) (V 1) (V 2) (V 3) O) (h2 : ∀ a b c d, a < b → b < c → d ≠ a → d ≠ b → d ≠ c → Five R (V a) (V b) (V c) (F d) O)
    (h3 : ∀ a b d, a < b → d ≠ a → d ≠ b → Five R (V a) (V b) (E a b) (F d) O) :
    ∑ σ : Perm (Fin 4), (Perm.sign σ : ℤ) • R (V (σ 0)) (E (σ 0) (σ 1)) (F (σ 3)) O =
      R (V 0) (V 1) (V 2) (V 3) - (faceTerm R V E F 0 1 2 3 - faceTerm R V E F 0 1 3 2 + faceTerm R V E F 0 2 3 1 - faceTerm R V E F 1 2 3 0) := by
  rw [sum_perm_four fun a b _ d => R (V a) (E a b) (F d) O]
  have a0 := h2 1 2 3 0 (by decide) (by decide) (by decide) (by decide) (by decide)
  have a1 := h2 0 2 3 1 (by decide) (by decide) (by decide) (by decide) (by decide)
  have a2 := h2 0 1 3 2 (by decide) (by decide) (by decide) (by decide) (by decide)
  have a3 := h2 0 1 2 3 (by decide) (by decide) (by decide) (by decide) (by decide)
  have b1 := h3 0 1 2 (by decide) (by decide) (by decide)
  have b2 := h3 0 1 3 (by decide) (by decide) (by decide)
  have b3 := h3 0 2 1 (by decide) (by decide) (by decide)
  have b4 := h3 0 2 3 (by decide) (by decide) (by decide)
  have b5 := h3 0 3 1 (by decide) (by decide) (by decide)
  have b6 := h3 0 3 2 (by decide) (by decide) (by decide)
  have b7 := h3 1 2 0 (by decide) (by decide) (by decide)
  have b8 := h3 1 2 3 (by decide) (by decide) (by decide)
  have b9 := h3 1 3 0 (by decide) (by decide) (by decide)
  have b10 := h3 1 3 2 (by decide) (by decide) (by decide)
  have b11 := h3 2 3 0 (by decide) (by decide) (by decide)
  have b12 := h3 2 3 1 (by decide) (by decide) (by decide)
  simp only [Five] at *
  simp only [six, faceTerm, hE 1 0, hE 2 0, hE 3 0, hE 2 1, hE 3 1, hE 3 2]
  linear_combination (norm := module) (-1 : ℤ) • h1 + ((1 : ℤ) • a3 - (1 : ℤ) • a2 + (1 : ℤ) • a1 - (1 : ℤ) • a0) -
    ((1 : ℤ) • b2 + (1 : ℤ) • b8 - (1 : ℤ) • b4) + ((1 : ℤ) • b1 + (1 : ℤ) • b10 - (1 : ℤ) • b6) -
    ((1 : ℤ) • b3 + (1 : ℤ) • b12 - (1 : ℤ) • b5) + ((1 : ℤ) • b7 + (1 : ℤ) • b11 - (1 : ℤ) • b9)

end MathlibExt.FlagTetrahedron
