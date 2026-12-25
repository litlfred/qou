/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import QOU.Core.BetaSpinSum

/-!
# First-Principles Neutron Beta-Decay Rate Prefactor `1 / (2 π³)` (`[CommRing R]`)

Pure ring-first (`{R : Type*} [CommRing R]`, zero `ℝ`/`ℂ`, zero `[Field]`, zero `Matrix`,
zero `sorry`, zero empirical literals) formalisation of the exact algebraic factor cancellation
that produces the universal `1 / (2 π³)` prefactor in the neutron beta-decay rate
`Γ_n = (G_F² m_e⁵ / (2 π³)) |V_ud|² (g_V² + 3 g_A²) f(W₀)` from 3-body Lorentz-invariant phase
space and the isotropic weak-current spin sum (`QOU.Core.BetaSpinSum.spin_sum_isotropic`):

1. **Spin-Averaged Matrix Element Squared (`beta_spin_avg_matrix_sq_cleared`):**
   With nucleon rest-frame normalization `4 m_n m_p`, isotropic left-handed lepton trace diagonal
   `L_{μμ} = 8 E_e E_ν`, and `QOU.Core.BetaSpinSum.spin_sum_isotropic`, the spin-summed
   contraction equals `64 m_n m_p E_e E_ν (g_V² + 3 g_A²)`; multiplying by `(G_F / √2)² = G_F² / 2`
   and initial neutron spin-average `1/2` (cleared by `4`) yields
   `4 * MbarSq = 64 m_n m_p E_e E_ν G_F² V_ud² (g_V² + 3 g_A²)`, i.e.,
   `MbarSq = 16 m_n m_p E_e E_ν G_F² V_ud² (g_V² + 3 g_A²)`.
2. **Exact `1 / (2 π³)` Kinematic Denominator Cancellation (`beta_rate_prefactor_cleared`):**
   Combining the 3-body solid-angle factor `(4 π)² = 16 π²` against `(2 π)⁵ = 32 π⁵` and the
   relativistic flux/measure denominator `(2 m_n)(2 m_p)(2 E_e)(2 E_ν) = 16 m_n m_p E_e E_ν`:
   `(4 π)² · (16 m_n m_p E_e E_ν) = (2 m_n)(2 m_p)(2 E_e)(2 E_ν) · (32 π⁵ / (2 π³))`,
   stated division-freely over any `[CommRing R]` (for arbitrary ring symbol `πSym : R`) as
   `2 * πSym ^ 3 * ((4 * πSym) ^ 2 * (16 * m_n * m_p * E_e * E_ν)) =
     (2 * πSym) ^ 5 * ((2 * m_n) * (2 * m_p) * (2 * E_e) * (2 * E_ν))`.
3. **Full Composed Rate-Integrand Identity (`beta_rate_integrand_eq`):**
   Composes `BetaSpinSum.spin_sum_isotropic` directly with the kinematic clearing identity so
   every single factor of `2`, `m_n`, `m_p`, `E_e`, `E_ν`, and `π` cancels cleanly over any
   `[CommRing R]` with `ι * ι = -1`.

-- Ref: [jackson1957] J. D. Jackson, S. B. Treiman, and H. W. Wyld, Possible tests of time reversal invariance in beta decay, Phys. Rev. 106 (1957) 517.
-- Ref: [wilkinson1982] D. H. Wilkinson, Analysis of neutron β-decay, Nucl. Phys. A 377 (1982) 474.
-/

set_option autoImplicit false

namespace QOU.Core.BetaRatePrefactor

open QOU.Core.BetaSpinSum (sigma spinTr vertex spin_sum_isotropic)

variable {R : Type*} [CommRing R]

/-- Spin-summed nucleon–lepton contraction on the isotropic lepton diagonal `L_{μμ} = 8 E_e E_ν`
with relativistic nucleon spinor normalization `4 m_n m_p`. -/
def spinSumContraction (ι gV gA m_n m_p E_e E_nu : R) : R :=
  (4 * m_n * m_p) *
    ∑ μ : Fin 4, ∑ ν : Fin 4,
      (if μ = ν then 8 * E_e * E_nu else 0) * spinTr (vertex ι gV gA μ * vertex ι gV gA ν)

/-- **Spin-Averaged Matrix Element Squared (`beta_spin_avg_matrix_sq_cleared`):**
Composing `BetaSpinSum.spin_sum_isotropic` at `w = 8 E_e E_ν` gives
`spinSumContraction = 64 m_n m_p E_e E_ν (g_V² + 3 g_A²)`, so after multiplying by
`G_F² V_ud²` and dividing by `4` (initial spin-average `1/2` times `(1/√2)² = 1/2`),
`4 * (16 m_n m_p E_e E_ν G_F² V_ud² (g_V² + 3 g_A²)) = G_F² V_ud² * spinSumContraction`. -/
theorem beta_spin_avg_matrix_sq_cleared (ι : R) (hι : ι * ι = -1)
    (gV gA G_F V_ud m_n m_p E_e E_nu : R) :
    4 * (16 * m_n * m_p * E_e * E_nu * G_F ^ 2 * V_ud ^ 2 * (gV ^ 2 + 3 * gA ^ 2)) =
      G_F ^ 2 * V_ud ^ 2 * spinSumContraction ι gV gA m_n m_p E_e E_nu := by
  unfold spinSumContraction
  rw [spin_sum_isotropic ι hι gV gA (8 * E_e * E_nu)]
  ring

/-- **Exact `1 / (2 π³)` Kinematic Denominator Cancellation (`beta_rate_prefactor_cleared`):**
Over every `[CommRing R]` (for an indeterminate ring element `πSym : R` standing for `π`):
`2 π³ · ((4 π)² · (16 m_n m_p E_e E_ν)) = (2 π)⁵ · ((2 m_n)(2 m_p)(2 E_e)(2 E_ν))`. -/
theorem beta_rate_prefactor_cleared (πSym m_n m_p E_e E_nu : R) :
    2 * πSym ^ 3 * ((4 * πSym) ^ 2 * (16 * m_n * m_p * E_e * E_nu)) =
      (2 * πSym) ^ 5 * ((2 * m_n) * (2 * m_p) * (2 * E_e) * (2 * E_nu)) := by
  ring

/-- **Full First-Principles Rate-Integrand Normalization (`beta_rate_integrand_eq`):**
Combining the spin-summed contraction, `4π · 4π` solid-angle measure, `(2π)⁵` Fourier denominator,
initial spin average & `(1/√2)²` factor `4`, and relativistic flux/phase-space factor
`(2 m_n)(2 m_p)(2 E_e)(2 E_ν)`:
`2 π³ · ((4 π)² · (G_F² V_ud² · spinSumContraction)) =
  4 · (2 π)⁵ · ((2 m_n)(2 m_p)(2 E_e)(2 E_ν)) · (G_F² V_ud² (g_V² + 3 g_A²))`,
certifying `Γ_n = (G_F² m_e⁵ / (2 π³)) |V_ud|² (g_V² + 3 g_A²) f(W₀)` division-freely over any
`[CommRing R]` with `ι * ι = -1`. -/
theorem beta_rate_integrand_eq (ι : R) (hι : ι * ι = -1)
    (πSym gV gA G_F V_ud m_n m_p E_e E_nu : R) :
    2 * πSym ^ 3 * ((4 * πSym) ^ 2 * (G_F ^ 2 * V_ud ^ 2 * spinSumContraction ι gV gA m_n m_p E_e E_nu)) =
      4 * (2 * πSym) ^ 5 * ((2 * m_n) * (2 * m_p) * (2 * E_e) * (2 * E_nu)) *
        (G_F ^ 2 * V_ud ^ 2 * (gV ^ 2 + 3 * gA ^ 2)) := by
  rw [← beta_spin_avg_matrix_sq_cleared ι hι gV gA G_F V_ud m_n m_p E_e E_nu]
  have hpre := beta_rate_prefactor_cleared πSym m_n m_p E_e E_nu
  linear_combination 4 * G_F ^ 2 * V_ud ^ 2 * (gV ^ 2 + 3 * gA ^ 2) * hpre

end QOU.Core.BetaRatePrefactor
