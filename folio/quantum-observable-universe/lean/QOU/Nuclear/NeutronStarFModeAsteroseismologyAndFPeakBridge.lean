import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Nuclear Wave-18: Neutron-Star Fundamental Quadrupole `f`-Mode Asteroseismology,
# GW Radiation Damping, Keplerian Ratio & BNS Post-Merger `f_peak` / Prompt-Collapse Bridge

Pure Stage-T2 (`[CommRing R]` / `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
zero `[Field]`, zero `Matrix`, zero `Classical`, zero `sorry`) algebraic formalization of:

1. **Kelvin / Andersson–Kokkotas Quadrupole `f`-Mode Mean-Density Scaling:**
   In geometric units (`C * R = M`) with quadrupole oscillation law `ω_f² R³ = κ_f² M`,
   exact polynomial clearing yields `(M ω_f)² = κ_f² C³`, proving strict radius antitonicity
   (`R₁ < R₂ → ω₂ < ω₁`), strict mass monotonicity, and strict compactness monotonicity.
2. **Detweiler / Andersson–Kokkotas Quadrupole GW Radiation Damping (`τ_f`) & Quality Factor (`Q_f`):**
   From `τ M³ (c₁ - c₂ C) = τ₀ R⁴`, exact clearing gives `τ C⁴ (c₁ - c₂ C) = τ₀ M`, proving
   positive radiation damping across the entire Buchdahl range (`9 C < 4 → 133 C < 86`),
   radius monotonicity of `τ_f`, and the exact quality-factor scaling `4 Q_f² C⁵ γ² = κ_f² τ₀²`
   (strictly antitone in compactness `C`).
3. **Exact `f`-Mode vs Keplerian Mass-Shedding Ratio (`f_f > f_K`):**
   Eliminating the shared mean-density factor `G M / R³` gives `C_K² f_f² = κ_f² f_K²`,
   proving `f_K < f_f` whenever `C_K < κ_f` (and `2 f_K < f_f` whenever `2 C_K < κ_f`).
4. **BNS Post-Merger Peak Frequency (`f_peak`) & Bauswein–Baumgarte–Janka Prompt-Collapse Threshold (`M_th`):**
   Strict compactness monotonicity and radius antitonicity of `f_peak`, exact `k_th > 1`
   hypermassive-remnant survival window (`3606 C_max < 1380 → k_th > 1`), and the
   non-prompt-collapse `M_max` lower bound from `M_tot < M_th = k_th M_max`.
-/

namespace QOU.Nuclear.NeutronStarFModeAsteroseismologyAndFPeakBridge

/-! ## §1. Kelvin / Andersson–Kokkotas Mean-Density Quadrupole `f`-Mode Scaling -/

section FModeAlgebra

variable {R : Type*} [CommRing R]

/-- **Cleared Dimensionless `f`-Mode Compactness Law:**
From `C * R = M` and `ω² * R³ = κ² * M`, eliminating `M` in `M³` gives
`R³ * (M * ω)² = R³ * (κ² * C³)`. -/
theorem fmode_dimensionless_compactness_cleared (m r c omega kappa : R)
    (hC : c * r = m)
    (hOsc : omega ^ 2 * r ^ 3 = kappa ^ 2 * m) :
    r ^ 3 * (m * omega) ^ 2 = r ^ 3 * (kappa ^ 2 * c ^ 3) := by
  have hcr3 : c ^ 3 * r ^ 3 = m ^ 3 := by
    linear_combination (c ^ 2 * r ^ 2 + c * r * m + m ^ 2) * hC
  linear_combination m ^ 2 * hOsc - kappa ^ 2 * hcr3

end FModeAlgebra

section FModeOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Exact Dimensionless `f`-Mode Law `(M ω_f)² = κ_f² C³`:**
Cancelling `R³ > 0` from the cleared identity gives `(M ω_f)² = κ_f² C³`. -/
theorem fmode_dimensionless_compactness_law (m r c omega kappa : R)
    (hr : 0 < r) (hC : c * r = m)
    (hOsc : omega ^ 2 * r ^ 3 = kappa ^ 2 * m) :
    (m * omega) ^ 2 = kappa ^ 2 * c ^ 3 := by
  have hcl := fmode_dimensionless_compactness_cleared m r c omega kappa hC hOsc
  have hr3 : (0 : R) < r ^ 3 := pow_pos hr 3
  exact mul_left_cancel₀ (ne_of_gt hr3) hcl

/-- **Strict Radius Antitonicity of Quadrupole `f`-Mode Frequency:**
At fixed stellar mass `M > 0` and mean-density coefficient `κ > 0`, a more compact star
(`0 < R₁ < R₂`) oscillates at strictly higher `f`-mode frequency (`ω₂ < ω₁`). -/
theorem fmode_freq_strict_antitone_in_radius (m r1 r2 w1 w2 kappa : R)
    (hr1 : 0 < r1) (hLt : r1 < r2)
    (hw1 : 0 < w1) (hw2 : 0 < w2)
    (h1 : w1 ^ 2 * r1 ^ 3 = kappa ^ 2 * m)
    (h2 : w2 ^ 2 * r2 ^ 3 = kappa ^ 2 * m) :
    w2 < w1 := by
  have hr2 : 0 < r2 := lt_trans hr1 hLt
  have hr3_lt : r1 ^ 3 < r2 ^ 3 := by
    have hsq : r1 ^ 2 < r2 ^ 2 := by nlinarith
    nlinarith
  have heq : w1 ^ 2 * r1 ^ 3 = w2 ^ 2 * r2 ^ 3 := by rw [h1, h2]
  have hr1_3 : (0 : R) < r1 ^ 3 := pow_pos hr1 3
  have hw2_sq_pos : 0 < w2 ^ 2 := pow_pos hw2 2
  have hmul : w2 ^ 2 * r1 ^ 3 < w2 ^ 2 * r2 ^ 3 := mul_lt_mul_of_pos_left hr3_lt hw2_sq_pos
  have hmul2 : w2 ^ 2 * r1 ^ 3 < w1 ^ 2 * r1 ^ 3 := by rw [heq]; exact hmul
  have hsq_lt : w2 ^ 2 < w1 ^ 2 := lt_of_mul_lt_mul_right hmul2 (le_of_lt hr1_3)
  nlinarith

/-- **Strict Mass Monotonicity of Quadrupole `f`-Mode Frequency:**
At fixed radius `R > 0`, a heavier star (`0 < M₁ < M₂`) has strictly higher `f`-mode
frequency (`ω₁ < ω₂`). -/
theorem fmode_freq_strict_mono_in_mass (m1 m2 r w1 w2 kappa : R)
    (hLt : m1 < m2) (hr : 0 < r)
    (hw1 : 0 < w1) (hw2 : 0 < w2) (hk : 0 < kappa)
    (h1 : w1 ^ 2 * r ^ 3 = kappa ^ 2 * m1)
    (h2 : w2 ^ 2 * r ^ 3 = kappa ^ 2 * m2) :
    w1 < w2 := by
  have hr3 : (0 : R) < r ^ 3 := pow_pos hr 3
  have hk2 : (0 : R) < kappa ^ 2 := pow_pos hk 2
  have hsq_lt : w1 ^ 2 < w2 ^ 2 := by nlinarith
  nlinarith

/-- **Strict Compactness Monotonicity of Dimensionless `M ω_f`:**
From `(M ω)² = κ² C³` with `κ > 0`, larger compactness `0 < C₁ < C₂` strictly increases
the dimensionless frequency `M₁ ω₁ < M₂ ω₂`. -/
theorem fmode_dimless_strict_mono_in_compactness (c1 c2 mw1 mw2 kappa : R)
    (hc1 : 0 < c1) (hLt : c1 < c2)
    (hmw1 : 0 < mw1) (hmw2 : 0 < mw2) (hk : 0 < kappa)
    (h1 : mw1 ^ 2 = kappa ^ 2 * c1 ^ 3)
    (h2 : mw2 ^ 2 = kappa ^ 2 * c2 ^ 3) :
    mw1 < mw2 := by
  have hc2 : 0 < c2 := lt_trans hc1 hLt
  have hc3_lt : c1 ^ 3 < c2 ^ 3 := by
    have hsq : c1 ^ 2 < c2 ^ 2 := by nlinarith
    nlinarith
  have hk2 : (0 : R) < kappa ^ 2 := pow_pos hk 2
  have hsq_lt : mw1 ^ 2 < mw2 ^ 2 := by nlinarith
  nlinarith

end FModeOrder

/-! ## §2. Quadrupole GW Radiation Damping Time (`τ_f`) & Quality Factor (`Q_f`) -/

section DampingAlgebra

variable {R : Type*} [CommRing R]

/-- **Cleared Dimensionless Quadrupole GW Damping Rate Identity:**
From `C * R = M` and Detweiler / Andersson–Kokkotas damping `τ M³ (c₁ - c₂ C) = τ₀ R⁴`,
multiplying by `M` and eliminating `M⁴ = C⁴ R⁴` yields `R⁴ (τ C⁴ (c₁ - c₂ C)) = R⁴ (τ₀ M)`. -/
theorem damping_dimless_rate_cleared (m r c tau tau0 c1 c2 : R)
    (hC : c * r = m)
    (hDamp : tau * m ^ 3 * (c1 - c2 * c) = tau0 * r ^ 4) :
    r ^ 4 * (tau * c ^ 4 * (c1 - c2 * c)) = r ^ 4 * (tau0 * m) := by
  have hcr4 : c ^ 4 * r ^ 4 = m ^ 4 := by
    have hcr2 : c ^ 2 * r ^ 2 = m ^ 2 := by linear_combination (c * r + m) * hC
    linear_combination (c ^ 2 * r ^ 2 + m ^ 2) * hcr2
  linear_combination m * hDamp + tau * (c1 - c2 * c) * hcr4

/-- **Cleared Quality-Factor Compactness Law (`4 Q_f² C⁵ γ² = κ_f² τ₀²`):**
Combining `Q_f = π f_f τ_f`, `2 π f_f = ω_f`, `(M ω_f)² = κ_f² C³`, and `τ_f C⁴ γ = τ₀ M`
eliminates `M`, `ω_f`, `f_f`, and `τ_f` identically to yield
`M² * (4 Q_f² C⁵ γ²) = M² * (κ_f² τ₀²)`. -/
theorem quality_factor_scaling_cleared (m c omega f piVal tau tau0 gamma kappa qf : R)
    (hQf : qf = piVal * f * tau)
    (hW : omega = 2 * piVal * f)
    (hOsc : (m * omega) ^ 2 = kappa ^ 2 * c ^ 3)
    (hDamp : tau * c ^ 4 * gamma = tau0 * m) :
    m ^ 2 * (4 * qf ^ 2 * c ^ 5 * gamma ^ 2) = m ^ 2 * (kappa ^ 2 * tau0 ^ 2) := by
  have h2q : 2 * qf = omega * tau := by
    rw [hQf, hW]; ring
  have hsq : 4 * qf ^ 2 = omega ^ 2 * tau ^ 2 := by
    linear_combination (2 * qf + omega * tau) * h2q
  have hd2 : tau ^ 2 * c ^ 8 * gamma ^ 2 = tau0 ^ 2 * m ^ 2 := by
    linear_combination (tau * c ^ 4 * gamma + tau0 * m) * hDamp
  have hstep1 : m ^ 2 * (4 * qf ^ 2 * c ^ 5 * gamma ^ 2)
      = (m * omega) ^ 2 * (tau ^ 2 * c ^ 5 * gamma ^ 2) := by
    rw [hsq]; ring
  rw [hstep1, hOsc]
  linear_combination kappa ^ 2 * hd2

end DampingAlgebra

section DampingOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Exact Cancelled Dimensionless GW Damping Law `τ C⁴ (c₁ - c₂ C) = τ₀ M`:**
For `R > 0`, cancelling `R⁴` from the cleared identity isolates the `C⁴` quadrupole
radiation-reaction scaling. -/
theorem damping_dimless_rate_law (m r c tau tau0 c1 c2 : R)
    (hr : 0 < r) (hC : c * r = m)
    (hDamp : tau * m ^ 3 * (c1 - c2 * c) = tau0 * r ^ 4) :
    tau * c ^ 4 * (c1 - c2 * c) = tau0 * m := by
  have hcl := damping_dimless_rate_cleared m r c tau tau0 c1 c2 hC hDamp
  have hr4 : (0 : R) < r ^ 4 := pow_pos hr 4
  exact mul_left_cancel₀ (ne_of_gt hr4) hcl

/-- **Positive GW Damping Criterion Across the Entire Buchdahl Range:**
With the Andersson–Kokkotas (1998) rational coefficients (`c₁ = 86/1000`, `c₂ = 133/1000`),
every Buchdahl-allowed neutron star (`9 C < 4`) strictly satisfies `133 C < 86`
(since `4 * 133 = 532 < 774 = 9 * 86`), guaranteeing positive quadrupole radiation damping. -/
theorem damping_buchdahl_guaranteed_pos (c : R) (hBuch : 9 * c < 4) :
    133 * c < 86 := by
  linarith

/-- **Strict Radius Monotonicity of Leading Quadrupole Damping Time:**
In the leading-order scaling `τ M³ = τ₀ R⁴` at fixed `M > 0, τ₀ > 0`, a more compact star
(`0 < R₁ < R₂`) damps strictly faster (`τ₁ < τ₂`). -/
theorem damping_time_strict_mono_in_radius (m r1 r2 tau1 tau2 tau0 : R)
    (hm : 0 < m) (hr1 : 0 < r1) (hLt : r1 < r2) (ht0 : 0 < tau0)
    (h1 : tau1 * m ^ 3 = tau0 * r1 ^ 4)
    (h2 : tau2 * m ^ 3 = tau0 * r2 ^ 4) :
    tau1 < tau2 := by
  have hr2 : 0 < r2 := lt_trans hr1 hLt
  have hr2_lt : r1 ^ 2 < r2 ^ 2 := by nlinarith
  have hr4_lt : r1 ^ 4 < r2 ^ 4 := by nlinarith
  have hm3 : (0 : R) < m ^ 3 := pow_pos hm 3
  nlinarith

/-- **Exact Cancelled Quality-Factor Law `4 Q_f² C⁵ γ² = κ_f² τ₀²` (`M > 0`):** -/
theorem quality_factor_scaling_law (m c omega f piVal tau tau0 gamma kappa qf : R)
    (hm : 0 < m)
    (hQf : qf = piVal * f * tau)
    (hW : omega = 2 * piVal * f)
    (hOsc : (m * omega) ^ 2 = kappa ^ 2 * c ^ 3)
    (hDamp : tau * c ^ 4 * gamma = tau0 * m) :
    4 * qf ^ 2 * c ^ 5 * gamma ^ 2 = kappa ^ 2 * tau0 ^ 2 := by
  have hcl := quality_factor_scaling_cleared m c omega f piVal tau tau0 gamma kappa qf
    hQf hW hOsc hDamp
  have hm2 : (0 : R) < m ^ 2 := pow_pos hm 2
  exact mul_left_cancel₀ (ne_of_gt hm2) hcl

/-- **Strict Compactness Antitonicity of `f`-Mode Quality Factor (`Q_f ∝ C^{-5/2}`):**
At fixed `κ, τ₀, γ > 0`, increasing compactness `0 < C₁ < C₂` strictly decreases `Q_f`
(`Q₂ < Q₁`) because quadrupole GW emission accelerates faster (`C⁴`) than the oscillation
frequency (`C^{3/2}`). -/
theorem quality_factor_strict_antitone_in_compactness (c1 c2 q1 q2 gamma kappa tau0 : R)
    (hc1 : 0 < c1) (hLt : c1 < c2) (hq1 : 0 < q1) (hq2 : 0 < q2)
    (hg : 0 < gamma) (hk : 0 < kappa) (ht0 : 0 < tau0)
    (h1 : 4 * q1 ^ 2 * c1 ^ 5 * gamma ^ 2 = kappa ^ 2 * tau0 ^ 2)
    (h2 : 4 * q2 ^ 2 * c2 ^ 5 * gamma ^ 2 = kappa ^ 2 * tau0 ^ 2) :
    q2 < q1 := by
  have _ := hk
  have _ := ht0
  have hc2 : 0 < c2 := lt_trans hc1 hLt
  have hc5_lt : c1 ^ 5 < c2 ^ 5 := by
    have h2l : c1 ^ 2 < c2 ^ 2 := by
      rw [sq, sq]; exact mul_lt_mul hLt (le_of_lt hLt) hc1 (le_of_lt hc2)
    have h4l : c1 ^ 4 < c2 ^ 4 := by
      have : c1 ^ 4 = c1 ^ 2 * c1 ^ 2 := by ring
      have : c2 ^ 4 = c2 ^ 2 * c2 ^ 2 := by ring
      rw [‹c1 ^ 4 = _›, ‹c2 ^ 4 = _›]
      exact mul_lt_mul h2l (le_of_lt h2l) (pow_pos hc1 2) (le_of_lt (pow_pos hc2 2))
    have : c1 ^ 5 = c1 ^ 4 * c1 := by ring
    have : c2 ^ 5 = c2 ^ 4 * c2 := by ring
    rw [‹c1 ^ 5 = _›, ‹c2 ^ 5 = _›]
    exact mul_lt_mul h4l (le_of_lt hLt) hc1 (le_of_lt (pow_pos hc2 4))
  have hg2 : (0 : R) < gamma ^ 2 := pow_pos hg 2
  have hq2_sq : (0 : R) < q2 ^ 2 := pow_pos hq2 2
  have hc1_5 : (0 : R) < c1 ^ 5 := pow_pos hc1 5
  have h4pos : (0 : R) < 4 := by linarith
  have h4q2 : (0 : R) < 4 * q2 ^ 2 := mul_pos h4pos hq2_sq
  have hstep1 : 4 * q2 ^ 2 * c1 ^ 5 < 4 * q2 ^ 2 * c2 ^ 5 := mul_lt_mul_of_pos_left hc5_lt h4q2
  have hstep2 : 4 * q2 ^ 2 * c1 ^ 5 * gamma ^ 2 < 4 * q2 ^ 2 * c2 ^ 5 * gamma ^ 2 :=
    mul_lt_mul_of_pos_right hstep1 hg2
  have hstep3 : 4 * q2 ^ 2 * c1 ^ 5 * gamma ^ 2 < 4 * q1 ^ 2 * c1 ^ 5 * gamma ^ 2 := by
    rw [h1, ← h2]; exact hstep2
  by_contra hGe
  push_neg at hGe
  have hqsq : q1 ^ 2 ≤ q2 ^ 2 := by
    rw [sq, sq]; exact mul_le_mul hGe hGe (le_of_lt hq1) (le_of_lt hq2)
  have hfac : (0 : R) ≤ 4 * c1 ^ 5 * gamma ^ 2 :=
    le_of_lt (mul_pos (mul_pos h4pos hc1_5) hg2)
  have hle : 4 * q1 ^ 2 * c1 ^ 5 * gamma ^ 2 ≤ 4 * q2 ^ 2 * c1 ^ 5 * gamma ^ 2 := by
    have ha : 4 * q1 ^ 2 * c1 ^ 5 * gamma ^ 2 = q1 ^ 2 * (4 * c1 ^ 5 * gamma ^ 2) := by ring
    have hb : 4 * q2 ^ 2 * c1 ^ 5 * gamma ^ 2 = q2 ^ 2 * (4 * c1 ^ 5 * gamma ^ 2) := by ring
    rw [ha, hb]
    exact mul_le_mul_of_nonneg_right hqsq hfac
  exact not_lt_of_ge hle hstep3

end DampingOrder

/-! ## §3. Exact Keplerian-vs-`f`-Mode Dynamical Frequency Ratio (`f_f > f_K`) -/

section KeplerRatioAlgebra

variable {R : Type*} [CommRing R]

/-- **Cleared `f`-Mode vs Keplerian Spin Ratio Identity:**
Because both the quadrupole `f`-mode and the Keplerian mass-shedding frequency scale with
the same dynamical mean density `G M / R³`, eliminating `G M` and `R³` gives
`(2 π)² G M R³ * (C_K² f_f² - κ_f² f_K²) = 0`. -/
theorem fmode_over_kepler_ratio_cleared (ff fk ck kf g m r piVal : R)
    (hF : (2 * piVal * ff) ^ 2 * r ^ 3 = kf ^ 2 * g * m)
    (hK : (2 * piVal * fk) ^ 2 * r ^ 3 = ck ^ 2 * g * m) :
    (4 * piVal ^ 2 * r ^ 3) * (ck ^ 2 * ff ^ 2) =
    (4 * piVal ^ 2 * r ^ 3) * (kf ^ 2 * fk ^ 2) := by
  linear_combination ck ^ 2 * hF - kf ^ 2 * hK

end KeplerRatioAlgebra

section KeplerRatioOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Exact Cancelled `f`-Mode / Kepler Ratio `C_K² f_f² = κ_f² f_K²`:** -/
theorem fmode_over_kepler_ratio_law (ff fk ck kf g m r piVal : R)
    (hpi : 0 < piVal) (hr : 0 < r)
    (hF : (2 * piVal * ff) ^ 2 * r ^ 3 = kf ^ 2 * g * m)
    (hK : (2 * piVal * fk) ^ 2 * r ^ 3 = ck ^ 2 * g * m) :
    ck ^ 2 * ff ^ 2 = kf ^ 2 * fk ^ 2 := by
  have hcl := fmode_over_kepler_ratio_cleared ff fk ck kf g m r piVal hF hK
  have hfac : (0 : R) < 4 * piVal ^ 2 * r ^ 3 := by
    have h1 : (0 : R) < piVal ^ 2 := pow_pos hpi 2
    have h2 : (0 : R) < r ^ 3 := pow_pos hr 3
    nlinarith
  exact mul_left_cancel₀ (ne_of_gt hfac) hcl

/-- **Strict `f_f > f_K` Ordering:**
Whenever the quadrupole `f`-mode dynamical coefficient strictly exceeds the relativistic
mass-shedding coefficient (`0 < C_K < κ_f`), the fundamental `f`-mode strictly exceeds
the Keplerian spin ceiling (`f_K < f_f`). -/
theorem fmode_strictly_exceeds_kepler_spin (ff fk ck kf : R)
    (hff : 0 < ff) (hfk : 0 < fk) (hck : 0 < ck) (hLt : ck < kf)
    (hRat : ck ^ 2 * ff ^ 2 = kf ^ 2 * fk ^ 2) :
    fk < ff := by
  have hkf : 0 < kf := lt_trans hck hLt
  have hck2_lt : ck ^ 2 < kf ^ 2 := by nlinarith
  have hfk2 : (0 : R) < fk ^ 2 := pow_pos hfk 2
  have hck2 : (0 : R) < ck ^ 2 := pow_pos hck 2
  have hsq_lt : fk ^ 2 < ff ^ 2 := by nlinarith
  nlinarith

/-- **Strict `f_f > 2 f_K` Criterion:**
When `2 C_K < κ_f` (satisfied across relativistic neutron-star models where `f_f / f_K ~ 2.1-2.4`),
the quadrupole `f`-mode lies strictly above twice the Keplerian spin frequency. -/
theorem fmode_more_than_twice_kepler (ff fk ck kf : R)
    (hff : 0 < ff) (hfk : 0 < fk) (hck : 0 < ck) (hLt : 2 * ck < kf)
    (hRat : ck ^ 2 * ff ^ 2 = kf ^ 2 * fk ^ 2) :
    2 * fk < ff := by
  have hkf : 0 < kf := by linarith
  have h4ck2_lt : 4 * ck ^ 2 < kf ^ 2 := by nlinarith
  have hfk2 : (0 : R) < fk ^ 2 := pow_pos hfk 2
  have hck2 : (0 : R) < ck ^ 2 := pow_pos hck 2
  have hsq_lt : (2 * fk) ^ 2 < ff ^ 2 := by nlinarith
  nlinarith

end KeplerRatioOrder

/-! ## §4. BNS Post-Merger `f_peak` Scaling & Prompt-Collapse Threshold (`M_th`) -/

section PostMergerOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict Compactness Monotonicity of Post-Merger Peak Frequency (`f_peak`):**
Under linear compactness scaling `f_peak = f₀ + α C` with `α > 0`, a more compact EOS
(`C₁ < C₂`) produces strictly higher post-merger gravitational-wave frequency
(`f_peak,1 < f_peak,2`). -/
theorem fpeak_strict_mono_in_compactness (f0 alpha c1 c2 : R)
    (ha : 0 < alpha) (hLt : c1 < c2) :
    f0 + alpha * c1 < f0 + alpha * c2 := by
  nlinarith

/-- **Strict Radius Antitonicity of Inverse-Radius Post-Merger Scaling (`f_peak * R = K_p`):**
For `K_p > 0` and `0 < R₁ < R₂`, a smaller neutron-star radius yields strictly higher
post-merger peak frequency (`f₂ < f₁`). -/
theorem fpeak_strict_antitone_in_radius (r1 r2 f1 f2 kp : R)
    (hr1 : 0 < r1) (hLt : r1 < r2) (hkp : 0 < kp)
    (h1 : f1 * r1 = kp) (h2 : f2 * r2 = kp) :
    f2 < f1 := by
  have hr2 : 0 < r2 := lt_trans hr1 hLt
  have hf2_pos : 0 < f2 := by nlinarith
  nlinarith

/-- **Bauswein–Baumgarte–Janka (2013) Prompt-Collapse Ratio Antitonicity:**
With `1000 k_th = 2380 - 3606 C_max`, higher maximum-mass compactness `C_max` strictly
reduces the threshold ratio `k_th = M_th / M_max`. -/
theorem prompt_collapse_kth_strict_antitone_in_cmax (c1 c2 k1 k2 : R)
    (hLt : c1 < c2)
    (h1 : 1000 * k1 = 2380 - 3606 * c1)
    (h2 : 1000 * k2 = 2380 - 3606 * c2) :
    k2 < k1 := by
  linarith

/-- **Hypermassive Remnant Survival Window (`k_th > 1`):**
Whenever `3606 C_max < 1380` (i.e. `C_max < 0.3827`, satisfied by all causal hadronic EOS
including all QOU RMF arms), `k_th > 1` holds strictly, so `M_th = k_th M_max > M_max`
and a differentially rotating hypermassive remnant can survive above `M_max`. -/
theorem prompt_collapse_kth_gt_one (cMax kth : R)
    (hC : 3606 * cMax < 1380)
    (hK : 1000 * kth = 2380 - 3606 * cMax) :
    1 < kth := by
  linarith

/-- **Non-Prompt-Collapse `M_max` Lower Bound (GW170817 Criterion):**
If a binary neutron star merger of total mass `M_tot` avoids prompt black-hole collapse
(`M_tot < M_th = k_th M_max`) and `k_th > 0`, then any candidate EOS with `M_max,cand ≤ M_max`
whose `k_th M_max,cand ≤ M_tot` is ruled out; equivalently `M_tot < k_th M_max` holds
strictly. -/
theorem gw170817_no_prompt_collapse_mmax_bound (mTot mTh kth mMax mMaxLow : R)
    (hKpos : 0 < kth)
    (hTh : mTh = kth * mMax)
    (hSurv : mTot < mTh)
    (hLow : kth * mMaxLow ≤ mTot) :
    mMaxLow < mMax := by
  nlinarith

end PostMergerOrder

end QOU.Nuclear.NeutronStarFModeAsteroseismologyAndFPeakBridge
