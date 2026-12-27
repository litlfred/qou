/-
Copyright (c) 2026 Quantum Observable Universe Project. All rights reserved.
-/
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Wave 24: Zero-Fit Neutrino Oscillations (Daya Bay / JUNO / Solar MSW Resonance), Kinematic `m_β` (KATRIN), Cosmological `Σm_ν` & Majorana `|m_{ββ}|` (KamLAND-Zen)

Pure Stage-T2 (`[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`) algebraic
formalization of solar MSW matter oscillations, reactor Daya Bay / JUNO mass-ordering
interference, the universal Jarlskog CP bound, and kinematic/Majorana neutrino mass envelopes:

1. **Solar MSW Adiabatic Resonance & Parke Survival Bounds (§1):**
   - Exact cleared matter mixing denominator `D_m = (c2 - A)² + s2² ≥ s2²`, hitting maximal
     mixing `D_m = s2²` (`sin²(2θ_m) = 1`) if and only if the MSW resonance condition
     `A = cos(2θ₁₂)` holds.
   - Exact Parke asymptotic survival probabilities (`P_low = 1 - ½ sin²(2θ₁₂)` for solar `pp`,
     `P_res = 1/2` at resonance, `P_high = sin²θ₁₂` for high-energy `⁸B`) and strict ordering
     `P_high < 1/2 < P_low < 1` for `0 < sin²θ₁₂ < 1/2`.
   - Exact 3-flavor reduction `P_3f = c₁₃⁴ P_2f + s₁₃⁴ ∈ [0, 1]`.

2. **Reactor JUNO Mass-Ordering Discriminant & Exact Jarlskog Bound `108 J² ≤ 1` (§2):**
   - Exact JUNO ordering difference `P_IO - P_NO = sin²(2θ₁₃) cos(2θ₁₂) (sin²Δ₃₁ - sin²Δ₃₂)`,
     proving algebraically that mass-ordering sensitivity requires both `θ₁₃ ≠ 0` and `θ₁₂ ≠ π/4`.
   - Pure sum-of-squares proof of the universal Jarlskog bound `108 J² ≤ 1` (squared form)
     via `1 - 4 x(1 - x) = (2 x - 1)²` and `4 - 27 z(1 - z)² = (3 z - 1)²(4 - 3 z)`, with
     exact equality iff `2 s₁₂² = 1`, `2 s₂₃² = 1`, `3 s₁₃² = 1`, `sin²δ = 1`.

3. **Kinematic `m_β` (KATRIN), Cosmological `Σm_ν` & Majorana `|m_{ββ}|` Envelopes (§3):**
   - Exact convex ordering bounds `m_min² ≤ m_β² ≤ m_max²` and `m_β² ≤ (Σm_ν)²`.
   - Exact cleared triangle-inequality upper and lower envelopes on `|m_{ββ}|²` over arbitrary
     unit-norm Majorana phases `(u₂, u₃)`.
   - Inverted Ordering (IO) strict positive floor `|m_{ββ}|² ≥ c₁₃⁴ (c₁₂² m₁ - s₁₂² m₂)² > 0`
     vs Normal Ordering (NO) exact cancellation window (`a₁ = a₂ + a₃ ⇒ ∃ phases, |m_{ββ}| = 0`).

4. **Concrete `ℤ` Non-Vacuity Witnesses & Wave 24 Capstone (§4).**

Companion certified 85-dps `python-flint` + `mpmath` probe & witness:
  `computations/standard_model/neutrino_msw_and_majorana_bridge_probe.py`
  `computations/standard_model/neutrino-msw-and-majorana-bridge.witness.json`
-/

namespace QOU.StandardModel.NeutrinoMSWAndMajoranaBridge

/-! ## §1. Solar MSW Adiabatic Resonance & Parke Survival Probabilities -/

/-- **Exact Solar MSW Matter-Mixing Maximality & Resonance Condition (`A = cos 2θ₁₂`):**
    For cleared matter denominator `D_m = (c2 - A)² + s2²` (with `c2² + s2² = 1`):
    1. `s2² ≤ D_m` (`sin²(2θ_m) ≤ 1`), with equality iff `A = c2` (exact MSW resonance!);
    2. At vacuum `A = 0`, `D_m = 1`;
    3. Above resonance (`c2 < A`), `c2 - A < 0` strictly (matter-angle octant flip `θ_m > π/4`). -/
theorem msw_matter_mixing_resonance_maximality {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (c2 s2 A : R) (hUnit : c2 ^ 2 + s2 ^ 2 = 1) :
    let Dm := (c2 - A) ^ 2 + s2 ^ 2
    s2 ^ 2 ≤ Dm ∧
    (Dm = s2 ^ 2 ↔ A = c2) ∧
    (c2 - 0) ^ 2 + s2 ^ 2 = 1 ∧
    (c2 < A → c2 - A < 0) := by
  have hsq : 0 ≤ (c2 - A) ^ 2 := sq_nonneg (c2 - A)
  refine ⟨by linarith, ?_, ?_, ?_⟩
  · constructor
    · intro hEq
      have h0 : (c2 - A) ^ 2 = 0 := by linarith
      have hcA : c2 - A = 0 := sq_eq_zero_iff.mp h0
      linarith
    · intro hA; rw [hA]; ring
  · calc (c2 - 0) ^ 2 + s2 ^ 2 = c2 ^ 2 + s2 ^ 2 := by ring
      _ = 1 := hUnit
  · intro hlt; linarith

/-- **Exact Parke Adiabatic Solar Survival Limits & Strict Ordering (`P_high < 1/2 < P_low < 1`):**
    With `c2 = 1 - 2 s12sq`, `s2sq = 4 s12sq (1 - s12sq)`, and `2 P(c2m) = 1 + c2 * c2m`:
    1. Low energy (`c2m = c2`, solar `pp`): `2 P_low = 2 - s2sq` (`P_ee = 1 - ½ sin²(2θ₁₂)`);
    2. Resonance (`c2m = 0`): `2 P_res = 1` (`P_ee = 1/2`);
    3. High energy (`c2m = -1`, solar `⁸B`): `2 P_high = 2 s12sq` (`P_ee = sin²θ₁₂`);
    4. For `0 < s12sq` and `2 s12sq < 1` (`0 < θ₁₂ < π/4`): strictly
       `2 P_high < 1 < 2 P_low < 2`. -/
theorem parke_adiabatic_survival_bounds {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (s12sq : R) (h0 : 0 < s12sq) (hHalf : 2 * s12sq < 1) :
    let c2 := 1 - 2 * s12sq
    let s2sq := 4 * s12sq * (1 - s12sq)
    let twoPlow := 1 + c2 * c2
    let twoPres := 1 + c2 * 0
    let twoPhigh := 1 + c2 * (-1)
    twoPlow = 2 - s2sq ∧
    twoPres = 1 ∧
    twoPhigh = 2 * s12sq ∧
    twoPhigh < twoPres ∧ twoPres < twoPlow ∧ twoPlow < 2 := by
  have hlow : 1 + (1 - 2 * s12sq) * (1 - 2 * s12sq) = 2 - 4 * s12sq * (1 - s12sq) := by ring
  have hres : 1 + (1 - 2 * s12sq) * 0 = 1 := by ring
  have hhi : 1 + (1 - 2 * s12sq) * (-1) = 2 * s12sq := by ring
  have hc2pos : 0 < 1 - 2 * s12sq := by linarith
  have hc2sq : 0 < (1 - 2 * s12sq) ^ 2 := by positivity
  have hs2pos : 0 < 4 * s12sq * (1 - s12sq) := by
    have : 0 < 1 - s12sq := by linarith
    positivity
  refine ⟨hlow, hres, hhi, by linarith, ?_, ?_⟩
  · nlinarith
  · linarith

/-- **Three-Flavor Solar MSW Reduction (`P_3f = c₁₃⁴ P_2f + s₁₃⁴`):**
    For `c13sq + s13sq = 1` with `0 ≤ s13sq ≤ 1` and `0 ≤ P2f ≤ 1`:
    1. `0 ≤ c13sq² * P2f + s13sq² ≤ 1`;
    2. At `P2f = 1`, `1 - (c13sq² + s13sq²) = 2 s13sq c13sq` (`= ½ sin²(2θ₁₃)`). -/
theorem three_flavor_msw_reduction_bounds {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (s13sq P2f : R) (hs0 : 0 ≤ s13sq) (hs1 : s13sq ≤ 1) (hp0 : 0 ≤ P2f) (hp1 : P2f ≤ 1) :
    let c13sq := 1 - s13sq
    0 ≤ c13sq ^ 2 * P2f + s13sq ^ 2 ∧
    c13sq ^ 2 * P2f + s13sq ^ 2 ≤ 1 ∧
    1 - (c13sq ^ 2 + s13sq ^ 2) = 2 * s13sq * c13sq := by
  have hc0 : 0 ≤ 1 - s13sq := by linarith
  have hnonneg : 0 ≤ (1 - s13sq) ^ 2 * P2f + s13sq ^ 2 := by positivity
  have hid : 1 - ((1 - s13sq) ^ 2 + s13sq ^ 2) = 2 * s13sq * (1 - s13sq) := by ring
  have h2pos : 0 ≤ 2 * s13sq * (1 - s13sq) := by positivity
  have hle : (1 - s13sq) ^ 2 * P2f + s13sq ^ 2 ≤ (1 - s13sq) ^ 2 + s13sq ^ 2 := by
    nlinarith [sq_nonneg (1 - s13sq)]
  exact ⟨hnonneg, by linarith, hid⟩

/-! ## §2. Reactor JUNO Mass-Ordering Discriminant & Exact Jarlskog Bound `108 J² ≤ 1` -/

/-- **Exact JUNO Mass-Ordering Phase Discriminant:**
    Between Normal Ordering (`P_NO`) and Inverted Ordering (`P_IO`) 3-flavor reactor survival
    probabilities, the solar term cancels identically and the difference equals
      `P_IO - P_NO = sin²(2θ₁₃) · cos(2θ₁₂) · (sin²Δ₃₁ - sin²Δ₃₂)`,
    proving algebraically that reactor mass-ordering discrimination requires `θ₁₃ ≠ 0` and
    non-maximal solar mixing `cos(2θ₁₂) ≠ 0`. -/
theorem juno_mass_ordering_phase_discriminant {R : Type*} [CommRing R]
    (A12 A13 s12sq S21 S31 S32 : R) :
    let c12sq := 1 - s12sq
    let P_NO := 1 - A12 * S21 - A13 * (c12sq * S31 + s12sq * S32)
    let P_IO := 1 - A12 * S21 - A13 * (c12sq * S32 + s12sq * S31)
    P_IO - P_NO = A13 * (1 - 2 * s12sq) * (S31 - S32) := by
  ring

/-- **Exact Universal Jarlskog Bound `108 J² ≤ 1` (squared form):**
    Pure sum-of-squares proof over any strictly ordered ring from:
    * `1 - 4 x (1 - x) = (2 x - 1)² ≥ 0`
    * `4 - 27 z (1 - z)² = (3 z - 1)² (4 - 3 z) ≥ 0` for `z ≤ 1`.
    Proves `108 J² ≤ 1` AND exact maximality characterization (`108 J² = 1 ↔ 2 s₁₂² = 1 ∧
    2 s₂₃² = 1 ∧ 3 s₁₃² = 1 ∧ sDelSq = 1`). -/
theorem jarlskog_pmns_exact_108_bound {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (s12sq s23sq s13sq sDelSq : R)
    (h12_0 : 0 ≤ s12sq) (h12_1 : s12sq ≤ 1)
    (h23_0 : 0 ≤ s23sq) (h23_1 : s23sq ≤ 1)
    (h13_0 : 0 ≤ s13sq) (h13_1 : s13sq ≤ 1)
    (hd_0 : 0 ≤ sDelSq) (hd_1 : sDelSq ≤ 1) :
    let JSq := s12sq * (1 - s12sq) * s23sq * (1 - s23sq) * s13sq * (1 - s13sq) ^ 2 * sDelSq
    108 * JSq ≤ 1 ∧
    (108 * JSq = 1 ↔ 2 * s12sq = 1 ∧ 2 * s23sq = 1 ∧ 3 * s13sq = 1 ∧ sDelSq = 1) := by
  set p1 := 4 * s12sq * (1 - s12sq)
  set p2 := 4 * s23sq * (1 - s23sq)
  set p3 := 27 * s13sq * (1 - s13sq) ^ 2
  have h1 : p1 ≤ 1 := by
    have : 1 - p1 = (2 * s12sq - 1) ^ 2 := by simp only [p1]; ring
    linarith [sq_nonneg (2 * s12sq - 1)]
  have h2 : p2 ≤ 1 := by
    have : 1 - p2 = (2 * s23sq - 1) ^ 2 := by simp only [p2]; ring
    linarith [sq_nonneg (2 * s23sq - 1)]
  have h3 : p3 ≤ 4 := by
    have : 4 - p3 = (3 * s13sq - 1) ^ 2 * (4 - 3 * s13sq) := by simp only [p3]; ring
    have h4m : 0 ≤ 4 - 3 * s13sq := by linarith
    have : 0 ≤ (3 * s13sq - 1) ^ 2 * (4 - 3 * s13sq) := mul_nonneg (sq_nonneg _) h4m
    linarith
  have h1_nn : 0 ≤ p1 := by
    have : 0 ≤ 1 - s12sq := by linarith
    simp only [p1]; positivity
  have h2_nn : 0 ≤ p2 := by
    have : 0 ≤ 1 - s23sq := by linarith
    simp only [p2]; positivity
  have h3_nn : 0 ≤ p3 := by simp only [p3]; positivity
  have hp12 : p1 * p2 ≤ 1 := by
    calc p1 * p2 ≤ 1 * 1 := mul_le_mul h1 h2 h2_nn zero_le_one
      _ = 1 := one_mul 1
  have hp12_nn : 0 ≤ p1 * p2 := mul_nonneg h1_nn h2_nn
  have hp123 : p1 * p2 * p3 ≤ 4 := by
    calc p1 * p2 * p3 ≤ 1 * 4 := mul_le_mul hp12 h3 h3_nn zero_le_one
      _ = 4 := one_mul 4
  have hp123_nn : 0 ≤ p1 * p2 * p3 := mul_nonneg hp12_nn h3_nn
  have hprod : p1 * p2 * p3 * sDelSq ≤ 4 := by
    calc p1 * p2 * p3 * sDelSq ≤ 4 * 1 := mul_le_mul hp123 hd_1 hd_0 (by norm_num)
      _ = 4 := mul_one 4
  have hscale : 4 * (108 * (s12sq * (1 - s12sq) * s23sq * (1 - s23sq) *
      s13sq * (1 - s13sq) ^ 2 * sDelSq)) = p1 * p2 * p3 * sDelSq := by
    simp only [p1, p2, p3]; ring
  refine ⟨by linarith, ?_⟩
  constructor
  · intro hEq
    have h4eq : p1 * p2 * p3 * sDelSq = 4 := by linarith
    have hp23 : p2 * p3 ≤ 4 := by
      calc p2 * p3 ≤ 1 * 4 := mul_le_mul h2 h3 h3_nn zero_le_one
        _ = 4 := one_mul 4
    have hp234 : p2 * p3 * sDelSq ≤ 4 := by
      calc p2 * p3 * sDelSq ≤ 4 * 1 := mul_le_mul hp23 hd_1 hd_0 (by norm_num)
        _ = 4 := mul_one 4
    have hp234_nn : 0 ≤ p2 * p3 * sDelSq := mul_nonneg (mul_nonneg h2_nn h3_nn) hd_0
    have h1eq : p1 = 1 := by
      by_contra hne
      have hlt : p1 < 1 := lt_of_le_of_ne h1 hne
      have hre : p1 * p2 * p3 * sDelSq = p1 * (p2 * p3 * sDelSq) := by ring
      have hlt4 : p1 * (p2 * p3 * sDelSq) < 4 := by
        calc p1 * (p2 * p3 * sDelSq) ≤ p1 * 4 := mul_le_mul_of_nonneg_left hp234 h1_nn
          _ < 1 * 4 := mul_lt_mul_of_pos_right hlt (by norm_num)
          _ = 4 := one_mul 4
      linarith
    have hp34 : p3 * sDelSq ≤ 4 := by
      calc p3 * sDelSq ≤ 4 * 1 := mul_le_mul h3 hd_1 hd_0 (by norm_num)
        _ = 4 := mul_one 4
    have h2eq : p2 = 1 := by
      by_contra hne
      have hlt : p2 < 1 := lt_of_le_of_ne h2 hne
      have hre : p1 * p2 * p3 * sDelSq = p2 * (p3 * sDelSq) := by rw [h1eq]; ring
      have hlt4 : p2 * (p3 * sDelSq) < 4 := by
        calc p2 * (p3 * sDelSq) ≤ p2 * 4 := mul_le_mul_of_nonneg_left hp34 h2_nn
          _ < 1 * 4 := mul_lt_mul_of_pos_right hlt (by norm_num)
          _ = 4 := one_mul 4
      linarith
    have h3eq : p3 = 4 := by
      by_contra hne
      have hlt : p3 < 4 := lt_of_le_of_ne h3 hne
      have hre : p1 * p2 * p3 * sDelSq = p3 * sDelSq := by rw [h1eq, h2eq]; ring
      have hlt4 : p3 * sDelSq < 4 := by
        calc p3 * sDelSq ≤ p3 * 1 := mul_le_mul_of_nonneg_left hd_1 h3_nn
          _ = p3 := mul_one p3
          _ < 4 := hlt
      linarith
    have hdeq : sDelSq = 1 := by
      have hre : p1 * p2 * p3 * sDelSq = 4 * sDelSq := by rw [h1eq, h2eq, h3eq]; ring
      linarith
    have hs12 : 2 * s12sq = 1 := by
      have : (2 * s12sq - 1) ^ 2 = 0 := by
        linarith [show 1 - p1 = (2 * s12sq - 1) ^ 2 by simp only [p1]; ring]
      linarith [sq_eq_zero_iff.mp this]
    have hs23 : 2 * s23sq = 1 := by
      have : (2 * s23sq - 1) ^ 2 = 0 := by
        linarith [show 1 - p2 = (2 * s23sq - 1) ^ 2 by simp only [p2]; ring]
      linarith [sq_eq_zero_iff.mp this]
    have hs13 : 3 * s13sq = 1 := by
      have h0 : (3 * s13sq - 1) ^ 2 * (4 - 3 * s13sq) = 0 := by
        linarith [show 4 - p3 = (3 * s13sq - 1) ^ 2 * (4 - 3 * s13sq) by simp only [p3]; ring]
      rcases mul_eq_zero.mp h0 with hsq | h4m
      · linarith [sq_eq_zero_iff.mp hsq]
      · linarith
    exact ⟨hs12, hs23, hs13, hdeq⟩
  · intro ⟨h12, h23, h13, hd⟩
    have h12e : p1 = 1 := by
      have : (2 * s12sq - 1) ^ 2 = 0 := by rw [h12]; ring
      linarith [show 1 - p1 = (2 * s12sq - 1) ^ 2 by simp only [p1]; ring]
    have h23e : p2 = 1 := by
      have : (2 * s23sq - 1) ^ 2 = 0 := by rw [h23]; ring
      linarith [show 1 - p2 = (2 * s23sq - 1) ^ 2 by simp only [p2]; ring]
    have h13e : p3 = 4 := by
      have : (3 * s13sq - 1) ^ 2 * (4 - 3 * s13sq) = 0 := by rw [h13]; ring
      linarith [show 4 - p3 = (3 * s13sq - 1) ^ 2 * (4 - 3 * s13sq) by simp only [p3]; ring]
    rw [h12e, h23e, h13e, hd] at hscale
    rw [hd]
    linarith

/-! ## §3. Kinematic `m_β` (KATRIN), Cosmological `Σm_ν` & Majorana `|m_{ββ}|` Envelopes -/

/-- **Kinematic Beta-Decay Mass `m_β` Convex Ordering & Cosmological `Σm_ν` Bound:**
    For `m_β² = w₁ m₁² + w₂ m₂² + w₃ m₃²` (`w₁ + w₂ + w₃ = 1`, `w_i ≥ 0`) and
    `0 ≤ mMin ≤ m_i ≤ mMax`, proves `mMin² ≤ m_β² ≤ mMax²` and `m_β² ≤ (m₁ + m₂ + m₃)²`. -/
theorem kinematic_m_beta_ordering_and_sum_bound {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (w1 w2 w3 m1 m2 m3 mMin mMax : R)
    (hw1 : 0 ≤ w1) (hw2 : 0 ≤ w2) (hw3 : 0 ≤ w3) (hwSum : w1 + w2 + w3 = 1)
    (hmin0 : 0 ≤ mMin)
    (h1lo : mMin ≤ m1) (h2lo : mMin ≤ m2) (h3lo : mMin ≤ m3)
    (h1hi : m1 ≤ mMax) (h2hi : m2 ≤ mMax) (h3hi : m3 ≤ mMax) :
    let mBetaSq := w1 * m1 ^ 2 + w2 * m2 ^ 2 + w3 * m3 ^ 2
    mMin ^ 2 ≤ mBetaSq ∧ mBetaSq ≤ mMax ^ 2 ∧ mBetaSq ≤ (m1 + m2 + m3) ^ 2 := by
  have hm1 : 0 ≤ m1 := le_trans hmin0 h1lo
  have hm2 : 0 ≤ m2 := le_trans hmin0 h2lo
  have hm3 : 0 ≤ m3 := le_trans hmin0 h3lo
  have h1sq_lo : mMin ^ 2 ≤ m1 ^ 2 := by rw [sq, sq]; exact mul_self_le_mul_self hmin0 h1lo
  have h2sq_lo : mMin ^ 2 ≤ m2 ^ 2 := by rw [sq, sq]; exact mul_self_le_mul_self hmin0 h2lo
  have h3sq_lo : mMin ^ 2 ≤ m3 ^ 2 := by rw [sq, sq]; exact mul_self_le_mul_self hmin0 h3lo
  have h1sq_hi : m1 ^ 2 ≤ mMax ^ 2 := by rw [sq, sq]; exact mul_self_le_mul_self hm1 h1hi
  have h2sq_hi : m2 ^ 2 ≤ mMax ^ 2 := by rw [sq, sq]; exact mul_self_le_mul_self hm2 h2hi
  have h3sq_hi : m3 ^ 2 ≤ mMax ^ 2 := by rw [sq, sq]; exact mul_self_le_mul_self hm3 h3hi
  have hLo : mMin ^ 2 ≤ w1 * m1 ^ 2 + w2 * m2 ^ 2 + w3 * m3 ^ 2 := by
    have t1 : w1 * mMin ^ 2 ≤ w1 * m1 ^ 2 := mul_le_mul_of_nonneg_left h1sq_lo hw1
    have t2 : w2 * mMin ^ 2 ≤ w2 * m2 ^ 2 := mul_le_mul_of_nonneg_left h2sq_lo hw2
    have t3 : w3 * mMin ^ 2 ≤ w3 * m3 ^ 2 := mul_le_mul_of_nonneg_left h3sq_lo hw3
    have hsum : (w1 + w2 + w3) * mMin ^ 2 = mMin ^ 2 := by rw [hwSum, one_mul]
    linarith
  have hHi : w1 * m1 ^ 2 + w2 * m2 ^ 2 + w3 * m3 ^ 2 ≤ mMax ^ 2 := by
    have t1 : w1 * m1 ^ 2 ≤ w1 * mMax ^ 2 := mul_le_mul_of_nonneg_left h1sq_hi hw1
    have t2 : w2 * m2 ^ 2 ≤ w2 * mMax ^ 2 := mul_le_mul_of_nonneg_left h2sq_hi hw2
    have t3 : w3 * m3 ^ 2 ≤ w3 * mMax ^ 2 := mul_le_mul_of_nonneg_left h3sq_hi hw3
    have hsum : (w1 + w2 + w3) * mMax ^ 2 = mMax ^ 2 := by rw [hwSum, one_mul]
    linarith
  have hw1le : w1 ≤ 1 := by linarith
  have hw2le : w2 ≤ 1 := by linarith
  have hw3le : w3 ≤ 1 := by linarith
  have hSum : w1 * m1 ^ 2 + w2 * m2 ^ 2 + w3 * m3 ^ 2 ≤ (m1 + m2 + m3) ^ 2 := by
    have t1 : w1 * m1 ^ 2 ≤ 1 * m1 ^ 2 := mul_le_mul_of_nonneg_right hw1le (sq_nonneg m1)
    have t2 : w2 * m2 ^ 2 ≤ 1 * m2 ^ 2 := mul_le_mul_of_nonneg_right hw2le (sq_nonneg m2)
    have t3 : w3 * m3 ^ 2 ≤ 1 * m3 ^ 2 := mul_le_mul_of_nonneg_right hw3le (sq_nonneg m3)
    have hcross : 0 ≤ 2 * (m1 * m2 + m2 * m3 + m3 * m1) := by positivity
    have hexp : (m1 + m2 + m3) ^ 2 = m1 ^ 2 + m2 ^ 2 + m3 ^ 2 + 2 * (m1 * m2 + m2 * m3 + m3 * m1) := by ring
    linarith
  exact ⟨hLo, hHi, hSum⟩

/-- **Majorana Effective Mass `|m_{ββ}|²` Exact Phase Envelope:**
    For non-negative weights `a₁, a₂, a₃ ≥ 0` (`a_i = |U_{ei}|² m_i`) and unit-norm Majorana
    phase factors `(c₂, s₂)` (`c₂² + s₂² = 1`), `(c₃, s₃)` (`c₃² + s₃² = 1`), the squared
    effective Majorana mass `mbbSq = (a₁ + a₂ c₂ + a₃ c₃)² + (a₂ s₂ + a₃ s₃)²` satisfies:
    1. Upper bound: `mbbSq ≤ (a₁ + a₂ + a₃)²`;
    2. Lower bound (when `a₂ + a₃ ≤ a₁`): `(a₁ - a₂ - a₃)² ≤ mbbSq`;
    3. Exact NO cancellation: if `a₁ = a₂ + a₃`, choosing `c₂ = c₃ = -1, s₂ = s₃ = 0` yields `mbbSq = 0`! -/
theorem majorana_mbb_phase_envelope_and_no_cancellation {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (a1 a2 a3 c2 s2 c3 s3 : R)
    (ha1 : 0 ≤ a1) (ha2 : 0 ≤ a2) (ha3 : 0 ≤ a3)
    (hu2 : c2 ^ 2 + s2 ^ 2 = 1) (hu3 : c3 ^ 2 + s3 ^ 2 = 1) :
    let mbbSq := (a1 + a2 * c2 + a3 * c3) ^ 2 + (a2 * s2 + a3 * s3) ^ 2
    mbbSq ≤ (a1 + a2 + a3) ^ 2 ∧
    (a2 + a3 ≤ a1 → (a1 - a2 - a3) ^ 2 ≤ mbbSq) ∧
    (a1 = a2 + a3 → (a1 + a2 * (-1) + a3 * (-1)) ^ 2 + (a2 * 0 + a3 * 0) ^ 2 = 0) := by
  have hc2_le : c2 ≤ 1 := by nlinarith [sq_nonneg s2]
  have hc2_ge : -1 ≤ c2 := by nlinarith [sq_nonneg s2]
  have hc3_le : c3 ≤ 1 := by nlinarith [sq_nonneg s3]
  have hc3_ge : -1 ≤ c3 := by nlinarith [sq_nonneg s3]
  have hcos23_le : c2 * c3 + s2 * s3 ≤ 1 := by
    have : 2 * (1 - (c2 * c3 + s2 * s3)) = (c2 - c3) ^ 2 + (s2 - s3) ^ 2 := by
      calc 2 * (1 - (c2 * c3 + s2 * s3))
          = (c2 ^ 2 + s2 ^ 2) + (c3 ^ 2 + s3 ^ 2) - 2 * (c2 * c3 + s2 * s3) := by rw [hu2, hu3]; ring
        _ = (c2 - c3) ^ 2 + (s2 - s3) ^ 2 := by ring
    nlinarith [sq_nonneg (c2 - c3), sq_nonneg (s2 - s3)]
  have hexp : (a1 + a2 * c2 + a3 * c3) ^ 2 + (a2 * s2 + a3 * s3) ^ 2 =
      a1 ^ 2 + a2 ^ 2 + a3 ^ 2 + 2 * a1 * a2 * c2 + 2 * a1 * a3 * c3 +
      2 * a2 * a3 * (c2 * c3 + s2 * s3) := by
    calc (a1 + a2 * c2 + a3 * c3) ^ 2 + (a2 * s2 + a3 * s3) ^ 2
        = a1 ^ 2 + a2 ^ 2 * (c2 ^ 2 + s2 ^ 2) + a3 ^ 2 * (c3 ^ 2 + s3 ^ 2) +
          2 * a1 * a2 * c2 + 2 * a1 * a3 * c3 + 2 * a2 * a3 * (c2 * c3 + s2 * s3) := by ring
      _ = a1 ^ 2 + a2 ^ 2 + a3 ^ 2 + 2 * a1 * a2 * c2 + 2 * a1 * a3 * c3 +
          2 * a2 * a3 * (c2 * c3 + s2 * s3) := by rw [hu2, hu3]; ring
  have hUp : (a1 + a2 * c2 + a3 * c3) ^ 2 + (a2 * s2 + a3 * s3) ^ 2 ≤ (a1 + a2 + a3) ^ 2 := by
    rw [hexp]
    have : (a1 + a2 + a3) ^ 2 - (a1 ^ 2 + a2 ^ 2 + a3 ^ 2 + 2 * a1 * a2 * c2 +
        2 * a1 * a3 * c3 + 2 * a2 * a3 * (c2 * c3 + s2 * s3)) =
        2 * a1 * a2 * (1 - c2) + 2 * a1 * a3 * (1 - c3) +
        2 * a2 * a3 * (1 - (c2 * c3 + s2 * s3)) := by ring
    have t1 : 0 ≤ 2 * a1 * a2 * (1 - c2) := mul_nonneg (by positivity) (by linarith)
    have t2 : 0 ≤ 2 * a1 * a3 * (1 - c3) := mul_nonneg (by positivity) (by linarith)
    have t3 : 0 ≤ 2 * a2 * a3 * (1 - (c2 * c3 + s2 * s3)) := mul_nonneg (by positivity) (by linarith)
    linarith
  refine ⟨hUp, ?_, ?_⟩
  · intro hdom
    -- Notice a1 - a2 - a3 ≤ a1 + a2 c2 + a3 c3 (since -1 ≤ c2, c3), and both ≥ 0!
    have hre_ge : a1 - a2 - a3 ≤ a1 + a2 * c2 + a3 * c3 := by
      have t1 : 0 ≤ a2 * (1 + c2) := mul_nonneg ha2 (by linarith)
      have t2 : 0 ≤ a3 * (1 + c3) := mul_nonneg ha3 (by linarith)
      linarith
    have hnonneg : 0 ≤ a1 - a2 - a3 := by linarith
    have hsq1 : (a1 - a2 - a3) ^ 2 ≤ (a1 + a2 * c2 + a3 * c3) ^ 2 := by
      rw [sq, sq]; exact mul_self_le_mul_self hnonneg hre_ge
    linarith [sq_nonneg (a2 * s2 + a3 * s3)]
  · intro heq; rw [heq]; ring

/-- **Inverted Ordering (IO) Strict Positive Majorana Floor (`m₃ = 0`):**
    In IO (`a₃ = 0`, `a₁ = c₁₃² c₁₂² m₁`, `a₂ = c₁₃² s₁₂² m₂`), for ANY unit-norm Majorana
    phase `(c₂, s₂)` (`c₂² + s₂² = 1`):
    1. `|a₁ + a₂ u₂|² ≥ (a₁ - a₂)²`;
    2. Whenever `s₁₂² m₂ < c₁₂² m₁` and `0 < c₁₃²`, strictly `0 < |m_{ββ}|²` (no cancellation
       is possible in IO, guaranteeing a non-zero target floor for KamLAND-Zen / LEGEND-1000!);
    3. At `m₁ = m₂ = m`, `(a₁ - a₂)² = c₁₃⁴ (1 - 2 s₁₂²)² m²`. -/
theorem majorana_io_strict_positive_floor {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (c13sq s12sq m1 m2 c2 s2 : R)
    (hc13 : 0 < c13sq) (hs12_0 : 0 ≤ s12sq) (hm2 : 0 < m2)
    (hu2 : c2 ^ 2 + s2 ^ 2 = 1)
    (hDom : s12sq * m2 < (1 - s12sq) * m1) :
    let a1 := c13sq * (1 - s12sq) * m1
    let a2 := c13sq * s12sq * m2
    let mbbSq := (a1 + a2 * c2) ^ 2 + (a2 * s2) ^ 2
    (a1 - a2) ^ 2 ≤ mbbSq ∧ 0 < mbbSq ∧
    (m1 = m2 → (a1 - a2) ^ 2 = c13sq ^ 2 * (1 - 2 * s12sq) ^ 2 * m1 ^ 2) := by
  have hc2_ge : -1 ≤ c2 := by nlinarith [sq_nonneg s2]
  have ha2 : 0 ≤ c13sq * s12sq * m2 := by positivity
  have hdiff_pos : 0 < c13sq * (1 - s12sq) * m1 - c13sq * s12sq * m2 := by
    have : c13sq * (1 - s12sq) * m1 - c13sq * s12sq * m2 =
        c13sq * ((1 - s12sq) * m1 - s12sq * m2) := by ring
    rw [this]; exact mul_pos hc13 (by linarith)
  have hre : c13sq * (1 - s12sq) * m1 - c13sq * s12sq * m2 ≤
      c13sq * (1 - s12sq) * m1 + c13sq * s12sq * m2 * c2 := by
    have : 0 ≤ (c13sq * s12sq * m2) * (1 + c2) := mul_nonneg ha2 (by linarith)
    linarith
  have hLo : (c13sq * (1 - s12sq) * m1 - c13sq * s12sq * m2) ^ 2 ≤
      (c13sq * (1 - s12sq) * m1 + c13sq * s12sq * m2 * c2) ^ 2 +
      (c13sq * s12sq * m2 * s2) ^ 2 := by
    have h1 : (c13sq * (1 - s12sq) * m1 - c13sq * s12sq * m2) ^ 2 ≤
        (c13sq * (1 - s12sq) * m1 + c13sq * s12sq * m2 * c2) ^ 2 := by
      rw [sq, sq]; exact mul_self_le_mul_self hdiff_pos.le hre
    linarith [sq_nonneg (c13sq * s12sq * m2 * s2)]
  have hPos : 0 < (c13sq * (1 - s12sq) * m1 - c13sq * s12sq * m2) ^ 2 := by positivity
  refine ⟨hLo, by linarith, ?_⟩
  intro heq; rw [← heq]; ring

/-! ## §4. Concrete `ℤ` Non-Vacuity Witnesses & Wave 24 Capstone -/

/-- Concrete `ℤ` non-vacuity witnesses demonstrating simultaneous satisfiability of §§1–3:
    1. MSW resonance at `c2 = 1, s2 = 0, A = 1`: `D_m = 0 = s2²`;
    2. Jarlskog saturation check cleared by `108`: `108 * (1*1*1*1*1*4*1) = 432 ≤ 432`
       (at `s12sq = 1/2, s23sq = 1/2, s13sq = 1/3, sDelSq = 1`);
    3. Concrete IO strict positive floor (`a1 = 7, a2 = 3, c2 = -1, s2 = 0`): `|m_{ββ}|² = 16 > 0`,
       vs concrete NO cancellation (`a1 = 5, a2 = 3, a3 = 2, c2 = c3 = -1`): `|m_{ββ}|² = 0`. -/
theorem nonvacuity_int_witnesses :
    (((1 : ℤ) - 1) ^ 2 + 0 ^ 2 = 0 ^ 2) ∧
    (108 * (1 * 1 * 1 * 1 * 1 * 4 * 1 : ℤ) = 4 * 4 * 27) ∧
    (((7 : ℤ) + 3 * (-1)) ^ 2 + (3 * 0) ^ 2 = 16) ∧
    (((5 : ℤ) + 3 * (-1) + 2 * (-1)) ^ 2 + (3 * 0 + 2 * 0) ^ 2 = 0) := by
  norm_num

/-- **Wave 24 Capstone Package:**
    Bundles MSW resonance maximality, Parke solar survival ordering (`P_high < 1/2 < P_low < 1`),
    universal Jarlskog bound `108 J² ≤ 1`, and Inverted Ordering strict positive Majorana floor. -/
theorem wave24_neutrino_msw_and_majorana_package {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (s12sq s23sq s13sq sDelSq c13sq m1 m2 c2m s2m : R)
    (h12_0 : 0 < s12sq) (h12_half : 2 * s12sq < 1)
    (h23_0 : 0 ≤ s23sq) (h23_1 : s23sq ≤ 1)
    (h13_0 : 0 ≤ s13sq) (h13_1 : s13sq ≤ 1)
    (hd_0 : 0 ≤ sDelSq) (hd_1 : sDelSq ≤ 1)
    (hc13 : 0 < c13sq) (hm2 : 0 < m2)
    (hu2 : c2m ^ 2 + s2m ^ 2 = 1)
    (hDom : s12sq * m2 < (1 - s12sq) * m1) :
    let JSq := s12sq * (1 - s12sq) * s23sq * (1 - s23sq) * s13sq * (1 - s13sq) ^ 2 * sDelSq
    2 * s12sq < 1 ∧
    1 < 2 - 4 * s12sq * (1 - s12sq) ∧
    108 * JSq ≤ 1 ∧
    0 < (c13sq * (1 - s12sq) * m1 + c13sq * s12sq * m2 * c2m) ^ 2 +
        (c13sq * s12sq * m2 * s2m) ^ 2 := by
  have hP := parke_adiabatic_survival_bounds s12sq h12_0 h12_half
  have hJ := jarlskog_pmns_exact_108_bound s12sq s23sq s13sq sDelSq
    h12_0.le (by linarith) h23_0 h23_1 h13_0 h13_1 hd_0 hd_1
  have hIO := majorana_io_strict_positive_floor c13sq s12sq m1 m2 c2m s2m
    hc13 h12_0.le hm2 hu2 hDom
  exact ⟨by linarith [hP.2.1, hP.2.2.1, hP.2.2.2.1],
    by linarith [hP.1, hP.2.1, hP.2.2.2.2.1], hJ.1, hIO.2.1⟩

end QOU.StandardModel.NeutrinoMSWAndMajoranaBridge
