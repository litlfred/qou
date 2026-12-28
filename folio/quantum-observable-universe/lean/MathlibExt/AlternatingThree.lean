import Mathlib.LinearAlgebra.Alternating.Basic
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Module

/-!
# Alternating maps in three variables on the span of three vectors

An alternating map `f` in three variables, over a commutative ring, takes on three combinations of
`a`, `b`, `c` the value `f(a, b, c)` times the determinant of the coefficients, written out
(`AlternatingMap.map_three_comb`).
-/

set_option autoImplicit false

namespace AlternatingMap

variable {R V N : Type*} [CommRing R] [AddCommGroup V] [Module R V] [AddCommGroup N] [Module R N]

/-- The value of an alternating map on three combinations of `a`, `b`, `c`. -/
theorem map_three_comb (f : V [⋀^Fin 3]→ₗ[R] N) (a b c : V) (x y z : Fin 3 → R) :
    f ![x 0 • a + x 1 • b + x 2 • c, y 0 • a + y 1 • b + y 2 • c, z 0 • a + z 1 • b + z 2 • c] =
      (x 0 * (y 1 * z 2 - y 2 * z 1) + x 1 * (y 2 * z 0 - y 0 * z 2) +
        x 2 * (y 0 * z 1 - y 1 * z 0)) • f ![a, b, c] := by
  have e0 : ∀ u v w p : V, ![p, v, w] = Function.update ![u, v, w] 0 p := fun u v w p => by
    funext i; fin_cases i <;> rfl
  have e1 : ∀ u v w p : V, ![u, p, w] = Function.update ![u, v, w] 1 p := fun u v w p => by
    funext i; fin_cases i <;> rfl
  have e2 : ∀ u v w p : V, ![u, v, p] = Function.update ![u, v, w] 2 p := fun u v w p => by
    funext i; fin_cases i <;> rfl
  have s0 : ∀ (r : Fin 3 → R) (v w : V), f ![r 0 • a + r 1 • b + r 2 • c, v, w] =
      r 0 • f ![a, v, w] + r 1 • f ![b, v, w] + r 2 • f ![c, v, w] := fun r v w => by
    rw [e0 a v w, f.map_update_add, f.map_update_add, f.map_update_smul, f.map_update_smul,
      f.map_update_smul, ← e0, ← e0, ← e0]
  have s1 : ∀ (r : Fin 3 → R) (u w : V), f ![u, r 0 • a + r 1 • b + r 2 • c, w] =
      r 0 • f ![u, a, w] + r 1 • f ![u, b, w] + r 2 • f ![u, c, w] := fun r u w => by
    rw [e1 u a w, f.map_update_add, f.map_update_add, f.map_update_smul, f.map_update_smul,
      f.map_update_smul, ← e1, ← e1, ← e1]
  have s2 : ∀ (r : Fin 3 → R) (u v : V), f ![u, v, r 0 • a + r 1 • b + r 2 • c] =
      r 0 • f ![u, v, a] + r 1 • f ![u, v, b] + r 2 • f ![u, v, c] := fun r u v => by
    rw [e2 u v a, f.map_update_add, f.map_update_add, f.map_update_smul, f.map_update_smul,
      f.map_update_smul, ← e2, ← e2, ← e2]
  have z01 : ∀ u w : V, f ![u, u, w] = 0 := fun u w =>
    f.map_eq_zero_of_eq _ (i := 0) (j := 1) rfl (by decide)
  have z02 : ∀ u w : V, f ![u, w, u] = 0 := fun u w =>
    f.map_eq_zero_of_eq _ (i := 0) (j := 2) rfl (by decide)
  have z12 : ∀ u w : V, f ![w, u, u] = 0 := fun u w =>
    f.map_eq_zero_of_eq _ (i := 1) (j := 2) rfl (by decide)
  have w01 : ∀ u v w : V, f ![v, u, w] = -f ![u, v, w] := fun u v w => by
    rw [← f.map_swap ![u, v, w] (show (0 : Fin 3) ≠ 1 by decide)]
    congr 1; funext i; fin_cases i <;> rfl
  have w12 : ∀ u v w : V, f ![u, w, v] = -f ![u, v, w] := fun u v w => by
    rw [← f.map_swap ![u, v, w] (show (1 : Fin 3) ≠ 2 by decide)]
    congr 1; funext i; fin_cases i <;> rfl
  have p1 : f ![b, a, c] = -f ![a, b, c] := w01 _ _ _
  have p2 : f ![a, c, b] = -f ![a, b, c] := w12 _ _ _
  have p3 : f ![b, c, a] = f ![a, b, c] := by rw [w12, p1, neg_neg]
  have p4 : f ![c, a, b] = f ![a, b, c] := by rw [w01, p2, neg_neg]
  have p5 : f ![c, b, a] = -f ![a, b, c] := by rw [w01, p3]
  simp only [s0, s1, s2, z01, z02, z12, p1, p2, p3, p4, p5]
  module

end AlternatingMap
