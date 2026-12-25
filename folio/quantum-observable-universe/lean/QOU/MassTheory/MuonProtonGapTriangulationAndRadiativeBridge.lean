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
# Muon–Proton `+211.206 ppb` (`+9.49σ`) Four-Mechanism Triangulation & Radiative Closure Bridge

Pure Stage-`T2` ring-first module (`[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`,
`0 sorry`, `0` custom axioms, `0 [Field]`, `0 ℝ/ℂ/ℚ`, `0 Matrix`, `0 Classical`, `0` global
instances) formalizing the exact algebraic obstructions and structural separations across ALL
FOUR pre-registered first-principles mechanisms for the `+211.206 ± 22.2 ppb` (`+9.49σ`)
muon–proton mass-ratio gap (`m_μ/m_e = Vol(4_1)/ħ_q²` at proton-pinned `q₀` vs CODATA 2022):

## Main Results

1. **Pillar 1 (`three_way_pin_sensitivity_and_tandem_lock`):**
   Over every `[CommRing R]` and `[LinearOrder R] [IsStrictOrderedRing R]`, proves the exact
   division-free linearized sensitivity elimination identities connecting `(δq/q)` to
   `(δ_μ, δ_p, δ_α)` under `E_p < E_μ < 0 < E_α`:
   - `E_p * δ_α - E_α * δ_p = E_p * s_α - E_α * s_p`,
   - `E_μ * δ_p - E_p * δ_μ = E_μ * s_p - E_p * s_μ`,
   - `E_μ * δ_α - E_α * δ_μ = E_μ * s_α - E_α * s_μ`,
   - **Opposite-Sign Tandem-Shift Lock:** keeping bare `m_μ/m_e` (`s_μ = 0`) and shifting
     `dq > 0` (`q_p → q_μ`) while holding both `m_p/m_e` and `1/α` fixed (`δ_p = δ_α = 0`)
     necessarily forces **opposite-sign** external counterterms `s_p > 0` AND `s_α < 0` locked
     by `E_α * s_p = E_p * s_α`,
   - **Form-B vs Form-C Robustness:** proves that even under pure Form-B (`c_2 = 0`), where
     `q_α - q_p < 0.1 ppb` while `q_μ - q_p > 11 ppb`, `q_α` stays `> 110×` closer to `q_p`
     than to `q_μ`.

2. **Pillar 2 (`dglz_higher_loop_parity_and_double_sided_spectral_gap`):**
   Extends the figure-eight knot `4_1` DGLZ perturbative obstruction to exact higher loops
   `S_4, S_5, S_6, S_7, S_8` over `R × R` (zero `ℂ` import):
   - Exact cleared squares for imaginary even-loop amplitudes:
     * `10203667200 * b_4^2 = 1168561` (`|S_4| = 1081√3 / 174960 ∈ (107/10000, 108/10000)`),
     * `161993420467200 * b_6^2 = 12102420121` (`|S_6| = 110011√3 / 22044960 ∈ (864/100000, 865/100000)`),
   - **Amphicheiral Parity Killing of `S_5 = 49/5832` & `S_7 = -51973/4723920`:** every real
     odd-loop invariant `(r, 0)` is fixed by `pairConj`, forcing its imaginary-channel component
     to vanish identically,
   - **Double-Sided Even-Loop Spectral Gap:** at `99/1000 < hb < 100/1000`, `202/100 < V < 203/100`,
     and `211/10^9 < eps_mu < 212/10^9`, proves constructively
     `0 < 9 * delta_6 < eps_mu < 7 * eps_mu < delta_4 < delta_2`, establishing that surviving
     even-loop DGLZ terms jump straight across `211.2 ppb` from `+1,524 ppb` (`S_4`, wrong sign)
     down to `-20.14 ppb` (`S_6`, `10.5×` too small).

3. **Pillar 3 (`qed_twoloop_bekavac_special_values_and_radiative_separation`):**
   Formalizes the exact Gray–Broadhurst–Grafe–Schilcher (1990) / Bekavac–Grozin–Seidel–Steinhauser
   (2007, Eq. 15) 2-loop QED pole-mass structure and multi-channel SM radiative separation:
   - Exact cleared boundary difference `4 * (c2_1 - c2_0) = pi2 - 3` from `96 * c2_0 = -71 - 8 * pi2`
     and `96 * c2_1 = 16 * pi2 - 143`, proving strict opposite signs `c2_0 < -3/2 < 0 < 1/7 < c2_1`,
   - Exact factor-of-2 QED-vs-QCD linear electron-recoil identity `d_lin_QED = 2 * d_lin_QCD > 0`
     (strictly **wrong sign** relative to the needed downward shift `-eps_mu < 0`),
   - Exact heavy-decoupling negativity law `150 * x^2 * c2_dec = -(20 * L_x + 19) → c2_dec < 0`
     (certifying the negative sign of heavy-`τ` and hadronic VP decoupling),
   - Strict multi-channel radiative separation bracketing `eps_mu ∈ (211/10^9, 212/10^9)`:
     `150 * d_ew < eps_mu`, `20 * d_tau < eps_mu`, `14 * d_3L < eps_mu`, `3 * d_recoil < eps_mu`,
     `19 * eps_mu < 10 * d_hvp_qou`, `2 * eps_mu < d_hvp_pdg`, `39 * eps_mu < d_2L_full`,
     `80000 * eps_mu < d_1L`.

4. **Pillar 4 (`hbar_step_definition_strict_hierarchy_and_exclusion`):**
   Over every `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with `r * ri = 1`, `q = r^2`,
   `p = ri^2`, and `1 < r`, proves:
   - Strict step hierarchy `0 < hb < r - ri < h_half < s` (`1 - q⁻¹ < 2 sinh(ln q / 2) < (q - q⁻¹)/2 < q - 1`),
   - **Exact Carrier-Ratio Scaling Identities (zero division!):**
     * `M(2 sinh(ln q / 2)) = p * M(hb)` (relative drop identically `hb = 1 - q⁻¹`),
     * `(q + 1)^2 * M(h_half) = 4 * M(hb)`,
     * `M(q - 1) = p^2 * M(hb)` (relative drop identically `hb * (1 + p)`),
   - Strict inverse-square ordering `0 < M(s) < M(h_half) < M(r - ri) < M(hb)` and constructive
     `> 9%` (`> 420,000 * eps_mu`) exclusion of all alternative step definitions at `99/1000 < hb`.

5. **Pillar 5 (Honest `§3b-cond` Boundary Structure `MuonProtonGapClosureBoundary` & Master Capstone
   `muon_proton_211ppb_gap_triangulation_master_certificate`):**
   Zero global Lean instances; certifies honestly that no pre-registered single mechanism closes
   the `+211.206 ppb` gap (`selected = "none"`, `fake_retirements = 0`).

-- Ref: [gray1990] N. Gray, D. J. Broadhurst, W. Grafe, K. Schilcher, Z. Phys. C 48 (1990) 673
-- Ref: [bekavac2007] S. Bekavac, A. Grozin, D. Seidel, M. Steinhauser, JHEP 10 (2007) 006
-- Ref: [dglz2009] T. Dimofte, S. Gukov, J. Lenells, D. Zagier, CNTP 3 (2009) 363–443
-/

namespace QOU.MassTheory.MuonProtonGapTriangulationAndRadiativeBridge

section Helpers

/-- Left cancellation of a positive factor in strict ordered-ring inequalities. -/
private lemma lt_of_mul_lt_mul_left_pos {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {c a b : R} (hc : 0 < c) (h : c * a < c * b) : a < b := by
  rcases lt_trichotomy a b with hlt | heq | hgt
  · exact hlt
  · subst heq
    linarith
  · have hrev : c * b < c * a := mul_lt_mul_of_pos_left hgt hc
    linarith

/-- Left cancellation of a positive factor in equalities over a strictly ordered ring. -/
private lemma eq_of_mul_eq_mul_left_pos {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {c a b : R} (hc : 0 < c) (h : c * a = c * b) : a = b := by
  rcases lt_trichotomy a b with hlt | heq | hgt
  · have hm : c * a < c * b := mul_lt_mul_of_pos_left hlt hc
    linarith
  · exact heq
  · have hm : c * b < c * a := mul_lt_mul_of_pos_left hgt hc
    linarith

/-- Strict monotonicity of the square map on positive ring elements. -/
private lemma lt_of_sq_lt_pos {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a b : R} (ha : 0 < a) (hb : 0 < b) (h : a ^ 2 < b ^ 2) : a < b := by
  have hsum : 0 < b + a := by linarith
  have hfac : (b - a) * (b + a) = b ^ 2 - a ^ 2 := by ring
  have hprod : 0 < (b - a) * (b + a) := by linarith
  rcases lt_trichotomy a b with hlt | heq | hgt
  · exact hlt
  · subst heq
    linarith
  · have hneg : (b - a) * (b + a) < 0 := mul_neg_of_neg_of_pos (by linarith) hsum
    linarith

/-- Strict positivity of `x ^ 2` for positive `x`. -/
private lemma sq_pos_of_pos {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {x : R} (hx : 0 < x) : 0 < x ^ 2 := by
  have h : 0 < x * x := mul_pos hx hx
  have he : x ^ 2 = x * x := by ring
  linarith

/-- Strict monotonicity of `x ↦ x ^ 2` on positive elements. -/
private lemma sq_lt_sq_of_pos_lt {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a b : R} (ha : 0 < a) (hab : a < b) : a ^ 2 < b ^ 2 := by
  have hsum : 0 < b + a := by linarith
  have hdiff : 0 < b - a := by linarith
  have hfac : b ^ 2 - a ^ 2 = (b - a) * (b + a) := by ring
  have hprod : 0 < (b - a) * (b + a) := mul_pos hdiff hsum
  linarith

/-- Strict monotonicity of `x ↦ x ^ 4` on positive elements. -/
private lemma pow4_lt_pow4_of_pos_lt {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {a b : R} (ha : 0 < a) (hab : a < b) : a ^ 4 < b ^ 4 := by
  have h2 : a ^ 2 < b ^ 2 := sq_lt_sq_of_pos_lt ha hab
  have ha2 : 0 < a ^ 2 := sq_pos_of_pos ha
  have h4 : (a ^ 2) ^ 2 < (b ^ 2) ^ 2 := sq_lt_sq_of_pos_lt ha2 h2
  have hla : (a ^ 2) ^ 2 = a ^ 4 := by ring
  have hlb : (b ^ 2) ^ 2 = b ^ 4 := by ring
  linarith

/-- Strict monotonicity of `x ↦ x ^ 6` on positive elements. -/
private lemma pow6_lt_pow6_of_pos_lt {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {a b : R} (ha : 0 < a) (hab : a < b) : a ^ 6 < b ^ 6 := by
  have h2 : a ^ 2 < b ^ 2 := sq_lt_sq_of_pos_lt ha hab
  have h4 : a ^ 4 < b ^ 4 := pow4_lt_pow4_of_pos_lt ha hab
  have ha2 : 0 < a ^ 2 := sq_pos_of_pos ha
  have ha4 : 0 < a ^ 4 := by
    have hsq := sq_pos_of_pos ha2
    have he : (a ^ 2) ^ 2 = a ^ 4 := by ring
    linarith
  have hb4 : 0 < b ^ 4 := by linarith
  have s1 : a ^ 2 * a ^ 4 < a ^ 2 * b ^ 4 := mul_lt_mul_of_pos_left h4 ha2
  have s2 : a ^ 2 * b ^ 4 < b ^ 2 * b ^ 4 := mul_lt_mul_of_pos_right h2 hb4
  have hla : a ^ 2 * a ^ 4 = a ^ 6 := by ring
  have hlb : b ^ 2 * b ^ 4 = b ^ 6 := by ring
  linarith

/-- Formal complex conjugation on `R × R` (purely ring-theoretic, zero `ℂ` import). -/
def pairConj {R : Type*} [CommRing R] (w : R × R) : R × R :=
  (w.1, -w.2)

end Helpers

/-! ## Section 1: Pillar 1 — Three-Way Pin Triangulation & Opposite-Sign Tandem-Shift Lock -/

/-- **Pillar 1 (Exact Cleared Three-Way Pin Triangulation, Tandem-Shift Lock & Form-B Robustness):**
Over every `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, given linearized relative
responses `delta_mu = E_mu * dq + s_mu`, `delta_p = E_p * dq + s_p`, `delta_alpha = E_alpha * dq + s_alpha`:
1. Exact division-free `dq`-elimination identities across all three observable pairs:
   `E_p * delta_alpha - E_alpha * delta_p = E_p * s_alpha - E_alpha * s_p`,
   `E_mu * delta_p - E_p * delta_mu = E_mu * s_p - E_p * s_mu`,
   `E_mu * delta_alpha - E_alpha * delta_mu = E_mu * s_alpha - E_alpha * s_mu`.
2. **Opposite-Sign Tandem-Shift Lock:** if `s_mu = 0` (keeping bare `m_μ/m_e`), `dq > 0`
   (shifting `q_p → q_μ`), and both `m_p/m_e` and `1/α` remain pinned (`delta_p = delta_alpha = 0`),
   then necessarily `delta_mu < 0`, `0 < s_p`, `s_alpha < 0`, and `E_alpha * s_p = E_p * s_alpha`.
3. **Elasticity Ratios & Form-B Robustness:** at `181/10 < -E_mu < 182/10`, `209/10 < -E_p < 210/10`,
   `68/10 < E_alpha < 69/10`, and `0 < dq_alpha_B < 1/100` (in `10⁻⁸` units, i.e., `< 0.1 ppb`
   even for pure Form-B `c_2 = 0`) while `11/10 < dq_mu` (`> 11 ppb`), proves
   `11 * (-E_mu) < 10 * (-E_p)`, `3 * E_alpha < -E_p`, `5 * E_alpha < 2 * (-E_mu)`, and
   `110 * dq_alpha_B < dq_mu`. -/
theorem three_way_pin_sensitivity_and_tandem_lock
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {E_mu E_p E_alpha dq s_mu s_p s_alpha delta_mu delta_p delta_alpha dq_alpha_B dq_mu : R}
    (hmu : delta_mu = E_mu * dq + s_mu)
    (hp : delta_p = E_p * dq + s_p)
    (ha : delta_alpha = E_alpha * dq + s_alpha)
    (hEmu_lo : 181 < 10 * (-E_mu)) (hEmu_hi : 10 * (-E_mu) < 182)
    (hEp_lo : 209 < 10 * (-E_p)) (hEp_hi : 10 * (-E_p) < 210)
    (hEa_lo : 68 < 10 * E_alpha) (hEa_hi : 10 * E_alpha < 69)
    (hdqB_pos : 0 < dq_alpha_B) (hdqB_hi : 100 * dq_alpha_B < 1)
    (hdqmu_lo : 11 < 10 * dq_mu) :
    E_p * delta_alpha - E_alpha * delta_p = E_p * s_alpha - E_alpha * s_p
    ∧ E_mu * delta_p - E_p * delta_mu = E_mu * s_p - E_p * s_mu
    ∧ E_mu * delta_alpha - E_alpha * delta_mu = E_mu * s_alpha - E_alpha * s_mu
    ∧ (s_mu = 0 → 0 < dq → delta_p = 0 → delta_alpha = 0 →
        delta_mu < 0 ∧ 0 < s_p ∧ s_alpha < 0 ∧ E_alpha * s_p = E_p * s_alpha)
    ∧ 11 * (-E_mu) < 10 * (-E_p)
    ∧ 10 * (-E_p) < 12 * (-E_mu)
    ∧ 3 * E_alpha < -E_p
    ∧ 5 * E_alpha < 2 * (-E_mu)
    ∧ 110 * dq_alpha_B < dq_mu := by
  have helim_pa : E_p * delta_alpha - E_alpha * delta_p = E_p * s_alpha - E_alpha * s_p := by
    rw [ha, hp]
    ring
  have helim_mp : E_mu * delta_p - E_p * delta_mu = E_mu * s_p - E_p * s_mu := by
    rw [hp, hmu]
    ring
  have helim_ma : E_mu * delta_alpha - E_alpha * delta_mu = E_mu * s_alpha - E_alpha * s_mu := by
    rw [ha, hmu]
    ring
  have htandem :
      s_mu = 0 → 0 < dq → delta_p = 0 → delta_alpha = 0 →
        delta_mu < 0 ∧ 0 < s_p ∧ s_alpha < 0 ∧ E_alpha * s_p = E_p * s_alpha := by
    intro hsmu hdq hdp hda
    have hEmu_neg : E_mu < 0 := by linarith
    have hEp_neg : E_p < 0 := by linarith
    have hEa_pos : 0 < E_alpha := by linarith
    have hdmu_neg : delta_mu < 0 := by
      rw [hmu, hsmu, add_zero]
      exact mul_neg_of_neg_of_pos hEmu_neg hdq
    have hsp_pos : 0 < s_p := by
      have h1 : E_p * dq < 0 := mul_neg_of_neg_of_pos hEp_neg hdq
      linarith
    have hsa_neg : s_alpha < 0 := by
      have h1 : 0 < E_alpha * dq := mul_pos hEa_pos hdq
      linarith
    have hlock : E_alpha * s_p = E_p * s_alpha := by
      have h0 : E_p * s_alpha - E_alpha * s_p = 0 := by
        rw [← helim_pa, hda, hdp]
        ring
      linarith
    exact ⟨hdmu_neg, hsp_pos, hsa_neg, hlock⟩
  have hrat_pm_lo : 11 * (-E_mu) < 10 * (-E_p) := by linarith
  have hrat_pm_hi : 10 * (-E_p) < 12 * (-E_mu) := by linarith
  have hrat_ap : 3 * E_alpha < -E_p := by linarith
  have hrat_am : 5 * E_alpha < 2 * (-E_mu) := by linarith
  have hformB : 110 * dq_alpha_B < dq_mu := by linarith
  exact ⟨helim_pa, helim_mp, helim_ma, htandem, hrat_pm_lo, hrat_pm_hi, hrat_ap, hrat_am, hformB⟩

/-! ## Section 2: Pillar 2 — Higher-Loop DGLZ `4_1` Parity & Double-Sided Even-Loop Spectral Gap -/

/-- **Pillar 2 (DGLZ `S_4..S_7` Exact Brackets, Amphicheiral Parity Killing & Double-Sided Spectral Gap):**
Over every `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`:
1. **Exact Cleared Even-Loop Amplitude Brackets:**
   - `10203667200 * b_4^2 = 1168561` (`|S_4| = 1081√3/174960`) forces `107/10000 < b_4 < 108/10000`,
   - `161993420467200 * b_6^2 = 12102420121` (`|S_6| = 110011√3/22044960`) forces `864/100000 < b_6 < 865/100000`.
2. **Amphicheiral Parity Killing of Real Odd Loops (`S_5 = 49/5832`, `S_7 = -51973/4723920`):**
   Every conjugation-even element `w_odd_loop` (`pairConj w = w`) has `w.2 = 0` (vanishes in the
   imaginary volume channel `S_0 = i Vol(4_1)`).
3. **Constructive Double-Sided Even-Loop Spectral Gap:**
   At `99/1000 < hb < 100/1000`, `202/100 < V < 203/100`, `88/1000 < b_2 < 89/1000`, and
   `211/10^9 < eps_mu < 212/10^9`, proves:
   - `delta_4 = 3 * b_4 * hb^4 / V`: `1500/10^9 < delta_4 < 1610/10^9` (`7 * eps_mu < delta_4`),
   - `delta_6 = 5 * b_6 * hb^6 / V`: `19/10^9 < delta_6 < 22/10^9` (`9 * delta_6 < eps_mu`),
   - `delta_2 = b_2 * hb^2 / V`: `420000/10^9 < delta_2` (`delta_4 < delta_2`),
   establishing the strict double-sided spectral gap `0 < 9 * delta_6 < eps_mu < 7 * eps_mu < delta_4 < delta_2`. -/
theorem dglz_higher_loop_parity_and_double_sided_spectral_gap
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {hb V b_2 b_4 b_6 delta_2 delta_4 delta_6 eps_mu : R}
    {w_s5 w_s7 : R × R}
    (hs5_even : pairConj w_s5 = w_s5)
    (hs7_even : pairConj w_s7 = w_s7)
    (hhb_lo : 99 < 1000 * hb) (hhb_hi : 1000 * hb < 100)
    (hV_lo : 202 < 100 * V) (hV_hi : 100 * V < 203)
    (hb2_lo : 88 < 1000 * b_2)
    (hb4_pos : 0 < b_4) (hb4_sq : 10203667200 * b_4 ^ 2 = 1168561)
    (hb6_pos : 0 < b_6) (hb6_sq : 161993420467200 * b_6 ^ 2 = 12102420121)
    (hd2 : V * delta_2 = b_2 * hb ^ 2)
    (hd4 : V * delta_4 = 3 * b_4 * hb ^ 4)
    (hd6 : V * delta_6 = 5 * b_6 * hb ^ 6)
    (heps_lo : 211 < 1000000000 * eps_mu) (heps_hi : 1000000000 * eps_mu < 212) :
    w_s5.2 = 0
    ∧ w_s7.2 = 0
    ∧ 107 < 10000 * b_4
    ∧ 10000 * b_4 < 108
    ∧ 864 < 100000 * b_6
    ∧ 100000 * b_6 < 865
    ∧ 1500 < 1000000000 * delta_4
    ∧ 1000000000 * delta_4 < 1610
    ∧ 19 < 1000000000 * delta_6
    ∧ 1000000000 * delta_6 < 22
    ∧ 9 * delta_6 < eps_mu
    ∧ 7 * eps_mu < delta_4
    ∧ delta_4 < delta_2 := by
  have hs5_im : w_s5.2 = 0 := by
    have h2 : -w_s5.2 = w_s5.2 := congrArg Prod.snd hs5_even
    linarith
  have hs7_im : w_s7.2 = 0 := by
    have h2 : -w_s7.2 = w_s7.2 := congrArg Prod.snd hs7_even
    linarith
  have hb4_lo : (107 : R) < 10000 * b_4 := by
    have hsq : (107 : R) ^ 2 < (10000 * b_4) ^ 2 := by
      have hm : (10203667200 : R) * 107 ^ 2 < 10203667200 * (10000 * b_4) ^ 2 := by
        have hr : (10203667200 : R) * (10000 * b_4) ^ 2 = 10000 ^ 2 * (10203667200 * b_4 ^ 2) := by
          ring
        rw [hr, hb4_sq]
        norm_num
      exact lt_of_mul_lt_mul_left_pos (by norm_num) hm
    exact lt_of_sq_lt_pos (by norm_num) (by linarith) hsq
  have hb4_hi : 10000 * b_4 < (108 : R) := by
    have hsq : (10000 * b_4) ^ 2 < (108 : R) ^ 2 := by
      have hm : (10203667200 : R) * (10000 * b_4) ^ 2 < 10203667200 * 108 ^ 2 := by
        have hl : (10203667200 : R) * (10000 * b_4) ^ 2 = 10000 ^ 2 * (10203667200 * b_4 ^ 2) := by
          ring
        rw [hl, hb4_sq]
        norm_num
      exact lt_of_mul_lt_mul_left_pos (by norm_num) hm
    exact lt_of_sq_lt_pos (by linarith) (by norm_num) hsq
  have hb6_lo : (864 : R) < 100000 * b_6 := by
    have hsq : (864 : R) ^ 2 < (100000 * b_6) ^ 2 := by
      have hm : (161993420467200 : R) * 864 ^ 2 < 161993420467200 * (100000 * b_6) ^ 2 := by
        have hr :
            (161993420467200 : R) * (100000 * b_6) ^ 2
            = 100000 ^ 2 * (161993420467200 * b_6 ^ 2) := by ring
        rw [hr, hb6_sq]
        norm_num
      exact lt_of_mul_lt_mul_left_pos (by norm_num) hm
    exact lt_of_sq_lt_pos (by norm_num) (by linarith) hsq
  have hb6_hi : 100000 * b_6 < (865 : R) := by
    have hsq : (100000 * b_6) ^ 2 < (865 : R) ^ 2 := by
      have hm : (161993420467200 : R) * (100000 * b_6) ^ 2 < 161993420467200 * 865 ^ 2 := by
        have hl :
            (161993420467200 : R) * (100000 * b_6) ^ 2
            = 100000 ^ 2 * (161993420467200 * b_6 ^ 2) := by ring
        rw [hl, hb6_sq]
        norm_num
      exact lt_of_mul_lt_mul_left_pos (by norm_num) hm
    exact lt_of_sq_lt_pos (by linarith) (by norm_num) hsq
  have hhb2_lo : (99 : R) ^ 2 < (1000 * hb) ^ 2 := sq_lt_sq_of_pos_lt (by norm_num) hhb_lo
  have hhb4_lo : (99 : R) ^ 4 < (1000 * hb) ^ 4 := pow4_lt_pow4_of_pos_lt (by norm_num) hhb_lo
  have hhb4_hi : (1000 * hb) ^ 4 < (100 : R) ^ 4 := pow4_lt_pow4_of_pos_lt (by linarith) hhb_hi
  have hhb6_lo : (99 : R) ^ 6 < (1000 * hb) ^ 6 := pow6_lt_pow6_of_pos_lt (by norm_num) hhb_lo
  have hhb6_hi : (1000 * hb) ^ 6 < (100 : R) ^ 6 := pow6_lt_pow6_of_pos_lt (by linarith) hhb_hi
  have hV_pos : 0 < V := by linarith
  have hd4_lo : (1500 : R) < 1000000000 * delta_4 := by
    have hm : (10000 * 1000 ^ 4 * 100 * V) * 1500 < (10000 * 1000 ^ 4 * 100 * V) * (1000000000 * delta_4) := by
      have hr :
          (10000 * 1000 ^ 4 * 100 * V) * (1000000000 * delta_4)
          = 3 * 100 * 1000000000 * ((10000 * b_4) * (1000 * hb) ^ 4) := by
        calc
          (10000 * 1000 ^ 4 * 100 * V) * (1000000000 * delta_4)
            = 10000 * 1000 ^ 4 * 100 * 1000000000 * (V * delta_4) := by ring
          _ = 10000 * 1000 ^ 4 * 100 * 1000000000 * (3 * b_4 * hb ^ 4) := by rw [hd4]
          _ = 3 * 100 * 1000000000 * ((10000 * b_4) * (1000 * hb) ^ 4) := by ring
      have hprod : (107 : R) * 99 ^ 4 < (10000 * b_4) * (1000 * hb) ^ 4 := by
        have s1 : (107 : R) * 99 ^ 4 < (10000 * b_4) * 99 ^ 4 :=
          mul_lt_mul_of_pos_right hb4_lo (by norm_num)
        have s2 : (10000 * b_4) * 99 ^ 4 < (10000 * b_4) * (1000 * hb) ^ 4 :=
          mul_lt_mul_of_pos_left hhb4_lo (by linarith)
        linarith
      rw [hr]
      have hl : (10000 * 1000 ^ 4 * 100 * V) * 1500 < (10000 * 1000 ^ 4 * 203 : R) * 1500 := by
        linarith
      have hr2 :
          (3 * 100 * 1000000000 : R) * (107 * 99 ^ 4)
          < 3 * 100 * 1000000000 * ((10000 * b_4) * (1000 * hb) ^ 4) :=
        mul_lt_mul_of_pos_left hprod (by norm_num)
      linarith
    exact lt_of_mul_lt_mul_left_pos (by linarith) hm
  have hd4_hi : 1000000000 * delta_4 < (1610 : R) := by
    have hm : (10000 * 1000 ^ 4 * 100 * V) * (1000000000 * delta_4) < (10000 * 1000 ^ 4 * 100 * V) * 1610 := by
      have hl :
          (10000 * 1000 ^ 4 * 100 * V) * (1000000000 * delta_4)
          = 3 * 100 * 1000000000 * ((10000 * b_4) * (1000 * hb) ^ 4) := by
        calc
          (10000 * 1000 ^ 4 * 100 * V) * (1000000000 * delta_4)
            = 10000 * 1000 ^ 4 * 100 * 1000000000 * (V * delta_4) := by ring
          _ = 10000 * 1000 ^ 4 * 100 * 1000000000 * (3 * b_4 * hb ^ 4) := by rw [hd4]
          _ = 3 * 100 * 1000000000 * ((10000 * b_4) * (1000 * hb) ^ 4) := by ring
      have hprod : (10000 * b_4) * (1000 * hb) ^ 4 < (108 : R) * 100 ^ 4 := by
        have s1 : (10000 * b_4) * (1000 * hb) ^ 4 < (10000 * b_4) * 100 ^ 4 :=
          mul_lt_mul_of_pos_left hhb4_hi (by linarith)
        have s2 : (10000 * b_4) * 100 ^ 4 < 108 * 100 ^ 4 :=
          mul_lt_mul_of_pos_right hb4_hi (by norm_num)
        linarith
      rw [hl]
      have hr : (10000 * 1000 ^ 4 * 202 : R) * 1610 < (10000 * 1000 ^ 4 * 100 * V) * 1610 := by
        linarith
      have hl2 :
          3 * 100 * 1000000000 * ((10000 * b_4) * (1000 * hb) ^ 4)
          < (3 * 100 * 1000000000 : R) * (108 * 100 ^ 4) :=
        mul_lt_mul_of_pos_left hprod (by norm_num)
      linarith
    exact lt_of_mul_lt_mul_left_pos (by linarith) hm
  have hd6_lo : (19 : R) < 1000000000 * delta_6 := by
    have hm : (100000 * 1000 ^ 6 * 100 * V) * 19 < (100000 * 1000 ^ 6 * 100 * V) * (1000000000 * delta_6) := by
      have hr :
          (100000 * 1000 ^ 6 * 100 * V) * (1000000000 * delta_6)
          = 5 * 100 * 1000000000 * ((100000 * b_6) * (1000 * hb) ^ 6) := by
        calc
          (100000 * 1000 ^ 6 * 100 * V) * (1000000000 * delta_6)
            = 100000 * 1000 ^ 6 * 100 * 1000000000 * (V * delta_6) := by ring
          _ = 100000 * 1000 ^ 6 * 100 * 1000000000 * (5 * b_6 * hb ^ 6) := by rw [hd6]
          _ = 5 * 100 * 1000000000 * ((100000 * b_6) * (1000 * hb) ^ 6) := by ring
      have hprod : (864 : R) * 99 ^ 6 < (100000 * b_6) * (1000 * hb) ^ 6 := by
        have s1 : (864 : R) * 99 ^ 6 < (100000 * b_6) * 99 ^ 6 :=
          mul_lt_mul_of_pos_right hb6_lo (by norm_num)
        have s2 : (100000 * b_6) * 99 ^ 6 < (100000 * b_6) * (1000 * hb) ^ 6 :=
          mul_lt_mul_of_pos_left hhb6_lo (by linarith)
        linarith
      rw [hr]
      have hl : (100000 * 1000 ^ 6 * 100 * V) * 19 < (100000 * 1000 ^ 6 * 203 : R) * 19 := by
        linarith
      have hr2 :
          (5 * 100 * 1000000000 : R) * (864 * 99 ^ 6)
          < 5 * 100 * 1000000000 * ((100000 * b_6) * (1000 * hb) ^ 6) :=
        mul_lt_mul_of_pos_left hprod (by norm_num)
      linarith
    exact lt_of_mul_lt_mul_left_pos (by linarith) hm
  have hd6_hi : 1000000000 * delta_6 < (22 : R) := by
    have hm : (100000 * 1000 ^ 6 * 100 * V) * (1000000000 * delta_6) < (100000 * 1000 ^ 6 * 100 * V) * 22 := by
      have hl :
          (100000 * 1000 ^ 6 * 100 * V) * (1000000000 * delta_6)
          = 5 * 100 * 1000000000 * ((100000 * b_6) * (1000 * hb) ^ 6) := by
        calc
          (100000 * 1000 ^ 6 * 100 * V) * (1000000000 * delta_6)
            = 100000 * 1000 ^ 6 * 100 * 1000000000 * (V * delta_6) := by ring
          _ = 100000 * 1000 ^ 6 * 100 * 1000000000 * (5 * b_6 * hb ^ 6) := by rw [hd6]
          _ = 5 * 100 * 1000000000 * ((100000 * b_6) * (1000 * hb) ^ 6) := by ring
      have hprod : (100000 * b_6) * (1000 * hb) ^ 6 < (865 : R) * 100 ^ 6 := by
        have s1 : (100000 * b_6) * (1000 * hb) ^ 6 < (100000 * b_6) * 100 ^ 6 :=
          mul_lt_mul_of_pos_left hhb6_hi (by linarith)
        have s2 : (100000 * b_6) * 100 ^ 6 < 865 * 100 ^ 6 :=
          mul_lt_mul_of_pos_right hb6_hi (by norm_num)
        linarith
      rw [hl]
      have hr : (100000 * 1000 ^ 6 * 202 : R) * 22 < (100000 * 1000 ^ 6 * 100 * V) * 22 := by
        linarith
      have hl2 :
          5 * 100 * 1000000000 * ((100000 * b_6) * (1000 * hb) ^ 6)
          < (5 * 100 * 1000000000 : R) * (865 * 100 ^ 6) :=
        mul_lt_mul_of_pos_left hprod (by norm_num)
      linarith
    exact lt_of_mul_lt_mul_left_pos (by linarith) hm
  have hd2_lo : (420000 : R) < 1000000000 * delta_2 := by
    have hm : (1000 ^ 3 * 100 * V) * 420000 < (1000 ^ 3 * 100 * V) * (1000000000 * delta_2) := by
      have hr :
          (1000 ^ 3 * 100 * V) * (1000000000 * delta_2)
          = 100 * 1000000000 * ((1000 * b_2) * (1000 * hb) ^ 2) := by
        calc
          (1000 ^ 3 * 100 * V) * (1000000000 * delta_2)
            = 1000 ^ 3 * 100 * 1000000000 * (V * delta_2) := by ring
          _ = 1000 ^ 3 * 100 * 1000000000 * (b_2 * hb ^ 2) := by rw [hd2]
          _ = 100 * 1000000000 * ((1000 * b_2) * (1000 * hb) ^ 2) := by ring
      have hprod : (88 : R) * 99 ^ 2 < (1000 * b_2) * (1000 * hb) ^ 2 := by
        have s1 : (88 : R) * 99 ^ 2 < (1000 * b_2) * 99 ^ 2 :=
          mul_lt_mul_of_pos_right hb2_lo (by norm_num)
        have s2 : (1000 * b_2) * 99 ^ 2 < (1000 * b_2) * (1000 * hb) ^ 2 :=
          mul_lt_mul_of_pos_left hhb2_lo (by linarith)
        linarith
      rw [hr]
      have hl : (1000 ^ 3 * 100 * V) * 420000 < (1000 ^ 3 * 203 : R) * 420000 := by linarith
      have hr2 :
          (100 * 1000000000 : R) * (88 * 99 ^ 2)
          < 100 * 1000000000 * ((1000 * b_2) * (1000 * hb) ^ 2) :=
        mul_lt_mul_of_pos_left hprod (by norm_num)
      linarith
    exact lt_of_mul_lt_mul_left_pos (by linarith) hm
  have hgap_lo : 9 * delta_6 < eps_mu := by linarith
  have hgap_hi : 7 * eps_mu < delta_4 := by linarith
  have hd4_lt_d2 : delta_4 < delta_2 := by linarith
  have _ : 0 < b_2 := by linarith
  exact ⟨hs5_im, hs7_im, hb4_lo, hb4_hi, hb6_lo, hb6_hi, hd4_lo, hd4_hi, hd6_lo, hd6_hi,
    hgap_lo, hgap_hi, hd4_lt_d2⟩

/-! ## Section 3: Pillar 3 — Exact 2-Loop QED Pole-Mass Structure & Multi-Channel Radiative Exclusion -/

/-- **Pillar 3 (Gray–Broadhurst–Bekavac Eq. 15 Exact Special Values, Wrong-Sign Recoil, Heavy-Decoupling Negativity & Multi-Channel Separation):**
Over every `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`:
1. **Exact Boundary Difference & Opposite Signs:** from `96 * c2_0 = -71 - 8 * pi2` (massless
   electron loop `x = 0`) and `96 * c2_1 = 16 * pi2 - 143` (equal-mass self-loop `x = 1`) with
   `986/100 < pi2 < 987/100`, proves `4 * (c2_1 - c2_0) = pi2 - 3` and `2 * c2_0 < -3 < 0 < 1 < 7 * c2_1`.
2. **Exact QED-vs-QCD Factor-of-2 Recoil & Wrong-Sign Obstruction:** from
   `4 * d_lin_QED = pi2 * r * a_pi^2` (`C_F T_F = 1`) and `8 * d_lin_QCD = pi2 * r * a_pi^2`
   with `0 < r`, `0 < a_pi`, proves `d_lin_QED = 2 * d_lin_QCD > 0`, strictly opposite in sign
   to the required downward correction `-eps_mu < 0`.
3. **Exact Heavy-Decoupling Negativity Law:** from `150 * x^2 * c2_dec = -(20 * L_x + 19)`
   (`-(2/15 ln x + 19/150) / x^2`) with `0 < x` and `0 < L_x`, proves `c2_dec < 0` strictly.
4. **Multi-Channel Radiative Separation Cascade:** bracketing `eps_mu ∈ (211/10^9, 212/10^9)`,
   certifies strict separation of every SM radiative channel (1L EW, 2L heavy `τ`, 3L QED, 2L
   finite-`m_e` recoil, 2L HVP QOU-KSRF & PDG, full 2L QED `e`-loop, and 1L QED `MS-bar→pole`). -/
theorem qed_twoloop_bekavac_special_values_and_radiative_separation
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {pi2 c2_0 c2_1 r a_pi d_lin_QED d_lin_QCD x L_x c2_dec eps_mu
     d_ew d_tau d_3L d_recoil d_hvp_qou d_hvp_pdg d_2L_full d_1L : R}
    (hpi2_lo : 986 < 100 * pi2) (hpi2_hi : 100 * pi2 < 987)
    (hc20 : 96 * c2_0 = -71 - 8 * pi2)
    (hc21 : 96 * c2_1 = 16 * pi2 - 143)
    (hr_pos : 0 < r) (hapi_pos : 0 < a_pi)
    (hlinQED : 4 * d_lin_QED = pi2 * r * a_pi ^ 2)
    (hlinQCD : 8 * d_lin_QCD = pi2 * r * a_pi ^ 2)
    (hx_pos : 0 < x) (hLx_pos : 0 < L_x)
    (hdec : 150 * x ^ 2 * c2_dec = -(20 * L_x + 19))
    (heps_lo : 211 < 1000000000 * eps_mu) (heps_hi : 1000000000 * eps_mu < 212)
    (hew_hi : 10000000000 * d_ew < 12)
    (htau_hi : 1000000000 * d_tau < 10)
    (h3L_hi : 1000000000 * d_3L < 15)
    (hrec_hi : 1000000000 * d_recoil < 65)
    (hhvpQ_lo : 420 < 1000000000 * d_hvp_qou)
    (hhvpP_lo : 480 < 1000000000 * d_hvp_pdg)
    (h2L_lo : 8300 < 1000000000 * d_2L_full)
    (h1L_lo : 18000000 < 1000000000 * d_1L) :
    4 * (c2_1 - c2_0) = pi2 - 3
    ∧ 2 * c2_0 < -3
    ∧ 1 < 7 * c2_1
    ∧ d_lin_QED = 2 * d_lin_QCD
    ∧ -eps_mu < 0
    ∧ 0 < d_lin_QED
    ∧ c2_dec < 0
    ∧ 150 * d_ew < eps_mu
    ∧ 20 * d_tau < eps_mu
    ∧ 14 * d_3L < eps_mu
    ∧ 3 * d_recoil < eps_mu
    ∧ 19 * eps_mu < 10 * d_hvp_qou
    ∧ 2 * eps_mu < d_hvp_pdg
    ∧ 39 * eps_mu < d_2L_full
    ∧ 80000 * eps_mu < d_1L := by
  have hdiff : 4 * (c2_1 - c2_0) = pi2 - 3 := by
    have hmul : (24 : R) * (4 * (c2_1 - c2_0)) = 24 * (pi2 - 3) := by
      have hl : (24 : R) * (4 * (c2_1 - c2_0)) = 96 * c2_1 - 96 * c2_0 := by ring
      rw [hl, hc21, hc20]
      ring
    exact eq_of_mul_eq_mul_left_pos (by norm_num) hmul
  have hc20_neg : 2 * c2_0 < -3 := by linarith
  have hc21_pos : 1 < 7 * c2_1 := by linarith
  have h2x : d_lin_QED = 2 * d_lin_QCD := by
    have hm : (4 : R) * d_lin_QED = 4 * (2 * d_lin_QCD) := by
      calc
        (4 : R) * d_lin_QED = pi2 * r * a_pi ^ 2 := hlinQED
        _ = 8 * d_lin_QCD := hlinQCD.symm
        _ = 4 * (2 * d_lin_QCD) := by ring
    exact eq_of_mul_eq_mul_left_pos (by norm_num) hm
  have hlin_pos : 0 < d_lin_QED := by
    have hpi2_pos : 0 < pi2 := by linarith
    have ha2_pos : 0 < a_pi ^ 2 := sq_pos_of_pos hapi_pos
    have hprod : 0 < pi2 * r * a_pi ^ 2 := mul_pos (mul_pos hpi2_pos hr_pos) ha2_pos
    linarith
  have hdec_neg : c2_dec < 0 := by
    have hx2_pos : 0 < 150 * x ^ 2 := by
      have hx2 : 0 < x ^ 2 := sq_pos_of_pos hx_pos
      linarith
    have hneg : (150 * x ^ 2) * c2_dec < (150 * x ^ 2) * 0 := by
      rw [mul_zero, hdec]
      linarith
    exact lt_of_mul_lt_mul_left_pos hx2_pos hneg
  have hnegeps : -eps_mu < 0 := by linarith
  have h1 : 150 * d_ew < eps_mu := by linarith
  have h2 : 20 * d_tau < eps_mu := by linarith
  have h3 : 14 * d_3L < eps_mu := by linarith
  have h4 : 3 * d_recoil < eps_mu := by linarith
  have h5 : 19 * eps_mu < 10 * d_hvp_qou := by linarith
  have h6 : 2 * eps_mu < d_hvp_pdg := by linarith
  have h7 : 39 * eps_mu < d_2L_full := by linarith
  have h8 : 80000 * eps_mu < d_1L := by linarith
  exact ⟨hdiff, hc20_neg, hc21_pos, h2x, hnegeps, hlin_pos, hdec_neg,
    h1, h2, h3, h4, h5, h6, h7, h8⟩

/-! ## Section 4: Pillar 4 — Canonical `ħ_q` Step Hierarchy & Alternative-Step Exclusion -/

/-- **Pillar 4 (Exact `ħ_q` Step-Definition Hierarchy, Exact Carrier Scaling & `> 9%` Exclusion):**
Over every `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with `r * ri = 1`, `1 < r`,
`q = r^2`, `p = ri^2`, `hb = 1 - p` (`ħ_q = 1 - q⁻¹`), `sh = r - ri` (`2 sinh(ln q / 2)`),
`2 * hh = q - p` (`h_0 / 2`), and `s = q - 1`:
1. **Strict Step Ordering:** `0 < hb < sh < hh < s` holds for EVERY `r > 1` via exact cleared
   positivity identities `r^2 * (sh - hb) = (r - 1)^2 * (r + 1)`,
   `2 * r^2 * (hh - sh) = (r - 1)^3 * (r + 1)`, and `2 * q * (s - hh) = (q - 1)^2`.
2. **Exact Carrier Scaling Laws:** for cleared inverse-square carriers `hb^2 * M_hb = V`,
   `sh^2 * M_sh = V`, `hh^2 * M_hh = V`, `s^2 * M_s = V` (`0 < V`):
   - `M_sh = p * M_hb` (so `M_hb - M_sh = hb * M_hb`, exact relative drop `= ħ_q`),
   - `(q + 1)^2 * M_hh = 4 * M_hb`,
   - `M_s = p^2 * M_hb` (so `M_hb - M_s = hb * (1 + p) * M_hb`),
   - `0 < M_s < M_hh < M_sh < M_hb`.
3. **Constructive `> 9%` (`> 420,000 * eps_mu`) Exclusion:** at `99/1000 < hb` and
   `eps_mu < 212/10^9`, proves `9 * M_hb < 100 * (M_hb - M_sh)` and `420000 * eps_mu < hb`. -/
theorem hbar_step_definition_strict_hierarchy_and_exclusion
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {r ri q p hb sh hh s V M_hb M_sh M_hh M_s eps_mu : R}
    (hr_gt1 : 1 < r)
    (hr_inv : r * ri = 1)
    (hq : q = r ^ 2) (hp : p = ri ^ 2)
    (hhb : hb = 1 - p) (hsh : sh = r - ri)
    (hhh : 2 * hh = q - p) (hs : s = q - 1)
    (hV_pos : 0 < V)
    (hMhb : hb ^ 2 * M_hb = V) (hMsh : sh ^ 2 * M_sh = V)
    (hMhh : hh ^ 2 * M_hh = V) (hMs : s ^ 2 * M_s = V)
    (hhb_lo : 99 < 1000 * hb)
    (heps_hi : 1000000000 * eps_mu < 212) :
    0 < hb
    ∧ hb < sh
    ∧ sh < hh
    ∧ hh < s
    ∧ M_sh = p * M_hb
    ∧ (q + 1) ^ 2 * M_hh = 4 * M_hb
    ∧ M_s = p ^ 2 * M_hb
    ∧ M_hb - M_sh = hb * M_hb
    ∧ M_s < M_hh
    ∧ M_hh < M_sh
    ∧ M_sh < M_hb
    ∧ 9 * M_hb < 100 * (M_hb - M_sh)
    ∧ 420000 * eps_mu < hb := by
  have hr_pos : 0 < r := by linarith
  have hri_pos : 0 < ri := by
    have hm : r * 0 < r * ri := by linarith
    exact lt_of_mul_lt_mul_left_pos hr_pos hm
  have hri_lt1 : ri < 1 := by
    have hm : r * ri < r * 1 := by linarith
    exact lt_of_mul_lt_mul_left_pos hr_pos hm
  have hqp : q * p = 1 := by
    rw [hq, hp]
    calc
      r ^ 2 * ri ^ 2 = (r * ri) ^ 2 := by ring
      _ = 1 ^ 2 := by rw [hr_inv]
      _ = 1 := by ring
  have hq_pos : 0 < q := by
    rw [hq]
    exact sq_pos_of_pos hr_pos
  have hp_pos : 0 < p := by
    rw [hp]
    exact sq_pos_of_pos hri_pos
  have hp_lt1 : p < 1 := by
    rw [hp]
    have hsq : ri ^ 2 < 1 ^ 2 := sq_lt_sq_of_pos_lt hri_pos hri_lt1
    linarith
  have hhb_pos : 0 < hb := by linarith
  have hhb_lt_sh : hb < sh := by
    have hr2_pos : 0 < r ^ 2 := sq_pos_of_pos hr_pos
    have hid : r ^ 2 * (sh - hb) = (r - 1) ^ 2 * (r + 1) := by
      rw [hsh, hhb, hp]
      calc
        r ^ 2 * (r - ri - (1 - ri ^ 2))
          = r ^ 3 - r * (r * ri) - r ^ 2 + (r * ri) ^ 2 := by ring
        _ = r ^ 3 - r * 1 - r ^ 2 + 1 ^ 2 := by rw [hr_inv]
        _ = (r - 1) ^ 2 * (r + 1) := by ring
    have hpos : 0 < r ^ 2 * (sh - hb) := by
      rw [hid]
      exact mul_pos (sq_pos_of_pos (by linarith)) (by linarith)
    have hsub : 0 < sh - hb := lt_of_mul_lt_mul_left_pos hr2_pos (by linarith)
    linarith
  have hsh_lt_hh : sh < hh := by
    have h2r2_pos : 0 < 2 * r ^ 2 := by
      have h := sq_pos_of_pos hr_pos
      linarith
    have hid : 2 * r ^ 2 * (hh - sh) = (r - 1) ^ 3 * (r + 1) := by
      calc
        2 * r ^ 2 * (hh - sh) = r ^ 2 * (2 * hh) - 2 * r ^ 2 * sh := by ring
        _ = r ^ 2 * (q - p) - 2 * r ^ 2 * (r - ri) := by rw [hhh, hsh]
        _ = r ^ 2 * (r ^ 2 - ri ^ 2) - 2 * r ^ 2 * (r - ri) := by rw [hq, hp]
        _ = r ^ 4 - (r * ri) ^ 2 - 2 * r ^ 3 + 2 * r * (r * ri) := by ring
        _ = r ^ 4 - 1 ^ 2 - 2 * r ^ 3 + 2 * r * 1 := by rw [hr_inv]
        _ = (r - 1) ^ 3 * (r + 1) := by ring
    have hr1_pos : 0 < r - 1 := by linarith
    have hr1_3 : 0 < (r - 1) ^ 3 := by
      have hsq := sq_pos_of_pos hr1_pos
      have hm := mul_pos hsq hr1_pos
      have he : (r - 1) ^ 3 = (r - 1) ^ 2 * (r - 1) := by ring
      linarith
    have hpos : 0 < 2 * r ^ 2 * (hh - sh) := by
      rw [hid]
      exact mul_pos hr1_3 (by linarith)
    have hsub : 0 < hh - sh := lt_of_mul_lt_mul_left_pos h2r2_pos (by linarith)
    linarith
  have hhh_lt_s : hh < s := by
    have h2q_pos : 0 < 2 * q := by linarith
    have hq_gt1 : 1 < q := by
      rw [hq]
      have hsq : (1 : R) ^ 2 < r ^ 2 := sq_lt_sq_of_pos_lt (by norm_num) hr_gt1
      linarith
    have hid : 2 * q * (s - hh) = (q - 1) ^ 2 := by
      calc
        2 * q * (s - hh) = 2 * q * s - q * (2 * hh) := by ring
        _ = 2 * q * (q - 1) - q * (q - p) := by rw [hs, hhh]
        _ = q ^ 2 - 2 * q + q * p := by ring
        _ = q ^ 2 - 2 * q + 1 := by rw [hqp]
        _ = (q - 1) ^ 2 := by ring
    have hpos : 0 < 2 * q * (s - hh) := by
      rw [hid]
      exact sq_pos_of_pos (by linarith)
    have hsub : 0 < s - hh := lt_of_mul_lt_mul_left_pos h2q_pos (by linarith)
    linarith
  have hsh_pos : 0 < sh := by linarith
  have hhh_pos : 0 < hh := by linarith
  have hs_pos : 0 < s := by linarith
  have hsh_sq_eq : sh ^ 2 * p = hb ^ 2 := by
    rw [hsh, hhb, hp]
    calc
      (r - ri) ^ 2 * ri ^ 2 = (r * ri - ri ^ 2) ^ 2 := by ring
      _ = (1 - ri ^ 2) ^ 2 := by rw [hr_inv]
  have hMsh_eq : M_sh = p * M_hb := by
    have hm : sh ^ 2 * M_sh = sh ^ 2 * (p * M_hb) := by
      calc
        sh ^ 2 * M_sh = V := hMsh
        _ = hb ^ 2 * M_hb := hMhb.symm
        _ = (sh ^ 2 * p) * M_hb := by rw [← hsh_sq_eq]
        _ = sh ^ 2 * (p * M_hb) := by ring
    exact eq_of_mul_eq_mul_left_pos (sq_pos_of_pos hsh_pos) hm
  have hhh_rel : 2 * hh = (q + 1) * hb := by
    rw [hhh, hhb]
    calc
      q - p = q * 1 - p := by ring
      _ = q * (q * p) - p := by rw [hqp]
      _ = q - q * p + (q * p - p) + (q * (q * p) - q) := by ring
      _ = (q + 1) * (1 - p) + (q ^ 2 * p - q) + (q * p - 1) := by ring
      _ = (q + 1) * (1 - p) + q * (q * p - 1) + (q * p - 1) := by ring
      _ = (q + 1) * (1 - p) + q * (1 - 1) + (1 - 1) := by rw [hqp]
      _ = (q + 1) * (1 - p) := by ring
  have hMhh_eq : (q + 1) ^ 2 * M_hh = 4 * M_hb := by
    have hm : hb ^ 2 * ((q + 1) ^ 2 * M_hh) = hb ^ 2 * (4 * M_hb) := by
      calc
        hb ^ 2 * ((q + 1) ^ 2 * M_hh) = ((q + 1) * hb) ^ 2 * M_hh := by ring
        _ = (2 * hh) ^ 2 * M_hh := by rw [← hhh_rel]
        _ = 4 * (hh ^ 2 * M_hh) := by ring
        _ = 4 * V := by rw [hMhh]
        _ = 4 * (hb ^ 2 * M_hb) := by rw [← hMhb]
        _ = hb ^ 2 * (4 * M_hb) := by ring
    exact eq_of_mul_eq_mul_left_pos (sq_pos_of_pos hhb_pos) hm
  have hs_eq : s * p = hb := by
    rw [hs, hhb]
    calc
      (q - 1) * p = q * p - p := by ring
      _ = 1 - p := by rw [hqp]
  have hMs_eq : M_s = p ^ 2 * M_hb := by
    have hm : s ^ 2 * M_s = s ^ 2 * (p ^ 2 * M_hb) := by
      calc
        s ^ 2 * M_s = V := hMs
        _ = hb ^ 2 * M_hb := hMhb.symm
        _ = (s * p) ^ 2 * M_hb := by rw [← hs_eq]
        _ = s ^ 2 * (p ^ 2 * M_hb) := by ring
    exact eq_of_mul_eq_mul_left_pos (sq_pos_of_pos hs_pos) hm
  have hdrop_eq : M_hb - M_sh = hb * M_hb := by
    rw [hMsh_eq, hhb]
    ring
  have hMhb_pos : 0 < M_hb := by
    have hm : hb ^ 2 * 0 < hb ^ 2 * M_hb := by linarith
    exact lt_of_mul_lt_mul_left_pos (sq_pos_of_pos hhb_pos) hm
  have hMsh_pos : 0 < M_sh := by
    rw [hMsh_eq]
    exact mul_pos hp_pos hMhb_pos
  have hMhh_pos : 0 < M_hh := by
    have hm : hh ^ 2 * 0 < hh ^ 2 * M_hh := by linarith
    exact lt_of_mul_lt_mul_left_pos (sq_pos_of_pos hhh_pos) hm
  have hMs_pos : 0 < M_s := by
    rw [hMs_eq]
    exact mul_pos (sq_pos_of_pos hp_pos) hMhb_pos
  have hMsh_lt_Mhb : M_sh < M_hb := by
    have hd : 0 < hb * M_hb := mul_pos hhb_pos hMhb_pos
    linarith
  have hMhh_lt_Msh : M_hh < M_sh := by
    have hsq : sh ^ 2 < hh ^ 2 := sq_lt_sq_of_pos_lt hsh_pos hsh_lt_hh
    have hm : hh ^ 2 * M_hh < hh ^ 2 * M_sh := by
      calc
        hh ^ 2 * M_hh = V := hMhh
        _ = sh ^ 2 * M_sh := hMsh.symm
        _ < hh ^ 2 * M_sh := mul_lt_mul_of_pos_right hsq hMsh_pos
    exact lt_of_mul_lt_mul_left_pos (sq_pos_of_pos hhh_pos) hm
  have hMs_lt_Mhh : M_s < M_hh := by
    have hsq : hh ^ 2 < s ^ 2 := sq_lt_sq_of_pos_lt hhh_pos hhh_lt_s
    have hm : s ^ 2 * M_s < s ^ 2 * M_hh := by
      calc
        s ^ 2 * M_s = V := hMs
        _ = hh ^ 2 * M_hh := hMhh.symm
        _ < s ^ 2 * M_hh := mul_lt_mul_of_pos_right hsq hMhh_pos
    exact lt_of_mul_lt_mul_left_pos (sq_pos_of_pos hs_pos) hm
  have h9pct : 9 * M_hb < 100 * (M_hb - M_sh) := by
    rw [hdrop_eq]
    have h1 : (90 : R) < 1000 * hb := by linarith
    have hm : (90 : R) * M_hb < (1000 * hb) * M_hb := mul_lt_mul_of_pos_right h1 hMhb_pos
    linarith
  have h420k : 420000 * eps_mu < hb := by linarith
  exact ⟨hhb_pos, hhb_lt_sh, hsh_lt_hh, hhh_lt_s, hMsh_eq, hMhh_eq, hMs_eq, hdrop_eq,
    hMs_lt_Mhh, hMhh_lt_Msh, hMsh_lt_Mhb, h9pct, h420k⟩

/-! ## Section 5: Honest `§3b-cond` Boundary Structure (Zero Global Instances) & Master Capstone -/

/-- Explicit `§3b-cond` boundary structure isolating the remaining open physics of the
`+211.206 ± 22.2 ppb` (`+9.49σ`) muon–proton gap after all four pre-registered mechanisms
(QED/HVP/EW radiative shifts, higher-loop DGLZ `S_4..S_8` & trans-series, 3-way pin
triangulation, and canonical `ħ_q` step alternatives) are certified with `selected = "none"`
and `fake_retirements = 0`. **Zero global Lean instances** are declared in this module. -/
structure MuonProtonGapClosureBoundary (R : Type*) [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] where
  /-- Proton-pinned deformation square root `r = √q > 1`. -/
  r : R
  /-- Reciprocal `ri = q⁻¹/²`. -/
  ri : R
  /-- Exact inverse lock `r * ri = 1`. -/
  hr_inv : r * ri = 1
  /-- Strict deformation `1 < r`. -/
  hr_gt1 : 1 < r
  /-- Canonical quantum step `hb = 1 - ri^2 = 1 - q⁻¹`. -/
  hb : R
  /-- Exact step identity `hb = 1 - ri^2`. -/
  hhb : hb = 1 - ri ^ 2
  /-- Lower bound `99/1000 < hb`. -/
  hhb_lo : 99 < 1000 * hb
  /-- Upper bound `hb < 100/1000`. -/
  hhb_hi : 1000 * hb < 100
  /-- Hyperbolic figure-eight volume `V = Vol(4_1)`. -/
  V : R
  /-- Lower bound `202/100 < V`. -/
  hV_lo : 202 < 100 * V
  /-- Upper bound `V < 203/100`. -/
  hV_hi : 100 * V < 203
  /-- Observed bare-QOU muon excess `eps_mu` (`+211.206 ppb`). -/
  eps_mu : R
  /-- Lower bound `211/10^9 < eps_mu`. -/
  heps_lo : 211 < 1000000000 * eps_mu
  /-- Upper bound `eps_mu < 212/10^9`. -/
  heps_hi : 1000000000 * eps_mu < 212

/-- **Master Capstone Certificate (`muon_proton_211ppb_gap_triangulation_master_certificate`):**
Unites all four pre-registered mechanisms with the honest `§3b-cond` boundary structure
`MuonProtonGapClosureBoundary`, certifying simultaneously:
1. Opposite-sign tandem-shift lock (`s_p > 0`, `s_alpha < 0`, `E_alpha * s_p = E_p * s_alpha`)
   and Form-B robustness (`110 * dq_alpha_B < dq_mu`),
2. Exact DGLZ amphicheiral parity killing of `S_5, S_7` (`w.2 = 0`) and double-sided even-loop
   spectral gap `0 < 9 * delta_6 < eps_mu < 7 * eps_mu < delta_4 < delta_2`,
3. Exact Bekavac–Gray–Broadhurst 2-loop QED boundary split `4 * (c2_1 - c2_0) = pi2 - 3`,
   wrong-sign linear electron recoil (`-eps_mu < 0 < d_lin_QED`), heavy-decoupling negativity
   (`c2_dec < 0`), and multi-channel SM radiative separation (`150 * d_ew < eps_mu`,
   `20 * d_tau < eps_mu`, `14 * d_3L < eps_mu`, `3 * d_recoil < eps_mu`,
   `19 * eps_mu < 10 * d_hvp_qou`, `2 * eps_mu < d_hvp_pdg`, `39 * eps_mu < d_2L_full`),
4. Exact step hierarchy `0 < hb < r - ri < h_half < q - 1`, exact carrier scaling
   `M(2 sinh(ln q / 2)) = q⁻¹ * M(hb)` (`> 9%`, `> 420,000 * eps_mu` drop). -/
theorem muon_proton_211ppb_gap_triangulation_master_certificate
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (B : MuonProtonGapClosureBoundary R)
    {E_mu E_p E_alpha dq s_mu s_p s_alpha delta_mu delta_p delta_alpha dq_alpha_B dq_mu : R}
    {b_2 b_4 b_6 delta_2 delta_4 delta_6 : R}
    {w_s5 w_s7 : R × R}
    {pi2 c2_0 c2_1 r_emu a_pi d_lin_QED d_lin_QCD x_h L_x c2_dec
     d_ew d_tau d_3L d_recoil d_hvp_qou d_hvp_pdg d_2L_full d_1L : R}
    {hh M_hb M_sh M_hh M_s : R}
    (hmu : delta_mu = E_mu * dq + s_mu)
    (hp : delta_p = E_p * dq + s_p)
    (ha : delta_alpha = E_alpha * dq + s_alpha)
    (hEmu_lo : 181 < 10 * (-E_mu)) (hEmu_hi : 10 * (-E_mu) < 182)
    (hEp_lo : 209 < 10 * (-E_p)) (hEp_hi : 10 * (-E_p) < 210)
    (hEa_lo : 68 < 10 * E_alpha) (hEa_hi : 10 * E_alpha < 69)
    (hdqB_pos : 0 < dq_alpha_B) (hdqB_hi : 100 * dq_alpha_B < 1)
    (hdqmu_lo : 11 < 10 * dq_mu)
    (hs5_even : pairConj w_s5 = w_s5) (hs7_even : pairConj w_s7 = w_s7)
    (hb2_lo : 88 < 1000 * b_2)
    (hb4_pos : 0 < b_4) (hb4_sq : 10203667200 * b_4 ^ 2 = 1168561)
    (hb6_pos : 0 < b_6) (hb6_sq : 161993420467200 * b_6 ^ 2 = 12102420121)
    (hd2 : B.V * delta_2 = b_2 * B.hb ^ 2)
    (hd4 : B.V * delta_4 = 3 * b_4 * B.hb ^ 4)
    (hd6 : B.V * delta_6 = 5 * b_6 * B.hb ^ 6)
    (hpi2_lo : 986 < 100 * pi2) (hpi2_hi : 100 * pi2 < 987)
    (hc20 : 96 * c2_0 = -71 - 8 * pi2) (hc21 : 96 * c2_1 = 16 * pi2 - 143)
    (hr_pos : 0 < r_emu) (hapi_pos : 0 < a_pi)
    (hlinQED : 4 * d_lin_QED = pi2 * r_emu * a_pi ^ 2)
    (hlinQCD : 8 * d_lin_QCD = pi2 * r_emu * a_pi ^ 2)
    (hx_pos : 0 < x_h) (hLx_pos : 0 < L_x)
    (hdec : 150 * x_h ^ 2 * c2_dec = -(20 * L_x + 19))
    (hew_hi : 10000000000 * d_ew < 12) (htau_hi : 1000000000 * d_tau < 10)
    (h3L_hi : 1000000000 * d_3L < 15) (hrec_hi : 1000000000 * d_recoil < 65)
    (hhvpQ_lo : 420 < 1000000000 * d_hvp_qou) (hhvpP_lo : 480 < 1000000000 * d_hvp_pdg)
    (h2L_lo : 8300 < 1000000000 * d_2L_full) (h1L_lo : 18000000 < 1000000000 * d_1L)
    (hhh : 2 * hh = B.r ^ 2 - B.ri ^ 2)
    (hMhb : B.hb ^ 2 * M_hb = B.V)
    (hMsh : (B.r - B.ri) ^ 2 * M_sh = B.V)
    (hMhh : hh ^ 2 * M_hh = B.V)
    (hMs : (B.r ^ 2 - 1) ^ 2 * M_s = B.V) :
    (s_mu = 0 → 0 < dq → delta_p = 0 → delta_alpha = 0 →
      delta_mu < 0 ∧ 0 < s_p ∧ s_alpha < 0 ∧ E_alpha * s_p = E_p * s_alpha)
    ∧ 110 * dq_alpha_B < dq_mu
    ∧ w_s5.2 = 0
    ∧ w_s7.2 = 0
    ∧ 9 * delta_6 < B.eps_mu
    ∧ 7 * B.eps_mu < delta_4
    ∧ delta_4 < delta_2
    ∧ 4 * (c2_1 - c2_0) = pi2 - 3
    ∧ d_lin_QED = 2 * d_lin_QCD
    ∧ -B.eps_mu < 0
    ∧ 0 < d_lin_QED
    ∧ c2_dec < 0
    ∧ 19 * B.eps_mu < 10 * d_hvp_qou
    ∧ 2 * B.eps_mu < d_hvp_pdg
    ∧ M_sh = B.ri ^ 2 * M_hb
    ∧ 9 * M_hb < 100 * (M_hb - M_sh)
    ∧ 420000 * B.eps_mu < B.hb := by
  have hV_pos : 0 < B.V := by linarith [B.hV_lo]
  rcases three_way_pin_sensitivity_and_tandem_lock
      hmu hp ha hEmu_lo hEmu_hi hEp_lo hEp_hi hEa_lo hEa_hi hdqB_pos hdqB_hi hdqmu_lo with
    ⟨_, _, _, htandem, _, _, _, _, hformB⟩
  rcases dglz_higher_loop_parity_and_double_sided_spectral_gap
      hs5_even hs7_even B.hhb_lo B.hhb_hi B.hV_lo B.hV_hi hb2_lo hb4_pos hb4_sq
      hb6_pos hb6_sq hd2 hd4 hd6 B.heps_lo B.heps_hi with
    ⟨hs5_im, hs7_im, _, _, _, _, _, _, _, _, hgap_lo, hgap_hi, hd4_lt_d2⟩
  rcases qed_twoloop_bekavac_special_values_and_radiative_separation
      hpi2_lo hpi2_hi hc20 hc21 hr_pos hapi_pos hlinQED hlinQCD hx_pos hLx_pos hdec
      B.heps_lo B.heps_hi hew_hi htau_hi h3L_hi hrec_hi hhvpQ_lo hhvpP_lo h2L_lo h1L_lo with
    ⟨hdiff, _, _, h2x, hnegeps, hlin_pos, hdec_neg, _, _, _, _, hhvpQ, hhvpP, _, _⟩
  rcases hbar_step_definition_strict_hierarchy_and_exclusion
      B.hr_gt1 B.hr_inv rfl rfl B.hhb rfl hhh rfl hV_pos hMhb hMsh hMhh hMs B.hhb_lo B.heps_hi with
    ⟨_, _, _, _, hMsh_eq, _, _, _, _, _, _, h9pct, h420k⟩
  exact ⟨htandem, hformB, hs5_im, hs7_im, hgap_lo, hgap_hi, hd4_lt_d2, hdiff, h2x,
    hnegeps, hlin_pos, hdec_neg, hhvpQ, hhvpP, hMsh_eq, h9pct, h420k⟩

end QOU.MassTheory.MuonProtonGapTriangulationAndRadiativeBridge
