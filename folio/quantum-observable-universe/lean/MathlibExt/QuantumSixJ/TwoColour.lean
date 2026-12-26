/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.QuantumSixJ.Racah

set_option autoImplicit false

/-!
# The Racah sum with two terms

One edge has colour `2` and its two faces are isosceles.
-/

namespace MathlibExt.QuantumSixJ

open Finset

theorem racahSum_two_edge {R : Type*} [CommRing R] (δ : R) (a b c : ℕ) :
    racahSum δ ![b + c + 3, a + c + 3, a + b + c + 3, a + b + c + 3] ![a + b + c + 4, a + b + c + 4, a + b + 2 * c + 4] *
      (qFact δ (a + 1) * qFact δ (b + 1) * qFact δ (c + 1)) =
    (-1) ^ (a + b + c + 3) * qFact δ (a + b + c + 4) *
      (qInt δ (a + 1) * qInt δ (b + 1) - qInt δ (a + b + c + 5) * qInt δ (c + 1)) := by
  have h1 : racahLo ![b + c + 3, a + c + 3, a + b + c + 3, a + b + c + 3] = a + b + c + 3 := by
    simp [racahLo]
  have h2 : racahHi ![a + b + c + 4, a + b + c + 4, a + b + 2 * c + 4] = a + b + c + 4 := by simp [racahHi]; omega
  have hs : ∑ i, ![b + c + 3, a + c + 3, a + b + c + 3, a + b + c + 3] i =
      ∑ j, ![a + b + c + 4, a + b + c + 4, a + b + 2 * c + 4] j := by
    simp [Fin.sum_univ_four, Fin.sum_univ_three]; ring
  have t1 := racahTerm_mul_denominators δ (s := a + b + c + 3) hs
    (by intro i; fin_cases i <;> simp <;> omega) (by intro j; fin_cases j <;> simp <;> omega)
  have t2 := racahTerm_mul_denominators δ (s := a + b + c + 4) hs
    (by intro i; fin_cases i <;> simp <;> omega) (by intro j; fin_cases j <;> simp <;> omega)
  have d1 : ((racahParts ![b + c + 3, a + c + 3, a + b + c + 3, a + b + c + 3]
      ![a + b + c + 4, a + b + c + 4, a + b + 2 * c + 4] (a + b + c + 3)).map (qFact δ)).prod =
      qFact δ a * qFact δ b * qFact δ (c + 1) := by
    simp [racahParts, List.ofFn_succ, show a + b + c + 3 - (b + c + 3) = a by omega,
      show a + b + c + 3 - (a + c + 3) = b by omega, show a + b + c + 4 - (a + b + c + 3) = 1 by omega,
      show a + b + 2 * c + 4 - (a + b + c + 3) = c + 1 by omega, qFact_succ, mul_assoc]
  have d2 : ((racahParts ![b + c + 3, a + c + 3, a + b + c + 3, a + b + c + 3]
      ![a + b + c + 4, a + b + c + 4, a + b + 2 * c + 4] (a + b + c + 4)).map (qFact δ)).prod =
      qFact δ (a + 1) * qFact δ (b + 1) * qFact δ c := by
    simp [racahParts, List.ofFn_succ, show a + b + c + 4 - (b + c + 3) = a + 1 by omega,
      show a + b + c + 4 - (a + c + 3) = b + 1 by omega, show a + b + c + 4 - (a + b + c + 3) = 1 by omega,
      show a + b + 2 * c + 4 - (a + b + c + 4) = c by omega, qFact_succ, mul_assoc]
  rw [d1] at t1
  rw [d2] at t2
  rw [racahSum, h1, h2, show a + b + c + 4 = a + b + c + 3 + 1 by ring, sum_Icc_succ_top (by omega), Icc_self, sum_singleton]
  rw [show a + b + c + 3 + 1 = a + b + c + 4 by ring] at *
  rw [show a + b + c + 4 + 1 = a + b + c + 5 by ring, qFact_succ δ (a + b + c + 4)] at t2
  rw [qFact_succ δ a, qFact_succ δ b, qFact_succ δ c] at *
  rw [show (-1 : R) ^ (a + b + c + 4) = -(-1) ^ (a + b + c + 3) by rw [pow_succ]; ring]
  linear_combination ((-1) ^ (a + b + c + 3) * qInt δ (a + 1) * qInt δ (b + 1)) * t1 -
    ((-1) ^ (a + b + c + 3) * qInt δ (c + 1)) * t2

end MathlibExt.QuantumSixJ
