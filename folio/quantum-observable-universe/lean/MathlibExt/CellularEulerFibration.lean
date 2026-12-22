/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fintype.Sigma
import Mathlib.Tactic.Ring

/-!
# The Euler characteristic of a cellular fibration is multiplicative

A finite cell structure is recorded by its finite type of cells with their dimensions, and
its cellular Euler characteristic is `∑ (-1)^dim`. In a fibre bundle `F → E → B` of finite cell
complexes over which the bundle is trivial on each open cell of `B`, the cells of `E` over a cell
`b` correspond to the cells of `F`, with dimensions raised by `dim b`. That count is the hypothesis
`IsCellularFibration`, and it gives `χ(E) = χ(F) χ(B)` (`cellEuler_eq_mul`).

That a fibre bundle of finite CW complexes has such a cell structure, and that `cellEuler` is the
alternating sum of Betti numbers, are cited and not proved here.

## References
- [hatcher2002] Theorem 2.44, the Euler characteristic from cells
- [leitner2026] lifting-and-descent/euler-char-stability
-/

set_option autoImplicit false

namespace MathlibExt

/-- The cellular Euler characteristic of a finite graded set of cells. -/
def cellEuler {E : Type*} [Fintype E] (dim : E → ℕ) : ℤ := ∑ e, (-1) ^ dim e

/-- The cells of `E` over each cell `b` of `B` are the cells of `F`, raised by `dim b`. -/
def IsCellularFibration {E B F : Type*} (p : E → B) (dE : E → ℕ) (dB : B → ℕ) (dF : F → ℕ) :
    Prop :=
  ∀ b, ∃ σ : {e // p e = b} ≃ F, ∀ e, dE e.1 = dB b + dF (σ e)

variable {E B F : Type*} [Fintype E] [Fintype B] [Fintype F]
  {p : E → B} {dE : E → ℕ} {dB : B → ℕ} {dF : F → ℕ}

/-- **Multiplicativity.** `χ(E) = χ(F) χ(B)` for a cellular fibration. -/
theorem cellEuler_eq_mul [DecidableEq B] (h : IsCellularFibration p dE dB dF) :
    cellEuler dE = cellEuler dF * cellEuler dB := by
  choose σ hσ using h
  have h1 : ∀ b, ∑ e : {e // p e = b}, (-1 : ℤ) ^ dE e.1 = (-1) ^ dB b * cellEuler dF := by
    intro b
    rw [cellEuler, Finset.mul_sum, ← Equiv.sum_comp (σ b)]
    exact Finset.sum_congr rfl fun e _ => by rw [hσ, pow_add]
  calc cellEuler dE = ∑ b, ∑ e : {e // p e = b}, (-1 : ℤ) ^ dE e.1 := by
        rw [cellEuler, ← Equiv.sum_comp (Equiv.sigmaFiberEquiv p), Fintype.sum_sigma]; rfl
    _ = cellEuler dF * cellEuler dB := by
        rw [Finset.sum_congr rfl fun b _ => h1 b, ← Finset.sum_mul, mul_comm]; rfl

/-- The two-cell structure on `S²`: one cell in dimension `0` and one in dimension `2`. -/
def sphereDim : Fin 2 → ℕ := ![0, 2]

/-- An `S²`-bundle doubles the Euler characteristic. -/
theorem cellEuler_sphere_bundle [DecidableEq B] (h : IsCellularFibration p dE dB sphereDim) :
    cellEuler dE = 2 * cellEuler dB := by
  rw [cellEuler_eq_mul h]
  congr 1

omit [Fintype B] [Fintype F] in
/-- The product cell structure is a cellular fibration, so the hypothesis is met. -/
theorem isCellularFibration_prod (dB : B → ℕ) (dF : F → ℕ) :
    IsCellularFibration (Prod.fst : B × F → B) (fun x => dB x.1 + dF x.2) dB dF := fun b =>
  ⟨{ toFun := fun e => e.1.2
     invFun := fun f => ⟨(b, f), rfl⟩
     left_inv := by rintro ⟨⟨b', f⟩, rfl⟩; rfl
     right_inv := fun _ => rfl },
    by rintro ⟨⟨b', f⟩, rfl⟩; rfl⟩

end MathlibExt
