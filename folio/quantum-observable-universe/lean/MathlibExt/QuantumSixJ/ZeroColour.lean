/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.QuantumSixJ.Racah

set_option autoImplicit false

/-!
# The Racah sum with one zero colour

Then the sum has one term, in every commutative ring. Four points on a line give the same data.
-/

namespace MathlibExt.QuantumSixJ

open Finset

/-- **One zero colour**: the faces are `x, y, T, T` and the pairs `T, T, x + y`. -/
theorem racahSum_zero_edge {R : Type*} [CommRing R] (δ : R) {x y T : ℕ} (hx : x ≤ T) (hy : y ≤ T)
    (hT : T ≤ x + y) :
    racahSum δ ![x, y, T, T] ![T, T, x + y] *
      (qFact δ (T - x) * qFact δ (T - y) * qFact δ (x + y - T)) = (-1) ^ T * qFact δ (T + 1) := by
  have h1 : racahLo ![x, y, T, T] = T := by simp [racahLo, hx, hy]
  have h2 : racahHi ![T, T, x + y] = T := by simp [racahHi, hT]
  have h3 := racahTerm_mul_denominators δ (a := ![x, y, T, T]) (b := ![T, T, x + y]) (s := T)
    (by simp [Fin.sum_univ_four, Fin.sum_univ_three]; ring)
    (by intro i; fin_cases i <;> simp [hx, hy]) (by intro j; fin_cases j <;> simp [hT])
  rw [racahSum, h1, h2, Icc_self, sum_singleton, ← h3]
  simp [racahParts, List.ofFn_succ]
  ring

end MathlibExt.QuantumSixJ
