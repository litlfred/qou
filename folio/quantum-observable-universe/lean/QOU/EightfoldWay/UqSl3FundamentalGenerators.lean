import QOU.EightfoldWay.RingUnits
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Module
import Mathlib.Tactic.LinearCombination

/-!
# U_q(sl₃) on the fundamental 3-dimensional module (candidate, scope (a), nothing wired)

Over a commutative ring `R` with `q * qi = 1`, acting on a ring `A` that carries elementary units
(`RingUnits (Fin 3) A`), the generators `E₁ E₂ F₁ F₂ K₁ K₂` (and `K₁⁻¹ K₂⁻¹`) are ring elements
built from the units, and the defining relations are ring identities in cleared form:
`K_i E_j = q^{a_ij} E_j K_i`, `K_i F_j = q^{-a_ij} F_j K_i`, `K₁K₂ = K₂K₁`, `(q - qi)(E_i F_j - F_j E_i) = δ_ij (K_i - K_i⁻¹)`,
and the quantum Serre relations for both orders `(i, j) = (1, 2), (2, 1)`. These live on the colour module W (axiom datum, N34);
they say nothing about a flavour object, which is gap E2. No measured value enters.

Everything is proved by rewriting products of units with `e_{ij} e_{kl} = δ_{jk} e_{il}`; no
coordinate array is indexed.
-/

set_option autoImplicit false

namespace QOU.EightfoldWay.UqSl3

open QOU.EightfoldWay

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A] (U : RingUnits (Fin 3) A)

def E1 : A := U.e (0, 1)
def E2 : A := U.e (1, 2)
def F1 : A := U.e (1, 0)
def F2 : A := U.e (2, 1)
def K1 (q qi : R) : A := q • U.e (0, 0) + qi • U.e (1, 1) + U.e (2, 2)
def K2 (q qi : R) : A := U.e (0, 0) + q • U.e (1, 1) + qi • U.e (2, 2)

section rel
variable (q qi : R) (h : q * qi = 1)
include h

theorem K1_mul_K1inv : K1 U q qi * K1 U qi q = (1 : A) := by
  rw [← U.one_three]; unfold K1; unit_tac

theorem K2_mul_K2inv : K2 U q qi * K2 U qi q = (1 : A) := by
  rw [← U.one_three]; unfold K2; unit_tac

/-- `K₁ E₁ K₁⁻¹ = q² E₁` (cleared: `K₁ E₁ = q² E₁ K₁`). -/
theorem K1_E1 : K1 U q qi * E1 U = (q ^ 2) • (E1 U * K1 U q qi) := by
  unfold K1  E1; unit_tac

omit h in
/-- `K₁ E₂ = q⁻¹ E₂ K₁` written with `qi`. -/
theorem K1_E2 : K1 U q qi * E2 U = qi • (E2 U * K1 U q qi) := by
  unfold K1  E2; unit_tac

/-- `K₂ E₁ = q⁻¹ E₁ K₂`. -/
theorem K2_E1 : K2 U q qi * E1 U = qi • (E1 U * K2 U q qi) := by
  unfold K2  E1; unit_tac

/-- `K₂ E₂ = q² E₂ K₂`. -/
theorem K2_E2 : K2 U q qi * E2 U = (q ^ 2) • (E2 U * K2 U q qi) := by
  unfold K2  E2; unit_tac

/-- `K₁ F₁ = q⁻² F₁ K₁`. -/
theorem K1_F1 : K1 U q qi * F1 U = (qi ^ 2) • (F1 U * K1 U q qi) := by
  unfold K1  F1; unit_tac

/-- `K₁ F₂ = q F₂ K₁`. -/
theorem K1_F2 : K1 U q qi * F2 U = q • (F2 U * K1 U q qi) := by
  unfold K1  F2; unit_tac

omit h in
/-- `K₂ F₁ = q F₁ K₂`. -/
theorem K2_F1 : K2 U q qi * F1 U = q • (F1 U * K2 U q qi) := by
  unfold K2  F1; unit_tac

/-- `K₂ F₂ = q⁻² F₂ K₂`. -/
theorem K2_F2 : K2 U q qi * F2 U = (qi ^ 2) • (F2 U * K2 U q qi) := by
  unfold K2  F2; unit_tac

omit h in
/-- The Cartan generators commute: `K₁ K₂ = K₂ K₁`. -/
theorem K1_K2 : K1 U q qi * K2 U q qi = K2 U q qi * K1 U q qi := by
  unfold K1  K2; unit_tac

omit h in
/-- `(q - qi)(E₁F₁ - F₁E₁) = K₁ - K₁⁻¹`. -/
theorem E1F1_comm : (q - qi) • (E1 U * F1 U - F1 U * E1 U) = K1 U q qi - K1 U qi q := by
  unfold K1  E1  F1; unit_tac

omit h in
/-- `(q - qi)(E₂F₂ - F₂E₂) = K₂ - K₂⁻¹`. -/
theorem E2F2_comm : (q - qi) • (E2 U * F2 U - F2 U * E2 U) = K2 U q qi - K2 U qi q := by
  unfold K2  E2  F2; unit_tac

end rel

/-- Mixed commutators vanish: `E₁F₂ = F₂E₁` and `E₂F₁ = F₁E₂`. -/
theorem E1F2_comm : E1 U * F2 U = F2 U * E1 U := by
  unfold E1  F2; unit_tac

theorem E2F1_comm : E2 U * F1 U = F1 U * E2 U := by
  unfold E2  F1; unit_tac

/-- Quantum Serre relation for `E`: `E₁²E₂ - (q+qi)E₁E₂E₁ + E₂E₁² = 0`. -/
theorem serre_E (q qi : R) :
    E1 U * E1 U * E2 U - (q + qi) • (E1 U * E2 U * E1 U) + E2 U * E1 U * E1 U = 0 := by
  unfold E1  E2; unit_tac

/-- Quantum Serre relation for `F`. -/
theorem serre_F (q qi : R) :
    F1 U * F1 U * F2 U - (q + qi) • (F1 U * F2 U * F1 U) + F2 U * F1 U * F1 U = 0 := by
  unfold F1  F2; unit_tac

/-- Quantum Serre relation for `E` with `(i, j) = (2, 1)`: `E₂²E₁ - (q+qi)E₂E₁E₂ + E₁E₂² = 0`. -/
theorem serre_E21 (q qi : R) :
    E2 U * E2 U * E1 U - (q + qi) • (E2 U * E1 U * E2 U) + E1 U * E2 U * E2 U = 0 := by
  unfold E1  E2; unit_tac

/-- Quantum Serre relation for `F` with `(i, j) = (2, 1)`. -/
theorem serre_F21 (q qi : R) :
    F2 U * F2 U * F1 U - (q + qi) • (F2 U * F1 U * F2 U) + F1 U * F2 U * F2 U = 0 := by
  unfold F1  F2; unit_tac

/-- Lusztig root vector for `α₁ + α₂`: `E₁E₂ - qi E₂E₁ = e₁₃` (the highest root operator). -/
theorem root_vector_alpha12 (qi : R) :
    E1 U * E2 U - qi • (E2 U * E1 U) = U.e (0, 2) := by
  unfold E1  E2; unit_tac

end QOU.EightfoldWay.UqSl3
