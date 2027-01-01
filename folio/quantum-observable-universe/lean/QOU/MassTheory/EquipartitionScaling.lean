/-
Copyright (c) 2027 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# The symmetry of the three generations does not give equipartition

`u` is the vector of root masses of three generations, `S u` the sum and `D u = 3 ∑ uᵢ² − S²`. The squared norms of the singlet and the doublet
part of `u` are `S²/3` and `D/3`, and equipartition is `D u = S u ^ 2`.

* `scale_comp`: the maps `scale a b`, which stretch the singlet by `3a` and the doublet by `3b`, commute with every permutation of the
  generations.
* `sum_scale`, `doublet_scale`: they multiply `S²` by `9a²` and `D` by `9b²`.
* `equipartition_not_invariant`: a vector in equipartition goes to a vector with any chosen ratio `a² : b²`. So no condition that is stated
  by the permutation symmetry and linear structure alone can single out equipartition. It needs a fixed relative size of the two parts.
-/

namespace QOU.MassTheory.EquipartitionScaling

variable {R : Type*} [CommRing R]

def S (u : Fin 3 → R) : R := ∑ i, u i
def D (u : Fin 3 → R) : R := 3 * ∑ i, u i ^ 2 - S u ^ 2

/-- Stretch the singlet by `3a` and the doublet by `3b`. -/
def scale (a b : R) (u : Fin 3 → R) : Fin 3 → R := fun i => (a - b) * S u + 3 * b * u i

theorem scale_comp (a b : R) (u : Fin 3 → R) (σ : Equiv.Perm (Fin 3)) : scale a b (u ∘ σ) = scale a b u ∘ σ := by
  have h : S (u ∘ σ) = S u := Equiv.sum_comp σ u
  funext i
  simp only [scale, h, Function.comp_apply]

theorem scale_add (a b : R) (u v : Fin 3 → R) : scale a b (u + v) = scale a b u + scale a b v := by
  funext i; simp only [scale, S, Pi.add_apply, Finset.sum_add_distrib]; ring

theorem sum_scale (a b : R) (u : Fin 3 → R) : S (scale a b u) = 3 * a * S u := by
  simp only [S, scale, Fin.sum_univ_three]; ring

theorem doublet_scale (a b : R) (u : Fin 3 → R) : D (scale a b u) = (3 * b) ^ 2 * D u := by
  simp only [D, S, scale, Fin.sum_univ_three]; ring

/-- **Every ratio of the two parts occurs.** -/
theorem equipartition_not_invariant (a b : R) {u : Fin 3 → R} (h : D u = S u ^ 2) :
    a ^ 2 * D (scale a b u) = b ^ 2 * S (scale a b u) ^ 2 := by
  rw [doublet_scale, sum_scale, h]; ring

/-- With a nonzero sum the image is in equipartition only for `a = ± b`. -/
theorem equipartition_scale_iff [IsDomain R] [CharZero R] (a b : R) {u : Fin 3 → R} (h : D u = S u ^ 2) (h0 : S u ≠ 0) :
    D (scale a b u) = S (scale a b u) ^ 2 ↔ b = a ∨ b = -a := by
  rw [doublet_scale, sum_scale, h, ← sq_eq_sq_iff_eq_or_eq_neg]
  have h9 : (9 : R) * S u ^ 2 ≠ 0 := mul_ne_zero (by norm_num) (pow_ne_zero 2 h0)
  constructor
  · intro e; exact mul_left_cancel₀ h9 (by linear_combination e)
  · intro e; linear_combination 9 * S u ^ 2 * e

theorem scale_smul (a b c : R) (u : Fin 3 → R) : scale a b (c • u) = c • scale a b u := by
  funext i; simp only [scale, S, Pi.smul_apply, smul_eq_mul, ← Finset.mul_sum]; ring

/-- **The symmetry does not give equipartition**, the three items of `prop:equipartition-not-from-symmetry`. -/
theorem symmetry_does_not_give_equipartition (R : Type*) [CommRing R] [IsDomain R] [CharZero R] (a b : R) :
    ((∀ u v : Fin 3 → R, scale a b (u + v) = scale a b u + scale a b v) ∧ (∀ (c : R) (u : Fin 3 → R), scale a b (c • u) = c • scale a b u) ∧
      ∀ (u : Fin 3 → R) (σ : Equiv.Perm (Fin 3)), scale a b (u ∘ σ) = scale a b u ∘ σ) ∧
    (∀ u : Fin 3 → R, S (scale a b u) = 3 * a * S u ∧ D (scale a b u) = (3 * b) ^ 2 * D u) ∧
    ∀ u : Fin 3 → R, D u = S u ^ 2 → a ^ 2 * D (scale a b u) = b ^ 2 * S (scale a b u) ^ 2 ∧
      (S u ≠ 0 → (D (scale a b u) = S (scale a b u) ^ 2 ↔ b = a ∨ b = -a)) :=
  ⟨⟨scale_add a b, scale_smul a b, scale_comp a b⟩, fun u => ⟨sum_scale a b u, doublet_scale a b u⟩,
   fun _ h => ⟨equipartition_not_invariant a b h, equipartition_scale_iff a b h⟩⟩

end QOU.MassTheory.EquipartitionScaling
