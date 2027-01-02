/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.BringJacobianIsogeny
import MathlibExt.BringPolarizationForm

/-!
# The coefficients of the normalized forms of Bring's curve

A linear form with the coefficients `a` has the integrals `β (a k - a 4)` along the first four
closed curves of the symplectic basis, and `α (5 a k - Σ a)` along the other four. For `β u = 1` the
forms with the coefficients `normCoeff u c` have the matrix `1` along the first four curves, and
`α u P` along the other four, with `P = 5 - e eᵀ` and `e = (1, -1, -1, 1)`. The curves `1` and `2`
are reversed. All of this holds over a commutative ring.
-/

set_option autoImplicit false

open Finset

namespace BringPolarizationForm

variable {R : Type*} [CommRing R]

/-- The curves `1` and `2` are reversed, to get the signs `(1, -1, -1, 1)` of the matrix. -/
def reversed : Fin 4 → Bool := ![false, true, true, false]

/-- The coefficients of the normalized forms. -/
def normCoeff (u : R) (c : Fin 4) : Fin 5 → R := Pi.single c.castSucc (eOne c * u)

theorem eOne_mul_self (c : Fin 4) : (eOne c : R) * eOne c = 1 := by
  fin_cases c <;> simp [eOne]

theorem eOne_eq (c : Fin 4) : (eOne c : R) = 1 ∨ (eOne c : R) = -1 := by
  fin_cases c <;> simp [eOne]

theorem reversed_eq (k : Fin 4) : (if reversed k then (-1 : R) else 1) = eOne k := by
  fin_cases k <;> simp [reversed, eOne]

theorem normCoeff_castSucc (u : R) (c k : Fin 4) :
    normCoeff u c k.castSucc = if c = k then eOne c * u else 0 := by
  simp only [normCoeff, Pi.single_apply, Fin.castSucc_inj, eq_comm]

theorem normCoeff_four (u : R) (c : Fin 4) : normCoeff u c 4 = 0 :=
  Pi.single_eq_of_ne (by revert c; decide) _

theorem normCoeff_sub {b u : R} (h : b * u = 1) (c k : Fin 4) :
    (if reversed k then -1 else 1) * (b * (normCoeff u c k.castSucc - normCoeff u c 4)) =
      if c = k then 1 else 0 := by
  rw [reversed_eq, normCoeff_castSucc, normCoeff_four]
  split
  · rename_i e
    subst e
    linear_combination b * u * eOne_mul_self (R := R) c + h
  · ring

/-- The entries of the matrix `P`. -/
theorem polEnd_single (c k : Fin 4) : (polEnd (Pi.single c 1) : Fin 4 → R) k =
    5 * (if c = k then 1 else 0) - eOne c * eOne k := by
  change polC _ k = _
  fin_cases c <;> fin_cases k <;> simp [polC, eOne] <;> norm_num

theorem normCoeff_sum (u s a : R) (c k : Fin 4) :
    (if reversed k then -1 else 1) * (s * (a * (5 * normCoeff u c k.castSucc -
      ∑ i, normCoeff u c i))) = s * a * u * polEnd (Pi.single c 1) k := by
  have h1 : ∑ i, normCoeff u c i = eOne c * u := by simp [normCoeff]
  rw [reversed_eq, normCoeff_castSucc, h1, polEnd_single]
  split
  · rename_i e
    subst e
    linear_combination 5 * s * a * u * eOne_mul_self (R := R) c
  · ring

end BringPolarizationForm
