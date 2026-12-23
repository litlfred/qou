/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.LinearAlgebra.Alternating.Basic
import Mathlib.GroupTheory.Perm.Fin
import Mathlib.Tactic.FinCases
import Mathlib.Algebra.BigOperators.Fin

/-!
# Alternating forms in three vectors

For an alternating form `f` in three vectors over a commutative ring:

* `alternatingThree_smul`: `f (x • a, y • b, z • c) = x y z · f (a, b, c)`;
* `alternatingThree_add_smul_one`, `alternatingThree_add_smul_two`: adding a multiple of the
  first vector to the second or third does not change `f`;
* `alternatingThree_smul_add_smul`: `f (c • w, c • a + λ • w, c • b + μ • w) = c³ · f (w, a, b)`;
* `alternatingThree_rotate`: `f (w, a, b) = f (a, b, w)` (a cyclic permutation is even).

These are the steps that compute the Jacobian of a map into the unit sphere without
coordinates. Ring arithmetic only. No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

namespace QOU.MathlibExt

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]
variable (f : M [⋀^Fin 3]→ₗ[R] R)

theorem alternatingThree_smul (x y z : R) (a b c : M) :
    f ![x • a, y • b, z • c] = x * y * z * f ![a, b, c] := by
  have h := f.toMultilinearMap.map_smul_univ ![x, y, z] ![a, b, c]
  have e : (fun i => ![x, y, z] i • ![a, b, c] i) = ![x • a, y • b, z • c] := by
    funext i; fin_cases i <;> rfl
  simp only [AlternatingMap.coe_multilinearMap, e, Fin.prod_univ_three, smul_eq_mul] at h
  rw [h]
  simp [mul_assoc]

theorem alternatingThree_add_smul_one (l : R) (a b c : M) :
    f ![a, b + l • a, c] = f ![a, b, c] := by
  have e1 : ![a, b + l • a, c] = Function.update ![a, b, c] 1 (b + l • a) := by
    funext i; fin_cases i <;> simp
  have e2 : ![a, b, c] = Function.update ![a, b, c] 1 b := by
    funext i; fin_cases i <;> simp
  have h0 : f (Function.update ![a, b, c] 1 a) = 0 :=
    f.map_eq_zero_of_eq _ (i := 0) (j := 1) (by simp) (by decide)
  rw [e1, f.map_update_add, f.map_update_smul, h0, smul_zero, add_zero, ← e2]

theorem alternatingThree_add_smul_two (l : R) (a b c : M) :
    f ![a, b, c + l • a] = f ![a, b, c] := by
  have e1 : ![a, b, c + l • a] = Function.update ![a, b, c] 2 (c + l • a) := by
    funext i; fin_cases i <;> simp
  have e2 : ![a, b, c] = Function.update ![a, b, c] 2 c := by
    funext i; fin_cases i <;> simp
  have h0 : f (Function.update ![a, b, c] 2 a) = 0 :=
    f.map_eq_zero_of_eq _ (i := 0) (j := 2) (by simp) (by decide)
  rw [e1, f.map_update_add, f.map_update_smul, h0, smul_zero, add_zero, ← e2]

theorem alternatingThree_smul_add_smul (c l m : R) (w a b : M) :
    f ![c • w, c • a + l • w, c • b + m • w] = c ^ 3 * f ![w, a, b] := by
  have h1 : f ![c • w, c • a + l • w, c • b + m • w] =
      c * f ![w, c • a + l • w, c • b + m • w] := by
    have := alternatingThree_smul f c 1 1 w (c • a + l • w) (c • b + m • w)
    simpa using this
  have h2 := alternatingThree_smul f 1 c c w a b
  rw [one_smul] at h2
  rw [h1, alternatingThree_add_smul_one, alternatingThree_add_smul_two, h2]
  ring

theorem alternatingThree_rotate (w a b : M) : f ![w, a, b] = f ![a, b, w] := by
  have h := f.map_perm ![a, b, w] (finRotate 3).symm
  have e : ![a, b, w] ∘ (finRotate 3).symm = ![w, a, b] := by
    funext i; fin_cases i <;> rfl
  have hs : Equiv.Perm.sign (finRotate 3).symm = 1 := by decide
  rw [e, hs, one_smul] at h
  exact h

end QOU.MathlibExt
