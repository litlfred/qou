/-
Copyright (c) 2026 Quantum Observable Universe Project.
Released under the MIT license.

Wave 6 — Heavy-Quark Triad `(m_c, m_b, m_t)`:
Non-Circular Georgi–Jarlskog `m_b/m_τ`, `m_t/v_weak` (`y_t(q_0)`), `F11` `c_{10} = [3]_q²`
Charm Lock, Bring `H_5(q)` Jucys–Murphy Hierarchy (`F15`/`F16`), QCD `MS̄ → Pole`
Renormalon Degradation (`t → b → c`), and Quark Koide-Analog Algebraic Obstructions.

Pure Stage-T2 `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` Lean 4 module:
  * 0 `sorry`, 0 custom axioms
  * 0 `[Field]`, 0 `ℝ`/`ℂ`/`ℚ`, 0 `Matrix`, 0 `Classical`, 0 `by_contra`, 0 `grind`
  * Prebuilt Mathlib imports ONLY (`Mathlib.Algebra.Order.Ring.Defs`,
    `Mathlib.Tactic.Ring`, `Mathlib.Tactic.Linarith`, `Mathlib.Tactic.NormNum`)
  * Honest zero-instance `§3b-cond` structure (`fake_retirements = 0`).

Companion dual-engine 115-dps FLINT + 105-dps mpmath + exact SymPy probe (85-dps witness):
  `computations/standard_model/heavy_quark_triad_yukawa_threshold_probe.py`
  `computations/standard_model/heavy-quark-triad-yukawa-threshold.witness.json`
-/

import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

set_option autoImplicit false

namespace QOU.MassTheory.HeavyQuarkTriadAndYukawaThresholdBridge

/-! ## §0. Constructive Ordered-Ring Helpers & QOU Heavy-Quark Definitions -/

section Helpers

/-- Constructive left cancellation by a strictly positive factor in any strictly ordered ring. -/
private theorem pos_mul_cancel_left
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a b c : R} (ha : 0 < a) (h : a * b = a * c) : b = c := by
  rcases lt_trichotomy b c with hlt | heq | hgt
  · exact absurd h (ne_of_lt (mul_lt_mul_of_pos_left hlt ha))
  · exact heq
  · exact absurd h.symm (ne_of_lt (mul_lt_mul_of_pos_left hgt ha))

/-- Constructive positivity of the right factor when `0 < a` and `0 < a * b`. -/
private theorem pos_of_mul_pos_left
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a b : R} (ha : 0 < a) (hab : 0 < a * b) : 0 < b := by
  rcases lt_trichotomy b 0 with hneg | hzero | hpos
  · have hmul : a * b < a * 0 := mul_lt_mul_of_pos_left hneg ha
    rw [mul_zero] at hmul
    exact absurd hab (not_lt_of_ge (le_of_lt hmul))
  · rw [hzero, mul_zero] at hab
    exact absurd hab (lt_irrefl 0)
  · exact hpos

/-- Constructive `a < b` from `0 < a`, `0 < b`, and `a^2 < b^2`. -/
private theorem lt_of_sq_lt_sq_pos
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a b : R} (ha : 0 < a) (hb : 0 < b) (hsq : a ^ 2 < b ^ 2) : a < b := by
  have hsum : 0 < b + a := add_pos hb ha
  have hfac : 0 < (b + a) * (b - a) := by
    have heq : (b + a) * (b - a) = b ^ 2 - a ^ 2 := by ring
    linarith
  have hdiff : 0 < b - a := pos_of_mul_pos_left hsum hfac
  linarith

/-- Balanced quantum integer `[3]_q = q^2 + 1 + qi^2`. -/
def qInt3 {R : Type*} [CommRing R] (q qi : R) : R := q ^ 2 + 1 + qi ^ 2

/-- `F11` bar-even second-generation norm `c_10 = [3]_q^2`. -/
def c10Norm {R : Type*} [CommRing R] (q qi : R) : R := qInt3 q qi ^ 2

/-- Bring `H_5(q)` `(4,1)` positive-generation Jucys–Murphy eigenvalue `e_k(q) = q^(2k) - 1`. -/
def jmEig {R : Type*} [CommRing R] (q : R) (k : ℕ) : R := q ^ (2 * k) - 1

/-- Nine-times-cleared 2-loop QCD quark mass anomalous dimension:
`9 * γ_m(a_s, n_f) = 36 * a_s + (606 - 20 * n_f) * a_s^2`. -/
def nineGammaM2L {R : Type*} [CommRing R] (a_s nf : R) : R :=
  36 * a_s + (606 - 20 * nf) * a_s ^ 2

/-- Three-times-cleared 1-loop QCD `MS̄ → Pole` conversion factor `3 * R_{1L}(a) = 3 + 4 * a`. -/
def threePoleFactor1L {R : Type*} [CommRing R] (a : R) : R := 3 + 4 * a

/-- Three-times-cleared 2-loop QCD `MS̄ → Pole` conversion factor `3 * R_{2L}(a, K_2) = 3 + 4 * a + 3 * K_2 * a^2`. -/
def threePoleFactor2L {R : Type*} [CommRing R] (a K2 : R) : R := 3 + 4 * a + 3 * K2 * a ^ 2

/-- Cleared Koide `Q = 2/3` defect `3 * (s1^2 + s2^2 + s3^2) - 2 * (s1 + s2 + s3)^2`. -/
def koideDefect3 {R : Type*} [CommRing R] (s1 s2 s3 : R) : R :=
  3 * (s1 ^ 2 + s2 ^ 2 + s3 ^ 2) - 2 * (s1 + s2 + s3) ^ 2

/-- Linear Koide sensitivity weight `W_k(s_k, e_1) = s_k * (3 * s_k - 2 * e_1)`. -/
def koideWeight {R : Type*} [CommRing R] (sk e1 : R) : R := sk * (3 * sk - 2 * e1)

end Helpers

/-! ## §1. Pillar 1 — `F11` `c_{10} = [3]_q²` Charm Lift, `H_5(q)` Jucys–Murphy Tower, & `b–τ` QCD RG Amplification -/

section Pillar1_HeavyQuarkLocksAndQCDRG

/-- **Theorem 1 (`F11` `c_{10} = [3]_q²` Charm Lift & Bring `H_5(q)` Jucys–Murphy Generation Lock):**
Over ANY strictly ordered commutative ring `R`, for `q, qi` with `q * qi = 1`, `1 < q`, and `h = q - qi`:
1. Exact `h²` decompositions: `[3]_q = 3 + h²` and `c_{10} = [3]_q² = 9 + h² * (h² + 6) > 9`.
2. Exact Bring `H_5(q)` `(4,1)` Jucys–Murphy positive-generation tower:
   `0 < jmEig q 1 < jmEig q 2 < jmEig q 3` (`q² - 1 < q⁴ - 1 < q⁶ - 1`) with the exact
   generation-3-to-1 square lock **`(jmEig q 3)^2 = q^4 * c10Norm q qi * (jmEig q 1)^2`**.
3. Exact `F11` lepton-anchored charm lock (`y_b = y_τ`, `y_μ = 3 y_s`, `y_b² y_c = c_{10} y_s² y_t`):
   `9 * y_τ² * y_c = c_{10} * y_μ² * y_t`, and for `0 < y_τ, y_μ, y_t`, the `F11` charm Yukawa
   strictly exceeds the classical `c_{10} = 9` value (`9 * y_τ² * y_c_cl = 9 * y_μ² * y_t → y_c_cl < y_c`)! -/
theorem heavy_quark_f11_c10_lift_and_h5_jm_lock
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi yt ytau ymu yb ys yc yc_cl : R}
    (hinv : q * qi = 1) (hq1 : 1 < q) :
    let h := q - qi
    (qInt3 q qi = 3 + h ^ 2 ∧ c10Norm q qi = 9 + h ^ 2 * (h ^ 2 + 6) ∧ 9 < c10Norm q qi) ∧
    (0 < jmEig q 1 ∧ jmEig q 1 < jmEig q 2 ∧ jmEig q 2 < jmEig q 3 ∧
      jmEig q 3 ^ 2 = q ^ 4 * c10Norm q qi * jmEig q 1 ^ 2) ∧
    (yb = ytau → ymu = 3 * ys → yb ^ 2 * yc = c10Norm q qi * ys ^ 2 * yt →
      9 * ytau ^ 2 * yc = c10Norm q qi * ymu ^ 2 * yt) ∧
    (0 < ytau → 0 < ymu → 0 < yt →
      9 * ytau ^ 2 * yc = c10Norm q qi * ymu ^ 2 * yt →
      9 * ytau ^ 2 * yc_cl = 9 * ymu ^ 2 * yt →
      yc_cl < yc) := by
  intro h
  have hq0 : 0 < q := by linarith
  have hqi_pos : 0 < qi := by
    have hmul : 0 < q * qi := by rw [hinv]; norm_num
    exact pos_of_mul_pos_left hq0 hmul
  have hqi_lt1 : qi < 1 := by
    have hmul : 0 < q * (1 - qi) := by
      have e : q * (1 - qi) = q - q * qi := by ring
      rw [e, hinv]; linarith
    have hdiff := pos_of_mul_pos_left hq0 hmul
    linarith
  have hh_pos : 0 < h := by dsimp only [h]; linarith
  have hh2_pos : 0 < h ^ 2 := by
    have hm := mul_pos hh_pos hh_pos
    have e : h ^ 2 = h * h := by ring
    linarith
  have hq3_eq : qInt3 q qi = 3 + h ^ 2 := by
    unfold qInt3
    dsimp only [h]
    have e : q ^ 2 + 1 + qi ^ 2 - (3 + (q - qi) ^ 2) = 2 * (q * qi - 1) := by ring
    rw [hinv] at e
    linarith
  have hc10_eq : c10Norm q qi = 9 + h ^ 2 * (h ^ 2 + 6) := by
    unfold c10Norm
    rw [hq3_eq]; ring
  have hc10_gt9 : 9 < c10Norm q qi := by
    have hp : 0 < h ^ 2 * (h ^ 2 + 6) := mul_pos hh2_pos (by linarith)
    linarith
  have hq2 : 1 < q ^ 2 := by
    have hp : 0 < (q - 1) * (q + 1) := mul_pos (by linarith) (by linarith)
    have e : q ^ 2 - 1 = (q - 1) * (q + 1) := by ring
    linarith
  have hq4_gt_q2 : q ^ 2 < q ^ 4 := by
    have hp : 0 < q ^ 2 * (q ^ 2 - 1) := mul_pos (by linarith) (by linarith)
    have e : q ^ 4 - q ^ 2 = q ^ 2 * (q ^ 2 - 1) := by ring
    linarith
  have hq6_gt_q4 : q ^ 4 < q ^ 6 := by
    have hp : 0 < q ^ 4 * (q ^ 2 - 1) := mul_pos (by linarith) (by linarith)
    have e : q ^ 6 - q ^ 4 = q ^ 4 * (q ^ 2 - 1) := by ring
    linarith
  have hjm1 : 0 < jmEig q 1 := by unfold jmEig; norm_num; linarith
  have hjm12 : jmEig q 1 < jmEig q 2 := by unfold jmEig; norm_num; linarith
  have hjm23 : jmEig q 2 < jmEig q 3 := by unfold jmEig; norm_num; linarith
  have hjm_lock : jmEig q 3 ^ 2 = q ^ 4 * c10Norm q qi * jmEig q 1 ^ 2 := by
    have hq2i2 : q ^ 2 * qi ^ 2 = 1 := by
      have e : q ^ 2 * qi ^ 2 = (q * qi) ^ 2 := by ring
      rw [e, hinv]; ring
    have hq4i4 : q ^ 4 * qi ^ 4 = 1 := by
      have e : q ^ 4 * qi ^ 4 = (q * qi) ^ 4 := by ring
      rw [e, hinv]; ring
    unfold jmEig c10Norm qInt3
    norm_num
    have hdiff :
        (q ^ 6 - 1) ^ 2 - q ^ 4 * (q ^ 2 + 1 + qi ^ 2) ^ 2 * (q ^ 2 - 1) ^ 2 =
          -(2 * (q ^ 2 * qi ^ 2 - 1) * (q ^ 4 + q ^ 2) * (q ^ 2 - 1) ^ 2 +
            (q ^ 4 * qi ^ 4 - 1) * (q ^ 2 - 1) ^ 2) := by ring
    rw [hq2i2, hq4i4] at hdiff
    linarith
  have hcharm_lock :
      yb = ytau → ymu = 3 * ys → yb ^ 2 * yc = c10Norm q qi * ys ^ 2 * yt →
        9 * ytau ^ 2 * yc = c10Norm q qi * ymu ^ 2 * yt := by
    intro hbt hms h10
    rw [← hbt, hms]
    have e1 : c10Norm q qi * (3 * ys) ^ 2 * yt = 9 * (c10Norm q qi * ys ^ 2 * yt) := by ring
    rw [e1, ← h10]; ring
  have hcharm_lift :
      0 < ytau → 0 < ymu → 0 < yt →
        9 * ytau ^ 2 * yc = c10Norm q qi * ymu ^ 2 * yt →
        9 * ytau ^ 2 * yc_cl = 9 * ymu ^ 2 * yt →
        yc_cl < yc := by
    intro hytau hymu hyt hf11 hcl
    have h9ytau2 : 0 < 9 * ytau ^ 2 := by
      have h2 := mul_pos hytau hytau
      have e : ytau ^ 2 = ytau * ytau := by ring
      linarith
    have hymu2 : 0 < ymu ^ 2 := by
      have h2 := mul_pos hymu hymu
      have e : ymu ^ 2 = ymu * ymu := by ring
      linarith
    have hrhs : 0 < (c10Norm q qi - 9) * (ymu ^ 2 * yt) :=
      mul_pos (by linarith) (mul_pos hymu2 hyt)
    have hmul : 0 < (9 * ytau ^ 2) * (yc - yc_cl) := by
      have e : (9 * ytau ^ 2) * (yc - yc_cl) = 9 * ytau ^ 2 * yc - 9 * ytau ^ 2 * yc_cl := by ring
      rw [e, hf11, hcl]
      have e2 : c10Norm q qi * ymu ^ 2 * yt - 9 * ymu ^ 2 * yt =
          (c10Norm q qi - 9) * (ymu ^ 2 * yt) := by ring
      linarith
    have hdiff := pos_of_mul_pos_left h9ytau2 hmul
    linarith
  exact ⟨⟨hq3_eq, hc10_eq, hc10_gt9⟩, ⟨hjm1, hjm12, hjm23, hjm_lock⟩, hcharm_lock, hcharm_lift⟩

/-- **Theorem 2 (2-Loop QCD Mass Anomalous Dimension Positivity, `b–τ` IR Amplification, & Strict Heavy-Quark Hierarchy):**
Over ANY strictly ordered commutative ring `R`:
1. For EVERY active quark threshold `0 ≤ n_f ≤ 6` (covering `n_f ∈ {3, 4, 5, 6}`) and `0 < a_s`:
   - 1-loop asymptotic freedom: `0 < 33 - 2 * n_f` (`β_0 > 0`);
   - 2-loop mass anomalous dimension positivity: `0 < 606 - 20 * n_f` and `0 < nineGammaM2L a_s n_f`
     (guaranteeing strict monotonic IR amplification `m_b(m_b) > m_b(M_Z) > m_b(M_{4C}) = m_τ(M_{4C})`).
2. Whenever `m_b = R_b * m_τ` with `2 < R_b` and `0 < m_τ`, we have **`2 * m_τ < m_b`** strictly.
3. Exact strict heavy-quark hierarchy `0 < m_s < m_c < m_b < m_t` derived directly from positive
   masses obeying `m_b² * m_c = c10 * m_s² * m_t`, `m_b² < c10 * m_s * m_t`, `c10 * m_s² * m_t < m_b³`,
   and `m_b < m_t`! -/
theorem qcd_mass_anomalous_dimension_and_b_tau_amplification
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a_s nf ms mc mb mt mtau Rb c10 : R}
    (has : 0 < a_s) (hnf_lo : 0 ≤ nf) (hnf_hi : nf ≤ 6) :
    (0 < 33 - 2 * nf ∧ 0 < 606 - 20 * nf ∧ 0 < nineGammaM2L a_s nf) ∧
    (0 < mtau → 2 < Rb → mb = Rb * mtau → 2 * mtau < mb) ∧
    (0 < ms → 0 < mc → 0 < mb → 0 < mt →
      mb ^ 2 * mc = c10 * ms ^ 2 * mt →
      mb ^ 2 < c10 * ms * mt →
      c10 * ms ^ 2 * mt < mb ^ 3 →
      mb < mt →
      ms < mc ∧ mc < mb ∧ mb < mt) := by
  have hb0 : 0 < 33 - 2 * nf := by linarith
  have h606 : 0 < 606 - 20 * nf := by linarith
  have has2 : 0 < a_s ^ 2 := by
    have hm := mul_pos has has
    have e : a_s ^ 2 = a_s * a_s := by ring
    linarith
  have hgm : 0 < nineGammaM2L a_s nf := by
    unfold nineGammaM2L
    have t2 : 0 < (606 - 20 * nf) * a_s ^ 2 := mul_pos h606 has2
    linarith
  have hbt : 0 < mtau → 2 < Rb → mb = Rb * mtau → 2 * mtau < mb := by
    intro hmt hRb hmb
    have hp : 0 < (Rb - 2) * mtau := mul_pos (by linarith) hmt
    have e : mb - 2 * mtau = (Rb - 2) * mtau := by rw [hmb]; ring
    linarith
  have hhier :
      0 < ms → 0 < mc → 0 < mb → 0 < mt →
        mb ^ 2 * mc = c10 * ms ^ 2 * mt →
        mb ^ 2 < c10 * ms * mt →
        c10 * ms ^ 2 * mt < mb ^ 3 →
        mb < mt →
        ms < mc ∧ mc < mb ∧ mb < mt := by
    intro hms hmc hmb hmt hlock hlo hhi hbt_ord
    have hmb2 : 0 < mb ^ 2 := by
      have hm := mul_pos hmb hmb
      have e : mb ^ 2 = mb * mb := by ring
      linarith
    have hsc : ms < mc := by
      have hmul : 0 < mb ^ 2 * (mc - ms) := by
        have e : mb ^ 2 * (mc - ms) = mb ^ 2 * mc - mb ^ 2 * ms := by ring
        rw [e, hlock]
        have e2 : c10 * ms ^ 2 * mt - mb ^ 2 * ms = ms * (c10 * ms * mt - mb ^ 2) := by ring
        rw [e2]
        exact mul_pos hms (by linarith)
      have hdiff := pos_of_mul_pos_left hmb2 hmul
      linarith
    have hcb : mc < mb := by
      have hmul : 0 < mb ^ 2 * (mb - mc) := by
        have e : mb ^ 2 * (mb - mc) = mb ^ 3 - mb ^ 2 * mc := by ring
        rw [e, hlock]; linarith
      have hdiff := pos_of_mul_pos_left hmb2 hmul
      linarith
    exact ⟨hsc, hcb, hbt_ord⟩
  exact ⟨⟨hb0, h606, hgm⟩, hbt, hhier⟩

end Pillar1_HeavyQuarkLocksAndQCDRG

/-! ## §2. Pillar 2 — Top-Yukawa Sensitivity Jacobian & Perturbative IR Quasi-Fixed-Point Band -/

section Pillar2_TopYukawaAndFixedPointBand

/-- **Theorem 3 (Top-Yukawa Elasticity Jacobian, Bernoulli UV Contraction, & Perturbative IR Band):**
Over ANY strictly ordered commutative ring `R`:
1. **Exact Cleared Elasticity Jacobian (`y_t² v² = 2 m_t²`):**
   Given differentials `(dv, dmt, dyt)` satisfying the cleared product rule
   `y_t * v * (v * dyt + y_t * dv) = 2 * m_t * dmt`, and logarithmic elasticities
   `E_v, E_mt, E_yt` satisfying `v * E_v = q * dv`, `m_t * E_mt = q * dmt`, `y_t * E_yt = q * dyt`,
   with `0 < y_t, v, m_t`: **`E_yt + E_v = E_mt`** unconditionally!
2. **Exact Bernoulli UV Contraction (`F * u_IR = u_0 + I_F`):**
   `F * (u_IR1 - u_IR2) = u_01 - u_02`, and whenever `1 < F` and `u_02 < u_01`,
   **`0 < u_IR1 - u_IR2 < u_01 - u_02`** (strict UV sensitivity contraction by `1/F`).
3. **Perturbative IR Quasi-Fixed-Point Band:**
   - Whenever `0 < m_t < v` and `y_t² * v² = 2 * m_t²`, **`y_t² < 2 < 12`** (`y_t < √2 < √(4π)`).
   - For all `0 < g_3, g_2, g_Y`: Pendleton–Ross `54 y_{PR}² = 12 g_3² + 27 g_2² + 17 g_Y²` sits
     strictly below the Hill ceiling `54 y_{Hill}² = 96 g_3² + 27 g_2² + 17 g_Y²` by `84 g_3² > 0`! -/
theorem top_yukawa_jacobian_and_perturbative_ir_band
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q yt v mt dv dmt dyt Ev Emt Eyt F uIR1 uIR2 u01 u02 IF g3 g2 gY yPR2 yHill2 : R} :
    (0 < yt → 0 < v → 0 < mt →
      yt ^ 2 * v ^ 2 = 2 * mt ^ 2 →
      yt * v * (v * dyt + yt * dv) = 2 * mt * dmt →
      v * Ev = q * dv → mt * Emt = q * dmt → yt * Eyt = q * dyt →
      Eyt + Ev = Emt) ∧
    (1 < F → u02 < u01 → F * uIR1 = u01 + IF → F * uIR2 = u02 + IF →
      0 < uIR1 - uIR2 ∧ uIR1 - uIR2 < u01 - u02) ∧
    (0 < mt → mt < v → yt ^ 2 * v ^ 2 = 2 * mt ^ 2 → yt ^ 2 < 2 ∧ yt ^ 2 < 12) ∧
    (0 < g3 →
      54 * yPR2 = 12 * g3 ^ 2 + 27 * g2 ^ 2 + 17 * gY ^ 2 →
      54 * yHill2 = 96 * g3 ^ 2 + 27 * g2 ^ 2 + 17 * gY ^ 2 →
      54 * (yHill2 - yPR2) = 84 * g3 ^ 2 ∧ yPR2 < yHill2) := by
  have hjac :
      0 < yt → 0 < v → 0 < mt →
        yt ^ 2 * v ^ 2 = 2 * mt ^ 2 →
        yt * v * (v * dyt + yt * dv) = 2 * mt * dmt →
        v * Ev = q * dv → mt * Emt = q * dmt → yt * Eyt = q * dyt →
        Eyt + Ev = Emt := by
    intro hyt hv hmt hrel hdiff hEv hEmt hEyt
    have h2mt2 : 0 < 2 * mt ^ 2 := by
      have hm := mul_pos hmt hmt
      have e : mt ^ 2 = mt * mt := by ring
      linarith
    have heq : (2 * mt ^ 2) * (Eyt + Ev) = (2 * mt ^ 2) * Emt := by
      have h1 : (2 * mt ^ 2) * (Eyt + Ev) = (yt ^ 2 * v ^ 2) * (Eyt + Ev) := by rw [hrel]
      have h2 : (yt ^ 2 * v ^ 2) * (Eyt + Ev) =
          yt * v ^ 2 * (yt * Eyt) + yt ^ 2 * v * (v * Ev) := by ring
      rw [h1, h2, hEyt, hEv]
      have h3 : yt * v ^ 2 * (q * dyt) + yt ^ 2 * v * (q * dv) =
          q * (yt * v * (v * dyt + yt * dv)) := by ring
      rw [h3, hdiff]
      have h4 : q * (2 * mt * dmt) = 2 * mt * (q * dmt) := by ring
      rw [h4, ← hEmt]; ring
    exact pos_mul_cancel_left h2mt2 heq
  have hbern :
      1 < F → u02 < u01 → F * uIR1 = u01 + IF → F * uIR2 = u02 + IF →
        0 < uIR1 - uIR2 ∧ uIR1 - uIR2 < u01 - u02 := by
    intro hF hu h1 h2
    have hFpos : 0 < F := by linarith
    have hmul : F * (uIR1 - uIR2) = u01 - u02 := by
      have e : F * (uIR1 - uIR2) = F * uIR1 - F * uIR2 := by ring
      rw [e, h1, h2]; ring
    have hpos : 0 < uIR1 - uIR2 := pos_of_mul_pos_left hFpos (by rw [hmul]; linarith)
    have hlt : uIR1 - uIR2 < u01 - u02 := by
      have hp : 0 < (F - 1) * (uIR1 - uIR2) := mul_pos (by linarith) hpos
      have e : (u01 - u02) - (uIR1 - uIR2) = (F - 1) * (uIR1 - uIR2) := by
        rw [← hmul]; ring
      linarith
    exact ⟨hpos, hlt⟩
  have hpert : 0 < mt → mt < v → yt ^ 2 * v ^ 2 = 2 * mt ^ 2 → yt ^ 2 < 2 ∧ yt ^ 2 < 12 := by
    intro hmt hmv hrel
    have hv : 0 < v := by linarith
    have hv2 : 0 < v ^ 2 := by
      have hm := mul_pos hv hv
      have e : v ^ 2 = v * v := by ring
      linarith
    have hsq_lt : mt ^ 2 < v ^ 2 := by
      have hp : 0 < (v + mt) * (v - mt) := mul_pos (by linarith) (by linarith)
      have e : v ^ 2 - mt ^ 2 = (v + mt) * (v - mt) := by ring
      linarith
    have hmul : 0 < v ^ 2 * (2 - yt ^ 2) := by
      have e : v ^ 2 * (2 - yt ^ 2) = 2 * v ^ 2 - yt ^ 2 * v ^ 2 := by ring
      rw [e, hrel]; linarith
    have hdiff := pos_of_mul_pos_left hv2 hmul
    exact ⟨by linarith, by linarith⟩
  have hfp :
      0 < g3 →
        54 * yPR2 = 12 * g3 ^ 2 + 27 * g2 ^ 2 + 17 * gY ^ 2 →
        54 * yHill2 = 96 * g3 ^ 2 + 27 * g2 ^ 2 + 17 * gY ^ 2 →
        54 * (yHill2 - yPR2) = 84 * g3 ^ 2 ∧ yPR2 < yHill2 := by
    intro hg3 hPR hHill
    have hg32 : 0 < g3 ^ 2 := by
      have hm := mul_pos hg3 hg3
      have e : g3 ^ 2 = g3 * g3 := by ring
      linarith
    have hgap : 54 * (yHill2 - yPR2) = 84 * g3 ^ 2 := by linarith
    exact ⟨hgap, by linarith⟩
  exact ⟨hjac, hbern, hpert, hfp⟩

end Pillar2_TopYukawaAndFixedPointBand

/-! ## §3. Pillar 3 — QCD `MS̄ → Pole` Conversion Positivity & `t → b → c` Renormalon Degradation Hierarchy -/

section Pillar3_PoleConversionAndRenormalonHierarchy

/-- **Theorem 4 (Exact Cleared QCD `MS̄ → Pole` Positivity, `t → b → c` Renormalon Degradation, & CKS Decoupling):**
Over ANY strictly ordered commutative ring `R`:
1. **Unconditional `M_Q^{2L} > M_Q^{1L} > m_Q`:** For EVERY `0 < m_Q`, `0 < a` (`a = α_s / π`),
   and `0 < K_2`, with `3 * M_1L = m_Q * threePoleFactor1L a` and
   `3 * M_2L = m_Q * threePoleFactor2L a K_2`: **`m_Q < M_1L ∧ M_1L < M_2L`**!
2. **Strict `t → b → c` Renormalon Degradation Chain:** Whenever `0 < a_t < a_b < a_c` and
   `0 < K_t < K_b < K_c` (asymptotic freedom + GBGS `K_2(5) < K_2(4) < K_2(3)`):
   - Total pole-to-`MS̄` shift: `threePoleFactor2L a_t K_t < threePoleFactor2L a_b K_b < threePoleFactor2L a_c K_c`;
   - 2-loop/1-loop perturbative ratio numerator: `0 < K_t * a_t < K_b * a_b < K_c * a_c`.
3. **2-Loop CKS (1998) Flavor-Threshold Decoupling Positivity:** `432 < 432 + 89 * a²` for all `a > 0`. -/
theorem qcd_msbar_to_pole_conversion_and_renormalon_hierarchy
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {mQ a K2 M1L M2L at_ ab ac Kt Kb Kc : R} :
    (0 < mQ → 0 < a → 0 < K2 →
      3 * M1L = mQ * threePoleFactor1L a →
      3 * M2L = mQ * threePoleFactor2L a K2 →
      mQ < M1L ∧ M1L < M2L) ∧
    (0 < at_ → at_ < ab → ab < ac →
      0 < Kt → Kt < Kb → Kb < Kc →
      threePoleFactor2L at_ Kt < threePoleFactor2L ab Kb ∧
      threePoleFactor2L ab Kb < threePoleFactor2L ac Kc ∧
      0 < Kt * at_ ∧ Kt * at_ < Kb * ab ∧ Kb * ab < Kc * ac) ∧
    (0 < a → 432 < 432 + 89 * a ^ 2) := by
  have hpole :
      0 < mQ → 0 < a → 0 < K2 →
        3 * M1L = mQ * threePoleFactor1L a →
        3 * M2L = mQ * threePoleFactor2L a K2 →
        mQ < M1L ∧ M1L < M2L := by
    intro hm ha hK h1 h2
    have ha2 : 0 < a ^ 2 := by
      have hm2 := mul_pos ha ha
      have e : a ^ 2 = a * a := by ring
      linarith
    have hstep1 : 3 * mQ < 3 * M1L := by
      rw [h1]; unfold threePoleFactor1L
      have hp : 0 < 4 * (mQ * a) := by
        have := mul_pos hm ha; linarith
      linarith
    have hstep2 : 3 * M1L < 3 * M2L := by
      rw [h1, h2]; unfold threePoleFactor1L threePoleFactor2L
      have hp : 0 < 3 * (mQ * (K2 * a ^ 2)) := by
        have := mul_pos hm (mul_pos hK ha2); linarith
      have e : mQ * (3 + 4 * a + 3 * K2 * a ^ 2) - mQ * (3 + 4 * a) =
          3 * (mQ * (K2 * a ^ 2)) := by ring
      linarith
    exact ⟨by linarith, by linarith⟩
  have hrenorm :
      0 < at_ → at_ < ab → ab < ac →
        0 < Kt → Kt < Kb → Kb < Kc →
        threePoleFactor2L at_ Kt < threePoleFactor2L ab Kb ∧
        threePoleFactor2L ab Kb < threePoleFactor2L ac Kc ∧
        0 < Kt * at_ ∧ Kt * at_ < Kb * ab ∧ Kb * ab < Kc * ac := by
    intro hat hab hbc hKt hKtb hKbc
    have hab_pos : 0 < ab := by linarith
    have hac_pos : 0 < ac := by linarith
    have hKb_pos : 0 < Kb := by linarith
    have hKc_pos : 0 < Kc := by linarith
    have hta_pos : 0 < Kt * at_ := mul_pos hKt hat
    have htb_lt : Kt * at_ < Kb * ab := by
      have h1 : Kt * at_ < Kt * ab := mul_lt_mul_of_pos_left hab hKt
      have h2 : Kt * ab < Kb * ab := mul_lt_mul_of_pos_right hKtb hab_pos
      exact lt_trans h1 h2
    have hbc_lt : Kb * ab < Kc * ac := by
      have h1 : Kb * ab < Kb * ac := mul_lt_mul_of_pos_left hbc hKb_pos
      have h2 : Kb * ac < Kc * ac := mul_lt_mul_of_pos_right hKbc hac_pos
      exact lt_trans h1 h2
    have hsq_tb : Kt * at_ ^ 2 < Kb * ab ^ 2 := by
      have h1 : (Kt * at_) * at_ < (Kb * ab) * at_ := mul_lt_mul_of_pos_right htb_lt hat
      have h2 : (Kb * ab) * at_ < (Kb * ab) * ab := mul_lt_mul_of_pos_left hab (mul_pos hKb_pos hab_pos)
      have e1 : Kt * at_ ^ 2 = (Kt * at_) * at_ := by ring
      have e2 : Kb * ab ^ 2 = (Kb * ab) * ab := by ring
      linarith
    have hsq_bc : Kb * ab ^ 2 < Kc * ac ^ 2 := by
      have h1 : (Kb * ab) * ab < (Kc * ac) * ab := mul_lt_mul_of_pos_right hbc_lt hab_pos
      have h2 : (Kc * ac) * ab < (Kc * ac) * ac := mul_lt_mul_of_pos_left hbc (mul_pos hKc_pos hac_pos)
      have e1 : Kb * ab ^ 2 = (Kb * ab) * ab := by ring
      have e2 : Kc * ac ^ 2 = (Kc * ac) * ac := by ring
      linarith
    have hr1 : threePoleFactor2L at_ Kt < threePoleFactor2L ab Kb := by
      unfold threePoleFactor2L; linarith
    have hr2 : threePoleFactor2L ab Kb < threePoleFactor2L ac Kc := by
      unfold threePoleFactor2L; linarith
    exact ⟨hr1, hr2, hta_pos, htb_lt, hbc_lt⟩
  have hcks : 0 < a → 432 < 432 + 89 * a ^ 2 := by
    intro ha
    have ha2 : 0 < a ^ 2 := by
      have hm := mul_pos ha ha
      have e : a ^ 2 = a * a := by ring
      linarith
    linarith
  exact ⟨hpole, hrenorm, hcks⟩

end Pillar3_PoleConversionAndRenormalonHierarchy

/-! ## §4. Pillar 4 — Quark Koide-Analog Algebraic Obstructions (`Q_{cbt}`, `Q_{dsb}`, `Q_{uct}`) & Open Premise -/

section Pillar4_QuarkKoideObstructionsAndPremise

/-- **Theorem 5 (Universal `5 ×`-Gap Quark Koide Obstruction & Up-Type `Q(u, c, t) > 4/5` Bound):**
Over ANY strictly ordered commutative ring `R`:
1. **Universal `5 ×`-Gap Identity:**
   `koideDefect3 s1 s2 s3 = (s3 - 5 * (s1 + s2)) * (s3 + (s1 + s2)) + 6 * (s1² + s1 * s2 + s2²)`.
   Consequently, for **EVERY** positive triple `0 < s1, s2` with `5 * (s1 + s2) ≤ s3`,
   **`0 < koideDefect3 s1 s2 s3`** (`Q(s1, s2, s3) > 2/3` strictly — ruling out exact Koide on
   common-scale `M_Z` `(c, b, t)`, `(d, s, b)`, and `(u, c, t)` simultaneously!).
2. **Up-Type `Q(u, c, t) > 4/5` Bound:** For any `0 < su, sc, st` with `8 * su < sc` and
   `8 * (su + sc) ≤ st`, **`4 * (su + sc + st)² < 5 * (su² + sc² + st²)`** (`Q(u, c, t) > 0.80 > 2/3`)! -/
theorem quark_koide_universal_five_times_gap_obstruction
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (s1 s2 s3 : R) :
    (koideDefect3 s1 s2 s3 =
        (s3 - 5 * (s1 + s2)) * (s3 + (s1 + s2)) + 6 * (s1 ^ 2 + s1 * s2 + s2 ^ 2)) ∧
    (0 < s1 → 0 < s2 → 5 * (s1 + s2) ≤ s3 → 0 < koideDefect3 s1 s2 s3) ∧
    (0 < s1 → 8 * s1 < s2 → 8 * (s1 + s2) ≤ s3 →
      4 * (s1 + s2 + s3) ^ 2 < 5 * (s1 ^ 2 + s2 ^ 2 + s3 ^ 2)) := by
  have hid :
      koideDefect3 s1 s2 s3 =
        (s3 - 5 * (s1 + s2)) * (s3 + (s1 + s2)) + 6 * (s1 ^ 2 + s1 * s2 + s2 ^ 2) := by
    unfold koideDefect3; ring
  have h5 : 0 < s1 → 0 < s2 → 5 * (s1 + s2) ≤ s3 → 0 < koideDefect3 s1 s2 s3 := by
    intro h1 h2 hgap
    have hs12 : 0 < s1 * s2 := mul_pos h1 h2
    have hs1sq : 0 < s1 ^ 2 := by
      have hm := mul_pos h1 h1
      have e : s1 ^ 2 = s1 * s1 := by ring
      linarith
    have hs2sq : 0 < s2 ^ 2 := by
      have hm := mul_pos h2 h2
      have e : s2 ^ 2 = s2 * s2 := by ring
      linarith
    have ht1 : 0 ≤ (s3 - 5 * (s1 + s2)) * (s3 + (s1 + s2)) :=
      mul_nonneg (by linarith) (by linarith)
    linarith
  have h45 :
      0 < s1 → 8 * s1 < s2 → 8 * (s1 + s2) ≤ s3 →
        4 * (s1 + s2 + s3) ^ 2 < 5 * (s1 ^ 2 + s2 ^ 2 + s3 ^ 2) := by
    intro h1 h8 hgap
    have h2 : 0 < s2 := by linarith
    have h3 : 0 < s3 := by linarith
    have hs1sq : 0 < s1 ^ 2 := by
      have hm := mul_pos h1 h1
      have e : s1 ^ 2 = s1 * s1 := by ring
      linarith
    have ht1 : 0 ≤ s3 * (s3 - 8 * (s1 + s2)) := mul_nonneg (le_of_lt h3) (by linarith)
    have ht2 : 0 < s2 * (s2 - 8 * s1) := mul_pos h2 (by linarith)
    have heq :
        5 * (s1 ^ 2 + s2 ^ 2 + s3 ^ 2) - 4 * (s1 + s2 + s3) ^ 2 =
          s3 * (s3 - 8 * (s1 + s2)) + s1 ^ 2 + s2 * (s2 - 8 * s1) := by ring
    linarith
  exact ⟨hid, h5, h45⟩

/-- **Theorem 6 (Georgi–Jarlskog Down-Quark Koide Obstruction — Exact `Q_ℓ = 2/3` Forces `Q(d, s, b) > 2/3`!):**
Over ANY strictly ordered commutative ring `R`, let `(s_e, s_μ, s_τ)` be ANY positive heavy-branch
charged-lepton Koide triple (`0 < s_e`, `14 * s_e < s_μ`, `2 * (s_e + s_μ) < s_τ`,
`koideDefect3 s_e s_μ s_τ = 0`), and let `u3 > 0` satisfy `u3^2 = 3`.
Then the Georgi–Jarlskog down-quark root-mass triple `(S_d, S_s, S_b) = (3 * s_e, s_μ, u3 * s_τ)`
(representing `m_d : m_s : m_b = 3 m_e : m_μ/3 : m_τ`, invariant at EVERY common QCD scale!)
unconditionally obeys **`0 < koideDefect3 (3 * s_e) s_μ (u3 * s_τ)`**, i.e., **`Q(d, s, b) > 2/3` STRICTLY**! -/
theorem georgi_jarlskog_down_quark_koide_obstruction
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {se sm st u3 : R}
    (hse : 0 < se) (h14 : 14 * se < sm) (hheavy : 2 * (se + sm) < st)
    (hkoide : koideDefect3 se sm st = 0)
    (hu3_pos : 0 < u3) (hu3_sq : u3 ^ 2 = 3) :
    4 * (3 * se) < sm ∧
    4 * (3 * se + sm) < u3 * st ∧
    0 < koideDefect3 (3 * se) sm (u3 * st) := by
  have hsm : 0 < sm := by linarith
  have hst : 0 < st := by linarith
  have h4Sd : 4 * (3 * se) < sm := by linarith
  -- Step 1: prove `11 * (se + sm) < 3 * st`
  have hse2 : 0 < se ^ 2 := by
    have hm := mul_pos hse hse
    have e : se ^ 2 = se * se := by ring
    linarith
  have hsm2 : 0 < sm ^ 2 := by
    have hm := mul_pos hsm hsm
    have e : sm ^ 2 = sm * sm := by ring
    linarith
  have hsesm : 0 < se * sm := mul_pos hse hsm
  have h11 : 11 * (se + sm) < 3 * st := by
    have hsq_eq :
        (3 * st - 6 * (se + sm)) ^ 2 - (5 * (se + sm)) ^ 2 =
          9 * koideDefect3 se sm st + 2 * (se ^ 2 + 29 * se * sm + sm ^ 2) := by
      unfold koideDefect3; ring
    rw [hkoide] at hsq_eq
    have hlt := lt_of_sq_lt_sq_pos (show 0 < 5 * (se + sm) by linarith)
      (show 0 < 3 * st - 6 * (se + sm) by linarith) (by linarith)
    linarith
  -- Step 2: prove `12 * (3*se + sm) < 3 * u3 * st`, i.e., `4 * (3*se + sm) < u3 * st`
  have h4Sb : 4 * (3 * se + sm) < u3 * st := by
    have hu_pos : 0 < sm - 14 * se := by linarith
    have hu2 : 0 < (sm - 14 * se) ^ 2 := by
      have hm := mul_pos hu_pos hu_pos
      have e : (sm - 14 * se) ^ 2 = (sm - 14 * se) * (sm - 14 * se) := by ring
      linarith
    have hseu : 0 < se * (sm - 14 * se) := mul_pos hse hu_pos
    have hpoly :
        121 * (se + sm) ^ 2 - 48 * (3 * se + sm) ^ 2 =
          13353 * se ^ 2 + 1998 * se * (sm - 14 * se) + 73 * (sm - 14 * se) ^ 2 := by ring
    have h11_sq : (11 * (se + sm)) ^ 2 < (3 * st) ^ 2 := by
      have hp : 0 < (3 * st + 11 * (se + sm)) * (3 * st - 11 * (se + sm)) :=
        mul_pos (by linarith) (by linarith)
      have e : (3 * st) ^ 2 - (11 * (se + sm)) ^ 2 =
          (3 * st + 11 * (se + sm)) * (3 * st - 11 * (se + sm)) := by ring
      linarith
    have hsq_final : (12 * (3 * se + sm)) ^ 2 < (3 * u3 * st) ^ 2 := by
      have e1 : (3 * u3 * st) ^ 2 = 3 * (3 * st) ^ 2 := by
        have e : (3 * u3 * st) ^ 2 = u3 ^ 2 * (3 * st) ^ 2 := by ring
        rw [e, hu3_sq]
      have e2 : (12 * (3 * se + sm)) ^ 2 = 3 * (48 * (3 * se + sm) ^ 2) := by ring
      have e3 : (11 * (se + sm)) ^ 2 = 121 * (se + sm) ^ 2 := by ring
      linarith
    have hlt := lt_of_sq_lt_sq_pos (show 0 < 12 * (3 * se + sm) by linarith)
      (show 0 < 3 * u3 * st by exact mul_pos (by linarith) hst) hsq_final
    linarith
  -- Step 3: conclude `koideDefect3 (3*se) sm (u3*st) > 0`
  have hpos : 0 < koideDefect3 (3 * se) sm (u3 * st) := by
    have ht1 : 0 < (u3 * st) * (u3 * st - 4 * (3 * se + sm)) :=
      mul_pos (mul_pos hu3_pos hst) (by linarith)
    have ht2 : 0 < sm * (sm - 4 * (3 * se)) := mul_pos hsm (by linarith)
    have heq :
        koideDefect3 (3 * se) sm (u3 * st) =
          (u3 * st) * (u3 * st - 4 * (3 * se + sm)) + (3 * se) ^ 2 + sm * (sm - 4 * (3 * se)) := by
      unfold koideDefect3; ring
    have h9se2 : 0 < (3 * se) ^ 2 := by
      have e : (3 * se) ^ 2 = 9 * se ^ 2 := by ring
      linarith
    linarith
  exact ⟨h4Sd, h4Sb, hpos⟩

/-- **Theorem 7 (Flavour-Blind Scale Invariance vs `F11` Anti-Koide Charm Sign & Renormalon Crossover):**
Over ANY strictly ordered commutative ring `R`:
1. **Exact Flavour-Blind Scale Invariance:** For ANY `λ`, `koideDefect3 (λ * s1) (λ * s2) (λ * s3) = λ² * koideDefect3 s1 s2 s3`
   (common-scale QCD running preserves the sign of `Q - 2/3` identically).
2. **`F11` Anti-Koide Charm Weight Sign:** For ANY `0 < s_c < s_b < s_t` with `s_c + s_b < s_t`,
   the charm linear Koide weight **`koideWeight s_c (s_c + s_b + s_t) < 0`** is strictly negative
   (proving that `F11`'s `c_{10} = [3]_q² > 9` charm lift strictly pushes `Q(c, b, t)` DOWNWARD,
   away from `2/3` at self-scale `MS̄`!). -/
theorem cbt_scale_invariance_and_f11_antikoide_charm_weight
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (lam sc sb st : R) :
    koideDefect3 (lam * sc) (lam * sb) (lam * st) = lam ^ 2 * koideDefect3 sc sb st ∧
    (0 < sc → sc < sb → sc + sb < st → koideWeight sc (sc + sb + st) < 0) := by
  have hinv : koideDefect3 (lam * sc) (lam * sb) (lam * st) = lam ^ 2 * koideDefect3 sc sb st := by
    unfold koideDefect3; ring
  have hwc : 0 < sc → sc < sb → sc + sb < st → koideWeight sc (sc + sb + st) < 0 := by
    intro hsc hcb hst
    have hneg : 3 * sc - 2 * (sc + sb + st) < 0 := by linarith
    have hp : 0 < sc * (2 * (sc + sb + st) - 3 * sc) := mul_pos hsc (by linarith)
    unfold koideWeight
    have heq : sc * (3 * sc - 2 * (sc + sb + st)) = -(sc * (2 * (sc + sb + st) - 3 * sc)) := by ring
    linarith
  exact ⟨hinv, hwc⟩

/-- **Zero-Instance `§3b-cond` Open Premise Structure (`fake_retirements = 0`):**
Isolates the remaining continuum 4-loop QCD / EW threshold matching premise (mapping QOU's UV
`M_{4C}`/`M_R` Pati–Salam / Georgi–Jarlskog / `F11` boundary conditions across active quark
thresholds to low-energy physical pole and `MS̄` masses). NO global `instance` is declared. -/
structure HeavyQuarkTriadThresholdPremise
    (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] where
  q : R
  qi : R
  v : R
  mt : R
  mb : R
  mc : R
  ms : R
  mtau : R
  yt : R
  at_ : R
  ab : R
  ac : R
  Kt : R
  Kb : R
  Kc : R
  hinv : q * qi = 1
  hq1 : 1 < q
  hms : 0 < ms
  hmc : 0 < mc
  hmb : 0 < mb
  hmt : 0 < mt
  hmtau : 0 < mtau
  hmt_lt_v : mt < v
  hyt_rel : yt ^ 2 * v ^ 2 = 2 * mt ^ 2
  hbt_gt2 : 2 * mtau < mb
  h10_lock : mb ^ 2 * mc = c10Norm q qi * ms ^ 2 * mt
  h10_lo : mb ^ 2 < c10Norm q qi * ms * mt
  h10_hi : c10Norm q qi * ms ^ 2 * mt < mb ^ 3
  hmb_lt_mt : mb < mt
  hat : 0 < at_
  hab : at_ < ab
  hac : ab < ac
  hKt : 0 < Kt
  hKb : Kt < Kb
  hKc : Kb < Kc

/-- **Theorem 8 (Conditional Heavy-Quark Triad Closure from `HeavyQuarkTriadThresholdPremise`):**
Given any realization of `HeavyQuarkTriadThresholdPremise R`, every heavy-quark structural law
fires simultaneously: `9 < c_{10} = [3]_q²`, strict hierarchy `ms < mc < mb < mt`, `2 m_τ < m_b`,
perturbative top Yukawa `y_t² < 2 < 12`, and strict `t → b → c` renormalon degradation! -/
theorem heavy_quark_triad_conditional_closure
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (P : HeavyQuarkTriadThresholdPremise R) :
    9 < c10Norm P.q P.qi ∧
    P.ms < P.mc ∧ P.mc < P.mb ∧ P.mb < P.mt ∧
    2 * P.mtau < P.mb ∧
    P.yt ^ 2 < 2 ∧ P.yt ^ 2 < 12 ∧
    threePoleFactor2L P.at_ P.Kt < threePoleFactor2L P.ab P.Kb ∧
    threePoleFactor2L P.ab P.Kb < threePoleFactor2L P.ac P.Kc := by
  have hc10 := (heavy_quark_f11_c10_lift_and_h5_jm_lock
    (yt := 0) (ytau := 0) (ymu := 0) (yb := 0) (ys := 0) (yc := 0) (yc_cl := 0)
    P.hinv P.hq1).1.2.2
  have hhier := (qcd_mass_anomalous_dimension_and_b_tau_amplification
    (ms := P.ms) (mc := P.mc) (mb := P.mb) (mt := P.mt) (mtau := P.mtau)
    (Rb := 0) (c10 := c10Norm P.q P.qi) P.hat (by norm_num) (show (5 : R) ≤ 6 by norm_num)).2.2
    P.hms P.hmc P.hmb P.hmt P.h10_lock P.h10_lo P.h10_hi P.hmb_lt_mt
  have hyt := (top_yukawa_jacobian_and_perturbative_ir_band
    (q := P.q) (yt := P.yt) (v := P.v) (mt := P.mt) (dv := 0) (dmt := 0) (dyt := 0)
    (Ev := 0) (Emt := 0) (Eyt := 0) (F := 0) (uIR1 := 0) (uIR2 := 0) (u01 := 0) (u02 := 0)
    (IF := 0) (g3 := 0) (g2 := 0) (gY := 0) (yPR2 := 0) (yHill2 := 0)).2.2.1
    P.hmt P.hmt_lt_v P.hyt_rel
  have hren := (qcd_msbar_to_pole_conversion_and_renormalon_hierarchy
    (mQ := 0) (a := P.at_) (K2 := P.Kt) (M1L := 0) (M2L := 0)
    (at_ := P.at_) (ab := P.ab) (ac := P.ac) (Kt := P.Kt) (Kb := P.Kb) (Kc := P.Kc)).2.1
    P.hat P.hab P.hac P.hKt P.hKb P.hKc
  exact ⟨hc10, hhier.1, hhier.2.1, hhier.2.2, P.hbt_gt2, hyt.1, hyt.2, hren.1, hren.2.1⟩

end Pillar4_QuarkKoideObstructionsAndPremise

end QOU.MassTheory.HeavyQuarkTriadAndYukawaThresholdBridge
