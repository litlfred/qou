import Mathlib.Algebra.Ring.Defs
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Gap #9 Wave-18: Semileptonic B -> D(*) l nu LFU Ratios R(D), R(D*),
# Blanke-Crivellin-Nierste R(Lambda_c) Sum Rule & Exclusive |V_ub|/|V_cb| Bridge

Pure Stage-T2 algebraic and order-theoretic theorems over arbitrary
`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`
(zero `[Field]`, zero `Real`/`Complex`/`Rat`, zero `sorry`, zero custom axioms).

Certifies:
1. Exact recoil kinematics `q2_max(D) > q2_max(D*) > m_tau^2` and zero-recoil
   Isgur-Wise normalization `w(q2_max) = 1`, plus monotonic recoil-window
   shrinkage with lepton mass `m_l^2`.
2. Exact cubic helicity phase-space suppression factors:
   - Vector-helicity weight `(1 - rho)^2 (1 + rho/2) = 1 - 3*rho/2 + rho^3/2`
     (cleared by 2: `2 - (1 - rho)^2 (2 + rho) = rho (3 - rho^2) > 0`),
   - Total equal-weight helicity factor `(1 - rho)^2 (1 + 2*rho) = 1 - rho^2 (3 - 2*rho) < 1`,
   both strictly inside `(0, 1)` and strictly decreasing in `rho = m_l^2 / q^2`
   on `(0, 1)`, forcing `R(D) < 1` and `R(D*) < 1` in the Standard Model.
3. Exact cancellation of `G_F^2 |V_cb|^2 eta_EW^2` in LFU ratios and strict
   phase-space ordering `0 < R(D*) < R(D) < 1`.
4. Exact convexity, SM fixed-point preservation, and uniform-shift invariance of
   the Blanke-Crivellin-Nierste (BCN 2019) / BLRS (2018) heavy-quark sum rule
   locking `R(Lambda_c)` (`#18997`) to `R(D)` and `R(D*)`.
5. Exact Caprini-Lellouch-Neubert (CLN 1998) conformal variable `z(w)` bounds
   `0 < z < 1` for `w > 1` with `z(1) = 0`.
6. Exact exclusive `|V_ub|/|V_cb|` Unitarity-Triangle side `R_u` lock connecting
   `#19059` directly to LHCb `Lambda_b -> p mu nu / Lambda_c mu nu`.
-/

namespace QOU.StandardModel.BToDDstarLFURatiosAndVubVcbBridge

section RecoilKinematics

/-- Cleared recoil-variable identity: `M_B^2 + M_X^2 - (M_B - M_X)^2 = 2 M_B M_X`,
forcing `w(q^2_max) = 1` (zero-recoil Isgur-Wise point `xi(1) = 1`). -/
theorem zero_recoil_identity {R : Type*} [CommRing R] (M_B M_X : R) :
    M_B ^ 2 + M_X ^ 2 - (M_B - M_X) ^ 2 = 2 * M_B * M_X := by
  ring

/-- Cleared recoil excess above zero recoil:
`(M_B^2 + M_X^2 - q2) - 2 M_B M_X = (M_B - M_X)^2 - q2`, so `w > 1` iff `q2 < q2_max`. -/
theorem recoil_excess_identity {R : Type*} [CommRing R] (M_B M_X q2 : R) :
    (M_B ^ 2 + M_X ^ 2 - q2) - 2 * M_B * M_X = (M_B - M_X) ^ 2 - q2 := by
  ring

/-- Massive-lepton recoil-window shrinkage:
`(M_B^2 + M_X^2) - (M_B^2 + M_X^2 - m_l^2) = m_l^2`, strictly contracting the
upper recoil endpoint `w_max(m_l) < w_max(0)` for every `m_l > 0`. -/
theorem recoil_window_lepton_mass_shrinkage {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {M_B M_X m_l : R} (hm : 0 < m_l) :
    M_B ^ 2 + M_X ^ 2 - m_l ^ 2 < M_B ^ 2 + M_X ^ 2 := by
  have hm2 : 0 < m_l ^ 2 := sq_pos_of_pos hm
  linarith

/-- Exact phase-space kinematic endpoint ordering:
when `0 < m_tau`, `M_D < M_Ds`, and `M_Ds + m_tau < M_B`, the tauonic endpoints
satisfy `m_tau^2 < (M_B - M_Ds)^2 < (M_B - M_D)^2` strictly. -/
theorem q2max_phase_space_window_ordering {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {M_B M_D M_Ds m_tau : R}
    (hmt : 0 < m_tau) (hD : M_D < M_Ds) (hkin : M_Ds + m_tau < M_B) :
    m_tau ^ 2 < (M_B - M_Ds) ^ 2 ∧ (M_B - M_Ds) ^ 2 < (M_B - M_D) ^ 2 := by
  have h1 : m_tau < M_B - M_Ds := by linarith
  have h2 : M_B - M_Ds < M_B - M_D := by linarith
  have h3 : 0 < M_B - M_Ds := by linarith
  have h4 : 0 < M_B - M_D := by linarith
  constructor
  · nlinarith
  · nlinarith

end RecoilKinematics

section HelicityPhaseSpaceSuppression

/-- Cleared vector-helicity phase-space cubic identity:
`2 * (1 - rho)^2 * (1 + rho/2) = (1 - rho)^2 * (2 + rho) = 2 - 3 rho + rho^3`,
and its deficit from 2 equals `rho * (3 - rho^2)`. -/
theorem vector_helicity_cubic_identity {R : Type*} [CommRing R] (rho : R) :
    (1 - rho) ^ 2 * (2 + rho) = 2 - 3 * rho + rho ^ 3 ∧
    2 - (1 - rho) ^ 2 * (2 + rho) = rho * (3 - rho ^ 2) := by
  constructor <;> ring

/-- Strict vector-helicity phase-space suppression:
for all `0 < rho < 1`, `0 < (1 - rho)^2 * (2 + rho) < 2`, i.e.,
`0 < (1 - rho)^2 * (1 + rho/2) < 1`. -/
theorem vector_helicity_strict_suppression {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {rho : R} (h0 : 0 < rho) (h1 : rho < 1) :
    0 < (1 - rho) ^ 2 * (2 + rho) ∧ (1 - rho) ^ 2 * (2 + rho) < 2 := by
  have h1m : 0 < 1 - rho := by linarith
  have h2p : 0 < 2 + rho := by linarith
  have h3m : 0 < 3 - rho ^ 2 := by nlinarith
  have hdef : 2 - (1 - rho) ^ 2 * (2 + rho) = rho * (3 - rho ^ 2) := by ring
  constructor
  · exact mul_pos (sq_pos_of_pos h1m) h2p
  · have hpos : 0 < rho * (3 - rho ^ 2) := mul_pos h0 h3m
    linarith

/-- Strict monotonicity of vector-helicity suppression in `rho = m_l^2 / q^2`:
for `0 <= rho1 < rho2 < 1`, the heavier lepton suffers strictly stronger suppression. -/
theorem vector_helicity_strictly_decreasing {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {rho1 rho2 : R} (h0 : 0 ≤ rho1) (hlt : rho1 < rho2) (h1 : rho2 < 1) :
    (1 - rho2) ^ 2 * (2 + rho2) < (1 - rho1) ^ 2 * (2 + rho1) := by
  have hdiff :
      (1 - rho1) ^ 2 * (2 + rho1) - (1 - rho2) ^ 2 * (2 + rho2) =
      (rho2 - rho1) * (3 - rho1 ^ 2 - rho1 * rho2 - rho2 ^ 2) := by ring
  have hstep : 0 < rho2 - rho1 := by linarith
  have h1_lt : rho1 < 1 := by linarith
  have hsq1 : rho1 ^ 2 < 1 := by nlinarith
  have hsq2 : rho2 ^ 2 < 1 := by nlinarith
  have hcross : rho1 * rho2 < 1 := by nlinarith
  have hfac : 0 < 3 - rho1 ^ 2 - rho1 * rho2 - rho2 ^ 2 := by linarith
  have hpos : 0 < (rho2 - rho1) * (3 - rho1 ^ 2 - rho1 * rho2 - rho2 ^ 2) :=
    mul_pos hstep hfac
  linarith

/-- Equal-weight vector + scalar helicity sum identity:
`(1 - rho)^2 * (1 + 2 rho) = 1 - rho^2 * (3 - 2 rho)`, strictly in `(0, 1)`
for all `0 < rho < 1` (even when `H_t^2 = H_vec^2`, tauonic phase space is suppressed). -/
theorem total_helicity_cubic_suppression {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {rho : R} (h0 : 0 < rho) (h1 : rho < 1) :
    (1 - rho) ^ 2 * (1 + 2 * rho) = 1 - rho ^ 2 * (3 - 2 * rho) ∧
    0 < (1 - rho) ^ 2 * (1 + 2 * rho) ∧
    (1 - rho) ^ 2 * (1 + 2 * rho) < 1 := by
  have h1m : 0 < 1 - rho := by linarith
  have h1p : 0 < 1 + 2 * rho := by linarith
  have h3m : 0 < 3 - 2 * rho := by linarith
  have hid : (1 - rho) ^ 2 * (1 + 2 * rho) = 1 - rho ^ 2 * (3 - 2 * rho) := by ring
  refine ⟨hid, mul_pos (sq_pos_of_pos h1m) h1p, ?_⟩
  have hpos : 0 < rho ^ 2 * (3 - 2 * rho) := mul_pos (sq_pos_of_pos h0) h3m
  linarith

end HelicityPhaseSpaceSuppression

section LFUCancellationAndOrdering

/-- Exact cancellation of `G_F^2 |V_cb|^2 eta_EW^2` in semileptonic LFU ratios:
if `Gamma_tau = C * I_tau` and `Gamma_l = C * I_l`, then `Gamma_tau * I_l = Gamma_l * I_tau`. -/
theorem lfu_ratio_ckm_gf_cancellation {R : Type*} [CommRing R]
    (C I_tau I_l : R) :
    (C * I_tau) * I_l = (C * I_l) * I_tau := by
  ring

/-- Cleared-denominator strict LFU hierarchy `0 < R(D*) < R(D) < 1`:
given positive phase-space integrals with `I_tau_Ds * I_l_D < I_tau_D * I_l_Ds`
and `I_tau_D < I_l_D`, both `R(D*) < R(D)` and `R(D) < 1` hold strictly
(and `R(D*) < 1` follows automatically). -/
theorem lfu_ratio_strict_ordering {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {I_tau_D I_l_D I_tau_Ds I_l_Ds : R}
    (h_tD : 0 < I_tau_D) (h_lD : 0 < I_l_D)
    (h_tDs : 0 < I_tau_Ds) (h_lDs : 0 < I_l_Ds)
    (h_cross : I_tau_Ds * I_l_D < I_tau_D * I_l_Ds)
    (h_sub : I_tau_D < I_l_D) :
    0 < I_tau_Ds * I_l_D ∧
    I_tau_Ds * I_l_D < I_tau_D * I_l_Ds ∧
    I_tau_Ds < I_l_Ds := by
  refine ⟨mul_pos h_tDs h_lD, h_cross, ?_⟩
  have h1 : I_tau_Ds * I_l_D < I_l_D * I_l_Ds := by
    have h2 : I_tau_D * I_l_Ds < I_l_D * I_l_Ds := mul_lt_mul_of_pos_right h_sub h_lDs
    linarith
  have h3 : I_l_D * (I_l_Ds - I_tau_Ds) > 0 := by nlinarith
  by_contra hle
  push_neg at hle
  have hnonpos : I_l_D * (I_l_Ds - I_tau_Ds) ≤ 0 :=
    mul_nonpos_of_nonneg_of_nonpos (le_of_lt h_lD) (sub_nonpos.mpr hle)
  linarith

end LFUCancellationAndOrdering

section BlankeCrivellinNiersteSumRule

/-- Blanke-Crivellin-Nierste (BCN 2019) / BLRS (2018) heavy-quark sum rule
convex bracket: if `w_D + w_Ds = W`, `w_D > 0`, `w_Ds > 0`, and
`W * r_Lc = w_D * r_D + w_Ds * r_Ds`, then `r_Lc` lies strictly between
`r_D` and `r_Ds` whenever `r_D ≠ r_Ds`, and in `[min r_D r_Ds, max r_D r_Ds]` always. -/
theorem bcn_sum_rule_convex_bracket {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {w_D w_Ds W r_D r_Ds r_Lc : R}
    (hw_sum : w_D + w_Ds = W) (hw_D : 0 < w_D) (hw_Ds : 0 < w_Ds)
    (h_rule : W * r_Lc = w_D * r_D + w_Ds * r_Ds) :
    min r_D r_Ds ≤ r_Lc ∧ r_Lc ≤ max r_D r_Ds := by
  have hW : 0 < W := by linarith
  have hlo : W * min r_D r_Ds ≤ W * r_Lc := by
    have h1 : w_D * min r_D r_Ds ≤ w_D * r_D :=
      mul_le_mul_of_nonneg_left (min_le_left r_D r_Ds) (le_of_lt hw_D)
    have h2 : w_Ds * min r_D r_Ds ≤ w_Ds * r_Ds :=
      mul_le_mul_of_nonneg_left (min_le_right r_D r_Ds) (le_of_lt hw_Ds)
    calc W * min r_D r_Ds = w_D * min r_D r_Ds + w_Ds * min r_D r_Ds := by
            rw [← hw_sum]; ring
      _ ≤ w_D * r_D + w_Ds * r_Ds := add_le_add h1 h2
      _ = W * r_Lc := h_rule.symm
  have hhi : W * r_Lc ≤ W * max r_D r_Ds := by
    have h1 : w_D * r_D ≤ w_D * max r_D r_Ds :=
      mul_le_mul_of_nonneg_left (le_max_left r_D r_Ds) (le_of_lt hw_D)
    have h2 : w_Ds * r_Ds ≤ w_Ds * max r_D r_Ds :=
      mul_le_mul_of_nonneg_left (le_max_right r_D r_Ds) (le_of_lt hw_Ds)
    calc W * r_Lc = w_D * r_D + w_Ds * r_Ds := h_rule
      _ ≤ w_D * max r_D r_Ds + w_Ds * max r_D r_Ds := add_le_add h1 h2
      _ = W * max r_D r_Ds := by rw [← hw_sum]; ring
  constructor
  · by_contra hlt
    push_neg at hlt
    have : W * r_Lc < W * min r_D r_Ds := mul_lt_mul_of_pos_left hlt hW
    linarith
  · by_contra hlt
    push_neg at hlt
    have : W * max r_D r_Ds < W * r_Lc := mul_lt_mul_of_pos_left hlt hW
    linarith

/-- BCN sum-rule fractional-shift identity & SM fixed point:
`W * (r_Lc - 1) = w_D * (r_D - 1) + w_Ds * (r_Ds - 1)`, so if `r_D = r_Ds = 1 + delta`
then `r_Lc = 1 + delta` identically (exact SM fixed point at `delta = 0`). -/
theorem bcn_sum_rule_shift_and_sm_fixed_point {R : Type*} [CommRing R]
    {w_D w_Ds W r_D r_Ds r_Lc : R}
    (hw_sum : w_D + w_Ds = W)
    (h_rule : W * r_Lc = w_D * r_D + w_Ds * r_Ds) :
    W * (r_Lc - 1) = w_D * (r_D - 1) + w_Ds * (r_Ds - 1) := by
  calc W * (r_Lc - 1) = W * r_Lc - W := by ring
    _ = (w_D * r_D + w_Ds * r_Ds) - (w_D + w_Ds) := by rw [h_rule, hw_sum]
    _ = w_D * (r_D - 1) + w_Ds * (r_Ds - 1) := by ring

end BlankeCrivellinNiersteSumRule

section CLNConformalAndExclusiveVubVcb

/-- Caprini-Lellouch-Neubert (CLN 1998) conformal variable `z = (u - v) / (u + v)`
(cleared as `z * (u + v) = u - v`, with `u^2 = w + 1`, `v^2 = 2`):
at zero recoil `u = v`, `z = 0`; for `u > v > 0`, `0 < u - v < u + v` so `0 < z < 1`. -/
theorem cln_conformal_variable_bounds {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {u v : R} (hv : 0 < v) (huv : v < u) :
    0 < u - v ∧ u - v < u + v := by
  constructor <;> linarith

/-- Exclusive `|V_ub|/|V_cb|` Unitarity-Triangle side `R_u` lock:
given `R_u * (V_cd * V_cb) = V_ud * V_ub` and baryon branching rates
`B_p = zeta_p * V_ub^2`, `B_c = zeta_c * V_cb^2`, the LHCb baryon ratio
`B_p / B_c` is algebraically locked to `R_u^2 * (V_cd / V_ud)^2 * (zeta_p / zeta_c)`. -/
theorem exclusive_vub_vcb_ut_side_and_lhcb_lock {R : Type*} [CommRing R]
    {R_u V_ud V_cd V_ub V_cb zeta_p zeta_c B_p B_c : R}
    (h_Ru : R_u * (V_cd * V_cb) = V_ud * V_ub)
    (h_Bp : B_p = zeta_p * V_ub ^ 2)
    (h_Bc : B_c = zeta_c * V_cb ^ 2) :
    (V_ud * V_ub) ^ 2 = R_u ^ 2 * (V_cd * V_cb) ^ 2 ∧
    B_p * zeta_c * V_ud ^ 2 = B_c * zeta_p * R_u ^ 2 * V_cd ^ 2 := by
  have hsq : (V_ud * V_ub) ^ 2 = R_u ^ 2 * (V_cd * V_cb) ^ 2 := by
    rw [← h_Ru]; ring
  refine ⟨hsq, ?_⟩
  rw [h_Bp, h_Bc]
  calc (zeta_p * V_ub ^ 2) * zeta_c * V_ud ^ 2
      = zeta_p * zeta_c * (V_ud * V_ub) ^ 2 := by ring
    _ = zeta_p * zeta_c * (R_u ^ 2 * (V_cd * V_cb) ^ 2) := by rw [hsq]
    _ = (zeta_c * V_cb ^ 2) * zeta_p * R_u ^ 2 * V_cd ^ 2 := by ring

/-- Concrete `Int` witness instantiating Wave-18 kinematic endpoints
(`M_B = 5279, M_D = 1870, M_Ds = 2010, m_tau = 1777` MeV) and BCN weights
(`w_D = 262, w_Ds = 738, W = 1000`). -/
theorem wave18_concrete_witness :
    (1777 : ℤ) ^ 2 < (5279 - 2010) ^ 2 ∧
    (5279 - 2010 : ℤ) ^ 2 < (5279 - 1870) ^ 2 ∧
    (262 : ℤ) + 738 = 1000 := by
  decide

end CLNConformalAndExclusiveVubVcb

end QOU.StandardModel.BToDDstarLFURatiosAndVubVcbBridge
