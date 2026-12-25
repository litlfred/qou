import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# Top-Quark Total Width, Goldstone-Equivalence Enhancement & No-Toponium Theorem Bridge

Pure Stage-T2 (`[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, zero `[Field]`,
zero `ℝ/ℂ/ℚ`, zero `Classical`, zero `sorry`, zero custom axioms) algebraic certifications
for top-quark weak decay `t -> b W^+`:

1. **Goldstone-Equivalence Phase-Space Decomposition & Ceiling:**
   For dimensionless squared mass ratio `x = M_W^2 / m_t^2`:
   - `P(x) = (1 - x)^2 * (1 + 2 * x) = (1 - x)^2 + (1 - x)^2 * (2 * x)` (exact split into
     longitudinal Goldstone mode `W_L` and transverse left-handed mode `W_-`),
   - Exact ceiling identity `1 - P(x) = x^2 * (3 - 2 * x)`, forcing `0 < P(x) < 1` for
     `0 < x < 1`,
   - Exact zero-calculus strict monotonicity `0 < x1 < x2 < 1 -> P(x2) < P(x1)` via
     explicit positive decomposition `3(x1+x2) - 2(x1^2+x1*x2+x2^2) = 2*x1*(1-x1) +
     2*x2*(1-x2) + x1*(1-x2) + x2*(1-x1) > 0`,
   - Exact longitudinal Goldstone-equivalence dominance: `F_L < F_0 <-> 2 * M_W^2 < m_t^2`
     and `1 < 2 * F_0 <-> 2 * M_W^2 < m_t^2` (`F_0 > 1/2 > F_L`),
   - Cleared equivalence between `v_weak` and `G_F` Born widths, cubic `m_t^3 / v^2`
     Goldstone ceiling suppression, and finite-`m_b` Kallen phase-space suppression.

2. **Third-Row CKM Completeness & Top-to-Bottom Branching Lock:**
   - Given `|V_td|^2 + |V_ts|^2 + |V_tb|^2 = 1`, `R_b^top = |V_tb|^2 = 1 - |V_td|^2 - |V_ts|^2`,
   - Strict `99.8%` floor: `500 * (|V_td|^2 + |V_ts|^2) < 1 -> 499 < 500 * |V_tb|^2`,
   - CKM-invariant total massless-down-quark top width `Gamma_d + Gamma_s + Gamma_b = Gamma_tot`.

3. **Exact NLO QCD Suppression Sign Theorem:**
   - Asymptotic Jezabek-Kuhn coefficient `2*pi^2/3 - 5/2 = (4*pi^2 - 15)/6 > 0` proved
     purely from `3 < pi -> 15 < 4 * pi^2`,
   - NLO QCD strictly suppresses `Gamma_t` below Born (`Gamma_NLO < Gamma_0`),
   - Finite-`M_W` softening sandwich `Gamma_NLO_asym < Gamma_NLO_finite < Gamma_0` when
     `0 < f_finite < f_asym`.

4. **Exact No-Toponium Hadronization Inequality & Fadin-Khoze Washout:**
   - `Lambda_QCD < Gamma_t <-> tau_t < tau_had` (and arbitrary amplification `K * Lambda_QCD
     < Gamma_t <-> K * tau_t < tau_had`, certifying `Gamma_t > 5 * Lambda_QCD`),
   - Fadin-Khoze `t-tbar` Coulombic `2S-1S` splitting washout `Delta_E_21 < 2 * Gamma_t`
     iff `3 * m_t * (C_F * alpha_s)^2 < 32 * Gamma_t`,
   - Concrete integer witness at QOU physical scales (`M_W = 80355 MeV`, `m_t = 172514 MeV`,
     `Gamma_t = 1325 MeV`, `Lambda_QCD = 250 MeV`, `Delta_E_21 = 1440 MeV`).
-/

namespace QOU.StandardModel.TopWidthGoldstoneEquivalenceAndNoToponiumBridge

section PhaseSpaceAndGoldstone

/-- Born massless-bottom top-quark phase-space polynomial `P(x) = (1 - x)^2 * (1 + 2 * x)`
where `x = M_W^2 / m_t^2`. -/
def topPhaseSpace {R : Type*} [CommRing R] (x : R) : R :=
  (1 - x) ^ 2 * (1 + 2 * x)

/-- Longitudinal (`W_L` / Goldstone `phi^+`) phase-space contribution `(1 - x)^2`. -/
def goldstoneLongTerm {R : Type*} [CommRing R] (x : R) : R :=
  (1 - x) ^ 2

/-- Transverse left-handed (`W_-`) phase-space contribution `(1 - x)^2 * (2 * x)`. -/
def transverseLeftTerm {R : Type*} [CommRing R] (x : R) : R :=
  (1 - x) ^ 2 * (2 * x)

/-- Kallen kinematic triangle polynomial `lambda(1, y, z) = (1 - y - z)^2 - 4 * y * z`. -/
def kallenPoly {R : Type*} [CommRing R] (y z : R) : R :=
  (1 - y - z) ^ 2 - 4 * y * z

/-- Exact additive decomposition of `P(x)` into longitudinal Goldstone and transverse modes. -/
theorem top_phase_space_goldstone_split {R : Type*} [CommRing R] (x : R) :
    topPhaseSpace x = goldstoneLongTerm x + transverseLeftTerm x := by
  unfold topPhaseSpace goldstoneLongTerm transverseLeftTerm
  ring

/-- Exact ceiling defect identity `1 - P(x) = x^2 * (3 - 2 * x)`. -/
theorem top_phase_space_ceiling_identity {R : Type*} [CommRing R] (x : R) :
    1 - topPhaseSpace x = x ^ 2 * (3 - 2 * x) := by
  unfold topPhaseSpace
  ring

/-- Exact endpoint normalization: `P(0) = 1` (pure Goldstone limit) and `P(1) = 0` (threshold). -/
theorem top_phase_space_endpoint_values {R : Type*} [CommRing R] :
    topPhaseSpace (0 : R) = 1 ∧ topPhaseSpace (1 : R) = 0 := by
  unfold topPhaseSpace
  constructor <;> ring

/-- Exact strict two-sided bounds `0 < P(x) < 1` on the physical window `0 < x < 1`. -/
theorem top_phase_space_strict_bounds {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {x : R} (hx0 : 0 < x) (hx1 : x < 1) :
    0 < topPhaseSpace x ∧ topPhaseSpace x < 1 := by
  constructor
  · unfold topPhaseSpace
    have h1 : 0 < 1 - x := by linarith
    have h2 : 0 < (1 - x) ^ 2 := by nlinarith
    have h3 : 0 < 1 + 2 * x := by linarith
    exact mul_pos h2 h3
  · have hdef : 1 - topPhaseSpace x = x ^ 2 * (3 - 2 * x) := top_phase_space_ceiling_identity x
    have hx2 : 0 < x ^ 2 := by nlinarith
    have h32 : 0 < 3 - 2 * x := by linarith
    have hpos : 0 < 1 - topPhaseSpace x := by
      rw [hdef]
      exact mul_pos hx2 h32
    linarith

/-- Exact algebraic difference factorization for `P(x1) - P(x2)` proving zero-calculus
monotonicity on `(0, 1)`. -/
theorem top_phase_space_diff_identity {R : Type*} [CommRing R] (x1 x2 : R) :
    topPhaseSpace x1 - topPhaseSpace x2 =
      (x2 - x1) *
        (2 * x1 * (1 - x1) + 2 * x2 * (1 - x2) + x1 * (1 - x2) + x2 * (1 - x1)) := by
  unfold topPhaseSpace
  ring

/-- `P(x)` is strictly decreasing on `(0, 1)`: heavier `M_W / m_t` strictly suppresses
the dimensionless phase-space factor. -/
theorem top_phase_space_strictly_decreasing {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {x1 x2 : R}
    (hx1 : 0 < x1) (h12 : x1 < x2) (hx2 : x2 < 1) :
    topPhaseSpace x2 < topPhaseSpace x1 := by
  have hd : 0 < x2 - x1 := by linarith
  have h1m1 : 0 < 1 - x1 := by linarith
  have h1m2 : 0 < 1 - x2 := by linarith
  have hx2pos : 0 < x2 := by linarith
  have ht1 : 0 < 2 * x1 * (1 - x1) := by nlinarith
  have ht2 : 0 < 2 * x2 * (1 - x2) := by nlinarith
  have ht3 : 0 < x1 * (1 - x2) := mul_pos hx1 h1m2
  have ht4 : 0 < x2 * (1 - x1) := mul_pos hx2pos h1m1
  have hsum :
      0 < 2 * x1 * (1 - x1) + 2 * x2 * (1 - x2) + x1 * (1 - x2) + x2 * (1 - x1) := by
    linarith
  have hpos : 0 < topPhaseSpace x1 - topPhaseSpace x2 := by
    rw [top_phase_space_diff_identity]
    exact mul_pos hd hsum
  linarith

/-- Cleared-denominator unit-sum law `F_0 + F_L = 1` for Born massless-bottom helicity
fractions `F_0 = 1 / (1 + 2 * x)` and `F_L = 2 * x / (1 + 2 * x)`. -/
theorem helicity_fractions_sum_one_cleared {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {x f0 fL : R}
    (hx : 0 ≤ x)
    (hf0 : f0 * (1 + 2 * x) = 1)
    (hfL : fL * (1 + 2 * x) = 2 * x) :
    f0 + fL = 1 := by
  have hmul : (f0 + fL - 1) * (1 + 2 * x) = 0 := by
    calc
      (f0 + fL - 1) * (1 + 2 * x)
          = f0 * (1 + 2 * x) + fL * (1 + 2 * x) - (1 + 2 * x) := by ring
      _ = 1 + 2 * x - (1 + 2 * x) := by rw [hf0, hfL]
      _ = 0 := by ring
  have hden : 0 < 1 + 2 * x := by linarith
  have hne : 1 + 2 * x ≠ 0 := ne_of_gt hden
  have hz : f0 + fL - 1 = 0 := (mul_eq_zero.mp hmul).resolve_right hne
  linarith

/-- Exact Goldstone-equivalence longitudinal dominance equivalence:
`F_L < F_0 <-> 2 * M_W^2 < m_t^2` and `1 < 2 * F_0 <-> 2 * M_W^2 < m_t^2`. -/
theorem goldstone_dominance_iff_threshold {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {m_t M_W f0 fL : R}
    (hmt : 0 < m_t) (hMW : 0 < M_W)
    (hf0 : f0 * (m_t ^ 2 + 2 * M_W ^ 2) = m_t ^ 2)
    (hfL : fL * (m_t ^ 2 + 2 * M_W ^ 2) = 2 * M_W ^ 2) :
    (fL < f0 ↔ 2 * M_W ^ 2 < m_t ^ 2) ∧ (1 < 2 * f0 ↔ 2 * M_W ^ 2 < m_t ^ 2) := by
  have hden : 0 < m_t ^ 2 + 2 * M_W ^ 2 := by nlinarith
  have hdiff1 : (f0 - fL) * (m_t ^ 2 + 2 * M_W ^ 2) = m_t ^ 2 - 2 * M_W ^ 2 := by
    calc
      (f0 - fL) * (m_t ^ 2 + 2 * M_W ^ 2)
          = f0 * (m_t ^ 2 + 2 * M_W ^ 2) - fL * (m_t ^ 2 + 2 * M_W ^ 2) := by ring
      _ = m_t ^ 2 - 2 * M_W ^ 2 := by rw [hf0, hfL]
  have hdiff2 : (2 * f0 - 1) * (m_t ^ 2 + 2 * M_W ^ 2) = m_t ^ 2 - 2 * M_W ^ 2 := by
    calc
      (2 * f0 - 1) * (m_t ^ 2 + 2 * M_W ^ 2)
          = 2 * (f0 * (m_t ^ 2 + 2 * M_W ^ 2)) - (m_t ^ 2 + 2 * M_W ^ 2) := by ring
      _ = 2 * m_t ^ 2 - (m_t ^ 2 + 2 * M_W ^ 2) := by rw [hf0]
      _ = m_t ^ 2 - 2 * M_W ^ 2 := by ring
  constructor
  · constructor
    · intro h
      have hpos : 0 < (f0 - fL) * (m_t ^ 2 + 2 * M_W ^ 2) := mul_pos (by linarith) hden
      rw [hdiff1] at hpos
      linarith
    · intro h
      have hpos : 0 < (f0 - fL) * (m_t ^ 2 + 2 * M_W ^ 2) := by
        rw [hdiff1]
        linarith
      by_contra hle
      have hnonpos : (f0 - fL) * (m_t ^ 2 + 2 * M_W ^ 2) ≤ 0 :=
        mul_nonpos_of_nonpos_of_nonneg (by linarith) (le_of_lt hden)
      linarith
  · constructor
    · intro h
      have hpos : 0 < (2 * f0 - 1) * (m_t ^ 2 + 2 * M_W ^ 2) := mul_pos (by linarith) hden
      rw [hdiff2] at hpos
      linarith
    · intro h
      have hpos : 0 < (2 * f0 - 1) * (m_t ^ 2 + 2 * M_W ^ 2) := by
        rw [hdiff2]
        linarith
      by_contra hle
      have hnonpos : (2 * f0 - 1) * (m_t ^ 2 + 2 * M_W ^ 2) ≤ 0 :=
        mul_nonpos_of_nonpos_of_nonneg (by linarith) (le_of_lt hden)
      linarith

/-- Cleared algebraic equivalence between the electroweak-VEV Born width formula
`16 * pi * v^2 * G_v = m_t^3 * Vtb2 * P` and the Fermi-constant Born width formula
`8 * sqrt2 * pi * G_F_width = G_F * m_t^3 * Vtb2 * P` when `sqrt2^2 = 2` and
`G_F * sqrt2 * v^2 = 1`. -/
theorem born_width_gf_vev_equivalence_cleared {R : Type*} [CommRing R]
    {pi v sqrt2 G_F m_t Vtb2 P Gamma_v Gamma_GF : R}
    (hs2 : sqrt2 ^ 2 = 2)
    (hGF : G_F * sqrt2 * v ^ 2 = 1)
    (hv : 16 * pi * v ^ 2 * Gamma_v = m_t ^ 3 * Vtb2 * P)
    (hgf : 8 * sqrt2 * pi * Gamma_GF = G_F * m_t ^ 3 * Vtb2 * P) :
    16 * pi * v ^ 2 * (Gamma_GF - Gamma_v) = 0 := by
  have h1 : 16 * pi * v ^ 2 * Gamma_GF = m_t ^ 3 * Vtb2 * P := by
    calc
      16 * pi * v ^ 2 * Gamma_GF
          = (sqrt2 ^ 2) * (8 * pi * v ^ 2 * Gamma_GF) := by rw [hs2]; ring
      _ = (sqrt2 * v ^ 2) * (8 * sqrt2 * pi * Gamma_GF) := by ring
      _ = (sqrt2 * v ^ 2) * (G_F * m_t ^ 3 * Vtb2 * P) := by rw [hgf]
      _ = (G_F * sqrt2 * v ^ 2) * (m_t ^ 3 * Vtb2 * P) := by ring
      _ = 1 * (m_t ^ 3 * Vtb2 * P) := by rw [hGF]
      _ = m_t ^ 3 * Vtb2 * P := by ring
  calc
    16 * pi * v ^ 2 * (Gamma_GF - Gamma_v)
        = 16 * pi * v ^ 2 * Gamma_GF - 16 * pi * v ^ 2 * Gamma_v := by ring
    _ = m_t ^ 3 * Vtb2 * P - m_t ^ 3 * Vtb2 * P := by rw [h1, hv]
    _ = 0 := by ring

/-- Exact finite-`M_W` suppression below the pure-Goldstone cubic ceiling `m_t^3 / (16*pi*v^2)`:
`16*pi*v^2 * (Gamma_Goldstone - Gamma_phys) = m_t^3 * Vtb2 * x^2 * (3 - 2*x)`. -/
theorem goldstone_cubic_ceiling_gap_cleared {R : Type*} [CommRing R]
    {pi v m_t Vtb2 x Gamma_phys Gamma_gold : R}
    (hphys : 16 * pi * v ^ 2 * Gamma_phys = m_t ^ 3 * Vtb2 * topPhaseSpace x)
    (hgold : 16 * pi * v ^ 2 * Gamma_gold = m_t ^ 3 * Vtb2) :
    16 * pi * v ^ 2 * (Gamma_gold - Gamma_phys) = m_t ^ 3 * Vtb2 * (x ^ 2 * (3 - 2 * x)) := by
  calc
    16 * pi * v ^ 2 * (Gamma_gold - Gamma_phys)
        = 16 * pi * v ^ 2 * Gamma_gold - 16 * pi * v ^ 2 * Gamma_phys := by ring
    _ = m_t ^ 3 * Vtb2 - m_t ^ 3 * Vtb2 * topPhaseSpace x := by rw [hgold, hphys]
    _ = m_t ^ 3 * Vtb2 * (1 - topPhaseSpace x) := by ring
    _ = m_t ^ 3 * Vtb2 * (x ^ 2 * (3 - 2 * x)) := by rw [top_phase_space_ceiling_identity]

/-- Exact algebraic decomposition of the Kallen polynomial `lambda(1, y, z)` around `z = 0`. -/
theorem kallen_poly_expansion_around_zero {R : Type*} [CommRing R] (y z : R) :
    (1 - y) ^ 2 - kallenPoly y z = z * (2 * (1 + y) - z) := by
  unfold kallenPoly
  ring

/-- Non-zero bottom mass `z = m_b^2 / m_t^2` strictly reduces the Kallen kinematic factor
whenever `0 < z < 2 * (1 + y)`. -/
theorem finite_mb_strictly_reduces_kallen {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {y z : R}
    (hz0 : 0 < z) (hz_ub : z < 2 * (1 + y)) :
    kallenPoly y z < (1 - y) ^ 2 := by
  have hpos : 0 < (1 - y) ^ 2 - kallenPoly y z := by
    rw [kallen_poly_expansion_around_zero]
    exact mul_pos hz0 (by linarith)
  linarith

end PhaseSpaceAndGoldstone

section ThirdRowCKMCompleteness

/-- Exact third-row CKM completeness lock: `|V_td|^2 + |V_ts|^2 + |V_tb|^2 = 1` forces
`R_b^top = |V_tb|^2 = 1 - |V_td|^2 - |V_ts|^2`. -/
theorem ckm_row3_rb_top_identity {R : Type*} [CommRing R]
    {vtd2 vts2 vtb2 R_b : R}
    (hunit : vtd2 + vts2 + vtb2 = 1)
    (hdef : R_b * (vtd2 + vts2 + vtb2) = vtb2) :
    R_b = vtb2 ∧ vtb2 = 1 - vtd2 - vts2 := by
  constructor
  · calc
      R_b = R_b * 1 := by ring
      _ = R_b * (vtd2 + vts2 + vtb2) := by rw [hunit]
      _ = vtb2 := hdef
  · calc
      vtb2 = (vtd2 + vts2 + vtb2) - vtd2 - vts2 := by ring
      _ = 1 - vtd2 - vts2 := by rw [hunit]

/-- Exact `99.8%` floor on `R_b^top = |V_tb|^2`: whenever `|V_td|^2 + |V_ts|^2 < 1 / 500`,
third-row CKM unitarity forces `|V_tb|^2 > 499 / 500 = 0.998`. -/
theorem ckm_row3_rb_strict_floor {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {vtd2 vts2 vtb2 : R}
    (hunit : vtd2 + vts2 + vtb2 = 1)
    (hsmall : 500 * (vtd2 + vts2) < 1) :
    499 < 500 * vtb2 := by
  have hv : vtb2 = 1 - (vtd2 + vts2) := by linarith
  linarith

/-- CKM-independence of total top-quark width in the massless-down-quark limit:
`Gamma_d + Gamma_s + Gamma_b = Gamma_0` identically for ANY unitary third row. -/
theorem ckm_row3_total_width_invariance {R : Type*} [CommRing R]
    {vtd2 vts2 vtb2 G0 Gd Gs Gb : R}
    (hunit : vtd2 + vts2 + vtb2 = 1)
    (hd : Gd = vtd2 * G0)
    (hs : Gs = vts2 * G0)
    (hb : Gb = vtb2 * G0) :
    Gd + Gs + Gb = G0 := by
  calc
    Gd + Gs + Gb = (vtd2 + vts2 + vtb2) * G0 := by rw [hd, hs, hb]; ring
    _ = 1 * G0 := by rw [hunit]
    _ = G0 := by ring

end ThirdRowCKMCompleteness

section NLOQCDSuppressionSign

/-- Exact algebraic positivity of the asymptotic Jezabek-Kuhn NLO QCD coefficient
`2 * pi^2 / 3 - 5 / 2 = (4 * pi^2 - 15) / 6 > 0`, deduced purely from `3 < pi`. -/
theorem jezabek_kuhn_asymptotic_factor_positive {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {pi : R} (hpi : 3 < pi) :
    0 < 4 * pi ^ 2 - 15 := by
  have hpi2 : 9 < pi ^ 2 := by nlinarith
  linarith

/-- Exact sign theorem: NLO QCD radiative corrections (`3*pi*(G_NLO - G_0) = -2*a_s*f_JK*G_0`)
strictly suppress the top-quark width below Born whenever `G_0, a_s, pi, f_JK > 0`. -/
theorem nlo_qcd_strictly_reduces_top_width {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {pi a_s f_JK G0 G_NLO : R}
    (hpi : 0 < pi) (has : 0 < a_s) (hf : 0 < f_JK) (hG0 : 0 < G0)
    (hnlo : 3 * pi * (G_NLO - G0) = -(2 * a_s * f_JK * G0)) :
    G_NLO < G0 := by
  have hrhs : 0 < 2 * a_s * f_JK * G0 := by
    have h1 : 0 < 2 * a_s := by linarith
    exact mul_pos (mul_pos h1 hf) hG0
  have hlhs : 3 * pi * (G0 - G_NLO) = 2 * a_s * f_JK * G0 := by linarith
  have hden : 0 < 3 * pi := by linarith
  by_contra hge
  have hnonpos : 3 * pi * (G0 - G_NLO) ≤ 0 :=
    mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden) (by linarith)
  linarith

/-- Exact finite-`M_W` NLO QCD softening sandwich: whenever `0 < f_finite < f_asym`
(as holds at physical `y = M_W^2 / m_t^2 = 0.217`, where `3.757 < 4.080`), the exact
finite-`M_W` Jezabek-Kuhn width sits strictly between the asymptotic NLO width and Born. -/
theorem nlo_qcd_finite_mw_softening_sandwich {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {pi a_s f_fin f_asym G0 G_fin G_asym : R}
    (hpi : 0 < pi) (has : 0 < a_s) (hG0 : 0 < G0)
    (hfin0 : 0 < f_fin) (hfa : f_fin < f_asym)
    (hdef_fin : 3 * pi * (G_fin - G0) = -(2 * a_s * f_fin * G0))
    (hdef_asym : 3 * pi * (G_asym - G0) = -(2 * a_s * f_asym * G0)) :
    G_asym < G_fin ∧ G_fin < G0 := by
  constructor
  · have hdiff : 3 * pi * (G_fin - G_asym) = 2 * a_s * (f_asym - f_fin) * G0 := by
      calc
        3 * pi * (G_fin - G_asym)
            = 3 * pi * (G_fin - G0) - 3 * pi * (G_asym - G0) := by ring
        _ = -(2 * a_s * f_fin * G0) - (-(2 * a_s * f_asym * G0)) := by rw [hdef_fin, hdef_asym]
        _ = 2 * a_s * (f_asym - f_fin) * G0 := by ring
    have hpos : 0 < 2 * a_s * (f_asym - f_fin) * G0 :=
      mul_pos (mul_pos (by linarith) (by linarith)) hG0
    have hden : 0 < 3 * pi := by linarith
    by_contra hle
    have hnonpos : 3 * pi * (G_fin - G_asym) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden) (by linarith)
    linarith
  · exact nlo_qcd_strictly_reduces_top_width hpi has hfin0 hG0 hdef_fin

end NLOQCDSuppressionSign

section NoToponiumAndFadinKhoze

/-- Exact No-Toponium reciprocal equivalence: given `tau_t * Gamma_t = hbar` and
`tau_had * Lambda_QCD = hbar`, top decay outruns QCD hadronization (`tau_t < tau_had`)
if and only if `Lambda_QCD < Gamma_t`. -/
theorem no_toponium_lifetime_iff_width {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {hbar G_t Lam tau_t tau_had : R}
    (hG : 0 < G_t) (hL : 0 < Lam) (ht : 0 < tau_t) (hhad : 0 < tau_had)
    (htdef : tau_t * G_t = hbar) (hhdef : tau_had * Lam = hbar) :
    Lam < G_t ↔ tau_t < tau_had := by
  have heq : tau_t * G_t = tau_had * Lam := by rw [htdef, hhdef]
  constructor
  · intro hLG
    by_contra hge
    have h1 : tau_had * Lam < tau_had * G_t := mul_lt_mul_of_pos_left hLG hhad
    have h2 : tau_had * G_t ≤ tau_t * G_t := mul_le_mul_of_nonneg_right (by linarith) (le_of_lt hG)
    linarith
  · intro hth
    by_contra hge
    have h1 : tau_t * Lam < tau_had * Lam := mul_lt_mul_of_pos_right hth hL
    have h2 : tau_t * G_t ≤ tau_t * Lam := mul_le_mul_of_nonneg_left (by linarith) (le_of_lt ht)
    linarith

/-- Generalized scale-separation No-Toponium theorem: for any amplification factor `K > 0`
(e.g. `K = 5`), `K * Lambda_QCD < Gamma_t <-> K * tau_t < tau_had`. -/
theorem no_toponium_factor_k_separation {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {hbar G_t Lam tau_t tau_had K : R}
    (hG : 0 < G_t) (hL : 0 < Lam) (ht : 0 < tau_t) (hhad : 0 < tau_had) (hK : 0 < K)
    (htdef : tau_t * G_t = hbar) (hhdef : tau_had * Lam = hbar) :
    K * Lam < G_t ↔ K * tau_t < tau_had := by
  have heq : tau_t * G_t = tau_had * Lam := by rw [htdef, hhdef]
  constructor
  · intro hKLG
    by_contra hge
    have h1 : tau_had * (K * Lam) < tau_had * G_t := mul_lt_mul_of_pos_left hKLG hhad
    have h2 : tau_had * G_t ≤ (K * tau_t) * G_t :=
      mul_le_mul_of_nonneg_right (by linarith) (le_of_lt hG)
    have h3 : (K * tau_t) * G_t = tau_had * (K * Lam) := by
      calc
        (K * tau_t) * G_t = K * (tau_t * G_t) := by ring
        _ = K * (tau_had * Lam) := by rw [heq]
        _ = tau_had * (K * Lam) := by ring
    linarith
  · intro hKth
    by_contra hge
    have h1 : (K * tau_t) * Lam < tau_had * Lam := mul_lt_mul_of_pos_right hKth hL
    have h2 : tau_t * G_t ≤ tau_t * (K * Lam) :=
      mul_le_mul_of_nonneg_left (by linarith) (le_of_lt ht)
    have h3 : (K * tau_t) * Lam = tau_t * (K * Lam) := by ring
    have h4 : 0 < K * Lam := mul_pos hK hL
    linarith

/-- Fadin-Khoze `t-tbar` Coulombic `2S-1S` binding-level washout equivalence:
given `16 * Delta_E_21 = 3 * m_t * (C_F * alpha_s)^2` (from `E_n = -m_t * (C_F*alpha_s)^2 / (4*n^2)`
so `E_2 - E_1 = (3/16) * m_t * (C_F*alpha_s)^2`), discrete toponium resonances wash out
(`Delta_E_21 < 2 * Gamma_t`) iff `3 * m_t * (C_F * alpha_s)^2 < 32 * Gamma_t`. -/
theorem fadin_khoze_toponium_washout_iff {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {m_t CF a_s dE21 G_t : R}
    (hdE : 16 * dE21 = 3 * m_t * (CF * a_s) ^ 2) :
    dE21 < 2 * G_t ↔ 3 * m_t * (CF * a_s) ^ 2 < 32 * G_t := by
  constructor
  · intro h
    linarith
  · intro h
    linarith

/-- Concrete integer witness at QOU zero-fit physical scales (`M_W = 80355 MeV`,
`m_t = 172514 MeV`, `Gamma_t = 1325 MeV`, `Lambda_QCD = 250 MeV`, `Delta_E_21 = 1440 MeV`):
proves simultaneously Goldstone longitudinal dominance (`2*M_W^2 < m_t^2`), `> 5x`
No-Toponium hadronization separation (`5*Lambda_QCD < Gamma_t`), and Fadin-Khoze
`2S-1S` toponium washout (`Delta_E_21 < 2*Gamma_t`). -/
theorem concrete_top_goldstone_and_no_toponium_int_witness :
    2 * (80355 : ℤ) ^ 2 < (172514 : ℤ) ^ 2 ∧
    5 * (250 : ℤ) < (1325 : ℤ) ∧
    (1440 : ℤ) < 2 * (1325 : ℤ) := by
  norm_num

end NoToponiumAndFadinKhoze

end QOU.StandardModel.TopWidthGoldstoneEquivalenceAndNoToponiumBridge
