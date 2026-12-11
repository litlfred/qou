/-
  Seven-term atomic mass formula with q-integer coefficients (symbolic).

  LaTeX label: conj:q-integer-mass-formula
  Measured comparison (outside this file):
               rem:q-integer-mass-formula-measured-comparison

  The seven coefficients are products of quantum integers [n]_q times m_e
  (definitions in `QOU.Core.QIntegerMassFormulaCoefficients`, over any
  commutative ring, with `Ring.inverse` for inverses):

    λ_V     = 2[2]_q[7]_q · m_e       (volume)
    λ_S     = 2[4]_q² · m_e           (surface)
    λ_C     = (q-q⁻¹)[6]_q · m_e      (Coulomb)
    a_asym  = 3[2]_q[7]_q · m_e       (asymmetry)
    δ_P     = [3]_q[7]_q · m_e        (pairing)
    λ_ex    = [3]_q/[2]_q · m_e       (exchange Coulomb)
    δ_S     = [2]_q²[3]_q · m_e       (shell correction)

  Owner ruling 2026-12-11 (verbatim option "Symbolic + remark
  (Recommended)"): no measured value enters this file. `q` and `m_e` are
  symbols. What the q-integer form forces, for every `q` and `m_e`, is a set
  of relations among the seven coefficients; `q_integer_mass_formula`
  bundles them. Whether the q-integer values at q₀ match the
  phenomenological (fitted) Bethe–Weizsäcker coefficients and the AME
  binding energies is a measured comparison, kept in the remark above.

  Retired by this rewrite (Recycle Bin): the ℝ copies of the coefficient
  definitions, the real-power binding energy `binding_energy_bw`, and the
  conjecture class `QIntegerMassFormula` with field
  `fits_AME : ∀ … (B_AME : ℝ), …`, which quantified over every real
  `B_AME` and was therefore uninhabitable (`C5.not_inhabited`,
  docs/audits/2026-09-04-conjecture-carriers-round-two.lean). Removing it
  also ends the name collision with the compiled
  `lean/QOU/Transcendental/Confinement/QIntegerMassFormula.lean`
  (bean `qou-ltal`).

  Ref: [leitner2026] Ch 11 §8, conj:q-integer-mass-formula
-/

import QOU.Core.QIntegerMassFormulaCoefficients

set_option autoImplicit false

namespace QOU.Interactions.QIntegerMassFormulaSymbolic

open QOU.Interactions

variable {K : Type*} [CommRing K]

/-- **The relations forced by the q-integer form.** For every `q` and `m_e`
    in any commutative ring, with `[2]_q` a unit:

    1. `2 a_asym = 3 λ_V` (asymmetry is three halves of volume);
    2. `2 [2]_q δ_P = [3]_q λ_V` (pairing against volume);
    3. `δ_S = [2]_q³ λ_ex` (shell correction against exchange Coulomb);
    4. `λ_ex (q − q⁻¹) [6]_q [2]_q = λ_C [3]_q` (exchange against direct
       Coulomb: the screening ratio `[3]_q/[2]_q`).

    These hold for any value of `q`; none uses a measured number. -/
theorem q_integer_mass_formula (q m_e : K) (hq2 : IsUnit (q_int q 2)) :
    2 * a_asym q m_e = 3 * lambda_V q m_e ∧
    2 * q_int q 2 * delta_P q m_e = q_int q 3 * lambda_V q m_e ∧
    delta_S q m_e = (q_int q 2) ^ 3 * lambda_ex q m_e ∧
    lambda_ex q m_e * (q - Ring.inverse q) * q_int q 6 * q_int q 2 =
      lambda_C q m_e * q_int q 3 :=
  ⟨asym_volume_relation q m_e, pairing_volume_cross_relation q m_e,
   shell_eq_cube_q2_mul_exchange q m_e hq2, exchange_coulomb_relation q m_e hq2⟩

end QOU.Interactions.QIntegerMassFormulaSymbolic
