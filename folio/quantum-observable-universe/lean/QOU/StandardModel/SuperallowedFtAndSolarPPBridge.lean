import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Superallowed 0+ -> 0+ Nuclear Ft Master Constant, CKM Unitarity & Solar pp-Fusion Bridge

Pure Stage-T2 commutative-ring and strictly-ordered-ring formalization unifying
four zero-fit QOU electroweak and nuclear closures into a single weak-nuclear
astrophysical bridge:

1. **Superallowed 0+ -> 0+ Master Constant**:
   `2 * G_F^2 * |V_ud|^2 * (1 + Delta_R^V) * Ft = K`
   with exact monotonicity laws in `G_F`, `|V_ud|`, `Delta_R^V`, custodial
   `sigma = -1` vs `sigma = +1` Higgs VEV ordering (`2 * G_F^2 * v^4 = 1`),
   and retired-`F8` `gamma W`-box coefficient `c_{gamma W} = 4` sensitivity.
2. **First-Row CKM Unitarity & Cabibbo Angle Anomaly**:
   `Delta_CKM = 1 - |V_ud|^2 - |V_us|^2 - |V_ub|^2`, exact vanishing for unitary
   Bring-curve realizations, and the algebraic proof that raising `Delta_R^V`
   at fixed experimental `Ft` strictly lowers extracted `|V_ud|^2` and strictly
   raises the apparent unitarity deficit `Delta_CKM`.
3. **Solar `p + p -> d + e^+ + nu_e` Fusion Threshold & `S_11(0)` Scaling**:
   Exothermic ignition threshold `Q_pp > 0 <-> B_d > Delta m_np + m_e`, proof that
   pre-swarm `R2` strictly overshoots `Q_pp` and `W_0^{pp}` relative to Pathway A1,
   cleared `S_11(0)` monotonicity laws, and the Bethe-Longmire effective-range
   deuteron asymptotic normalization identity `gamma * a_t * (1 - gamma * rho_t) = 2 - gamma * a_t`.
4. **Weak-Coupling-Free Master Cancellation Identity**:
   Eliminating `G_F^2 * |V_ud|^2 * (1 + Delta_R^V)` between `Ft` and `S_11(0)` yields
   `2 * pi * gamma^3 * Ft * S_11 = 6 * alpha * m_p * K * m_e^5 * g_A^2 * f_pp * Lambda^2`,
   linking solar luminosity directly to nuclear superallowed beta decay and `g_A^2`.

All theorems are proved over arbitrary `[CommRing R]` / `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`
with zero `sorry`, zero custom axioms, zero `[Field]`, and zero real/complex analysis imports.
-/

namespace QOU.StandardModel.SuperallowedFtAndSolarPPBridge

/-! ## Section 1: Superallowed 0+ -> 0+ Master Constant & Monotonicity -/

/-- Cleared-denominator superallowed `0^+ -> 0^+` master relation:
`2 * G_F^2 * V_ud^2 * (1 + Delta_R) * Ft = K`. -/
def IsSuperallowedFt {R : Type*} [CommRing R]
    (K G_F V_ud Delta_R Ft : R) : Prop :=
  2 * G_F ^ 2 * V_ud ^ 2 * (1 + Delta_R) * Ft = K

/-- Exact product-difference factorization comparing two realizations of the
superallowed master relation at common phase-space constant `K`. -/
theorem superallowed_ft_difference_identity {R : Type*} [CommRing R]
    {K G1 G2 V1 V2 D1 D2 Ft1 Ft2 : R}
    (h1 : IsSuperallowedFt K G1 V1 D1 Ft1)
    (h2 : IsSuperallowedFt K G2 V2 D2 Ft2) :
    2 * G1 ^ 2 * V1 ^ 2 * (1 + D1) * (Ft1 - Ft2) =
      2 * (G2 ^ 2 * V2 ^ 2 * (1 + D2) - G1 ^ 2 * V1 ^ 2 * (1 + D1)) * Ft2 := by
  unfold IsSuperallowedFt at h1 h2
  linear_combination h1 - h2

/-- At fixed `K`, `V_ud > 0`, and `1 + Delta_R > 0`, a strictly larger positive
Fermi constant `G_F` strictly lowers the predicted master constant `Ft`. -/
theorem superallowed_ft_antitone_in_GF {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {K G1 G2 V D Ft1 Ft2 : R}
    (h1 : IsSuperallowedFt K G1 V D Ft1)
    (h2 : IsSuperallowedFt K G2 V D Ft2)
    (hG1 : 0 < G1) (hG : G1 < G2)
    (hV : 0 < V) (hD : 0 < 1 + D) (hFt2 : 0 < Ft2) :
    Ft2 < Ft1 := by
  have hdiff :
      2 * G1 ^ 2 * V ^ 2 * (1 + D) * (Ft1 - Ft2) =
        2 * (G2 - G1) * (G2 + G1) * V ^ 2 * (1 + D) * Ft2 := by
    unfold IsSuperallowedFt at h1 h2
    linear_combination h1 - h2
  have hG2 : 0 < G2 := lt_trans hG1 hG
  have hrhs : 0 < 2 * (G2 - G1) * (G2 + G1) * V ^ 2 * (1 + D) * Ft2 := by
    have hsub : 0 < G2 - G1 := sub_pos.mpr hG
    have hadd : 0 < G2 + G1 := add_pos hG2 hG1
    positivity
  have hcoeff : 0 < 2 * G1 ^ 2 * V ^ 2 * (1 + D) := by positivity
  have hprod : 0 < 2 * G1 ^ 2 * V ^ 2 * (1 + D) * (Ft1 - Ft2) := by
    rw [hdiff]; exact hrhs
  have hpos : 0 < Ft1 - Ft2 := by
    by_contra hle
    have hle' : Ft1 - Ft2 ≤ 0 := not_lt.mp hle
    have : 2 * G1 ^ 2 * V ^ 2 * (1 + D) * (Ft1 - Ft2) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hcoeff) hle'
    exact not_lt.mpr this hprod
  linarith

/-- At fixed `K`, `G_F > 0`, and `1 + Delta_R > 0`, a strictly larger positive
`|V_ud|` strictly lowers `Ft`. -/
theorem superallowed_ft_antitone_in_Vud {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {K G V1 V2 D Ft1 Ft2 : R}
    (h1 : IsSuperallowedFt K G V1 D Ft1)
    (h2 : IsSuperallowedFt K G V2 D Ft2)
    (hG : 0 < G) (hV1 : 0 < V1) (hV : V1 < V2)
    (hD : 0 < 1 + D) (hFt2 : 0 < Ft2) :
    Ft2 < Ft1 := by
  have hdiff :
      2 * G ^ 2 * V1 ^ 2 * (1 + D) * (Ft1 - Ft2) =
        2 * G ^ 2 * (V2 - V1) * (V2 + V1) * (1 + D) * Ft2 := by
    unfold IsSuperallowedFt at h1 h2
    linear_combination h1 - h2
  have hV2 : 0 < V2 := lt_trans hV1 hV
  have hrhs : 0 < 2 * G ^ 2 * (V2 - V1) * (V2 + V1) * (1 + D) * Ft2 := by
    have hsub : 0 < V2 - V1 := sub_pos.mpr hV
    have hadd : 0 < V2 + V1 := add_pos hV2 hV1
    positivity
  have hcoeff : 0 < 2 * G ^ 2 * V1 ^ 2 * (1 + D) := by positivity
  have hprod : 0 < 2 * G ^ 2 * V1 ^ 2 * (1 + D) * (Ft1 - Ft2) := by
    rw [hdiff]; exact hrhs
  have hpos : 0 < Ft1 - Ft2 := by
    by_contra hle
    have hle' : Ft1 - Ft2 ≤ 0 := not_lt.mp hle
    have : 2 * G ^ 2 * V1 ^ 2 * (1 + D) * (Ft1 - Ft2) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hcoeff) hle'
    exact not_lt.mpr this hprod
  linarith

/-- At fixed `K`, `G_F > 0`, and `|V_ud| > 0`, a strictly larger inner radiative
correction `Delta_R^V` (e.g., dispersion / Weinberg `ln 3` vs Marciano-Sirlin)
strictly lowers `Ft`. -/
theorem superallowed_ft_antitone_in_DeltaRV {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {K G V D1 D2 Ft1 Ft2 : R}
    (h1 : IsSuperallowedFt K G V D1 Ft1)
    (h2 : IsSuperallowedFt K G V D2 Ft2)
    (hG : 0 < G) (hV : 0 < V)
    (hD1 : 0 < 1 + D1) (hD : D1 < D2) (hFt2 : 0 < Ft2) :
    Ft2 < Ft1 := by
  have hdiff :
      2 * G ^ 2 * V ^ 2 * (1 + D1) * (Ft1 - Ft2) =
        2 * G ^ 2 * V ^ 2 * (D2 - D1) * Ft2 := by
    unfold IsSuperallowedFt at h1 h2
    linear_combination h1 - h2
  have hrhs : 0 < 2 * G ^ 2 * V ^ 2 * (D2 - D1) * Ft2 := by
    have hsub : 0 < D2 - D1 := sub_pos.mpr hD
    positivity
  have hcoeff : 0 < 2 * G ^ 2 * V ^ 2 * (1 + D1) := by positivity
  have hprod : 0 < 2 * G ^ 2 * V ^ 2 * (1 + D1) * (Ft1 - Ft2) := by
    rw [hdiff]; exact hrhs
  have hpos : 0 < Ft1 - Ft2 := by
    by_contra hle
    have hle' : Ft1 - Ft2 ≤ 0 := not_lt.mp hle
    have : 2 * G ^ 2 * V ^ 2 * (1 + D1) * (Ft1 - Ft2) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hcoeff) hle'
    exact not_lt.mpr this hprod
  linarith

/-- Custodial `sigma = -1` vs legacy `sigma = +1` Higgs VEV ordering:
from `2 * G_F^2 * v^4 = 1`, a strictly smaller custodial VEV `v_minus < v_plus`
forces `G_plus < G_minus` and therefore `Ft_minus < Ft_plus`. -/
theorem superallowed_ft_custodial_sigma_ordering {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {K G_m G_p v_m v_p V D Ft_m Ft_p : R}
    (hv_m : 0 < v_m) (hv : v_m < v_p)
    (hG_m : 0 < G_m) (hG_p : 0 < G_p)
    (hrel_m : 2 * G_m ^ 2 * v_m ^ 4 = 1)
    (hrel_p : 2 * G_p ^ 2 * v_p ^ 4 = 1)
    (hFt_m_eq : IsSuperallowedFt K G_m V D Ft_m)
    (hFt_p_eq : IsSuperallowedFt K G_p V D Ft_p)
    (hV : 0 < V) (hD : 0 < 1 + D) (hFt_m_pos : 0 < Ft_m) :
    G_p < G_m ∧ Ft_m < Ft_p := by
  have hv_p : 0 < v_p := lt_trans hv_m hv
  have hv4 : v_m ^ 4 < v_p ^ 4 := by
    have hdiff_v4 : v_p ^ 4 - v_m ^ 4 = (v_p - v_m) * (v_p + v_m) * (v_p ^ 2 + v_m ^ 2) := by
      ring
    have hpos_v4 : 0 < v_p ^ 4 - v_m ^ 4 := by
      rw [hdiff_v4]
      have hsub : 0 < v_p - v_m := sub_pos.mpr hv
      have hadd : 0 < v_p + v_m := add_pos hv_p hv_m
      positivity
    linarith
  have hG_lt : G_p < G_m := by
    have hfac :
        2 * (G_m - G_p) * (G_m + G_p) * v_m ^ 4 = 2 * G_p ^ 2 * (v_p ^ 4 - v_m ^ 4) := by
      linear_combination hrel_m - hrel_p
    have hrhs : 0 < 2 * G_p ^ 2 * (v_p ^ 4 - v_m ^ 4) := by
      have hsub : 0 < v_p ^ 4 - v_m ^ 4 := sub_pos.mpr hv4
      positivity
    have hpos_lhs : 0 < 2 * (G_m - G_p) * (G_m + G_p) * v_m ^ 4 := by
      rw [hfac]; exact hrhs
    have hcoeff : 0 < 2 * (G_m + G_p) * v_m ^ 4 := by positivity
    have hsubG : 0 < G_m - G_p := by
      by_contra hle
      have hle' : G_m - G_p ≤ 0 := not_lt.mp hle
      have : (G_m - G_p) * (2 * (G_m + G_p) * v_m ^ 4) ≤ 0 :=
        mul_nonpos_of_nonpos_of_nonneg hle' (le_of_lt hcoeff)
      have hrew : (G_m - G_p) * (2 * (G_m + G_p) * v_m ^ 4) =
          2 * (G_m - G_p) * (G_m + G_p) * v_m ^ 4 := by ring
      rw [hrew] at this
      exact not_lt.mpr this hpos_lhs
    linarith
  exact ⟨hG_lt, superallowed_ft_antitone_in_GF hFt_p_eq hFt_m_eq hG_p hG_lt hV hD hFt_m_pos⟩

/-- Retired-`F8` `gamma W`-box sensitivity: when `Delta_R^V = Delta_base + w * c_gW`
with `w > 0`, increasing `c_gW` strictly lowers `Ft`. -/
theorem superallowed_ft_f8_gammaW_antitone {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {K G V Delta_base w c1 c2 Ft1 Ft2 : R}
    (h1 : IsSuperallowedFt K G V (Delta_base + w * c1) Ft1)
    (h2 : IsSuperallowedFt K G V (Delta_base + w * c2) Ft2)
    (hG : 0 < G) (hV : 0 < V) (hw : 0 < w)
    (hD1 : 0 < 1 + (Delta_base + w * c1)) (hc : c1 < c2) (hFt2 : 0 < Ft2) :
    Ft2 < Ft1 := by
  have hD : Delta_base + w * c1 < Delta_base + w * c2 := by
    have hmul : w * c1 < w * c2 := mul_lt_mul_of_pos_left hc hw
    linarith
  exact superallowed_ft_antitone_in_DeltaRV h1 h2 hG hV hD1 hD hFt2

/-! ## Section 2: First-Row CKM Unitarity & the Cabibbo Angle Anomaly -/

/-- First-row CKM unitarity deficit `Delta_CKM = 1 - |V_ud|^2 - |V_us|^2 - |V_ub|^2`. -/
def ckmFirstRowDeficit {R : Type*} [CommRing R] (V_ud V_us V_ub : R) : R :=
  1 - V_ud ^ 2 - V_us ^ 2 - V_ub ^ 2

/-- A unitary Bring-curve CKM realization (`|V_ud|^2 + |V_us|^2 + |V_ub|^2 = 1`)
has exact zero first-row deficit `Delta_CKM = 0`. -/
theorem bring_curve_unitary_zero_deficit {R : Type*} [CommRing R]
    {V_ud V_us V_ub : R} :
    ckmFirstRowDeficit V_ud V_us V_ub = 0 ↔ V_ud ^ 2 + V_us ^ 2 + V_ub ^ 2 = 1 := by
  unfold ckmFirstRowDeficit
  constructor <;> intro h <;> linear_combination -h

/-- Exact algebraic difference between two extracted `|V_ud|^2` values at common
experimental `Ft`, `G_F`, and `K` when shifting `Delta_R^V`. -/
theorem extracted_Vud_sq_shift_identity {R : Type*} [CommRing R]
    {K G Ft V1 V2 D1 D2 : R}
    (h1 : IsSuperallowedFt K G V1 D1 Ft)
    (h2 : IsSuperallowedFt K G V2 D2 Ft) :
    2 * G ^ 2 * Ft * (1 + D1) * (V1 ^ 2 - V2 ^ 2) =
      2 * G ^ 2 * Ft * (D2 - D1) * V2 ^ 2 := by
  unfold IsSuperallowedFt at h1 h2
  linear_combination h1 - h2

/-- At fixed experimental `Ft > 0`, `G_F > 0`, and `K`, raising the inner
radiative correction `Delta_R^V` (`D1 < D2`) strictly lowers the extracted
`|V_ud|^2` (`V2^2 < V1^2`). -/
theorem extracted_Vud_sq_antitone_in_DeltaRV {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {K G Ft V1 V2 D1 D2 : R}
    (h1 : IsSuperallowedFt K G V1 D1 Ft)
    (h2 : IsSuperallowedFt K G V2 D2 Ft)
    (hG : 0 < G) (hFt : 0 < Ft) (hD1 : 0 < 1 + D1)
    (hD : D1 < D2) (hV2 : 0 < V2) :
    V2 ^ 2 < V1 ^ 2 := by
  have hshift := extracted_Vud_sq_shift_identity h1 h2
  have hrhs : 0 < 2 * G ^ 2 * Ft * (D2 - D1) * V2 ^ 2 := by
    have hsub : 0 < D2 - D1 := sub_pos.mpr hD
    positivity
  have hcoeff : 0 < 2 * G ^ 2 * Ft * (1 + D1) := by positivity
  have hprod : 0 < 2 * G ^ 2 * Ft * (1 + D1) * (V1 ^ 2 - V2 ^ 2) := by
    rw [hshift]; exact hrhs
  have hpos : 0 < V1 ^ 2 - V2 ^ 2 := by
    by_contra hle
    have hle' : V1 ^ 2 - V2 ^ 2 ≤ 0 := not_lt.mp hle
    have : 2 * G ^ 2 * Ft * (1 + D1) * (V1 ^ 2 - V2 ^ 2) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hcoeff) hle'
    exact not_lt.mpr this hprod
  linarith

/-- Cabibbo Angle Anomaly mechanism: at fixed experimental `Ft`, `G_F`, `K`,
`|V_us|`, and `|V_ub|`, increasing `Delta_R^V` (`D1 < D2`) strictly increases
the apparent first-row CKM unitarity deficit `Delta_CKM`. -/
theorem cabibbo_angle_anomaly_from_DeltaRV_shift {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {K G Ft V1 V2 V_us V_ub D1 D2 : R}
    (h1 : IsSuperallowedFt K G V1 D1 Ft)
    (h2 : IsSuperallowedFt K G V2 D2 Ft)
    (hG : 0 < G) (hFt : 0 < Ft) (hD1 : 0 < 1 + D1)
    (hD : D1 < D2) (hV2 : 0 < V2) :
    ckmFirstRowDeficit V1 V_us V_ub < ckmFirstRowDeficit V2 V_us V_ub := by
  have hVsq := extracted_Vud_sq_antitone_in_DeltaRV h1 h2 hG hFt hD1 hD hV2
  unfold ckmFirstRowDeficit
  linarith

/-- Exact cleared-integer Hardy-Towner (2020) `+- 2 sigma` acceptance bracket
(`3072.24 +- 2 * 1.85 s = [3068.54, 3075.94] s`, scaled by `100`):
any predicted `Ft` satisfying `306854 < 100 * Ft` and `100 * Ft < 307594`
lies strictly inside the `2 sigma` Hardy-Towner band. -/
theorem superallowed_ft_hardy_towner_two_sigma_bracket {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {Ft : R}
    (hlo : (306854 : R) < 100 * Ft)
    (hhi : 100 * Ft < (307594 : R)) :
    -(370 : R) < 100 * Ft - (307224 : R) ∧ 100 * Ft - (307224 : R) < (370 : R) := by
  constructor <;> linarith

/-! ## Section 3: Solar pp-Fusion Threshold, Pathway A1 Collapse & S_11(0) Scaling -/

/-- Exact energy balance for the solar `p + p -> d + e^+ + nu_e` reaction:
`Q_pp + Delta m_np + m_e = B_d`, where `Q_pp` is the maximum kinetic energy
released to `(e^+, nu_e)` (with total positron endpoint `E_max = Q_pp + m_e = B_d - Delta m_np`). -/
def IsSolarPPThreshold {R : Type*} [CommRing R]
    (B_d dm_np m_e Q_pp : R) : Prop :=
  Q_pp + dm_np + m_e = B_d

/-- Solar `pp` fusion is exothermic (`Q_pp > 0`) if and only if the deuteron
binding energy strictly exceeds `Delta m_np + m_e` (`~1.804 MeV`). -/
theorem solar_pp_exothermic_iff_deuteron_above_neutron_plus_electron {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {B_d dm_np m_e Q_pp : R}
    (hQ : IsSolarPPThreshold B_d dm_np m_e Q_pp) :
    0 < Q_pp ↔ dm_np + m_e < B_d := by
  unfold IsSolarPPThreshold at hQ
  constructor <;> intro h <;> linarith

/-- Dimensionless positron endpoint energy `W_0^{pp} = (B_d - Delta m_np) / m_e`
in cleared form: `m_e * W_0 = B_d - Delta m_np = Q_pp + m_e`. -/
theorem solar_pp_dimensionless_endpoint_identity {R : Type*} [CommRing R]
    {B_d dm_np m_e Q_pp W0 : R}
    (hQ : IsSolarPPThreshold B_d dm_np m_e Q_pp)
    (hW : m_e * W0 = B_d - dm_np) :
    m_e * (W0 - 1) = Q_pp := by
  unfold IsSolarPPThreshold at hQ
  linear_combination hW - hQ

/-- Pathway A1 vs pre-swarm `R2` solar `pp` overshoot theorem:
because pre-swarm `R2` underpredicts `Delta m_np` (`dm_R2 < dm_A1`), at common
deuteron binding `B_d` and electron mass `m_e > 0`, `R2` strictly overshoots
both `Q_pp` and the positron endpoint `W_0^{pp}` (which amplifies into a `+17.3%`
overshoot in `f_pp` that Pathway A1 removes). -/
theorem solar_pp_pathway_a1_removes_r2_overshoot {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {B_d dm_R2 dm_A1 m_e Q_R2 Q_A1 W_R2 W_A1 : R}
    (hQR2 : IsSolarPPThreshold B_d dm_R2 m_e Q_R2)
    (hQA1 : IsSolarPPThreshold B_d dm_A1 m_e Q_A1)
    (hWR2 : m_e * W_R2 = B_d - dm_R2)
    (hWA1 : m_e * W_A1 = B_d - dm_A1)
    (hme : 0 < m_e) (hdm : dm_R2 < dm_A1) :
    Q_A1 < Q_R2 ∧ W_A1 < W_R2 ∧ Q_R2 - Q_A1 = dm_A1 - dm_R2 := by
  unfold IsSolarPPThreshold at hQR2 hQA1
  have hQeq : Q_R2 - Q_A1 = dm_A1 - dm_R2 := by linear_combination hQR2 - hQA1
  have hQlt : Q_A1 < Q_R2 := by linarith
  have hWprod : m_e * (W_R2 - W_A1) = dm_A1 - dm_R2 := by linear_combination hWR2 - hWA1
  have hWpos : 0 < W_R2 - W_A1 := by
    by_contra hle
    have hle' : W_R2 - W_A1 ≤ 0 := not_lt.mp hle
    have : m_e * (W_R2 - W_A1) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hme) hle'
    linarith
  exact ⟨hQlt, by linarith, hQeq⟩

/-- Cleared Bethe-Critchfield / Kamionkowski-Bahcall astrophysical `S_11(0)` relation:
`piVal * gamma^3 * S11 = 6 * alpha * m_p * (G_F * V_ud * g_A)^2 * (1 + Delta_R) * m_e^5 * f_pp * Lambda^2`.
The factor `6 = 2 * 3` combines the identical-proton `S`-wave statistical doubling (`2`)
and the triplet spin weight (`3`). -/
def IsSolarPPSFactor {R : Type*} [CommRing R]
    (piVal gamma S11 alpha mp G_F V_ud g_A Delta_R m_e f_pp Lambda : R) : Prop :=
  piVal * gamma ^ 3 * S11 =
    6 * alpha * mp * (G_F * V_ud * g_A) ^ 2 * (1 + Delta_R) * m_e ^ 5 * f_pp * Lambda ^ 2

/-- Strict monotonicity of `S_11(0)` in the nucleon axial charge `g_A > 0`
(at fixed positive weak, nuclear, and phase-space factors). -/
theorem solar_pp_sfactor_strict_mono_gA {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {piVal gamma S1 S2 alpha mp G_F V_ud g1 g2 Delta_R m_e f_pp Lambda : R}
    (h1 : IsSolarPPSFactor piVal gamma S1 alpha mp G_F V_ud g1 Delta_R m_e f_pp Lambda)
    (h2 : IsSolarPPSFactor piVal gamma S2 alpha mp G_F V_ud g2 Delta_R m_e f_pp Lambda)
    (hpi : 0 < piVal) (hgam : 0 < gamma)
    (halpha : 0 < alpha) (hmp : 0 < mp) (hG : 0 < G_F) (hV : 0 < V_ud)
    (hD : 0 < 1 + Delta_R) (hme : 0 < m_e) (hf : 0 < f_pp) (hLam : 0 < Lambda)
    (hg1 : 0 < g1) (hg : g1 < g2) :
    S1 < S2 := by
  have hdiff :
      piVal * gamma ^ 3 * (S2 - S1) =
        6 * alpha * mp * G_F ^ 2 * V_ud ^ 2 * (g2 - g1) * (g2 + g1) *
          (1 + Delta_R) * m_e ^ 5 * f_pp * Lambda ^ 2 := by
    unfold IsSolarPPSFactor at h1 h2
    linear_combination h2 - h1
  have hg2 : 0 < g2 := lt_trans hg1 hg
  have hrhs :
      0 < 6 * alpha * mp * G_F ^ 2 * V_ud ^ 2 * (g2 - g1) * (g2 + g1) *
            (1 + Delta_R) * m_e ^ 5 * f_pp * Lambda ^ 2 := by
    have hsub : 0 < g2 - g1 := sub_pos.mpr hg
    have hadd : 0 < g2 + g1 := add_pos hg2 hg1
    positivity
  have hcoeff : 0 < piVal * gamma ^ 3 := by positivity
  have hprod : 0 < piVal * gamma ^ 3 * (S2 - S1) := by rw [hdiff]; exact hrhs
  have hpos : 0 < S2 - S1 := by
    by_contra hle
    have hle' : S2 - S1 ≤ 0 := not_lt.mp hle
    have : piVal * gamma ^ 3 * (S2 - S1) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hcoeff) hle'
    exact not_lt.mpr this hprod
  linarith

/-- Strict monotonicity of `S_11(0)` in the positron phase-space integral `f_pp`
(demonstrating why an `R2` overshoot in `f_pp` strictly overshoots `S_11(0)`). -/
theorem solar_pp_sfactor_strict_mono_fpp {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {piVal gamma S1 S2 alpha mp G_F V_ud g_A Delta_R m_e f1 f2 Lambda : R}
    (h1 : IsSolarPPSFactor piVal gamma S1 alpha mp G_F V_ud g_A Delta_R m_e f1 Lambda)
    (h2 : IsSolarPPSFactor piVal gamma S2 alpha mp G_F V_ud g_A Delta_R m_e f2 Lambda)
    (hpi : 0 < piVal) (hgam : 0 < gamma)
    (halpha : 0 < alpha) (hmp : 0 < mp) (hG : 0 < G_F) (hV : 0 < V_ud)
    (hg : 0 < g_A) (hD : 0 < 1 + Delta_R) (hme : 0 < m_e) (hLam : 0 < Lambda)
    (hf : f1 < f2) :
    S1 < S2 := by
  have hdiff :
      piVal * gamma ^ 3 * (S2 - S1) =
        6 * alpha * mp * (G_F * V_ud * g_A) ^ 2 * (1 + Delta_R) * m_e ^ 5 *
          (f2 - f1) * Lambda ^ 2 := by
    unfold IsSolarPPSFactor at h1 h2
    linear_combination h2 - h1
  have hrhs :
      0 < 6 * alpha * mp * (G_F * V_ud * g_A) ^ 2 * (1 + Delta_R) * m_e ^ 5 *
            (f2 - f1) * Lambda ^ 2 := by
    have hsub : 0 < f2 - f1 := sub_pos.mpr hf
    positivity
  have hcoeff : 0 < piVal * gamma ^ 3 := by positivity
  have hprod : 0 < piVal * gamma ^ 3 * (S2 - S1) := by rw [hdiff]; exact hrhs
  have hpos : 0 < S2 - S1 := by
    by_contra hle
    have hle' : S2 - S1 ≤ 0 := not_lt.mp hle
    have : piVal * gamma ^ 3 * (S2 - S1) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hcoeff) hle'
    exact not_lt.mpr this hprod
  linarith

/-- Bethe-Longmire (1950) effective-range deuteron normalization identity:
from the cleared triplet effective-range relation `gamma^2 * a_t * rho_t = 2 * (gamma * a_t - 1)`,
the asymptotic normalization factor `1 - gamma * rho_t` satisfies
`gamma * a_t * (1 - gamma * rho_t) = 2 - gamma * a_t`. Moreover, whenever
`1 < gamma * a_t < 2` (as in nuclear physics where `gamma * a_t ~ 1.255`),
both `0 < gamma * rho_t` and `0 < 1 - gamma * rho_t` hold strictly. -/
theorem bethe_longmire_effective_range_normalization {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {gamma a_t rho_t : R}
    (hER : gamma ^ 2 * a_t * rho_t = 2 * (gamma * a_t - 1))
    (hlo : 1 < gamma * a_t) (hhi : gamma * a_t < 2) :
    gamma * a_t * (1 - gamma * rho_t) = 2 - gamma * a_t ∧
      0 < gamma * rho_t ∧ 0 < 1 - gamma * rho_t := by
  have hnorm : gamma * a_t * (1 - gamma * rho_t) = 2 - gamma * a_t := by
    linear_combination -hER
  have hga_pos : 0 < gamma * a_t := by linarith
  have hgr_pos : 0 < gamma * rho_t := by
    have hprod : 0 < (gamma * a_t) * (gamma * rho_t) := by
      have hrew : (gamma * a_t) * (gamma * rho_t) = gamma ^ 2 * a_t * rho_t := by ring
      rw [hrew, hER]
      linarith
    by_contra hle
    have hle' : gamma * rho_t ≤ 0 := not_lt.mp hle
    have : (gamma * a_t) * (gamma * rho_t) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hga_pos) hle'
    exact not_lt.mpr this hprod
  have h1m_pos : 0 < 1 - gamma * rho_t := by
    have hprod : 0 < (gamma * a_t) * (1 - gamma * rho_t) := by
      rw [hnorm]; linarith
    by_contra hle
    have hle' : 1 - gamma * rho_t ≤ 0 := not_lt.mp hle
    have : (gamma * a_t) * (1 - gamma * rho_t) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hga_pos) hle'
    exact not_lt.mpr this hprod
  exact ⟨hnorm, hgr_pos, h1m_pos⟩

/-! ## Section 4: Weak-Coupling-Free Master Cancellation Identity & Non-Vacuity -/

/-- Exact weak-coupling-free master product identity linking superallowed
nuclear `0^+ -> 0^+` beta decay `Ft` and solar `pp`-fusion `S_11(0)`:
eliminating `G_F^2 * |V_ud|^2 * (1 + Delta_R^V)` between `IsSuperallowedFt`
and `IsSolarPPSFactor` yields
`2 * pi * gamma^3 * Ft * S_11 = 6 * alpha * m_p * K * m_e^5 * g_A^2 * f_pp * Lambda^2`,
independent of `G_F`, `|V_ud|`, and `Delta_R^V`. -/
theorem superallowed_ft_solar_pp_master_product {R : Type*} [CommRing R]
    {K piVal gamma Ft S11 alpha mp G_F V_ud g_A Delta_R m_e f_pp Lambda : R}
    (hFt : IsSuperallowedFt K G_F V_ud Delta_R Ft)
    (hS : IsSolarPPSFactor piVal gamma S11 alpha mp G_F V_ud g_A Delta_R m_e f_pp Lambda) :
    2 * piVal * gamma ^ 3 * Ft * S11 =
      6 * alpha * mp * K * m_e ^ 5 * g_A ^ 2 * f_pp * Lambda ^ 2 := by
  unfold IsSuperallowedFt at hFt
  unfold IsSolarPPSFactor at hS
  linear_combination 2 * Ft * hS + 6 * alpha * mp * g_A ^ 2 * m_e ^ 5 * f_pp * Lambda ^ 2 * hFt

/-- Reduced form of the master cancellation identity after cancelling the common
factor of `2` (in characteristic `0` / any ring with `2 * x = 2 * y -> x = y`,
or directly over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`):
`pi * gamma^3 * Ft * S_11 = 3 * alpha * m_p * K * m_e^5 * g_A^2 * f_pp * Lambda^2`. -/
theorem superallowed_ft_solar_pp_master_product_reduced {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {K piVal gamma Ft S11 alpha mp G_F V_ud g_A Delta_R m_e f_pp Lambda : R}
    (hFt : IsSuperallowedFt K G_F V_ud Delta_R Ft)
    (hS : IsSolarPPSFactor piVal gamma S11 alpha mp G_F V_ud g_A Delta_R m_e f_pp Lambda) :
    piVal * gamma ^ 3 * Ft * S11 =
      3 * alpha * mp * K * m_e ^ 5 * g_A ^ 2 * f_pp * Lambda ^ 2 := by
  have h2 := superallowed_ft_solar_pp_master_product hFt hS
  linarith

/-- Concrete integer non-vacuity witness certifying that all hypotheses of
`IsSuperallowedFt`, `IsSolarPPSFactor`, `IsSolarPPThreshold`, `ckmFirstRowDeficit = 0`,
and the master cancellation product are simultaneously satisfiable over `ℤ`. -/
theorem superallowed_ft_solar_pp_nonvacuous_Z :
    ∃ (K piVal gamma Ft S11 alpha mp G_F V_ud g_A Delta_R m_e f_pp Lambda B_d dm_np Q_pp : ℤ),
      0 < piVal ∧ 0 < gamma ∧ 0 < Ft ∧ 0 < S11 ∧ 0 < Q_pp ∧
      IsSuperallowedFt K G_F V_ud Delta_R Ft ∧
      IsSolarPPSFactor piVal gamma S11 alpha mp G_F V_ud g_A Delta_R m_e f_pp Lambda ∧
      IsSolarPPThreshold B_d dm_np m_e Q_pp ∧
      ckmFirstRowDeficit V_ud 0 0 = 0 ∧
      piVal * gamma ^ 3 * Ft * S11 =
        3 * alpha * mp * K * m_e ^ 5 * g_A ^ 2 * f_pp * Lambda ^ 2 := by
  refine ⟨4, 1, 1, 1, 12, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 2, 1, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · norm_num
  · norm_num
  · norm_num
  · norm_num
  · norm_num
  · unfold IsSuperallowedFt; norm_num
  · unfold IsSolarPPSFactor; norm_num
  · unfold IsSolarPPThreshold; norm_num
  · unfold ckmFirstRowDeficit; norm_num
  · norm_num

end QOU.StandardModel.SuperallowedFtAndSolarPPBridge
