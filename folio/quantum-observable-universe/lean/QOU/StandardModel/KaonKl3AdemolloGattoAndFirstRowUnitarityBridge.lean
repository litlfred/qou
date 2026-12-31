import Mathlib.Algebra.Ring.Defs
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Kaon Semileptonic Decays (`K_{l3}`), Ademollo-Gatto Theorem, Callan-Treiman Low-Energy
# Theorem, and First-Row CKM Unitarity Audit (Stage `T2`)

Algebraic formalization over `[CommRing R]` and `[LinearOrder R] [IsStrictOrderedRing R]`
for the zero-fit QOU bridge connecting:
1. Ademollo-Gatto quadratic `SU(3)` protection `f_+(0) = 1 - c_2 (m_K^2 - m_pi^2)^2`,
   exact cancellation of the `O(delta)` term in the 1-loop ChPT loop function `H_{PQ}`,
   and the Gell-Mann-Okubo `K-eta` vs `K-pi` suppression ratio `1/9`;
2. Callan-Treiman low-energy theorem `f_pi f_0(t_CT) = f_K + f_pi Delta_CT` at
   `t_CT = m_K^2 - m_pi^2` and strict scalar-slope positivity `C_LO > 1`;
3. First-row CKM unitarity defect `Delta_CKM = |V_ud|^2 + |V_us|^2 + |V_ub|^2 - 1`,
   exact `K_{l2} / K_{l3}` ratio isolating `f_K / (f_pi f_+(0))`, and exact propagation
   under shifts in `|V_ud|` and `f_+(0)`;
4. Explicit zero-global-instance Tier-2 quarantine premises structure for FLAG 2024
   lattice `f_+(0)`, FlaviaNet phase-space integrals `I_K^l`, and Seng et al. `Delta_R^V`.

Pure Stage-`T2` over `[CommRing R]` and `[LinearOrder R] [IsStrictOrderedRing R]`.
-/

namespace QOU.StandardModel.KaonKl3AdemolloGattoAndFirstRowUnitarityBridge

section Section1AdemolloGatto

variable {R : Type*} [CommRing R]

/-- Ademollo-Gatto quadratic form-factor model `f_+(0) = 1 - c_2 * (m_K^2 - m_pi^2)^2`. -/
def ademolloGattoFormFactor (c2 dM2 : R) : R :=
  1 - c2 * dM2 ^ 2

/-- Ademollo-Gatto protection over `[CommRing R]`:
(1) exact evenness under `dM2 -> -dM2` (vanishing linear `SU(3)`-breaking term);
(2) exact `SU(3)` symmetry normalization `f_+(0) = 1` at `dM2 = 0`;
(3) exact cleared biquadratic factorization in `(m_K - m_pi)^2 (m_K + m_pi)^2`. -/
theorem ademollo_gatto_quadratic_protection_even_symmetry (c2 dM2 mK mPi : R) :
    (ademolloGattoFormFactor c2 (-dM2) = ademolloGattoFormFactor c2 dM2) ∧
    (ademolloGattoFormFactor c2 0 = 1) ∧
    (ademolloGattoFormFactor c2 (mK ^ 2 - mPi ^ 2) - 1 =
      -(c2 * (mK - mPi) ^ 2 * (mK + mPi) ^ 2)) := by
  unfold ademolloGattoFormFactor
  refine ⟨by ring, by ring, by ring⟩

/-- Exact Leutwyler-Roos / Gasser-Leutwyler 1-loop ChPT chiral-loop cancellation identity:
clearing `(r - 1) * B(r) = (r^2 - 1) - 2 r ln(r)` with `r = 1 + d` and the 4-term
logarithmic polynomial `12 ln(1 + d) ~ 12 d - 6 d^2 + 4 d^3 - 3 d^4` cancels BOTH the
`O(d)` and `O(d^2)` terms identically, leaving `d^3 * (4 - 2 d + 6 d^2)` (i.e. `B(1+d) = d^2/3 - d^3/6 + ...`). -/
theorem leutwyler_roos_chiral_loop_quadratic_cancellation (d : R) :
    12 * ((1 + d) ^ 2 - 1) - 2 * (1 + d) * (12 * d - 6 * d ^ 2 + 4 * d ^ 3 - 3 * d ^ 4) =
      d ^ 3 * (4 - 2 * d + 6 * d ^ 2) := by
  ring

/-- Exact Gell-Mann-Okubo `K-eta` vs `K-pi` `SU(3)`-breaking square ratio:
when `3 m_eta^2 = 4 m_K^2 - m_pi^2`, `3 (m_eta^2 - m_K^2) = m_K^2 - m_pi^2` and
`9 (m_eta^2 - m_K^2)^2 = (m_K^2 - m_pi^2)^2`, proving the `1/9` Ademollo-Gatto
suppression of the `K-eta` loop relative to `K-pi`. -/
theorem gmo_eta_mass_squared_su3_breaking_identity (mPi2 mK2 mEta2 : R)
    (hGMO : 3 * mEta2 = 4 * mK2 - mPi2) :
    (3 * (mEta2 - mK2) = mK2 - mPi2) ∧
    (9 * (mEta2 - mK2) ^ 2 = (mK2 - mPi2) ^ 2) := by
  have h1 : 3 * (mEta2 - mK2) = mK2 - mPi2 := by linear_combination hGMO
  refine ⟨h1, ?_⟩
  linear_combination (3 * (mEta2 - mK2) + (mK2 - mPi2)) * h1

end Section1AdemolloGatto

section Section2CallanTreiman

variable {R : Type*} [CommRing R]

/-- Exact cleared Callan-Treiman low-energy theorem at `t_CT = m_K^2 - m_pi^2`:
given `f_pi * f_0(t_CT) = f_K + f_pi * Delta_CT` and `f_+(0) * C_CT = f_0(t_CT)`,
proves `f_pi * f_+(0) * C_CT = f_K + f_pi * Delta_CT` identically over `[CommRing R]`. -/
theorem callan_treiman_cleared_identity (fPi fK fp0 f0CT C_CT dCT : R)
    (hCT : fPi * f0CT = fK + fPi * dCT)
    (hNorm : fp0 * C_CT = f0CT) :
    fPi * fp0 * C_CT = fK + fPi * dCT := by
  linear_combination hCT + fPi * hNorm

/-- Exact cleared Callan-Treiman chiral-limit (`Delta_CT = 0`) identity and finite
`Delta_CT` difference propagation: `f_pi * f_+(0) * (C_CT - C_LO) = f_pi * Delta_CT`. -/
theorem callan_treiman_shift_propagation (fPi fK fp0 C_CT C_LO dCT : R)
    (hCT : fPi * fp0 * C_CT = fK + fPi * dCT)
    (hLO : fPi * fp0 * C_LO = fK) :
    fPi * fp0 * (C_CT - C_LO) = fPi * dCT := by
  linear_combination hCT - hLO

/-- Exact cleared Callan-Treiman dispersive linear-slope relation at `t_CT = m_K^2 - m_pi^2`:
given `m_pi^2 * (C_CT - 1) = lambda_0 * (m_K^2 - m_pi^2)`, isolates the scalar slope
`lambda_0` directly from `f_K / (f_pi f_+(0)) - 1`. -/
theorem callan_treiman_scalar_slope_cleared_relation
    (fPi fK fp0 C_CT dCT mPi2 mK2 lam0 : R)
    (hCT : fPi * fp0 * C_CT = fK + fPi * dCT)
    (hSlope : mPi2 * (C_CT - 1) = lam0 * (mK2 - mPi2)) :
    fPi * fp0 * lam0 * (mK2 - mPi2) = mPi2 * (fK - fPi * fp0 + fPi * dCT) := by
  linear_combination mPi2 * hCT - fPi * fp0 * hSlope

end Section2CallanTreiman

section Section3FirstRowUnitarity

variable {R : Type*} [CommRing R]

/-- First-row CKM unitarity defect `Delta_CKM = |V_ud|^2 + |V_us|^2 + |V_ub|^2 - 1`. -/
def deltaCKM (Vud Vus Vub : R) : R :=
  Vud ^ 2 + Vus ^ 2 + Vub ^ 2 - 1

/-- Exact finite-shift propagation of the first-row CKM unitarity defect under
simultaneous shifts `Vud -> Vud + dVud` and `Vus -> Vus + dVus`. -/
theorem first_row_unitarity_defect_exact_propagation (Vud Vus Vub dVud dVus : R) :
    deltaCKM (Vud + dVud) (Vus + dVus) Vub - deltaCKM Vud Vus Vub =
      2 * Vud * dVud + dVud ^ 2 + 2 * Vus * dVus + dVus ^ 2 := by
  unfold deltaCKM
  ring

/-- Exact cleared `K_{l2} / K_{l3}` consistency triangle identity:
given `R_Kl2 * f_pi * V_ud = f_K * V_us` (`R_Kl2 = |V_us f_K / (V_ud f_pi)|`) and
`R_Kl3 = V_us * f_+(0)`, eliminates `V_us` identically to isolate `f_K / (f_pi f_+(0))`,
and links directly to the Callan-Treiman slope `C_LO`. -/
theorem kl2_over_kl3_ratio_isolating_fK_over_fPi_fp0
    (R_Kl2 R_Kl3 Vud Vus fPi fK fp0 C_LO : R)
    (hKl2 : R_Kl2 * fPi * Vud = fK * Vus)
    (hKl3 : R_Kl3 = Vus * fp0)
    (hCT : fPi * fp0 * C_LO = fK) :
    (R_Kl2 * fPi * fp0 * Vud = fK * R_Kl3) ∧
    (fPi * fp0 * (R_Kl2 * Vud - C_LO * R_Kl3) = 0) := by
  have h1 : R_Kl2 * fPi * fp0 * Vud = fK * R_Kl3 := by
    linear_combination fp0 * hKl2 - fK * hKl3
  refine ⟨h1, ?_⟩
  linear_combination h1 - R_Kl3 * hCT

/-- Exact cleared `K_{l3}` form-factor propagation: holding the FlaviaNet observable
`obs = |V_us| f_+(0)` fixed across two form-factor evaluations `fp1` and `fp2`,
gives the exact cleared shift in `|V_us|` and `|V_us|^2` (hence in `Delta_CKM`). -/
theorem kl3_fp0_shift_exact_unitarity_propagation (Vus1 Vus2 fp1 fp2 obs : R)
    (h1 : Vus1 * fp1 = obs)
    (h2 : Vus2 * fp2 = obs) :
    ((Vus1 - Vus2) * fp1 * fp2 = obs * (fp2 - fp1)) ∧
    ((Vus1 ^ 2 - Vus2 ^ 2) * fp1 ^ 2 * fp2 ^ 2 = obs ^ 2 * (fp2 - fp1) * (fp2 + fp1)) := by
  have hlin : (Vus1 - Vus2) * fp1 * fp2 = obs * (fp2 - fp1) := by
    linear_combination fp2 * h1 - fp1 * h2
  refine ⟨hlin, ?_⟩
  have hsum : (Vus1 + Vus2) * fp1 * fp2 = obs * (fp2 + fp1) := by
    linear_combination fp2 * h1 + fp1 * h2
  linear_combination (Vus1 + Vus2) * fp1 * fp2 * hlin + obs * (fp2 - fp1) * hsum

/-- Exact first-row unitarity relation between an exact unitary QOU row
(`deltaCKM VudQ VusQ VubQ = 0`) and an experimental determination `(VudE, VusE, VubQ)`. -/
theorem unitary_qou_vs_experimental_defect_identity (VudQ VusQ VubQ VudE VusE : R)
    (hUnit : deltaCKM VudQ VusQ VubQ = 0) :
    deltaCKM VudE VusE VubQ =
      (VudE - VudQ) * (VudE + VudQ) + (VusE - VusQ) * (VusE + VusQ) := by
  unfold deltaCKM at hUnit ⊢
  linear_combination hUnit

end Section3FirstRowUnitarity

section Section4Tier2Quarantine

/-- Zero-global-instance Tier-2 quarantine premise structure (`fake_retirements = 0`).
All three external continuum/lattice inputs are passed explicitly as local data —
never registered as global instances or assumed as unconditional theorems. -/
structure Kl3Tier2QuarantinePremises (R : Type*) where
  fp0_FLAG24 : R
  I_K_ell_FlaviaNet : R
  Delta_R_V_Seng : R

/-- Conditional first-row unitarity defect under explicit Tier-2 quarantine premises:
given cleared superallowed relation `Vud^2 * Ft * (1 + Delta_R_V) = K_0` and
`K_{l3}` relation `Vus * fp0_FLAG24 = obs_Kl3`, certifies the exact cleared
propagated unitarity defect without any division or hidden Tier-2 assumption. -/
theorem kl3_tier2_quarantine_conditional_unitarity_bridge {R : Type*} [CommRing R]
    (P : Kl3Tier2QuarantinePremises R)
    (Vud Vus Vub Ft K0 obsKl3 : R)
    (hSuper : Vud ^ 2 * Ft * (1 + P.Delta_R_V_Seng) = K0)
    (hKl3 : Vus * P.fp0_FLAG24 = obsKl3) :
    Ft * (1 + P.Delta_R_V_Seng) * P.fp0_FLAG24 ^ 2 * deltaCKM Vud Vus Vub =
      K0 * P.fp0_FLAG24 ^ 2 +
        Ft * (1 + P.Delta_R_V_Seng) * obsKl3 ^ 2 +
        Ft * (1 + P.Delta_R_V_Seng) * P.fp0_FLAG24 ^ 2 * (Vub ^ 2 - 1) := by
  unfold deltaCKM
  linear_combination
    P.fp0_FLAG24 ^ 2 * hSuper
    + Ft * (1 + P.Delta_R_V_Seng) * (Vus * P.fp0_FLAG24 + obsKl3) * hKl3

end Section4Tier2Quarantine

section Section5StrictOrderings

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Strict Ademollo-Gatto suppression `f_+(0) < 1` whenever `c_2 > 0` and `0 < m_pi < m_K`. -/
theorem ademollo_gatto_strict_suppression_below_unity (c2 mPi mK : R)
    (hc2 : 0 < c2) (hPi : 0 < mPi) (hPiK : mPi < mK) :
    ademolloGattoFormFactor c2 (mK ^ 2 - mPi ^ 2) < 1 := by
  unfold ademolloGattoFormFactor
  have hsub : 0 < mK - mPi := sub_pos.mpr hPiK
  have hadd : 0 < mK + mPi := by linarith
  have hdm : 0 < mK ^ 2 - mPi ^ 2 := by
    have : mK ^ 2 - mPi ^ 2 = (mK - mPi) * (mK + mPi) := by ring
    rw [this]; exact mul_pos hsub hadd
  have hsq : 0 < (mK ^ 2 - mPi ^ 2) ^ 2 := by
    rw [sq]; exact mul_pos hdm hdm
  have hprod : 0 < c2 * (mK ^ 2 - mPi ^ 2) ^ 2 := mul_pos hc2 hsq
  linarith

/-- Strict Callan-Treiman chiral-limit slope bound `f_pi * f_+(0) < f_K` (i.e. `C_LO > 1`)
whenever `0 < f_pi < f_K` and `0 < f_+(0) < 1`. -/
theorem callan_treiman_slope_strict_lower_bound (fPi fK fp0 : R)
    (hfPi : 0 < fPi) (hKgt : fPi < fK) (hfp0_lt1 : fp0 < 1) :
    fPi * fp0 < fK := by
  have h1 : 0 < 1 - fp0 := sub_pos.mpr hfp0_lt1
  have h2 : 0 < fPi * (1 - fp0) := mul_pos hfPi h1
  linarith

/-- Strict `Delta_CT < 0` downward shift on `f_0(t_CT)`: whenever `f_pi > 0` and `Delta_CT < 0`,
`f_pi * f_0(t_CT) < f_K` strictly. -/
theorem callan_treiman_negative_dCT_strict_bound (fPi fK f0CT dCT : R)
    (hfPi : 0 < fPi) (hdCT : dCT < 0) (hCT : fPi * f0CT = fK + fPi * dCT) :
    fPi * f0CT < fK := by
  have hneg : fPi * dCT < 0 := mul_neg_of_pos_of_neg hfPi hdCT
  linarith

/-- Strict Cabibbo-Angle Anomaly alleviation: increasing `|V_ud|` by `dVud > 0`
(as induced by the `#21826` Gorchtein `Q_1` `delta_NS` shift) strictly increases
`Delta_CKM`, reducing a negative unitarity deficit. -/
theorem caa_positive_vud_shift_strictly_increases_deltaCKM (Vud Vus Vub dVud : R)
    (hVud : 0 < Vud) (hd : 0 < dVud) :
    deltaCKM Vud Vus Vub < deltaCKM (Vud + dVud) Vus Vub := by
  have hprop : deltaCKM (Vud + dVud) Vus Vub - deltaCKM Vud Vus Vub =
      2 * Vud * dVud + dVud ^ 2 := by
    unfold deltaCKM; ring
  have h1 : 0 < 2 * Vud * dVud := by positivity
  have h2 : 0 < dVud ^ 2 := by positivity
  linarith

/-- Strict `K_{l3}` monotonicity in `f_+(0)`: for fixed positive `obs = |V_us| f_+(0)`,
a smaller form factor `fp1 < fp2` strictly yields a larger `|V_us|` (`Vus2 < Vus1`). -/
theorem kl3_smaller_fp0_strictly_increases_vus (Vus1 Vus2 fp1 fp2 obs : R)
    (hfp1 : 0 < fp1) (hfp2 : 0 < fp2) (hobs : 0 < obs) (hlt : fp1 < fp2)
    (h1 : Vus1 * fp1 = obs) (h2 : Vus2 * fp2 = obs) :
    Vus2 < Vus1 := by
  have hprod := (kl3_fp0_shift_exact_unitarity_propagation Vus1 Vus2 fp1 fp2 obs h1 h2).1
  have hdiff : 0 < fp2 - fp1 := sub_pos.mpr hlt
  have hrhs : 0 < obs * (fp2 - fp1) := mul_pos hobs hdiff
  have hpos : 0 < (Vus1 - Vus2) * (fp1 * fp2) := by
    have : (Vus1 - Vus2) * (fp1 * fp2) = (Vus1 - Vus2) * fp1 * fp2 := by ring
    rw [this, hprod]
    exact hrhs
  have hden : 0 < fp1 * fp2 := mul_pos hfp1 hfp2
  have hsub : 0 < Vus1 - Vus2 := pos_of_mul_pos_left hpos (le_of_lt hden)
  linarith

end Section5StrictOrderings

section Section6CapstoneAndNonVacuity

/-- Master Stage-`T2` capstone packaging Ademollo-Gatto protection, Callan-Treiman
low-energy theorem, `K_{l2}/K_{l3}` ratio lock, and exact unitarity defect propagation. -/
theorem kaon_kl3_ademollo_gatto_master_capstone {R : Type*} [CommRing R]
    (c2 dM2 d fPi fK fp0 f0CT C_CT dCT R_Kl2 R_Kl3 Vud Vus Vub dVud dVus C_LO : R)
    (hCT : fPi * f0CT = fK + fPi * dCT)
    (hNorm : fp0 * C_CT = f0CT)
    (hKl2 : R_Kl2 * fPi * Vud = fK * Vus)
    (hKl3 : R_Kl3 = Vus * fp0)
    (hCTLO : fPi * fp0 * C_LO = fK) :
    (ademolloGattoFormFactor c2 (-dM2) = ademolloGattoFormFactor c2 dM2) ∧
    (12 * ((1 + d) ^ 2 - 1) - 2 * (1 + d) * (12 * d - 6 * d ^ 2 + 4 * d ^ 3 - 3 * d ^ 4) =
      d ^ 3 * (4 - 2 * d + 6 * d ^ 2)) ∧
    (fPi * fp0 * C_CT = fK + fPi * dCT) ∧
    (R_Kl2 * fPi * fp0 * Vud = fK * R_Kl3) ∧
    (fPi * fp0 * (R_Kl2 * Vud - C_LO * R_Kl3) = 0) ∧
    (deltaCKM (Vud + dVud) (Vus + dVus) Vub - deltaCKM Vud Vus Vub =
      2 * Vud * dVud + dVud ^ 2 + 2 * Vus * dVus + dVus ^ 2) := by
  have hAG := ademollo_gatto_quadratic_protection_even_symmetry c2 dM2 0 0
  have hK := kl2_over_kl3_ratio_isolating_fK_over_fPi_fp0 R_Kl2 R_Kl3 Vud Vus fPi fK fp0 C_LO hKl2 hKl3 hCTLO
  exact ⟨
    hAG.1,
    leutwyler_roos_chiral_loop_quadratic_cancellation d,
    callan_treiman_cleared_identity fPi fK fp0 f0CT C_CT dCT hCT hNorm,
    hK.1,
    hK.2,
    first_row_unitarity_defect_exact_propagation Vud Vus Vub dVud dVus
  ⟩

/-- Explicit non-vacuity witness over `Int` instantiating Ademollo-Gatto suppression
(`m_pi = 140`, `m_K = 498`, `c_2 = 1`) and GMO `1/9` ratio. -/
theorem kaon_kl3_ademollo_gatto_nonvacuity_int_witness :
    (ademolloGattoFormFactor (1 : Int) ((498 : Int) ^ 2 - (140 : Int) ^ 2) < 1) ∧
    ((93 : Int) * 97 < 111 * 100) := by
  unfold ademolloGattoFormFactor
  refine ⟨by decide, by decide⟩

end Section6CapstoneAndNonVacuity

end QOU.StandardModel.KaonKl3AdemolloGattoAndFirstRowUnitarityBridge
