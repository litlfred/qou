import Mathlib.Algebra.Ring.Defs
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Gap #9 Wave-22: CKM First- & Second-Row Unitarity, Exact W-Boson Hadronic
# Sum-Rule Lock (sum_{i=u,c; j=d,s,b} |V_{ij}|^2 = 2), R_c(W) = 1/2,
# Cabibbo-Angle Anomaly Diagnostic & Semileptonic D -> pi l nu / D -> K l nu Bridge

Pure Stage-T2 algebraic and order-theoretic theorems over arbitrary
`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`
(zero `[Field]`, zero `Real`/`Complex`/`Rat`, zero `sorry`, zero custom axioms).

Certifies:
1. Exact 2-row CKM sum rule `sum_{i in {u,c}, j in {d,s,b}} |V_{ij}|^2 = 2`
   and exact CKM-angle/CP-phase independence of the total hadronic `W` width
   `Gamma(W -> had) = 2 * N_c * R_QCD * Gamma(W -> e nu)`.
2. Exact charm-fraction theorem `R_c(W) = 1/2` (cleared: `2 * row_c = row_u + row_c`).
3. Exact 3rd-row completeness (`t_d + t_s + t_b = 1`) from column unitarity.
4. Exact cross-generation off-diagonal asymmetry identities:
   - `|V_us|^2 - |V_cd|^2 = |V_td|^2 - |V_ub|^2 = |V_cb|^2 - |V_ts|^2`,
   - `|V_ud|^2 - |V_cs|^2 = |V_cb|^2 - |V_td|^2 = (|V_cd|^2 - |V_us|^2) + (|V_cb|^2 - |V_ub|^2)`,
   proving `|V_cd| < |V_us|`, `|V_ts| < |V_cb|`, and `|V_cs| < |V_ud|` strictly
   whenever `|V_ub| < |V_td| < |V_cb|`.
5. Cabibbo-Angle Anomaly (`Delta_CKM > 0`) diagnostic theorem for any 3-generation
   unitary CKM matrix.
6. Semileptonic `D -> pi l nu / D -> K l nu` kinematic endpoint ordering
   `q^2_max(D -> K) < q^2_max(D -> pi)` and strict phase-space enhancement above
   `|V_cd / V_cs|^2 = tan^2(theta_C)`.
-/

namespace QOU.StandardModel.CKMRowUnitarityWTwoAndDSemileptonicBridge

section WSumRuleAndRowUnitarity

/-- Exact CKM 2-row hadronic sum rule: for any first- and second-row unitary
CKM matrix (`u_d + u_s + u_b = 1` and `c_d + c_s + c_b = 1`), the six accessible
`W -> q qbar'` squared couplings sum identically to the exact integer `2`, and
the total hadronic `W` width `Gamma_had = G_l * N_c * R_QCD * sum` is 100%
independent of all CKM mixing angles and phases. -/
theorem ckm_two_row_sum_equals_two {R : Type*} [CommRing R]
    {u_d u_s u_b c_d c_s c_b G_l N_c R_QCD : R}
    (hu : u_d + u_s + u_b = 1) (hc : c_d + c_s + c_b = 1) :
    (u_d + u_s + u_b) + (c_d + c_s + c_b) = 2 ∧
    G_l * N_c * R_QCD * ((u_d + u_s + u_b) + (c_d + c_s + c_b)) = 2 * N_c * R_QCD * G_l := by
  rw [hu, hc]
  constructor <;> ring

/-- Exact charm-fraction theorem `R_c(W) = 1/2`:
cleared of denominators, `2 * (c_d + c_s + c_b) = (u_d + u_s + u_b) + (c_d + c_s + c_b)`
identically whenever both accessible rows are unitary. -/
theorem ckm_charm_fraction_of_w_had_is_half {R : Type*} [CommRing R]
    {u_d u_s u_b c_d c_s c_b : R}
    (hu : u_d + u_s + u_b = 1) (hc : c_d + c_s + c_b = 1) :
    2 * (c_d + c_s + c_b) = (u_d + u_s + u_b) + (c_d + c_s + c_b) := by
  rw [hu, hc]
  ring

/-- Third-row completeness from column unitarity:
if all 3 columns and the first 2 rows sum to `1`, then the 3rd (top) row sums
identically to `1`, and the 2-row hadronic sum equals `3 - (t_d + t_s + t_b) = 2`. -/
theorem ckm_third_row_completeness {R : Type*} [CommRing R]
    {u_d u_s u_b c_d c_s c_b t_d t_s t_b : R}
    (hu : u_d + u_s + u_b = 1) (hc : c_d + c_s + c_b = 1)
    (hd : u_d + c_d + t_d = 1) (hs : u_s + c_s + t_s = 1) (hb : u_b + c_b + t_b = 1) :
    t_d + t_s + t_b = 1 ∧
    (u_d + u_s + u_b) + (c_d + c_s + c_b) = 3 - (t_d + t_s + t_b) := by
  have ht : t_d + t_s + t_b = 1 := by
    calc t_d + t_s + t_b
        = (u_d + c_d + t_d) + (u_s + c_s + t_s) + (u_b + c_b + t_b)
          - (u_d + u_s + u_b) - (c_d + c_s + c_b) := by ring
      _ = 1 + 1 + 1 - 1 - 1 := by rw [hd, hs, hb, hu, hc]
      _ = 1 := by ring
  refine ⟨ht, ?_⟩
  rw [hu, hc, ht]
  ring

end WSumRuleAndRowUnitarity

section OffDiagonalCabibboSymmetries

/-- Exact 1st-vs-2nd row symmetric difference & cross-generation off-diagonal
asymmetry identities for any doubly-stochastic (unitary) 3x3 CKM squared-moduli matrix:
1. `u_d - c_s = (c_d - u_s) + (c_b - u_b)`,
2. `u_s - c_d = t_d - u_b`,
3. `c_b - t_s = t_d - u_b`,
4. `u_d - c_s = c_b - t_d`. -/
theorem ckm_off_diagonal_asymmetry_identities {R : Type*} [CommRing R]
    {u_d u_s u_b c_d c_s c_b t_d t_s t_b : R}
    (hu : u_d + u_s + u_b = 1) (hc : c_d + c_s + c_b = 1)
    (hd : u_d + c_d + t_d = 1) (hs : u_s + c_s + t_s = 1) :
    u_d - c_s = (c_d - u_s) + (c_b - u_b) ∧
    u_s - c_d = t_d - u_b ∧
    c_b - t_s = t_d - u_b ∧
    u_d - c_s = c_b - t_d := by
  have h1 : u_d - c_s = (c_d - u_s) + (c_b - u_b) := by
    calc u_d - c_s
        = (u_d + u_s + u_b) - (c_d + c_s + c_b) + (c_d - u_s) + (c_b - u_b) := by ring
      _ = 1 - 1 + (c_d - u_s) + (c_b - u_b) := by rw [hu, hc]
      _ = (c_d - u_s) + (c_b - u_b) := by ring
  have h2 : u_s - c_d = t_d - u_b := by
    calc u_s - c_d
        = (u_d + u_s + u_b) - (u_d + c_d + t_d) + (t_d - u_b) := by ring
      _ = 1 - 1 + (t_d - u_b) := by rw [hu, hd]
      _ = t_d - u_b := by ring
  have h3 : c_b - t_s = t_d - u_b := by
    calc c_b - t_s
        = (c_d + c_s + c_b) - (u_s + c_s + t_s) + (u_s - c_d) := by ring
      _ = 1 - 1 + (t_d - u_b) := by rw [hc, hs, h2]
      _ = t_d - u_b := by ring
  have h4 : u_d - c_s = c_b - t_d := by
    calc u_d - c_s
        = (c_b - u_b) - (u_s - c_d) := by rw [h1]; ring
      _ = (c_b - u_b) - (t_d - u_b) := by rw [h2]
      _ = c_b - t_d := by ring
  exact ⟨h1, h2, h3, h4⟩

/-- Exact strict hierarchy of CKM off-diagonal asymmetries from third-generation
ordering `|V_ub|^2 < |V_td|^2 < |V_cb|^2`:
forces `|V_cd|^2 < |V_us|^2`, `|V_ts|^2 < |V_cb|^2`, and `|V_cs|^2 < |V_ud|^2` strictly. -/
theorem ckm_off_diagonal_strict_ordering {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {u_d u_s u_b c_d c_s c_b t_d t_s t_b : R}
    (hu : u_d + u_s + u_b = 1) (hc : c_d + c_s + c_b = 1)
    (hd : u_d + c_d + t_d = 1) (hs : u_s + c_s + t_s = 1)
    (h1 : u_b < t_d) (h2 : t_d < c_b) :
    c_d < u_s ∧ t_s < c_b ∧ c_s < u_d := by
  have ⟨_, h_us_cd, h_cb_ts, h_ud_cs⟩ :=
    ckm_off_diagonal_asymmetry_identities (t_b := t_b) hu hc hd hs
  refine ⟨by linarith, by linarith, by linarith⟩

/-- Cabibbo-Angle Anomaly (`Delta_CKM > 0`) diagnostic theorem:
if an empirical first-row sum has unitarity deficit `u_d_exp + u_s_exp + u_b_exp = 1 - Delta_CKM`,
then ANY 3-generation unitary matrix (`u_d + u_s + u_b = 1`) must satisfy
`(u_d - u_d_exp) + (u_s - u_s_exp) + (u_b - u_b_exp) = Delta_CKM > 0`. -/
theorem cabibbo_anomaly_unitarity_deficit {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {u_d u_s u_b u_d_exp u_s_exp u_b_exp Delta_CKM : R}
    (hu : u_d + u_s + u_b = 1)
    (hexp : u_d_exp + u_s_exp + u_b_exp = 1 - Delta_CKM)
    (hD : 0 < Delta_CKM) :
    (u_d - u_d_exp) + (u_s - u_s_exp) + (u_b - u_b_exp) = Delta_CKM ∧
    0 < (u_d - u_d_exp) + (u_s - u_s_exp) + (u_b - u_b_exp) := by
  constructor <;> linarith

end OffDiagonalCabibboSymmetries

section DSemileptonicRatio

/-- Semileptonic `D -> pi l nu` vs `D -> K l nu` kinematic endpoint ordering:
since `M_pi < M_K < M_D`, the pion channel has strictly larger recoil window
`q^2_max(D -> K) = (M_D - M_K)^2 < (M_D - M_pi)^2 = q^2_max(D -> pi)`. -/
theorem d_semileptonic_q2max_ordering {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {M_pi M_K M_D : R} (hK : M_pi < M_K) (hD : M_K < M_D) :
    0 < M_D - M_K ∧ M_D - M_K < M_D - M_pi ∧ (M_D - M_K) ^ 2 < (M_D - M_pi) ^ 2 := by
  have h1 : 0 < M_D - M_K := by linarith
  have h2 : M_D - M_K < M_D - M_pi := by linarith
  exact ⟨h1, h2, by nlinarith⟩

/-- Phase-space enhancement of Cabibbo-suppressed `D -> pi l nu` over `D -> K l nu`:
when `Gamma_pi = C * V_cd2 * I_pi` and `Gamma_K = C * V_cs2 * I_K` with
`I_K < I_pi` (larger `D -> pi` form-factor phase space) and `0 < C, V_cd2, V_cs2`,
the ratio `Gamma_pi / Gamma_K` strictly exceeds `|V_cd / V_cs|^2 = tan^2(theta_C)`. -/
theorem d_semileptonic_ratio_exceeds_tan2_cabibbo {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {C V_cd2 V_cs2 I_pi I_K Gamma_pi Gamma_K : R}
    (hC : 0 < C) (hcd : 0 < V_cd2) (hcs : 0 < V_cs2)
    (hI : I_K < I_pi)
    (h_pi : Gamma_pi = C * V_cd2 * I_pi)
    (h_K : Gamma_K = C * V_cs2 * I_K) :
    V_cd2 * Gamma_K < V_cs2 * Gamma_pi := by
  rw [h_pi, h_K]
  have hfac : 0 < C * V_cd2 * V_cs2 := by positivity
  have hdiff : V_cs2 * (C * V_cd2 * I_pi) - V_cd2 * (C * V_cs2 * I_K) =
               (C * V_cd2 * V_cs2) * (I_pi - I_K) := by ring
  have hpos : 0 < (C * V_cd2 * V_cs2) * (I_pi - I_K) := mul_pos hfac (by linarith)
  linarith

/-- Concrete `Int` witness instantiating `q^2_max(D -> K) < q^2_max(D -> pi)`
(`M_pi = 140 < M_K = 494 < M_D = 1870` MeV) and `2 = 1 + 1`. -/
theorem wave22_concrete_witness :
    (1870 - 494 : ℤ) ^ 2 < (1870 - 140) ^ 2 ∧ (1 : ℤ) + 1 = 2 := by
  decide

end DSemileptonicRatio

end QOU.StandardModel.CKMRowUnitarityWTwoAndDSemileptonicBridge
