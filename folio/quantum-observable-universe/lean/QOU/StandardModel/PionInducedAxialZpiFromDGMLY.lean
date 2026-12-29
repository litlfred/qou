import Mathlib.Algebra.Ring.Defs
import Mathlib.Algebra.GroupWithZero.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Algebra.CharZero.Defs

/-!
# The electromagnetic pion constant `Z_π` from the DGMLY splitting

The pion-induced radiative correction to the axial coupling of the nucleon,
`δ_RC^λ = (α/2π) [Δ^(0)_{A,em} + Δ^(1)_{A,em} − Δ^(0)_{V,em}]`
(Cirigliano, de Vries, Hayen, Mereghetti, Walker-Loud 2022, eqs. 7, 8, 13), carries the
electromagnetic chiral constant `Z_π` as an overall factor on every pion-loop term.
`Z_π` is defined by the charged–neutral pion splitting,

  `m_{π±}² − m_{π⁰}² = 2 e² F_π² Z_π`,  `e² = 4π α`

(same paper, eq. 27). The corpus already proves the Das–Guralnik–Mathur–Low–Young
splitting under Weinberg's sum rules with `m_{a₁}² = 2 m_ρ²`
(`QOU.StandardModel.WeinbergSumRulesAndDGMLYPionSplittingBridge.dgmly_uv_divergence_cancellation_and_positivity`,
third component): `2π Δm_π² = 3 α m_ρ² L` with `L = log (m_{a₁}²/m_ρ²)`.

This file combines the two statements.

* `zpi_dgmly_general`: `16 π² F_π² Z_π = 3 m_ρ² L`. The fine-structure constant drops out.
* `zpi_dgmly_ksrf`: with the scale lock `m_ρ² = 8 π² F_π²` used in the same bridge file
  (`ksrf_weinberg_chiral_scale_gt_identity`), `2 Z_π = 3 L`. At `L = log 2` this gives
  `Z_π = (3/2) log 2`.

Everything is stated over a commutative ring with no zero divisors (of characteristic zero for
`zpi_dgmly_ksrf`), with no division. The
hypotheses are the definitions and resonance-saturation statements named above; no
measured value enters. The low-energy constants `c₃`, `c₄` and the counterterms
`Ĉ_A − Ĉ_V` of the same correction are not touched here.
-/

set_option autoImplicit false

namespace QOU.StandardModel.PionInducedAxialZpiFromDGMLY

/-- **`Z_π` from the DGMLY splitting.** If the pion splitting is `Δ = 8 π α F² Z`
(that is, `2 e² F² Z` with `e² = 4 π α`) and the DGMLY relation `2 π Δ = 3 α m_ρ² L` holds,
then `16 π² F² Z = 3 m_ρ² L`. The coupling `α` cancels. -/
theorem zpi_dgmly_general {R : Type*} [CommRing R] [IsDomain R]
    (alpha pi_val F_sq m_rho_sq dm_pi_sq Z L : R) (halpha : alpha ≠ 0)
    (hsplit : dm_pi_sq = 8 * pi_val * alpha * F_sq * Z)
    (hDGMLY : 2 * pi_val * dm_pi_sq = 3 * alpha * m_rho_sq * L) :
    16 * pi_val ^ 2 * F_sq * Z = 3 * m_rho_sq * L := by
  have h : alpha * (16 * pi_val ^ 2 * F_sq * Z - 3 * m_rho_sq * L) = 0 := by
    linear_combination hDGMLY - 2 * pi_val * hsplit
  rcases mul_eq_zero.mp h with h0 | h0
  · exact absurd h0 halpha
  · linear_combination h0

/-- **`Z_π` at the KSRF scale.** Adding the scale lock `m_ρ² = 8 π² F²` gives `2 Z = 3 L`;
at `L = log 2` this is `Z_π = (3/2) log 2`. -/
theorem zpi_dgmly_ksrf {R : Type*} [CommRing R] [IsDomain R] [CharZero R]
    (alpha pi_val F_sq m_rho_sq dm_pi_sq Z L : R) (halpha : alpha ≠ 0) (hpi : pi_val ≠ 0)
    (hF : F_sq ≠ 0)
    (hsplit : dm_pi_sq = 8 * pi_val * alpha * F_sq * Z)
    (hDGMLY : 2 * pi_val * dm_pi_sq = 3 * alpha * m_rho_sq * L)
    (hKSRF : m_rho_sq = 8 * pi_val ^ 2 * F_sq) :
    2 * Z = 3 * L := by
  have hg := zpi_dgmly_general alpha pi_val F_sq m_rho_sq dm_pi_sq Z L halpha hsplit hDGMLY
  have h : (8 * pi_val ^ 2 * F_sq) * (2 * Z - 3 * L) = 0 := by
    linear_combination hg + 3 * L * hKSRF
  have hne : 8 * pi_val ^ 2 * F_sq ≠ 0 :=
    mul_ne_zero (mul_ne_zero (by norm_num) (pow_ne_zero 2 hpi)) hF
  rcases mul_eq_zero.mp h with h0 | h0
  · exact absurd h0 hne
  · linear_combination h0

end QOU.StandardModel.PionInducedAxialZpiFromDGMLY
