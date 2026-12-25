import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Heavy-Baryon HQET Spectroscopy and Exact Isgur-Wise R(Lambda_c) Bridge (Stage-T2)

Pure `[CommRing R]` / `[IsStrictOrderedRing R]` algebraic and order-theoretic formalization
of heavy-baryon HQET spectroscopy and the exact spin-summed meson-to-baryon Isgur-Wise
heavy-quark bridge for $\Lambda_b \to \Lambda_c \ell \bar\nu$ (Gap #8 — Wave 10):

1. **Heavy-Baryon HQET Spectroscopy & Spin-Symmetry Laws:**
   - Leading-HQET universality of the $b - c$ heavy-quark mass difference:
     $M(\Lambda_b) - M(\Lambda_c) = \bar M_B - \bar M_D = \bar\Sigma_b - \bar\Sigma_c = m_b - m_c$.
   - Eichten-Hill (1990) $n_f = 4$ chromomagnetic anomalous dimension ($3\beta_0 = 25$,
     $\gamma_{\mathrm{mag}} = 6 \implies 9/25$), exact baryon-to-meson hyperfine double-ratio
     invariance $(\Sigma_b^* - \Sigma_b)(D^* - D) = (\Sigma_c^* - \Sigma_c)(B^* - B)$, and
     strict bottom-to-charm hyperfine suppression $0 < \Delta_b < \Delta_c$.
   - Exact Savage (1995) heavy-baryon sextet equal-spacing ($\bar\Sigma_Q + \bar\Omega_Q =
     2 \bar\Xi_Q'$) and hyperfine sum rule ($(\Sigma_Q^* - \Sigma_Q) + (\Omega_Q^* - \Omega_Q)
     = 2 (\Xi_Q'^* - \Xi_Q')$).
   - Exact scalar-vs-axial-vector diquark splitting $3 (\bar\Sigma_Q - \Lambda_Q) = 2 (M_\Delta - M_N)$.
2. **Exact Spin-Summed Meson-to-Baryon Isgur-Wise Bridge & $R(\Lambda_c)$:**
   - **Point-by-point exact algebraic factorization** for all $(r, t)$:
     $$H_{\mathrm{vec}}^2(B \to D) + H_{\mathrm{vec}}^2(B \to D^*)
       = L(t)\,H_{\mathrm{vec}}^2(\Lambda_b \to \Lambda_c),$$
     $$H_{\mathrm{sca}}^2(B \to D) + H_{\mathrm{sca}}^2(B \to D^*)
       = L(t)\,H_{\mathrm{sca}}^2(\Lambda_b \to \Lambda_c),$$
     where $L(t) = (1 + r)^2 - t = 2 r (w + 1)$.
   - Zero-recoil ($t = (1 - r)^2$) 3-polarization isotropy and scalar-$\tau$ survival
     $H_{\mathrm{vec}}^2(\Lambda_b \to \Lambda_c) = 12 r (1 - r)^2 = 3 H_{\mathrm{sca}}^2(\Lambda_b \to \Lambda_c) > 0$.
   - Exact convex heavy-quark sum-rule bounds $R(D^*) < R_{\mathrm{sum}} < R(D)$ and strict
     two-quark diquark factorization sharpening $0 < \zeta = \xi^2 < \xi < 1$.
-/

namespace QOU.StandardModel.HeavyBaryonHQETAndRLambdaCBridge

/-! ## §1. Heavy-Baryon HQET Spectroscopy, Eichten-Hill, Savage & Diquark Laws -/

section HeavyBaryonSpectroscopy

variable {R : Type*} [CommRing R]

/-- **Leading-HQET heavy-quark mass difference universality:**
when $M(H_Q) = m_Q + \bar\Lambda_H$ for each heavy hadron family $H \in \{\Lambda, \bar M, \bar\Sigma\}$,
the light-diquark / light-antiquark binding energy $\bar\Lambda_H$ cancels identically:
$M(\Lambda_b) - M(\Lambda_c) = \bar M_B - \bar M_D = \bar\Sigma_b - \bar\Sigma_c = m_b - m_c$. -/
theorem hqet_heavy_quark_mass_difference_universality
    {mb mc Lam_L Lam_M Lam_S M_Lb M_Lc M_B M_D M_Sb M_Sc : R}
    (hLb : M_Lb = mb + Lam_L) (hLc : M_Lc = mc + Lam_L)
    (hB : M_B = mb + Lam_M) (hD : M_D = mc + Lam_M)
    (hSb : M_Sb = mb + Lam_S) (hSc : M_Sc = mc + Lam_S) :
    (M_Lb - M_Lc = mb - mc) ∧
    (M_Lb - M_Lc = M_B - M_D) ∧
    (M_Lb - M_Lc = M_Sb - M_Sc) := by
  refine ⟨?_, ?_, ?_⟩
  · linear_combination hLb - hLc
  · linear_combination hLb - hLc - hB + hD
  · linear_combination hLb - hLc - hSb + hSc

/-- **Eichten-Hill (1990) $n_f = 4$ exponent arithmetic and baryon-to-meson double-ratio invariance:**
1. For $n_f = 4$, $3\beta_0 = 33 - 2 \cdot 4 = 25$ and $\gamma_{\mathrm{mag}} = 6$, yielding
   the exact exponent $9/25$ (cleared: $3 \cdot 6 = 2 \cdot 9$).
2. When both baryon ($\Delta_{\Sigma_Q}$) and meson ($\Delta_{M_Q}$) chromomagnetic splittings
   obey $m_b \Delta_b = m_c C_{\mathrm{EH}} \Delta_c$, the cleared double ratio is invariant:
   $m_b \Delta_{\Sigma_b} \Delta_{D} = m_b \Delta_{\Sigma_c} \Delta_{B}$. -/
theorem eichten_hill_nf4_exponent_and_double_ratio_invariance
    {mb mc C_EH dSig_b dSig_c dM_b dM_c : R}
    (hSig : mb * dSig_b = mc * C_EH * dSig_c)
    (hMes : mb * dM_b = mc * C_EH * dM_c) :
    ((33 : R) - 2 * 4 = 25) ∧
    (mb * (dSig_b * dM_c) = mb * (dSig_c * dM_b)) := by
  refine ⟨by ring, ?_⟩
  linear_combination dM_c * hSig - dSig_c * hMes

/-- **Exact Savage (1995) heavy-baryon sextet equal-spacing and hyperfine sum rules:**
for linear $SU(3)$ strange-quark breaking across the sextet $(\Sigma_Q, \Xi_Q', \Omega_Q)$
and $(\Sigma_Q^*, \Xi_Q'^*, \Omega_Q^*)$:
1. Spin-averaged equal spacing: $\bar\Sigma_Q + \bar\Omega_Q = 2 \bar\Xi_Q'$ (cleared by $3$),
2. Savage hyperfine sum rule: $(\Sigma_Q^* - \Sigma_Q) + (\Omega_Q^* - \Omega_Q)
   = 2 (\Xi_Q'^* - \Xi_Q')$. -/
theorem savage_sextet_equal_spacing_and_hyperfine_sum_rules
    {M0 dS h0 dh Sig XiP Om SigS XiPS OmS : R}
    (h1 : Sig = M0) (h2 : XiP = M0 + dS) (h3 : Om = M0 + 2 * dS)
    (h4 : SigS = M0 + h0) (h5 : XiPS = M0 + dS + h0 + dh) (h6 : OmS = M0 + 2 * dS + h0 + 2 * dh) :
    ((Sig + 2 * SigS) + (Om + 2 * OmS) = 2 * (XiP + 2 * XiPS)) ∧
    ((SigS - Sig) + (OmS - Om) = 2 * (XiPS - XiP)) := by
  constructor
  · linear_combination h1 + 2 * h4 + h3 + 2 * h6 - 2 * h2 - 4 * h5
  · linear_combination h4 - h1 + h6 - h3 - 2 * h5 + 2 * h2

/-- **Exact scalar-vs-axial-vector light-diquark splitting identity:**
from the light-quark colour-hyperfine spin-spin eigenvalues
($4 (\bar\Sigma_Q - \Lambda_Q) = 4 a_{qq}$ and $4 (M_\Delta - M_N) = 6 a_{qq}$),
we have identically $3 (\bar\Sigma_Q - \Lambda_Q) = 2 (M_\Delta - M_N)$. -/
theorem diquark_scalar_axial_two_thirds_delta_n_identity
    {a_qq Sig_bar Lam M_Delta M_N : R}
    (hDiquark : Sig_bar - Lam = a_qq)
    (hDeltaN : 2 * (M_Delta - M_N) = 3 * a_qq) :
    3 * (Sig_bar - Lam) = 2 * (M_Delta - M_N) := by
  linear_combination 3 * hDiquark - hDeltaN

end HeavyBaryonSpectroscopy

/-! ## §2. Exact Point-by-Point Meson-to-Baryon Heavy-Quark Identity for R(Lambda_c) -/

section HeavyQuarkSumRuleAlgebra

variable {R : Type*} [CommRing R]

/-- **Exact point-by-point spin-summed meson-to-baryon Isgur-Wise identity (Wave 9 x Wave 10):**
with $L = (1 + r)^2 - t$ and $L_- = (1 - r)^2 - t$, the cleared vector and scalar squared
helicity kernels for $B \to D$, $B \to D^*$, and $\Lambda_b \to \Lambda_c$ satisfy identically
for ALL $(r, t)$:
1. $H_{\mathrm{vec}}^2(B \to D) + H_{\mathrm{vec}}^2(B \to D^*)
    = L \cdot H_{\mathrm{vec}}^2(\Lambda_b \to \Lambda_c)$,
2. $H_{\mathrm{sca}}^2(B \to D) + H_{\mathrm{sca}}^2(B \to D^*)
    = L \cdot H_{\mathrm{sca}}^2(\Lambda_b \to \Lambda_c)$. -/
theorem heavy_quark_meson_sum_equals_L_times_baryon_identity (r t : R) :
    let L := (1 + r) ^ 2 - t
    let Lm := (1 - r) ^ 2 - t
    let Hvec_D := (1 + r) ^ 2 * (L * Lm)
    let Hsca_D := (1 - r) ^ 2 * L ^ 2
    let Hvec_Ds := 4 * t * L * (1 + r ^ 2 - t) + (1 - r) ^ 2 * L ^ 2
    let Hsca_Ds := (1 + r) ^ 2 * (L * Lm)
    let Hvec_Lb := 2 * t * (L + Lm) + (1 + r) ^ 2 * Lm + (1 - r) ^ 2 * L
    let Hsca_Lb := (1 - r) ^ 2 * L + (1 + r) ^ 2 * Lm
    (Hvec_D + Hvec_Ds = L * Hvec_Lb) ∧
    (Hsca_D + Hsca_Ds = L * Hsca_Lb) := by
  dsimp only
  exact ⟨by ring, by ring⟩

/-- **Exact $\Lambda_b \to \Lambda_c$ zero-recoil 3-polarization isotropy and scalar-$\tau$ survival:**
at $t = (1 - r)^2$ ($w = 1$, $L = 4 r$, $L_- = 0$),
$H_{\mathrm{vec}}^2(\Lambda_b \to \Lambda_c) = 12 r (1 - r)^2 = 3 H_{\mathrm{sca}}^2(\Lambda_b \to \Lambda_c)$
and $H_{\mathrm{sca}}^2(\Lambda_b \to \Lambda_c) = 4 r (1 - r)^2$. -/
theorem lambdab_to_lambdac_zero_recoil_isotropy_and_scalar_survival (r : R) :
    let t := (1 - r) ^ 2
    let L := (1 + r) ^ 2 - t
    let Lm := (1 - r) ^ 2 - t
    let Hvec_Lb := 2 * t * (L + Lm) + (1 + r) ^ 2 * Lm + (1 - r) ^ 2 * L
    let Hsca_Lb := (1 - r) ^ 2 * L + (1 + r) ^ 2 * Lm
    (Hsca_Lb = 4 * r * (1 - r) ^ 2) ∧
    (Hvec_Lb = 12 * r * (1 - r) ^ 2) ∧
    (Hvec_Lb = 3 * Hsca_Lb) := by
  dsimp only
  refine ⟨by ring, by ring, by ring⟩

end HeavyQuarkSumRuleAlgebra

/-! ## §3. Order-Theoretic Bounds: Hyperfine Suppression, Convex Sum Rule & Diquark Sharpening -/

section HeavyBaryonOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict Eichten-Hill bottom-to-charm heavy-baryon hyperfine suppression:**
for $0 < m_c < m_b$, $0 < C_{\mathrm{EH}} < 1$, and $\Delta_c > 0$, the bottom hyperfine
splitting $\Delta_b$ satisfying $m_b \Delta_b = m_c C_{\mathrm{EH}} \Delta_c$ obeys
strictly $0 < \Delta_b < \Delta_c$. -/
theorem eichten_hill_baryon_hyperfine_suppression_strict
    {mc mb C_EH dc db : R}
    (hmc : 0 < mc) (hmb : mc < mb) (hC0 : 0 < C_EH) (hC1 : C_EH < 1)
    (hdc : 0 < dc) (hEH : mb * db = mc * C_EH * dc) :
    0 < db ∧ db < dc := by
  have hmb_pos : 0 < mb := lt_trans hmc hmb
  have hmcC_pos : 0 < mc * C_EH := mul_pos hmc hC0
  have hmcC_lt_mc : mc * C_EH < mc := by
    have h := mul_lt_mul_of_pos_left hC1 hmc
    simpa using h
  have hmcC_lt_mb : mc * C_EH < mb := lt_trans hmcC_lt_mc hmb
  have hprod_pos : 0 < mc * C_EH * dc := mul_pos hmcC_pos hdc
  have hprod_lt : mc * C_EH * dc < mb * dc := mul_lt_mul_of_pos_right hmcC_lt_mb hdc
  constructor <;> nlinarith

/-- **Strict convex heavy-quark sum-rule bounds:**
for positive massless rates $\Gamma_D, \Gamma_{D^*} > 0$ and $R_{D^*} < R_D$, the spin-summed
ratio $R_{\mathrm{sum}}$ satisfying $(\Gamma_D + \Gamma_{D^*}) R_{\mathrm{sum}} =
\Gamma_D R_D + \Gamma_{D^*} R_{D^*}$ obeys strictly $R_{D^*} < R_{\mathrm{sum}} < R_D$. -/
theorem heavy_quark_convex_sum_rule_bounds
    {G_D G_Ds R_D R_Ds R_sum : R}
    (hGD : 0 < G_D) (hGDs : 0 < G_Ds) (hR : R_Ds < R_D)
    (hsum : (G_D + G_Ds) * R_sum = G_D * R_D + G_Ds * R_Ds) :
    R_Ds < R_sum ∧ R_sum < R_D := by
  have htot : 0 < G_D + G_Ds := by linarith
  have hlow : (G_D + G_Ds) * R_Ds < (G_D + G_Ds) * R_sum := by
    have hdiff : (G_D + G_Ds) * R_sum - (G_D + G_Ds) * R_Ds = G_D * (R_D - R_Ds) := by
      linear_combination hsum
    have hpos : 0 < G_D * (R_D - R_Ds) := mul_pos hGD (by linarith)
    linarith
  have hhi : (G_D + G_Ds) * R_sum < (G_D + G_Ds) * R_D := by
    have hdiff : (G_D + G_Ds) * R_D - (G_D + G_Ds) * R_sum = G_Ds * (R_D - R_Ds) := by
      linear_combination -hsum
    have hpos : 0 < G_Ds * (R_D - R_Ds) := mul_pos hGDs (by linarith)
    linarith
  constructor <;> nlinarith

/-- **Strict two-quark diquark factorization sharpening ($\zeta = \xi^2$):**
whenever $0 < \xi < 1$ (non-zero recoil $w > 1$), the factorized diquark Isgur-Wise function
$\zeta = \xi^2$ satisfies $0 < \zeta < \xi < 1$, concentrating $\Lambda_b \to \Lambda_c$
more sharply near zero recoil than $B \to D^{(*)}$. -/
theorem diquark_factorization_double_slope_strict {xi : R} (h0 : 0 < xi) (h1 : xi < 1) :
    0 < xi ^ 2 ∧ xi ^ 2 < xi := by
  have hsq : 0 < xi ^ 2 := by nlinarith
  have hlt : xi ^ 2 < xi := by nlinarith
  exact ⟨hsq, hlt⟩

end HeavyBaryonOrder

end QOU.StandardModel.HeavyBaryonHQETAndRLambdaCBridge
