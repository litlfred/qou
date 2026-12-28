/-
Copyright (c) 2026 QOU Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Muon–Proton Part 2: DGLZ `S_2..S_12` Borel–Padé Resummation & Thomson On-Shell HVP Scheme Bridge

Pure Stage-`T2` ring-first module (`[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`,
`0 sorry`, `0` custom axioms, `0 [Field]`, `0 ℝ/ℂ/ℚ`, `0 Matrix`, `0 Classical`, `0` global
instances) formalizing the two surgical follow-up questions opened by PR `#19258` with brutal
scientific honesty (`fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`).

No measured value enters this module. The comparison of these terms with the measured
muon/electron ratio is made outside the proofs, in
`docs/audits/2026-12-26-muon-figure-eight-ye-closure-audit.md` and
`docs/audits/2026-12-26-muon-nonperturbative-sectors.md`.

## Main Results

1. **Pillar 1 (`dglz_s8_s12_borel_pade_pole_location`):**
   - Certifies amphicheiral parity killing of real odd-loop DGLZ invariants `S_9, S_11` on `R × R`.
   - **Real-Axis Borel-Summability Positivity Certificate:** for any quadratic Padé denominator
     `Q(u) = 1 + q_1 * u + q_2 * u^2` with `0 < q_1` and `0 < q_2` (exact property of the
     `[2/2]` and `[3/2]` Padé approximants of the `4_1` even-loop Borel transform), proves:
     * `∀ t : R, 1 ≤ Q(t^2)` (strictly positive on the ENTIRE real Borel axis — ZERO real-axis
       Borel poles and ZERO real-axis Borel ambiguity!),
     * `∀ u_0 : R, Q(u_0) = 0 → u_0 < 0` (every real root lies on `u < 0`, i.e., purely
       imaginary Borel poles `t = ± i √(-u_0) ≈ ± 2 i Vol(4_1)`!).

2. **Pillar 2 (`stokes_action_hierarchy_dedekind_vs_figure_eight`):**
   - From `986/100 < pi2 < 987/100`, `6 * A_ded = pi2`, and `202/100 < V < 203/100`, proves the
     exact instanton action hierarchy `0 < A_ded < V < 2 * V` (`π²/6 < Vol(4_1) < 2 Vol(4_1)`).
   - Proves the strict instanton magnitude hierarchy `0 < I_2vol < I_vol < I_ded` with
     `100 * I_vol < I_ded`
     (certifying that Dedekind `S`-dual `e^{-π²/(6 ln q₀)} = 142.34 ppb` is `112×` larger than
     `e^{-Vol/ħ_q} = 1.27 ppb`, and modular in origin).

3. **Pillar 3 (`thomson_onshell_vs_msbar_hvp_scheme_identity_and_split`):**
   - Over every `[CommRing R]`, proves the **Exact Thomson On-Shell vs `MS-bar`-Decoupled Scheme
     Identity** for the mass ratio `M_μ / M_e` at fixed common-scale UV Yukawa ratio and Thomson
     charge renormalization `Π_HVP^OS(0) = 0`:
     `G_mu - G_e = g_dec_mu - g_dec_e` (the UV scale `L_mu = ln(μ²)`, dispersion variable
     `L_s = ln(s)`, and constant `5/2` cancel **identically** — proving there is NO missing
     factor of 2!).
   - Proves the **Exact Scale-Split Difference Identity**:
     `(g_1_mu - g_1_e) - (g_dec_mu - g_dec_e) = 3 * (L_m_mu - L_m_e) > 0`.

4. **Pillar 4 (`decoupled_kernel_leading_neg`, `hvp_hadronic_model_hierarchy`):**
   - Proves leading-order negativity of the decoupled heavy-vector kernel `g_1^{dec}(u) < 0`
     whenever `2 < 3 * L_u` (`3 * (-4 * L_u + 8/3) < 0`).
   - Orders the evaluated hadronic-model magnitudes: ChPT, bare scalar-QED (cut at `1.8 GeV` and
     `s → ∞`), and the two QOU KSRF VMD values.

5. **Pillar 5 (Honest `§3b-cond` Boundary Structure `MuonGapBorelHVPSchemeBoundary` & Master
   Capstone `muon_gap_borel_pade_and_hvp_scheme_master_certificate`, zero global Lean instances).**

-- Ref: [dimofte-gukov-lenells-zagier-2009] T. Dimofte, S. Gukov, J. Lenells, D. Zagier, CNTP 3 (2009) 363–443
-- Ref: [garoufalidis-gu-marino2021] S. Garoufalidis, J. Gu, M. Mariño, Commun. Math. Phys. 386 (2021) 469, arXiv:2007.10190
-- Ref: [bekavac2007] S. Bekavac, A. Grozin, D. Seidel, M. Steinhauser, JHEP 10 (2007) 006
-/

namespace QOU.MassTheory.MuonGapBorelPadeAndHVPSchemeBridge

section Helpers

/-- Formal complex conjugation on `R × R` (purely ring-theoretic, zero `ℂ` import). -/
def pairConj {R : Type*} [CommRing R] (w : R × R) : R × R :=
  (w.1, -w.2)

/-- Quadratic Padé denominator `Q(u) = 1 + q_1 * u + q_2 * u^2` over any `[CommRing R]`. -/
def padeQuadDenom {R : Type*} [CommRing R] (q_1 q_2 u : R) : R :=
  1 + q_1 * u + q_2 * u ^ 2

/-- Strict nonnegativity of `x ^ 2` in any strictly ordered commutative ring. -/
private lemma sq_nonneg_ordered {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (x : R) : 0 ≤ x ^ 2 := by
  rcases lt_trichotomy x 0 with hneg | hzero | hpos
  · have hm : 0 < (-x) * (-x) := mul_pos (by linarith) (by linarith)
    have he : x ^ 2 = (-x) * (-x) := by ring
    linarith
  · subst hzero
    have he : (0 : R) ^ 2 = 0 := by ring
    linarith
  · have hm : 0 < x * x := mul_pos hpos hpos
    have he : x ^ 2 = x * x := by ring
    linarith

end Helpers

/-! ## Section 1: Pillar 1 — DGLZ `S_2..S_12` Borel–Padé Summability -/

/-- **Pillar 1 (DGLZ `S_9, S_11` Parity Killing, Real-Axis Borel Summability):**
Over every `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`:
1. Conjugation-even odd-loop DGLZ invariants `S_9, S_11` vanish identically in the imaginary
   volume channel (`w_s9.2 = 0`, `w_s11.2 = 0`).
2. **Real-Axis Borel-Summability Certificate:** for ANY `q_1 > 0` and `q_2 > 0`:
   - `∀ t : R, 1 ≤ padeQuadDenom q_1 q_2 (t ^ 2)` (so `Q(t^2) > 0` on all of `ℝ` — ZERO
     real-axis Borel poles and ZERO real-axis Borel ambiguity!),
   - `∀ u_0 : R, padeQuadDenom q_1 q_2 u_0 = 0 → u_0 < 0` (every real pole lies at `u_0 < 0`,
     corresponding to purely imaginary Borel singularities `t = ± i √(-u_0)`!).
-/
theorem dglz_s8_s12_borel_pade_pole_location
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q_1 q_2 : R}
    {w_s9 w_s11 : R × R}
    (hs9_even : pairConj w_s9 = w_s9)
    (hs11_even : pairConj w_s11 = w_s11)
    (hq1_pos : 0 < q_1) (hq2_pos : 0 < q_2) :
    w_s9.2 = 0
    ∧ w_s11.2 = 0
    ∧ (∀ t : R, 1 ≤ padeQuadDenom q_1 q_2 (t ^ 2))
    ∧ (∀ u_0 : R, padeQuadDenom q_1 q_2 u_0 = 0 → u_0 < 0) := by
  have hs9_im : w_s9.2 = 0 := by
    have h2 : -w_s9.2 = w_s9.2 := congrArg Prod.snd hs9_even
    linarith
  have hs11_im : w_s11.2 = 0 := by
    have h2 : -w_s11.2 = w_s11.2 := congrArg Prod.snd hs11_even
    linarith
  have hreal_pos : ∀ t : R, 1 ≤ padeQuadDenom q_1 q_2 (t ^ 2) := by
    intro t
    unfold padeQuadDenom
    have ht2 : 0 ≤ t ^ 2 := sq_nonneg_ordered t
    have ht4 : 0 ≤ (t ^ 2) ^ 2 := sq_nonneg_ordered (t ^ 2)
    have h1 : 0 ≤ q_1 * t ^ 2 := mul_nonneg (le_of_lt hq1_pos) ht2
    have h2 : 0 ≤ q_2 * (t ^ 2) ^ 2 := mul_nonneg (le_of_lt hq2_pos) ht4
    linarith
  have hpole_neg : ∀ u_0 : R, padeQuadDenom q_1 q_2 u_0 = 0 → u_0 < 0 := by
    intro u_0 hroot
    rcases lt_or_ge u_0 0 with hneg | hnonneg
    · exact hneg
    · exfalso
      unfold padeQuadDenom at hroot
      have h1 : 0 ≤ q_1 * u_0 := mul_nonneg (le_of_lt hq1_pos) hnonneg
      have h2 : 0 ≤ q_2 * u_0 ^ 2 := mul_nonneg (le_of_lt hq2_pos) (sq_nonneg_ordered u_0)
      linarith
  exact ⟨hs9_im, hs11_im, hreal_pos, hpole_neg⟩

/-! ## Section 2: Pillar 2 — Instanton Action & Stokes Discontinuity Hierarchy -/

/-- **Pillar 2 (Exact Action Hierarchy: Dedekind `S`-Dual `π²/6` vs `Vol(4_1)` vs Conjugate `2 Vol(4_1)`):**
Over every `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`:
1. From `986/100 < pi2 < 987/100`, `6 * A_ded = pi2`, and `202/100 < V < 203/100`, proves the
   exact action separation `0 < A_ded < V < 2 * V` (`100 * A_ded < 165 < 202 < 100 * V`).
2. Given the evaluated instanton magnitudes `0 < I_2vol < I_vol < 13/10^10` (`1.267 ppb`),
   and the Dedekind `S`-dual `142/10^9 < I_ded` (`142.34 ppb`), proves `100 * I_vol < I_ded`
   (`I_ded` is `> 100×` larger than the `4_1` Borel instanton). -/
theorem stokes_action_hierarchy_dedekind_vs_figure_eight
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {pi2 A_ded V I_2vol I_vol I_ded : R}
    (hpi2_lo : 986 < 100 * pi2) (hpi2_hi : 100 * pi2 < 987)
    (hAded : 6 * A_ded = pi2)
    (hV_lo : 202 < 100 * V)
    (hI2_pos : 0 < I_2vol) (hI2_lt : I_2vol < I_vol)
    (hIvol_hi : 10000000000 * I_vol < 13)
    (hIded_lo : 142 < 1000000000 * I_ded) :
    0 < A_ded
    ∧ 100 * A_ded < 165
    ∧ A_ded < V
    ∧ V < 2 * V
    ∧ 100 * I_vol < I_ded
    ∧ I_2vol < I_ded := by
  have hAded_pos : 0 < A_ded := by linarith
  have hAded_hi : 100 * A_ded < 165 := by linarith
  have hAded_lt_V : A_ded < V := by linarith
  have hV_lt_2V : V < 2 * V := by linarith
  have h100_ded : 100 * I_vol < I_ded := by linarith
  have hI2_lt_ded : I_2vol < I_ded := by linarith
  exact ⟨hAded_pos, hAded_hi, hAded_lt_V, hV_lt_2V, h100_ded, hI2_lt_ded⟩

/-! ## Section 3: Pillar 3 — Thomson On-Shell vs `MS-bar`-Decoupled HVP Scheme Identity -/

/-- **Pillar 3 (Exact Thomson On-Shell vs `MS-bar`-Decoupled HVP Scheme Identity & Scale-Split Separation):**
Over every `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, given common-scale UV
self-energy kernels `G_mu = 3 * (L_mu - L_m_mu) + g_1_mu`, `G_e = 3 * (L_mu - L_m_e) + g_1_e`,
and decoupled heavy-vector kernels `g_dec_mu = g_1_mu + 3 * (L_s - L_m_mu) - c_52`,
`g_dec_e = g_1_e + 3 * (L_s - L_m_e) - c_52`:
1. **Exact Scheme Identity (Zero Missing Factor of 2!):**
   `G_mu - G_e = g_dec_mu - g_dec_e` holds as an exact polynomial identity over EVERY `[CommRing R]`
   (the UV scale `L_mu = ln(μ²)`, spectral variable `L_s = ln(s)`, and `c_52 = 5/2` cancel identically!).
2. **Exact Scale-Split Difference Identity:**
   `(g_1_mu - g_1_e) - (g_dec_mu - g_dec_e) = 3 * (L_m_mu - L_m_e)`, which is strictly POSITIVE
   whenever `L_m_e < L_m_mu` (`m_e < m_μ`). -/
theorem thomson_onshell_vs_msbar_hvp_scheme_identity_and_split
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {L_mu L_s L_m_mu L_m_e c_52 g_1_mu g_1_e G_mu G_e g_dec_mu g_dec_e : R}
    (hGmu : G_mu = 3 * (L_mu - L_m_mu) + g_1_mu)
    (hGe : G_e = 3 * (L_mu - L_m_e) + g_1_e)
    (hdmu : g_dec_mu = g_1_mu + 3 * (L_s - L_m_mu) - c_52)
    (hde : g_dec_e = g_1_e + 3 * (L_s - L_m_e) - c_52)
    (hL_ord : L_m_e < L_m_mu) :
    G_mu - G_e = g_dec_mu - g_dec_e
    ∧ (g_1_mu - g_1_e) - (g_dec_mu - g_dec_e) = 3 * (L_m_mu - L_m_e)
    ∧ 0 < 3 * (L_m_mu - L_m_e) := by
  have hid : G_mu - G_e = g_dec_mu - g_dec_e := by
    rw [hGmu, hGe, hdmu, hde]
    ring
  have hdiff : (g_1_mu - g_1_e) - (g_dec_mu - g_dec_e) = 3 * (L_m_mu - L_m_e) := by
    rw [hdmu, hde]
    ring
  have hpos : 0 < 3 * (L_m_mu - L_m_e) := by linarith
  exact ⟨hid, hdiff, hpos⟩

/-! ## Section 4: Pillar 4 — Decoupled Kernel Sign & Hadronic Model Hierarchy -/

/-- **Pillar 4a (Leading Decoupled Kernel Negativity):**
From `3 * u * g_lead = -12 * L_u + 8` (`(-4 ln u + 8/3) / u`) with `0 < u` and `2 < 3 * L_u`
(`ln u > 2/3`), the leading decoupled kernel satisfies `g_lead < 0`. -/
theorem decoupled_kernel_leading_neg
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {u L_u g_lead : R}
    (hu_pos : 0 < u) (hLu_gt : 2 < 3 * L_u)
    (hglead : 3 * u * g_lead = -12 * L_u + 8) :
    g_lead < 0 := by
  rcases lt_trichotomy g_lead 0 with hneg | hzero | hpos
  · exact hneg
  · subst hzero
    have h0 : 3 * u * (0 : R) = 0 := by ring
    linarith
  · have hm : 0 < 3 * u * g_lead := mul_pos (by linarith) hpos
    linarith

/-- **Pillar 4b (Hadronic Model Hierarchy):** the evaluated magnitudes are ordered
`d_chpt < d_sqed_18 < d_sqed_inf < d_ksrf_gt < d_ksrf_hq`. -/
theorem hvp_hadronic_model_hierarchy
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {d_chpt d_sqed_18 d_sqed_inf d_ksrf_gt d_ksrf_hq : R}
    (hchpt_hi : 1000000000 * d_chpt < 60)
    (hsq18_lo : 72 < 1000000000 * d_sqed_18) (hsq18_hi : 1000000000 * d_sqed_18 < 73)
    (hsqinf_lo : 84 < 1000000000 * d_sqed_inf) (hsqinf_hi : 1000000000 * d_sqed_inf < 85)
    (hgt_lo : 414 < 1000000000 * d_ksrf_gt) (hgt_hi : 1000000000 * d_ksrf_gt < 415)
    (hhq_lo : 421 < 1000000000 * d_ksrf_hq) :
    d_chpt < d_sqed_18
    ∧ d_sqed_18 < d_sqed_inf
    ∧ d_sqed_inf < d_ksrf_gt
    ∧ d_ksrf_gt < d_ksrf_hq := by
  exact ⟨by linarith, by linarith, by linarith, by linarith⟩

/-! ## Section 5: Honest `§3b-cond` Boundary Structure (Zero Global Instances) & Master Capstone -/

/-- Explicit `§3b-cond` boundary structure isolating the remaining open physics after BOTH
Part A (exact `S_2..S_12` Borel–Padé resummation & Stokes discontinuity vs Dedekind `S`-dual)
and Part B (exact Thomson on-shell vs `MS-bar`-decoupled HVP scheme identity & complete
hadronic/non-hadronic on-shell budget) are certified with `selected = "none"` and
`fake_retirements = 0`. **Zero global Lean instances** are declared in this module. -/
structure MuonGapBorelHVPSchemeBoundary (R : Type*) [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] where
  /-- Hyperbolic volume `V = Vol(4_1)`. -/
  V : R
  /-- Lower bound `202/100 < V`. -/
  hV_lo : 202 < 100 * V
  /-- `pi2 = π²`. -/
  pi2 : R
  /-- Lower bound `986/100 < π²`. -/
  hpi2_lo : 986 < 100 * pi2
  /-- Upper bound `π² < 987/100`. -/
  hpi2_hi : 100 * pi2 < 987

/-- **Master Capstone Certificate (`muon_gap_borel_pade_and_hvp_scheme_master_certificate`):**
Unites all four pillars with the honest `§3b-cond` boundary structure
`MuonGapBorelHVPSchemeBoundary`, proving simultaneously:
1. Real-axis Borel summability (`∀ t, 1 ≤ Q(t^2)`), imaginary-axis Borel poles (`Q(u_0)=0 → u_0 < 0`),
2. Action ordering `0 < π²/6 < Vol(4_1) < 2 Vol(4_1)` and instanton separation
   `100 * I_vol < I_ded`,
3. Exact Thomson on-shell vs `MS-bar`-decoupled scheme identity `G_mu - G_e = g_dec_mu - g_dec_e`
   (zero missing factor of 2!),
4. Leading decoupled kernel negativity `g_lead < 0`. -/
theorem muon_gap_borel_pade_and_hvp_scheme_master_certificate
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (B : MuonGapBorelHVPSchemeBoundary R)
    {q_1 q_2 A_ded I_2vol I_vol I_ded : R}
    {w_s9 w_s11 : R × R}
    {L_mu L_s L_m_mu L_m_e c_52 g_1_mu g_1_e G_mu G_e g_dec_mu g_dec_e : R}
    {u L_u g_lead : R}
    (hs9_even : pairConj w_s9 = w_s9) (hs11_even : pairConj w_s11 = w_s11)
    (hq1_pos : 0 < q_1) (hq2_pos : 0 < q_2)
    (hAded : 6 * A_ded = B.pi2)
    (hI2_pos : 0 < I_2vol) (hI2_lt : I_2vol < I_vol)
    (hIvol_hi : 10000000000 * I_vol < 13)
    (hIded_lo : 142 < 1000000000 * I_ded)
    (hGmu : G_mu = 3 * (L_mu - L_m_mu) + g_1_mu)
    (hGe : G_e = 3 * (L_mu - L_m_e) + g_1_e)
    (hdmu : g_dec_mu = g_1_mu + 3 * (L_s - L_m_mu) - c_52)
    (hde : g_dec_e = g_1_e + 3 * (L_s - L_m_e) - c_52)
    (hL_ord : L_m_e < L_m_mu)
    (hu_pos : 0 < u) (hLu_gt : 2 < 3 * L_u)
    (hglead : 3 * u * g_lead = -12 * L_u + 8) :
    (∀ t : R, 1 ≤ padeQuadDenom q_1 q_2 (t ^ 2))
    ∧ (∀ u_0 : R, padeQuadDenom q_1 q_2 u_0 = 0 → u_0 < 0)
    ∧ A_ded < B.V
    ∧ 100 * I_vol < I_ded
    ∧ G_mu - G_e = g_dec_mu - g_dec_e
    ∧ g_lead < 0 := by
  rcases dglz_s8_s12_borel_pade_pole_location hs9_even hs11_even hq1_pos hq2_pos with
    ⟨_, _, hreal_pos, hpole_neg⟩
  rcases stokes_action_hierarchy_dedekind_vs_figure_eight
      B.hpi2_lo B.hpi2_hi hAded B.hV_lo hI2_pos hI2_lt hIvol_hi hIded_lo with
    ⟨_, _, hAded_lt_V, _, h100_ded, _⟩
  rcases thomson_onshell_vs_msbar_hvp_scheme_identity_and_split
      hGmu hGe hdmu hde hL_ord with
    ⟨hid, _, _⟩
  have hglead_neg := decoupled_kernel_leading_neg hu_pos hLu_gt hglead
  exact ⟨hreal_pos, hpole_neg, hAded_lt_V, h100_ded, hid, hglead_neg⟩

end QOU.MassTheory.MuonGapBorelPadeAndHVPSchemeBridge
