/-
# The ring-valued (framing-corrected) electron mass and its energy reading

Thread "Derive the electron's categorical weight", third part (2026-11-27, owner: "Look for
second derived factor. Which mass are you using? Ring version?"). Audit:
`docs/audits/2026-11-27-electron-categorical-weight.md` §9.

#9733 read the electron through its raw convention-D trace `τ_e = q³ y₍₃₎`. The corpus mass is
not the raw trace. `def:mass-identity` (mass-endomorphism/mass-identity.md) defines it as the
framing-corrected value `[2]ⁿ q^{−2w} ∫_A ρ(β)`, valued in the ring (owner ruling: mass in the
ring; `QOU.Core.MassInRing`). Over a generic commutative ring (`x⁻¹`, `a / b` read as
`Ring.inverse x`, `a * Ring.inverse b`, the inverse and quotient over a field; `q` a unit):

* `framing_pos_stab`, `framing_neg_stab`: the factor `[2] q^{∓2}` exactly cancels the
  convention-D Markov parameters `z_D = q³/(q²+1)` and `z̄_D = 1/(q(q²+1))`, so the correction is
  the one that makes the mass a braid-class invariant (both stabilisations).
* `massE_eq`: the electron (`n = 3`, `w = 3`) has ring mass `m_e = [4]/q³`,
  `[4] = q³ + q + q⁻¹ + q⁻³`. At `q = 1` it is `4 = 2^c`, `c = 2` components (`massE_one`).
* `q_mul_dMassE`: `q·m_e' = m_e·(D[4]/[4] − 3)`, with `D[4] = 3q³ + q − q⁻¹ − 3q⁻³`.
  So the thermodynamic energy reading `U = −q ∂_q log m` gives the electron
  `U_e = 3 − D[4]/[4]` (`uE`), and `uE_one`: `U_e(1) = 3`.
* `np_cell_U`: with `ε_n = q⁻² ε_p`, the readings differ by `+2`, so for `U_e > 0` the neutron
  lies above the proton.

So in the ring the writhe still gives the `3`: the framing correction does not remove it (it
flips the raw trace's `+3` to `−3`, and the energy sign `U = −∂_β log` makes it `+3` again). What
changes is the sign. Both the electron and the n−p cell are positive in this chart. No measured
value enters.
-/
import QOU.Observations.ElectronWeightAdditivity

namespace QOU.Observations.ElectronRingMassReading

open QOU.Observations.ElectronWeightAdditivity

variable {R : Type*} [CommRing R]

/-- Balanced `[4] = q³ + q + q⁻¹ + q⁻³`. -/
noncomputable def qInt4 (q : R) : R := q ^ 3 + q + Ring.inverse q + Ring.inverse q ^ 3

/-- `D[4] = q ∂_q [4] = 3q³ + q − q⁻¹ − 3q⁻³`. -/
noncomputable def dqInt4 (q : R) : R := 3 * q ^ 3 + q - Ring.inverse q - 3 * Ring.inverse q ^ 3

/-- The framing-corrected (ring) mass of the electron: `[2]³ q^{−2·3} τ_e`. -/
noncomputable def massE (q : R) : R := (q + Ring.inverse q) ^ 3 * Ring.inverse (q ^ 6) * tauE q

/-- **Positive stabilisation:** `[2] q⁻² · z_D = 1`. -/
theorem framing_pos_stab (q : R) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    (q + Ring.inverse q) * Ring.inverse q ^ 2 * (q ^ 3 * Ring.inverse (q ^ 2 + 1)) = 1 := by
  have h1 : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
  have hA : (q ^ 2 + 1) * Ring.inverse (q ^ 2 + 1) = 1 := Ring.mul_inverse_cancel _ h2
  linear_combination ((Ring.inverse (q ^ 2 + 1))*(Ring.inverse q)^2*q^2 + (Ring.inverse (q ^ 2 +
      1))*(Ring.inverse q)*q^3 + (Ring.inverse (q ^ 2 + 1))*(Ring.inverse q)*q +
      (Ring.inverse (q ^ 2 + 1))*q^2 + (Ring.inverse (q ^ 2 + 1))) * h1 + (1) * hA

/-- **Negative stabilisation:** `[2] q² · z̄_D = 1`. -/
theorem framing_neg_stab (q : R) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    (q + Ring.inverse q) * q ^ 2 * (1 * Ring.inverse (q * (q ^ 2 + 1))) = 1 := by
  have h1 : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
  have hA : (q ^ 2 + 1) * Ring.inverse (q ^ 2 + 1) = 1 := Ring.mul_inverse_cancel _ h2
  rw [Ring.mul_inverse_rev]
  linear_combination ((Ring.inverse (q ^ 2 + 1))*(Ring.inverse q)*q + (Ring.inverse (q ^ 2 + 1))*q^2 +
      (Ring.inverse (q ^ 2 + 1))) * h1 + (1) * hA

/-- **The ring mass of the electron is `[4]/q³`.** The hypothesis on `q² + 1` holds in every
field (either `q² + 1 ≠ 0` or `q² + 1 = 0`), so over a field it is no restriction. -/
theorem massE_eq (q : R) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1) ∨ q ^ 2 + 1 = 0) :
    massE q = qInt4 q * Ring.inverse (q ^ 3) := by
  have h1 : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
  unfold massE tauE qInt4
  simp only [← Ring.inverse_pow]
  rcases h2 with h2 | h2
  · have hA : (q ^ 2 + 1) * Ring.inverse (q ^ 2 + 1) = 1 := Ring.mul_inverse_cancel _ h2
    have hB : Ring.inverse (q ^ 2 + 1) * (q + Ring.inverse q) = Ring.inverse q := by
      linear_combination Ring.inverse q * hA - Ring.inverse (q ^ 2 + 1) * q * h1
    linear_combination ((Ring.inverse (q ^ 2 + 1))^2*(Ring.inverse q)^8*q^6 + (Ring.inverse (q ^ 2 +
        1))^2*(Ring.inverse q)^8*q^2 + 3*(Ring.inverse (q ^ 2 + 1))^2*(Ring.inverse q)^7*q^7 +
        (Ring.inverse (q ^ 2 + 1))^2*(Ring.inverse q)^7*q^5 + 3*(Ring.inverse (q ^ 2 +
        1))^2*(Ring.inverse q)^7*q^3 + (Ring.inverse (q ^ 2 + 1))^2*(Ring.inverse q)^7*q +
        3*(Ring.inverse (q ^ 2 + 1))^2*(Ring.inverse q)^6*q^8 + 3*(Ring.inverse (q ^ 2 +
        1))^2*(Ring.inverse q)^6*q^6 + 4*(Ring.inverse (q ^ 2 + 1))^2*(Ring.inverse q)^6*q^4 +
        3*(Ring.inverse (q ^ 2 + 1))^2*(Ring.inverse q)^6*q^2 + (Ring.inverse (q ^ 2 +
        1))^2*(Ring.inverse q)^6 + (Ring.inverse (q ^ 2 + 1))^2*(Ring.inverse q)^5*q^9 +
        3*(Ring.inverse (q ^ 2 + 1))^2*(Ring.inverse q)^5*q^7 + 4*(Ring.inverse (q ^ 2 +
        1))^2*(Ring.inverse q)^5*q^5 + 4*(Ring.inverse (q ^ 2 + 1))^2*(Ring.inverse q)^5*q^3 +
        3*(Ring.inverse (q ^ 2 + 1))^2*(Ring.inverse q)^5*q + (Ring.inverse (q ^ 2 +
        1))^2*(Ring.inverse q)^4*q^8 + 3*(Ring.inverse (q ^ 2 + 1))^2*(Ring.inverse q)^4*q^6 +
        4*(Ring.inverse (q ^ 2 + 1))^2*(Ring.inverse q)^4*q^4 + 4*(Ring.inverse (q ^ 2 +
        1))^2*(Ring.inverse q)^4*q^2 + 2*(Ring.inverse (q ^ 2 + 1))^2*(Ring.inverse q)^4 +
        (Ring.inverse (q ^ 2 + 1))^2*(Ring.inverse q)^3*q^7 + 3*(Ring.inverse (q ^ 2 +
        1))^2*(Ring.inverse q)^3*q^5 + 4*(Ring.inverse (q ^ 2 + 1))^2*(Ring.inverse q)^3*q^3 +
        4*(Ring.inverse (q ^ 2 + 1))^2*(Ring.inverse q)^3*q + (Ring.inverse (q ^ 2 +
        1))^2*(Ring.inverse q)^2*q^6 + 3*(Ring.inverse (q ^ 2 + 1))^2*(Ring.inverse q)^2*q^4 +
        4*(Ring.inverse (q ^ 2 + 1))^2*(Ring.inverse q)^2*q^2 + 2*(Ring.inverse (q ^ 2 +
        1))^2*(Ring.inverse q)^2 + (Ring.inverse (q ^ 2 + 1))^2*(Ring.inverse q)*q^5 +
        3*(Ring.inverse (q ^ 2 + 1))^2*(Ring.inverse q)*q^3 + 4*(Ring.inverse (q ^ 2 +
        1))^2*(Ring.inverse q)*q + (Ring.inverse (q ^ 2 + 1))^2*q^4 + 3*(Ring.inverse (q ^ 2 +
        1))^2*q^2 + 2*(Ring.inverse (q ^ 2 + 1))^2 - (Ring.inverse (q ^ 2 +
        1))*(Ring.inverse q)^4 - (Ring.inverse (q ^ 2 +
        1))*(Ring.inverse q)^2 - (Ring.inverse (q ^ 2 +
        1)) - (Ring.inverse q)^2*q^2 - (Ring.inverse q)^2 - (Ring.inverse q)*q - 1) * h1 +
        ((Ring.inverse (q ^ 2 + 1))*q^2 + 2*(Ring.inverse (q ^ 2 + 1)) + 1) * hA +
        ((Ring.inverse (q ^ 2 + 1))*(Ring.inverse q)^5 + 2*(Ring.inverse (q ^ 2 +
        1))*(Ring.inverse q)^3 + 2*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse q) + (Ring.inverse q)^5 +
        (Ring.inverse q)^3 + (Ring.inverse q)) * hB
  · rw [h2, Ring.inverse_zero]
    linear_combination (Ring.inverse q ^ 5 * q + Ring.inverse q ^ 4 - Ring.inverse q ^ 2 * q ^ 2 -
      Ring.inverse q ^ 2) * h1 + (-Ring.inverse q ^ 6 - Ring.inverse q ^ 2) * h2

/-- At `q = 1` the ring mass is `4 = 2^c` (two components), in any commutative ring where `2`
is invertible. -/
theorem massE_one [Invertible (2 : R)] : massE (1 : R) = 4 := by
  have h := tauE_one (R := R)
  have h2 : (2 : R) * ⅟2 = 1 := mul_invOf_self _
  unfold massE
  rw [h]
  norm_num
  linear_combination 4 * h2

/-- The derivative of `[4]/q³`, written out. -/
noncomputable def dMassE (q : R) : R :=
  ((3 * q ^ 2 + 1 - Ring.inverse (q ^ 2) - 3 * Ring.inverse (q ^ 4)) * q ^ 3 - qInt4 q * (3 * q ^ 2)) *
    Ring.inverse ((q ^ 3) ^ 2)

/-- **`q·m_e' = m_e·(D[4]/[4] − 3)`.** -/
theorem q_mul_dMassE (q : R) (hq : IsUnit q) (h4 : IsUnit (qInt4 q)) :
    q * dMassE q = qInt4 q * Ring.inverse (q ^ 3) * (dqInt4 q * Ring.inverse (qInt4 q) - 3) := by
  have h1 : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
  have hF : qInt4 q * Ring.inverse (qInt4 q) = 1 := Ring.mul_inverse_cancel _ h4
  have key : q * dMassE q = (dqInt4 q - 3 * qInt4 q) * Ring.inverse (q ^ 3) := by
    unfold dMassE dqInt4 qInt4
    simp only [← Ring.inverse_pow, ← pow_mul]
    linear_combination (-3*(Ring.inverse q)^9*q^3 - 6*(Ring.inverse q)^8*q^2 - (Ring.inverse q)^7*q^3 - 6*(Ring.inverse q)^7*q - 4*(Ring.inverse q)^6*q^2 - 6*(Ring.inverse q)^6 - 2*(Ring.inverse q)^5*q^3 - 4*(Ring.inverse q)^5*q - 2*(Ring.inverse q)^4*q^2 - 4*(Ring.inverse q)^4 - 2*(Ring.inverse q)^3*q) * h1
  rw [key]
  linear_combination (-(dqInt4 q * Ring.inverse (q ^ 3))) * hF

/-- The electron's energy reading on the ring mass, `U_e = −q ∂_q log m_e = 3 − D[4]/[4]`. -/
noncomputable def uE (q : R) : R := 3 - dqInt4 q * Ring.inverse (qInt4 q)

/-- **`U_e(1) = 3`**, in every commutative ring. -/
theorem uE_one : uE (1 : R) = 3 := by
  unfold uE dqInt4 qInt4; simp [Ring.inverse_one]

/-- **n−p cell on the ring mass, thermodynamic sign.** If the readings are
`U = −q·ε'/ε` and `ε_n = q⁻² ε_p`, then `U_n − U_p = +2`. -/
theorem np_cell_U (q e e' : R) (hq : IsUnit q) (he : IsUnit e) :
    -(q * (-(2 * Ring.inverse q ^ 3) * e + Ring.inverse q ^ 2 * e') *
        Ring.inverse (Ring.inverse q ^ 2 * e)) - -(q * e' * Ring.inverse e) = 2 := by
  have h1 : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
  have hE : e * Ring.inverse e = 1 := Ring.mul_inverse_cancel _ he
  have hii : Ring.inverse (Ring.inverse q ^ 2) = q ^ 2 :=
    Ring.inverse_unit (⟨Ring.inverse q ^ 2, q ^ 2, by linear_combination (q * Ring.inverse q + 1) * h1,
      by linear_combination (q * Ring.inverse q + 1) * h1⟩ : Rˣ)
  rw [Ring.mul_inverse_rev, hii]
  linear_combination (2*e*(Ring.inverse q)^2*(Ring.inverse e)*q^2 +
      2*e*(Ring.inverse q)*(Ring.inverse e)*q +
      2*e*(Ring.inverse e) - e'*(Ring.inverse q)*(Ring.inverse e)*q^2 - e'*(Ring.inverse e)*q) * h1 +
      (2) * hE

/-! Over a field the ring statements read as the quotient forms. -/

section FieldForms

variable {K : Type*} [Field K]

/-- Over a field, `massE q = [4]/q³` for `q ≠ 0`. -/
theorem massE_eq_div (q : K) (hq : q ≠ 0) :
    massE q = qInt4 q / q ^ 3 := by
  rw [massE_eq q (isUnit_iff_ne_zero.mpr hq) (by
      by_cases h : q ^ 2 + 1 = 0
      · exact Or.inr h
      · exact Or.inl (isUnit_iff_ne_zero.mpr h)), Ring.inverse_eq_inv, div_eq_mul_inv]

/-- Over a field, `q·m_e' = m_e·(D[4]/[4] − 3)` in quotient form. -/
theorem q_mul_dMassE_div (q : K) (hq : q ≠ 0) (h4 : qInt4 q ≠ 0) :
    q * dMassE q = qInt4 q / q ^ 3 * (dqInt4 q / qInt4 q - 3) := by
  rw [q_mul_dMassE q (isUnit_iff_ne_zero.mpr hq) (isUnit_iff_ne_zero.mpr h4)]
  simp only [Ring.inverse_eq_inv, div_eq_mul_inv]

/-- Over a field, `U_e = 3 − D[4]/[4]`. -/
theorem uE_eq_div (q : K) : uE q = 3 - dqInt4 q / qInt4 q := by
  rw [uE, Ring.inverse_eq_inv, div_eq_mul_inv]

end FieldForms

end QOU.Observations.ElectronRingMassReading
