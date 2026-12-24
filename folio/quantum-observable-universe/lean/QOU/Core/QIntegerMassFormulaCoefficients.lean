import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.GroupWithZero.Units.Basic

/-!
# Seven-term atomic mass formula: the q-integer coefficients and their algebraic relations

Generic part of `QOU.Transcendental.Confinement.QIntegerMassFormula`, stated over any commutative ring `K`.
Inverses are `Ring.inverse` (the inverse when its argument is a unit), so no field and no `field_simp` is
needed: `[n]_q = (q^n − q⁻ⁿ) · (q − q⁻¹)⁻¹`, the seven coefficients are products of quantum integers times
`m_e`, and the relations among them are ring identities, with denominators cleared
(`2 a_asym = 3 λ_V`, and the identities involving `λ_ex` carry the unit hypothesis `IsUnit [2]_q`).
The real-power binding energy and the conjecture class stay behind the cut.

Ref: [leitner2026] Ch 11 §8, conj:q-integer-mass-formula
-/

set_option autoImplicit false

namespace QOU.Interactions

variable {K : Type*} [CommRing K]

/-- Quantum integer `[n]_q = (q^n − q⁻ⁿ) / (q − q⁻¹)`, with `Ring.inverse` for the inverses. -/
noncomputable def q_int (q : K) (n : ℕ) : K :=
  (q ^ n - Ring.inverse q ^ n) * Ring.inverse (q - Ring.inverse q)

/-- Volume coefficient λ_V = 2[2]_q[7]_q · m_e. -/
noncomputable def lambda_V (q m_e : K) : K := 2 * q_int q 2 * q_int q 7 * m_e

/-- Surface coefficient λ_S = 2[4]_q² · m_e. -/
noncomputable def lambda_S (q m_e : K) : K := 2 * (q_int q 4) ^ 2 * m_e

/-- Coulomb coefficient λ_C = (q − q⁻¹)[6]_q · m_e. -/
noncomputable def lambda_C (q m_e : K) : K := (q - Ring.inverse q) * q_int q 6 * m_e

/-- Asymmetry coefficient a_asym = 3[2]_q[7]_q · m_e. -/
noncomputable def a_asym (q m_e : K) : K := 3 * q_int q 2 * q_int q 7 * m_e

/-- Pairing coefficient δ_P = [3]_q[7]_q · m_e. -/
noncomputable def delta_P (q m_e : K) : K := q_int q 3 * q_int q 7 * m_e

/-- Exchange Coulomb coefficient λ_ex = [3]_q/[2]_q · m_e (the nucleon screening factor). -/
noncomputable def lambda_ex (q m_e : K) : K := q_int q 3 * Ring.inverse (q_int q 2) * m_e

/-- Shell correction coefficient δ_S = [2]_q² · [3]_q · m_e. -/
noncomputable def delta_S (q m_e : K) : K := (q_int q 2) ^ 2 * q_int q 3 * m_e

/-- The relation `a_asym = (3/2) λ_V`, denominator cleared: `2 a_asym = 3 λ_V`. -/
theorem asym_volume_relation (q m_e : K) : 2 * a_asym q m_e = 3 * lambda_V q m_e := by
  unfold a_asym lambda_V
  ring

/-- `λ_ex · (q−q⁻¹) · [6]_q · [2]_q = λ_C · [3]_q`. -/
theorem exchange_coulomb_relation (q m_e : K) (hq : IsUnit (q_int q 2)) :
    lambda_ex q m_e * (q - Ring.inverse q) * q_int q 6 * q_int q 2 =
    lambda_C q m_e * q_int q 3 := by
  have hinv : Ring.inverse (q_int q 2) * q_int q 2 = 1 := Ring.inverse_mul_cancel _ hq
  unfold lambda_ex lambda_C
  linear_combination (q_int q 3 * m_e * (q - Ring.inverse q) * q_int q 6) * hinv

/-- `a_asym − λ_V = λ_V / 2`, denominator cleared: `2 (a_asym − λ_V) = λ_V`. -/
theorem asym_minus_volume_eq_half_volume (q m_e : K) :
    2 * (a_asym q m_e - lambda_V q m_e) = lambda_V q m_e := by
  unfold a_asym lambda_V
  ring

/-- `δ_S = [2]_q³ · λ_ex`. -/
theorem shell_eq_cube_q2_mul_exchange (q m_e : K) (hq2 : IsUnit (q_int q 2)) :
    delta_S q m_e = (q_int q 2) ^ 3 * lambda_ex q m_e := by
  have hinv : Ring.inverse (q_int q 2) * q_int q 2 = 1 := Ring.inverse_mul_cancel _ hq2
  unfold delta_S lambda_ex
  linear_combination (-((q_int q 2) ^ 2 * q_int q 3 * m_e)) * hinv

/-- `2 [2]_q δ_P = [3]_q λ_V`. -/
theorem pairing_volume_cross_relation (q m_e : K) :
    2 * q_int q 2 * delta_P q m_e = q_int q 3 * lambda_V q m_e := by
  unfold delta_P lambda_V
  ring

end QOU.Interactions
