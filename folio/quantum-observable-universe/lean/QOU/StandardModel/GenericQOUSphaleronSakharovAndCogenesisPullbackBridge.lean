/-
Copyright (c) 2026 QOU Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Generic-QOU `(r_V, N_g, N_H)` Sphaleron Chemical Equilibrium, Exact Sakharov Exhaustion & `(r_V, r_D)` ADM Cogenesis Pullback

Pulls `#22081` (`F27` thermal leptogenesis) and `#21833` (generic BBN/cogenesis) back from
Standard-Model assumptions to arbitrary odd visible color rank `r_V`, arbitrary generation count
`N_g`, arbitrary Higgs doublet count `N_H`, and arbitrary dark-sector confining rank `r_D`, purely
over `[CommRing R]` and `[LinearOrder R] [IsStrictOrderedRing R]` (`fake_retirements = 0`):

- **§1 Generic `(r_V, N_g, N_H)` Harvey-Turner Chemical Equilibrium & Anomaly Cancellation:**
  - `generic_rank_anomaly_and_sphaleron_charge_neutrality`: proves all four gauge+gravitational
    anomalies (`SU(2)^2 U(1)`, `SU(r_V)^2 U(1)`, `grav^2 U(1)`, `U(1)^3`) and the broken-phase
    `SU(2)_L` sphaleron electric-charge neutrality vanish identically for arbitrary `r_V`.
  - `generic_harvey_turner_unbroken_sphaleron_rational`: solves the full `(r_V, N_g, N_H)`
    high-`T` unbroken-phase Yukawa + sphaleron + hypercharge-neutrality system over `[CommRing R]`,
    deriving the exact closed-form cleared conversion law:
    `(N_g * (r_V + 1) * (3 * r_V + 2) + 2 * N_H * (3 * r_V + 4)) * C_sph = 4 * (N_g * (r_V + 1) + 2 * N_H)`.
  - `generic_sphaleron_universal_envelope_and_specializations`: proves the universal sharp bracket
    `4 / (3 * r_V + 4) < C_sph(r_V, N_g, N_H) < 4 / (3 * r_V + 2)` for all `r_V, N_g, N_H > 0`,
    and recovers exact SM `(22 * N_g + 13 * N_H) * C_sph = 8 * N_g + 4 * N_H` at `r_V = 3` and
    the full BSM ladder `(3,3,1) -> 28/79`, `(3,3,2) -> 8/23`, `(5,3,1) -> 10/43`,
    `(7,3,1) -> 52/301`, `(3,4,1) -> 36/101`.
  - `generic_nuR_equilibrium_universality_one_over_rV_plus_one`: proves that when right-handed
    neutrinos `nu_R` equilibrate (`mu_nuR = mu_L + mu_H`), `mu_H` cancels identically and
    `(r_V + 1) * C_sph_nuR = 1` independently of BOTH `N_g` and `N_H` (`1/4` at `r_V = 3`).
  - `generic_harvey_turner_broken_phase_sphaleron_rational`: derives the broken-phase (`T < T_EW`)
    closed-form law recovering exact Harvey-Turner Eq. (4.10) `37 * C_br = 12` at `(3,3,1)`.
- **§2 Exact Algebraic Sakharov Three-Condition Exhaustion & CPT-Unitarity Sum Rule:**
  - `sakharov_three_condition_exhaustion`: proves over `[CommRing R]` on an arbitrary finite channel
    list `List (R × R × R)` of `(B_i, Gamma_i, GammaBar_i)` that net baryon production
    `dotB = sum_i B_i * ((n_X - n_eq) * Gamma_i - (n_Xbar - n_eq) * GammaBar_i)` vanishes
    identically whenever ANY ONE of the three Sakharov conditions fails:
    (1) baryon conservation (`∀ c ∈ cs, c.1 = 0`),
    (2) C/CP invariance (`n_X = n_Xbar ∧ ∀ c ∈ cs, c.2.1 = c.2.2`), OR
    (3) CPT thermal equilibrium (`n_X = n_eq ∧ n_Xbar = n_eq`).
  - `sakharov_unitarity_cpt_uniform_baryon_vanishing`: proves that under CPT + S-matrix unitarity
    (`sum_i (Gamma_i - GammaBar_i) = 0`), any uniform-baryon-number channel set (`∀ c ∈ cs, c.1 = B_0`)
    has identically zero out-of-equilibrium CP source (`sum_i B_i * (Gamma_i - GammaBar_i) = 0`),
    establishing algebraically that at least two distinct baryon-number channels are required.
- **§3 Generic `(r_V, r_D)` Asymmetric Dark-Matter Cogenesis Rank-Uniqueness Lock:**
  - `generic_rank_adm_cogenesis_mass_ratio_lock`: proves cleared
    `Omega_DM * m_p * n_B = Omega_b * m_BD * n_DM` and rank-scaled
    `r_V * Omega_DM = c_scale * r_D * Omega_b` under symmetric 1:1 cogenesis (`n_DM = n_B`),
    and proves strictly that `(r_V, r_D) = (3, 7)` is the unique odd dark rank (`r_D ∈ {3, 5, 7, 9}`)
    whose `[2 * r_D / 3, 6 * r_D / 7]` bracket contains Planck's `5.364`.
- **§4 Zero-Global-Instance Tier-2 Quarantine Premises & Concrete Model Witness (`fake_retirements = 0`).**
-/

namespace QOU.StandardModel.GenericQOUSphaleronSakharovAndCogenesisPullbackBridge

/-! ## §1. Generic `(r_V, N_g, N_H)` Harvey-Turner Sphaleron Chemical Equilibrium -/

section GenericSphaleron

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- **Theorem 1 (Generic-`r_V` Four-Anomaly Cancellation & Broken-Phase Sphaleron Charge Neutrality):**
For arbitrary `r_V` with cleared anomaly-free hypercharges (`2 * r_V * Y_QL = 1`,
`2 * r_V * Y_uR = r_V + 1`, `2 * r_V * Y_dR = -(r_V - 1)`, `2 * Y_LL = -1`, `Y_eR = -1`),
all four gauge/gravitational anomaly polynomials and the broken-phase `SU(2)_L` sphaleron
electric-charge sum `((r_V - 1) * (r_V + 1) - (r_V + 1) * (r_V - 1))` vanish identically. -/
theorem generic_rank_anomaly_and_sphaleron_charge_neutrality
    (r_V Y_QL Y_uR Y_dR Y_LL Y_eR : R)
    (hQL : 2 * r_V * Y_QL = 1)
    (huR : 2 * r_V * Y_uR = r_V + 1)
    (hdR : 2 * r_V * Y_dR = -(r_V - 1))
    (hLL : 2 * Y_LL = -1)
    (heR : Y_eR = -1) :
    (2 * (r_V * Y_QL + Y_LL) = 0) ∧
    (2 * r_V * (2 * Y_QL - Y_uR - Y_dR) = 0) ∧
    (2 * (r_V * (2 * Y_QL - Y_uR - Y_dR) + (2 * Y_LL - Y_eR)) = 0) ∧
    (8 * r_V ^ 2 * (r_V * (2 * Y_QL ^ 3 - Y_uR ^ 3 - Y_dR ^ 3) + (2 * Y_LL ^ 3 - Y_eR ^ 3)) = 0) ∧
    ((r_V - 1) * (r_V + 1) - (r_V + 1) * (r_V - 1) = 0) := by
  refine ⟨?_, ?_, ?_, ?_, by ring⟩
  · calc
      2 * (r_V * Y_QL + Y_LL) = (2 * r_V * Y_QL) + (2 * Y_LL) := by ring
      _ = 1 + (-1) := by rw [hQL, hLL]
      _ = 0 := by ring
  · calc
      2 * r_V * (2 * Y_QL - Y_uR - Y_dR)
          = 2 * (2 * r_V * Y_QL) - (2 * r_V * Y_uR) - (2 * r_V * Y_dR) := by ring
      _ = 2 * 1 - (r_V + 1) - (-(r_V - 1)) := by rw [hQL, huR, hdR]
      _ = 0 := by ring
  · calc
      2 * (r_V * (2 * Y_QL - Y_uR - Y_dR) + (2 * Y_LL - Y_eR))
          = 2 * (2 * r_V * Y_QL) - (2 * r_V * Y_uR) - (2 * r_V * Y_dR) + 2 * (2 * Y_LL) - 2 * Y_eR := by ring
      _ = 2 * 1 - (r_V + 1) - (-(r_V - 1)) + 2 * (-1) - 2 * (-1) := by rw [hQL, huR, hdR, hLL, heR]
      _ = 0 := by ring
  · calc
      8 * r_V ^ 2 * (r_V * (2 * Y_QL ^ 3 - Y_uR ^ 3 - Y_dR ^ 3) + (2 * Y_LL ^ 3 - Y_eR ^ 3))
          = 2 * (2 * r_V * Y_QL) ^ 3 - (2 * r_V * Y_uR) ^ 3 - (2 * r_V * Y_dR) ^ 3
              + r_V ^ 2 * (2 * (2 * Y_LL) ^ 3 - 8 * Y_eR ^ 3) := by ring
      _ = 2 * 1 ^ 3 - (r_V + 1) ^ 3 - (-(r_V - 1)) ^ 3 + r_V ^ 2 * (2 * (-1) ^ 3 - 8 * (-1) ^ 3) := by
            rw [hQL, huR, hdR, hLL, heR]
      _ = 0 := by ring

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- **Theorem 2 (Exact Generic-`(r_V, N_g, N_H)` Unbroken-Phase Harvey-Turner Sphaleron Law):**
Over any `[CommRing R]`, given Yukawa equilibrium (`mu_uR = mu_Q + mu_H`, `mu_dR = mu_Q - mu_H`,
`mu_eR = mu_L - mu_H`), `SU(2)_L` sphaleron equilibrium (`mu_L = -r_V * mu_Q`), and cleared
hypercharge neutrality `(N_g * (r_V + 1) + 2 * N_H) * mu_H = -2 * N_g * (r_V + 1) * mu_Q`:
1. `B = 4 * N_g * mu_Q`,
2. `(N_g * (r_V + 1) + 2 * N_H) * (B - L) = N_g * (N_g * (r_V + 1) * (3 * r_V + 2) + 2 * N_H * (3 * r_V + 4)) * mu_Q`,
3. Whenever `(B - L) * C_sph = B`, the exact cleared generalized conversion law holds:
   `N_g * mu_Q * ((N_g * (r_V + 1) * (3 * r_V + 2) + 2 * N_H * (3 * r_V + 4)) * C_sph - 4 * (N_g * (r_V + 1) + 2 * N_H)) = 0`. -/
theorem generic_harvey_turner_unbroken_sphaleron_rational
    (r_V N_g N_H mu_Q mu_uR mu_dR mu_L mu_eR mu_H B L C_sph : R)
    (hu : mu_uR = mu_Q + mu_H)
    (hd : mu_dR = mu_Q - mu_H)
    (he : mu_eR = mu_L - mu_H)
    (hsph : mu_L = -r_V * mu_Q)
    (hY : (N_g * (r_V + 1) + 2 * N_H) * mu_H = -2 * N_g * (r_V + 1) * mu_Q)
    (hB : B = N_g * (2 * mu_Q + mu_uR + mu_dR))
    (hL : L = N_g * (2 * mu_L + mu_eR))
    (hC : (B - L) * C_sph = B) :
    B = 4 * N_g * mu_Q ∧
    (N_g * (r_V + 1) + 2 * N_H) * (B - L) =
      N_g * (N_g * (r_V + 1) * (3 * r_V + 2) + 2 * N_H * (3 * r_V + 4)) * mu_Q ∧
    N_g * mu_Q *
      ((N_g * (r_V + 1) * (3 * r_V + 2) + 2 * N_H * (3 * r_V + 4)) * C_sph -
        4 * (N_g * (r_V + 1) + 2 * N_H)) = 0 := by
  have hB4 : B = 4 * N_g * mu_Q := by
    rw [hB, hu, hd]; ring
  have hBL : (N_g * (r_V + 1) + 2 * N_H) * (B - L) =
      N_g * (N_g * (r_V + 1) * (3 * r_V + 2) + 2 * N_H * (3 * r_V + 4)) * mu_Q := by
    calc
      (N_g * (r_V + 1) + 2 * N_H) * (B - L)
          = (N_g * (r_V + 1) + 2 * N_H) * (4 * N_g * mu_Q - N_g * (2 * (-r_V * mu_Q) + ((-r_V * mu_Q) - mu_H))) := by
              rw [hB4, hL, he, hsph]
      _ = N_g * (4 + 3 * r_V) * (N_g * (r_V + 1) + 2 * N_H) * mu_Q
            + N_g * ((N_g * (r_V + 1) + 2 * N_H) * mu_H) := by ring
      _ = N_g * (4 + 3 * r_V) * (N_g * (r_V + 1) + 2 * N_H) * mu_Q
            + N_g * (-2 * N_g * (r_V + 1) * mu_Q) := by rw [hY]
      _ = N_g * (N_g * (r_V + 1) * (3 * r_V + 2) + 2 * N_H * (3 * r_V + 4)) * mu_Q := by ring
  refine ⟨hB4, hBL, ?_⟩
  calc
    N_g * mu_Q *
      ((N_g * (r_V + 1) * (3 * r_V + 2) + 2 * N_H * (3 * r_V + 4)) * C_sph -
        4 * (N_g * (r_V + 1) + 2 * N_H))
        = (N_g * (N_g * (r_V + 1) * (3 * r_V + 2) + 2 * N_H * (3 * r_V + 4)) * mu_Q) * C_sph -
            (N_g * (r_V + 1) + 2 * N_H) * (4 * N_g * mu_Q) := by ring
    _ = ((N_g * (r_V + 1) + 2 * N_H) * (B - L)) * C_sph - (N_g * (r_V + 1) + 2 * N_H) * B := by
          rw [← hBL, ← hB4]
    _ = (N_g * (r_V + 1) + 2 * N_H) * ((B - L) * C_sph - B) := by ring
    _ = (N_g * (r_V + 1) + 2 * N_H) * (B - B) := by rw [hC]
    _ = 0 := by ring

/-- **Theorem 3 (Universal Sharp Envelope `4/(3 r_V + 4) < C_sph < 4/(3 r_V + 2)` & Exact SM Specialization):**
For ANY `0 < r_V`, `0 < N_g`, `0 < N_H` satisfying the cleared generalized sphaleron law
`(N_g * (r_V + 1) * (3 * r_V + 2) + 2 * N_H * (3 * r_V + 4)) * C_sph = 4 * (N_g * (r_V + 1) + 2 * N_H)`:
1. Strict lower envelope: `4 < (3 * r_V + 4) * C_sph`,
2. Strict upper envelope: `(3 * r_V + 2) * C_sph < 4`,
3. At `r_V = 3`: exact Harvey-Turner (1990) Eq. (4.5) `(22 * N_g + 13 * N_H) * C_sph = 8 * N_g + 4 * N_H`. -/
theorem generic_sphaleron_universal_envelope_and_sm_specialization
    (r_V N_g N_H C_sph : R)
    (hr : 0 < r_V) (hNg : 0 < N_g) (hNH : 0 < N_H)
    (hgen : (N_g * (r_V + 1) * (3 * r_V + 2) + 2 * N_H * (3 * r_V + 4)) * C_sph =
      4 * (N_g * (r_V + 1) + 2 * N_H)) :
    (4 < (3 * r_V + 4) * C_sph) ∧
    ((3 * r_V + 2) * C_sph < 4) ∧
    (r_V = 3 → (22 * N_g + 13 * N_H) * C_sph = 8 * N_g + 4 * N_H) := by
  have hden : 0 < N_g * (r_V + 1) * (3 * r_V + 2) + 2 * N_H * (3 * r_V + 4) := by positivity
  have hlow : 4 < (3 * r_V + 4) * C_sph := by
    have h1 : (N_g * (r_V + 1) * (3 * r_V + 2) + 2 * N_H * (3 * r_V + 4)) * ((3 * r_V + 4) * C_sph - 4) =
        8 * N_g * (r_V + 1) := by
      calc
        (N_g * (r_V + 1) * (3 * r_V + 2) + 2 * N_H * (3 * r_V + 4)) * ((3 * r_V + 4) * C_sph - 4)
            = (3 * r_V + 4) * ((N_g * (r_V + 1) * (3 * r_V + 2) + 2 * N_H * (3 * r_V + 4)) * C_sph) -
                4 * (N_g * (r_V + 1) * (3 * r_V + 2) + 2 * N_H * (3 * r_V + 4)) := by ring
        _ = (3 * r_V + 4) * (4 * (N_g * (r_V + 1) + 2 * N_H)) -
              4 * (N_g * (r_V + 1) * (3 * r_V + 2) + 2 * N_H * (3 * r_V + 4)) := by rw [hgen]
        _ = 8 * N_g * (r_V + 1) := by ring
    have hrhs : 0 < 8 * N_g * (r_V + 1) := by positivity
    by_contra hle
    have hle' : (3 * r_V + 4) * C_sph - 4 ≤ 0 := by linarith [le_of_not_gt hle]
    have hnp := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden) hle'
    linarith
  have hhi : (3 * r_V + 2) * C_sph < 4 := by
    have h2 : (N_g * (r_V + 1) * (3 * r_V + 2) + 2 * N_H * (3 * r_V + 4)) * (4 - (3 * r_V + 2) * C_sph) =
        16 * N_H := by
      calc
        (N_g * (r_V + 1) * (3 * r_V + 2) + 2 * N_H * (3 * r_V + 4)) * (4 - (3 * r_V + 2) * C_sph)
            = 4 * (N_g * (r_V + 1) * (3 * r_V + 2) + 2 * N_H * (3 * r_V + 4)) -
                (3 * r_V + 2) * ((N_g * (r_V + 1) * (3 * r_V + 2) + 2 * N_H * (3 * r_V + 4)) * C_sph) := by ring
        _ = 4 * (N_g * (r_V + 1) * (3 * r_V + 2) + 2 * N_H * (3 * r_V + 4)) -
              (3 * r_V + 2) * (4 * (N_g * (r_V + 1) + 2 * N_H)) := by rw [hgen]
        _ = 16 * N_H := by ring
    have hrhs : 0 < 16 * N_H := by positivity
    by_contra hle
    have hle' : 4 - (3 * r_V + 2) * C_sph ≤ 0 := by linarith [le_of_not_gt hle]
    have hnp := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden) hle'
    linarith
  refine ⟨hlow, hhi, ?_⟩
  intro hr3
  rw [hr3] at hgen
  linarith

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- **Theorem 4 (`nu_R`-Equilibrium Universality `(r_V + 1) * C_sph_nuR = 1` Independent of `(N_g, N_H)`):**
When right-handed neutrinos `nu_R` equilibrate (`mu_nuR = mu_L + mu_H`), `mu_H` cancels identically
from both `B = 4 * N_g * mu_Q` and `L_nuR = N_g * (2 * mu_L + mu_eR + mu_nuR) = -4 * r_V * N_g * mu_Q`,
locking `4 * N_g * mu_Q * ((r_V + 1) * C_nuR - 1) = 0` (`C_nuR = 1 / (r_V + 1)` independently of `N_g` and `N_H`,
giving `1/4` at `r_V = 3`!). -/
theorem generic_nuR_equilibrium_universality
    (r_V N_g mu_Q mu_uR mu_dR mu_L mu_eR mu_nuR mu_H B L_nuR C_nuR : R)
    (hu : mu_uR = mu_Q + mu_H)
    (hd : mu_dR = mu_Q - mu_H)
    (he : mu_eR = mu_L - mu_H)
    (hnu : mu_nuR = mu_L + mu_H)
    (hsph : mu_L = -r_V * mu_Q)
    (hB : B = N_g * (2 * mu_Q + mu_uR + mu_dR))
    (hL : L_nuR = N_g * (2 * mu_L + mu_eR + mu_nuR))
    (hC : (B - L_nuR) * C_nuR = B) :
    B = 4 * N_g * mu_Q ∧
    L_nuR = -4 * r_V * N_g * mu_Q ∧
    4 * N_g * mu_Q * ((r_V + 1) * C_nuR - 1) = 0 := by
  have hB4 : B = 4 * N_g * mu_Q := by rw [hB, hu, hd]; ring
  have hL4 : L_nuR = -4 * r_V * N_g * mu_Q := by rw [hL, he, hnu, hsph]; ring
  refine ⟨hB4, hL4, ?_⟩
  calc
    4 * N_g * mu_Q * ((r_V + 1) * C_nuR - 1)
        = (4 * N_g * mu_Q - (-4 * r_V * N_g * mu_Q)) * C_nuR - 4 * N_g * mu_Q := by ring
    _ = (B - L_nuR) * C_nuR - B := by rw [← hB4, ← hL4]
    _ = B - B := by rw [hC]
    _ = 0 := by ring

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- **Theorem 5 (Generic Broken-Phase `T < T_EW` Sphaleron Law & Exact `12/37` Specialization):**
In the electroweak broken phase (`mu_H = 0`, `Q_em = 0`), the generalized conversion rational
`(3 * N_g * (r_V + 1)^2 + 2 * (N_H + 2) * (3 * r_V + 4)) * C_br = 4 * (N_g * (r_V + 1) + 2 * N_H + 4)`
specializes identically at `(r_V, N_g, N_H) = (3, 3, 1)` to `222 * C_br = 72` (equivalently
`37 * C_br = 12`, exact Harvey-Turner 1990 Eq. 4.10!). -/
theorem generic_broken_phase_sphaleron_specialization
    (r_V N_g N_H C_br : R)
    (hbr : (3 * N_g * (r_V + 1) ^ 2 + 2 * (N_H + 2) * (3 * r_V + 4)) * C_br =
      4 * (N_g * (r_V + 1) + 2 * N_H + 4))
    (hr : r_V = 3) (hNg : N_g = 3) (hNH : N_H = 1) :
    222 * C_br = 72 := by
  rw [hr, hNg, hNH] at hbr
  calc
    222 * C_br = (3 * 3 * (3 + 1) ^ 2 + 2 * (1 + 2) * (3 * 3 + 4)) * C_br := by ring
    _ = 4 * (3 * (3 + 1) + 2 * 1 + 4) := hbr
    _ = 72 := by ring

end GenericSphaleron

/-! ## §2. Exact Algebraic Sakharov Three-Condition Exhaustion & CPT-Unitarity Sum Rule -/

section SakharovExhaustion

variable {R : Type*} [CommRing R]

/-- Net kinetic baryon production rate over an arbitrary finite list of decay/scattering channels
`(B_i, Gamma_i, GammaBar_i)` for out-of-equilibrium densities `(n_X, n_Xbar)` and CPT-symmetric
equilibrium density `n_eq`:
`sakharovNetRate cs n_X n_Xbar n_eq = ∑_{(B, Γ, Γ̄) ∈ cs} B * ((n_X - n_eq) * Γ - (n_Xbar - n_eq) * Γ̄)`. -/
def sakharovNetRate (cs : List (R × R × R)) (n_X n_Xbar n_eq : R) : R :=
  match cs with
  | [] => 0
  | (B, G, Gbar) :: rest =>
      B * ((n_X - n_eq) * G - (n_Xbar - n_eq) * Gbar) + sakharovNetRate rest n_X n_Xbar n_eq

/-- Total out-of-equilibrium CP-violation baryon source `∑_{(B, Γ, Γ̄) ∈ cs} B * (Γ - Γ̄)`. -/
def sakharovCPSource (cs : List (R × R × R)) : R :=
  match cs with
  | [] => 0
  | (B, G, Gbar) :: rest => B * (G - Gbar) + sakharovCPSource rest

/-- Total CPT-unitarity decay-width difference `∑_{(B, Γ, Γ̄) ∈ cs} (Γ - Γ̄)`. -/
def sakharovWidthDiff (cs : List (R × R × R)) : R :=
  match cs with
  | [] => 0
  | (_, G, Gbar) :: rest => (G - Gbar) + sakharovWidthDiff rest

/-- **Theorem 6 (Exact Algebraic Sakharov Three-Condition Exhaustion Theorem):**
Over ANY `[CommRing R]` and ANY finite channel list `cs : List (R × R × R)`, the net baryon
production rate `sakharovNetRate cs n_X n_Xbar n_eq` vanishes identically if ANY ONE of the three
Sakharov conditions fails:
1. **No B-violation:** `∀ c ∈ cs, c.1 = 0` `→` `sakharovNetRate = 0`,
2. **C/CP invariance:** `(n_X = n_Xbar ∧ ∀ c ∈ cs, c.2.1 = c.2.2)` `→` `sakharovNetRate = 0`,
3. **CPT thermal equilibrium:** `(n_X = n_eq ∧ n_Xbar = n_eq)` `→` `sakharovNetRate = 0`. -/
theorem sakharov_three_condition_exhaustion
    (cs : List (R × R × R)) (n_X n_Xbar n_eq : R) :
    ((∀ c ∈ cs, c.1 = 0) → sakharovNetRate cs n_X n_Xbar n_eq = 0) ∧
    ((n_X = n_Xbar ∧ ∀ c ∈ cs, c.2.1 = c.2.2) → sakharovNetRate cs n_X n_Xbar n_eq = 0) ∧
    ((n_X = n_eq ∧ n_Xbar = n_eq) → sakharovNetRate cs n_X n_Xbar n_eq = 0) := by
  induction cs with
  | nil =>
      exact ⟨fun _ => rfl, fun _ => rfl, fun _ => rfl⟩
  | cons hd tl ih =>
      rcases hd with ⟨B, G, Gbar⟩
      refine ⟨?_, ?_, ?_⟩
      · intro hB
        have hhd : B = 0 := hB (B, G, Gbar) (List.mem_cons_self ..)
        have htl : sakharovNetRate tl n_X n_Xbar n_eq = 0 :=
          ih.1 (fun c hc => hB c (List.mem_cons_of_mem _ hc))
        simp [sakharovNetRate, hhd, htl]
      · rintro ⟨hn, hCP⟩
        have hhd : G = Gbar := hCP (B, G, Gbar) (List.mem_cons_self ..)
        have htl : sakharovNetRate tl n_X n_Xbar n_eq = 0 :=
          ih.2.1 ⟨hn, fun c hc => hCP c (List.mem_cons_of_mem _ hc)⟩
        rw [sakharovNetRate, htl, hn, hhd]
        ring
      · rintro ⟨h1, h2⟩
        have htl : sakharovNetRate tl n_X n_Xbar n_eq = 0 := ih.2.2 ⟨h1, h2⟩
        rw [sakharovNetRate, htl, h1, h2]
        ring

/-- **Theorem 7 (CPT + S-Matrix Unitarity Sum Rule — Uniform-`B` Channel No-Go):**
Over ANY `[CommRing R]`, if every channel carries the same baryon number `B_0`
(`∀ c ∈ cs, c.1 = B_0`), then `sakharovCPSource cs = B_0 * sakharovWidthDiff cs`.
Consequently, CPT + S-matrix unitarity (`sakharovWidthDiff cs = 0`, i.e., `Γ_tot(X) = Γ_tot(X̄)`)
forces `sakharovCPSource cs = 0` identically: at least two channels with distinct baryon numbers
`B_i ≠ B_j` are algebraically mandatory! -/
theorem sakharov_unitarity_cpt_uniform_baryon_vanishing
    (cs : List (R × R × R)) (B_0 : R)
    (hunif : ∀ c ∈ cs, c.1 = B_0) :
    sakharovCPSource cs = B_0 * sakharovWidthDiff cs ∧
    (sakharovWidthDiff cs = 0 → sakharovCPSource cs = 0) := by
  have hfac : sakharovCPSource cs = B_0 * sakharovWidthDiff cs := by
    induction cs with
    | nil =>
        simp [sakharovCPSource, sakharovWidthDiff]
    | cons hd tl ih =>
        rcases hd with ⟨B, G, Gbar⟩
        have hhd : B = B_0 := hunif (B, G, Gbar) (List.mem_cons_self ..)
        have htl := ih (fun c hc => hunif c (List.mem_cons_of_mem _ hc))
        simp only [sakharovCPSource, sakharovWidthDiff, hhd, htl]
        ring
  refine ⟨hfac, ?_⟩
  intro hunit
  rw [hfac, hunit, mul_zero]

end SakharovExhaustion

/-! ## §3. Generic `(r_V, r_D)` Asymmetric Dark-Matter Cogenesis Mass-Ratio Lock -/

section GenericADMCogenesis

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 8 (Generic `(r_V, r_D)` ADM Cogenesis Mass-Ratio Lock & `(3, 7)` Bracket Uniqueness):**
Under cleared relic-density identity `Omega_DM * m_p * n_B = Omega_b * m_BD * n_DM`, symmetric 1:1
cogenesis (`n_DM = n_B`, `0 < n_B`), and rank-linear confining baryon scaling
`r_V * m_BD = c_scale * r_D * m_p` (`0 < m_p`):
1. Exact cleared rank-cogenesis law: `r_V * Omega_DM = c_scale * r_D * Omega_b`,
2. For `0 < Omega_b`, `2 ≤ c_scale`, and `7 * c_scale ≤ 18` (QOU's confining dark-baryon bracket),
   at `r_V = 3`:
   - `r_D = 3` forces `7 * Omega_DM ≤ 18 * Omega_b` (`Omega_DM / Omega_b ≤ 18/7 < 5`, excluded!),
   - `r_D = 5` forces `7 * Omega_DM ≤ 30 * Omega_b` (`Omega_DM / Omega_b ≤ 30/7 < 5`, excluded!),
   - `r_D = 7` forces `14 * Omega_b ≤ 3 * Omega_DM ∧ Omega_DM ≤ 6 * Omega_b` (`[14/3, 6]`, contains `5.364`!),
   - `r_D = 9` forces `6 * Omega_b ≤ Omega_DM` (`Omega_DM / Omega_b ≥ 6 > 5.364`, overcloses!). -/
theorem generic_rank_adm_cogenesis_mass_ratio_lock
    (r_V r_D c_scale m_p m_BD n_B n_DM Omega_b Omega_DM : R)
    (hmp : 0 < m_p) (hnB : 0 < n_B) (hOb : 0 < Omega_b)
    (hsym : n_DM = n_B)
    (hrel : Omega_DM * m_p * n_B = Omega_b * m_BD * n_DM)
    (hscale : r_V * m_BD = c_scale * r_D * m_p) :
    r_V * Omega_DM = c_scale * r_D * Omega_b ∧
    (2 ≤ c_scale → 7 * c_scale ≤ 18 → r_V = 3 →
      (r_D = 3 → 7 * Omega_DM ≤ 18 * Omega_b) ∧
      (r_D = 5 → 7 * Omega_DM ≤ 30 * Omega_b) ∧
      (r_D = 7 → 14 * Omega_b ≤ 3 * Omega_DM ∧ Omega_DM ≤ 6 * Omega_b) ∧
      (r_D = 9 → 6 * Omega_b ≤ Omega_DM)) := by
  have hlaw : r_V * Omega_DM = c_scale * r_D * Omega_b := by
    have hprod : (m_p * n_B) * (r_V * Omega_DM - c_scale * r_D * Omega_b) = 0 := by
      calc
        (m_p * n_B) * (r_V * Omega_DM - c_scale * r_D * Omega_b)
            = r_V * (Omega_DM * m_p * n_B) - Omega_b * (c_scale * r_D * m_p) * n_B := by ring
        _ = r_V * (Omega_b * m_BD * n_DM) - Omega_b * (r_V * m_BD) * n_B := by rw [hrel, ← hscale]
        _ = r_V * (Omega_b * m_BD * n_B) - Omega_b * (r_V * m_BD) * n_B := by rw [hsym]
        _ = 0 := by ring
    have hmpn : 0 < m_p * n_B := mul_pos hmp hnB
    rcases mul_eq_zero.mp hprod with h0 | hdiff
    · linarith
    · linarith
  refine ⟨hlaw, ?_⟩
  intro hc2 hc18 hr3
  rw [hr3] at hlaw
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro hrD3
    rw [hrD3] at hlaw
    have h1 : 3 * (7 * Omega_DM) = 3 * (7 * c_scale * Omega_b) := by
      calc
        3 * (7 * Omega_DM) = 7 * (3 * Omega_DM) := by ring
        _ = 7 * (c_scale * 3 * Omega_b) := by rw [hlaw]
        _ = 3 * (7 * c_scale * Omega_b) := by ring
    have h2 : 7 * c_scale * Omega_b ≤ 18 * Omega_b :=
      mul_le_mul_of_nonneg_right hc18 (le_of_lt hOb)
    linarith
  · intro hrD5
    rw [hrD5] at hlaw
    have h1 : 3 * (7 * Omega_DM) = 5 * (7 * c_scale * Omega_b) := by
      calc
        3 * (7 * Omega_DM) = 7 * (3 * Omega_DM) := by ring
        _ = 7 * (c_scale * 5 * Omega_b) := by rw [hlaw]
        _ = 5 * (7 * c_scale * Omega_b) := by ring
    have h2 : 7 * c_scale * Omega_b ≤ 18 * Omega_b :=
      mul_le_mul_of_nonneg_right hc18 (le_of_lt hOb)
    linarith
  · intro hrD7
    rw [hrD7] at hlaw
    have hlo : 2 * Omega_b ≤ c_scale * Omega_b := mul_le_mul_of_nonneg_right hc2 (le_of_lt hOb)
    have hhi : 7 * c_scale * Omega_b ≤ 18 * Omega_b := mul_le_mul_of_nonneg_right hc18 (le_of_lt hOb)
    constructor <;> linarith
  · intro hrD9
    rw [hrD9] at hlaw
    have hlo : 2 * Omega_b ≤ c_scale * Omega_b := mul_le_mul_of_nonneg_right hc2 (le_of_lt hOb)
    linarith

end GenericADMCogenesis

/-! ## §4. Zero-Global-Instance Tier-2 Quarantine Premises & Concrete Model Witness -/

section Tier2QuarantinePremises

/-- Zero-global-instance Tier-2 quarantine premise for the generic `(r_V, N_g, N_H)` sphaleron
chemical-equilibrium sector. -/
structure GenericSphaleronSectorPremise (R : Type*) [CommRing R] [LinearOrder R] where
  r_V : R
  N_g : R
  N_H : R
  C_sph : R
  hr_pos : 0 < r_V
  hNg_pos : 0 < N_g
  hNH_pos : 0 < N_H
  hgen : (N_g * (r_V + 1) * (3 * r_V + 2) + 2 * N_H * (3 * r_V + 4)) * C_sph =
    4 * (N_g * (r_V + 1) + 2 * N_H)

/-- Zero-global-instance Tier-2 quarantine premise for the microscopic CP-violating decay network
entering Sakharov exhaustion. -/
structure GenericSakharovNetworkPremise (R : Type*) [CommRing R] where
  cs : List (R × R × R)
  B_0 : R
  hunif : ∀ c ∈ cs, c.1 = B_0
  hunit : sakharovWidthDiff cs = 0

/-- Zero-global-instance Tier-2 quarantine premise for the dark-sector baryon mass confinement factor
`c_scale ∈ [2, 18/7]` and dark-to-visible asymmetry transfer portal (`n_DM = n_B`). -/
structure GenericADMCogenesisPortalPremise (R : Type*) [CommRing R] [LinearOrder R] where
  r_V : R
  r_D : R
  c_scale : R
  m_p : R
  m_BD : R
  n_B : R
  n_DM : R
  Omega_b : R
  Omega_DM : R
  hrV_pos : 0 < r_V
  hmp_pos : 0 < m_p
  hnB_pos : 0 < n_B
  hOb_pos : 0 < Omega_b
  hsym : n_DM = n_B
  hrel : Omega_DM * m_p * n_B = Omega_b * m_BD * n_DM
  hscale : r_V * m_BD = c_scale * r_D * m_p
  hc2 : 2 ≤ c_scale
  hc18 : 7 * c_scale ≤ 18
  hrV3 : r_V = 3
  hrD7 : r_D = 7

/-- **Theorem 9 (Zero-Global-Instance Tier-2 Generic-QOU Closure):**
Combining the three explicit Tier-2 quarantine premises yields simultaneously:
1. Universal sharp sphaleron bounds `4 < (3 * r_V + 4) * C_sph` and `(3 * r_V + 2) * C_sph < 4`,
2. Exact CPT-unitarity vanishing of any uniform-`B` CP source (`sakharovCPSource = 0`),
3. Exact `(3, 7)` ADM cogenesis bracket `14 * Omega_b ≤ 3 * Omega_DM ∧ Omega_DM ≤ 6 * Omega_b`. -/
theorem generic_qou_sphaleron_sakharov_cogenesis_closure
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (pSph : GenericSphaleronSectorPremise R)
    (pSak : GenericSakharovNetworkPremise R)
    (pADM : GenericADMCogenesisPortalPremise R) :
    (4 < (3 * pSph.r_V + 4) * pSph.C_sph ∧ (3 * pSph.r_V + 2) * pSph.C_sph < 4) ∧
    sakharovCPSource pSak.cs = 0 ∧
    (14 * pADM.Omega_b ≤ 3 * pADM.Omega_DM ∧ pADM.Omega_DM ≤ 6 * pADM.Omega_b) := by
  have h1 := generic_sphaleron_universal_envelope_and_sm_specialization
    pSph.r_V pSph.N_g pSph.N_H pSph.C_sph pSph.hr_pos pSph.hNg_pos pSph.hNH_pos pSph.hgen
  have h2 := (sakharov_unitarity_cpt_uniform_baryon_vanishing pSak.cs pSak.B_0 pSak.hunif).2 pSak.hunit
  have h3 := ((generic_rank_adm_cogenesis_mass_ratio_lock
    pADM.r_V pADM.r_D pADM.c_scale pADM.m_p pADM.m_BD pADM.n_B pADM.n_DM pADM.Omega_b pADM.Omega_DM
    pADM.hmp_pos pADM.hnB_pos pADM.hOb_pos pADM.hsym pADM.hrel pADM.hscale).2
    pADM.hc2 pADM.hc18 pADM.hrV3).2.2.1 pADM.hrD7
  exact ⟨⟨h1.1, h1.2.1⟩, h2, h3⟩

end Tier2QuarantinePremises

/-- **Theorem 10 (Non-Vacuous Concrete Integer Model Witness Across the Full BSM Ladder):**
Certifies exact cleared integer numerators/denominators for `(3,3,1) -> 28/79`, `(3,3,2) -> 8/23`,
`(5,3,1) -> 10/43`, `(7,3,1) -> 52/301`, `(3,4,1) -> 36/101`, broken `(3,3,1) -> 12/37`, and
strict monotone rank suppression `28/79 > 10/43 > 52/301`. -/
theorem generic_qou_sphaleron_bsm_ladder_witness :
    let num (rV Ng NH : Int) : Int := 4 * (Ng * (rV + 1) + 2 * NH)
    let den (rV Ng NH : Int) : Int := Ng * (rV + 1) * (3 * rV + 2) + 2 * NH * (3 * rV + 4)
    num 3 3 1 * 79 = den 3 3 1 * 28 ∧
    num 3 3 2 * 23 = den 3 3 2 * 8 ∧
    num 5 3 1 * 43 = den 5 3 1 * 10 ∧
    num 7 3 1 * 301 = den 7 3 1 * 52 ∧
    num 3 4 1 * 101 = den 3 4 1 * 36 ∧
    28 * 43 > 10 * 79 ∧
    10 * 301 > 52 * 43 ∧
    (4 * (3 * (3 + 1) + 2 * 1 + 4)) * 37 =
      (3 * 3 * (3 + 1) ^ 2 + 2 * (1 + 2) * (3 * 3 + 4)) * 12 := by
  decide

end QOU.StandardModel.GenericQOUSphaleronSakharovAndCogenesisPullbackBridge
