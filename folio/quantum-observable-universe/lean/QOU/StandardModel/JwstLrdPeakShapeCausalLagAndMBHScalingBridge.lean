import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# JWST LRD Broad-Line Peak Shape, Classical GR Redshift Subtraction, & M_BH Causal-Weaving Bridge

Pure ring-first Stage-`T2` formalization over `[CommRing R]` /
`[LinearOrder R] [IsStrictOrderedRing R]` proving:

1. Exact asymmetry bounds `-1 < A_red < 1`, symmetry criterion `A_red = 0 ↔ w_r = w_b`,
   and red-lag sign law `0 < A_red ↔ w_b < w_r` for skewed generalized-exponential
   broad emission-line peaks `I(v) = A exp(-(|v - v_0| / w_{b,r})^β)`.
2. Exact cleared fourth-moment kurtosis separation between a round Gaussian (`β = 2`,
   `μ_4 = 3 μ_2^2`, excess kurtosis `0`) and a cuspy two-sided exponential (`β = 1`,
   `μ_4 = 6 μ_2^2`, excess kurtosis `+3`, strictly positive separation `3 μ_2^2 > 0`).
3. Exact classical GR virial gravitational-redshift identity `4 c Δv_GR = FWHM^2`
   (independent of `M_BH` and `r_BLR` separately), quadratic monotonicity in `FWHM`,
   and exact excess causal-lag criterion `0 < Δv_obs - Δv_GR ↔ FWHM^2 < 4 c Δv_obs`.
4. Exact causal-weaving horizon timescale monotonicity `M_1 < M_2 → t_weave(M_1) < t_weave(M_2)`
   under `c^2 r_s = 2 G M` and `c t_weave = k r_s`, plus the symmetric Thomson scattering
   null (`A_red = 0 ∧ Δv_excess = 0`) vs. causal red-lag dichotomy.
-/

namespace QOU.StandardModel.JwstLrdPeakShapeCausalLagAndMBHScalingBridge

/-- **Theorem 1 (Red-Lag Asymmetry Unit-Interval Bounds):**
For positive blue and red half-widths `w_b > 0`, `w_r > 0`, the cleared asymmetry
parameter `A * (w_r + w_b) = w_r - w_b` strictly satisfies `-1 < A ∧ A < 1`. -/
theorem asymmetry_bounds_unit_interval
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {w_b w_r A : R}
    (hwb : 0 < w_b) (hwr : 0 < w_r)
    (hA : A * (w_r + w_b) = w_r - w_b) :
    -1 < A ∧ A < 1 := by
  have hsum : 0 < w_r + w_b := by linarith
  have hlo : (-1 : R) * (w_r + w_b) < A * (w_r + w_b) := by
    rw [hA]
    linarith
  have hhi : A * (w_r + w_b) < (1 : R) * (w_r + w_b) := by
    rw [hA]
    linarith
  exact ⟨lt_of_mul_lt_mul_right hlo (le_of_lt hsum),
         lt_of_mul_lt_mul_right hhi (le_of_lt hsum)⟩

/-- **Theorem 2 (Asymmetry Zero Criterion):**
For positive half-widths `w_b > 0`, `w_r > 0` with `A * (w_r + w_b) = w_r - w_b`,
the profile is symmetric (`A = 0`) if and only if `w_r = w_b`. -/
theorem asymmetry_zero_iff_symmetric
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {w_b w_r A : R}
    (hwb : 0 < w_b) (hwr : 0 < w_r)
    (hA : A * (w_r + w_b) = w_r - w_b) :
    A = 0 ↔ w_r = w_b := by
  have hsum : 0 < w_r + w_b := by linarith
  constructor
  · intro hA0
    rw [hA0, zero_mul] at hA
    linarith
  · intro heq
    have hmul : A * (w_r + w_b) = 0 := by rw [hA, heq, sub_self]
    exact (mul_eq_zero.mp hmul).resolve_right (ne_of_gt hsum)

/-- **Theorem 3 (Red-Lag Sign Law):**
For positive half-widths `w_b > 0`, `w_r > 0` with `A * (w_r + w_b) = w_r - w_b`,
red-wing dominance (`w_b < w_r`) holds if and only if `0 < A`. -/
theorem asymmetry_pos_iff_red_lag
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {w_b w_r A : R}
    (hwb : 0 < w_b) (hwr : 0 < w_r)
    (hA : A * (w_r + w_b) = w_r - w_b) :
    0 < A ↔ w_b < w_r := by
  have hsum : 0 < w_r + w_b := by linarith
  constructor
  · intro hpos
    have hmul : 0 < A * (w_r + w_b) := mul_pos hpos hsum
    rw [hA] at hmul
    linarith
  · intro hlt
    have hmul : 0 * (w_r + w_b) < A * (w_r + w_b) := by
      rw [zero_mul, hA]
      linarith
    exact lt_of_mul_lt_mul_right hmul (le_of_lt hsum)

/-- **Theorem 4 (Gaussian vs. Exponential Cusp Kurtosis Separation):**
A symmetric Gaussian (`β = 2`, variance `μ₂ = σ²`, fourth moment `μ₄ = 3 σ⁴`) has
identically zero cleared excess kurtosis `μ₄ - 3 μ₂² = 0`, whereas a symmetric
two-sided exponential cusp (`β = 1`, `I(v) = A exp(-|v|/w)`, variance `μ₂ = 2 w²`,
fourth moment `μ₄ = 24 w⁴`) satisfies `μ₄ = 6 μ₂²` and has strictly positive excess
kurtosis numerator `μ₄ - 3 μ₂² = 3 μ₂² = 12 w⁴ > 0` for every `w > 0`. -/
theorem gaussian_vs_exponential_cusp_kurtosis_separation
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {σ w : R} (hw : 0 < w) :
    (3 * σ ^ 4 - 3 * (σ ^ 2) ^ 2 = 0) ∧
    (24 * w ^ 4 - 3 * (2 * w ^ 2) ^ 2 = 3 * (2 * w ^ 2) ^ 2) ∧
    (0 < 24 * w ^ 4 - 3 * (2 * w ^ 2) ^ 2) := by
  refine ⟨by ring, by ring, ?_⟩
  have hw2 : 0 < w ^ 2 := by positivity
  have hw4 : 0 < w ^ 4 := by positivity
  have h12 : (24 : R) * w ^ 4 - 3 * (2 * w ^ 2) ^ 2 = 12 * w ^ 4 := by ring
  rw [h12]
  have h12pos : (0 : R) < 12 := by norm_num
  exact mul_pos h12pos hw4

/-- **Theorem 5 (Exact Classical GR Virial Gravitational-Redshift Identity):**
Combining the virial BLR relation `r_BLR * fwhm^2 = 4 * G * M` (`v_vir = fwhm / 2`)
with classical GR gravitational redshift `r_BLR * c * dv_GR = G * M` eliminates
both `G * M` and `r_BLR > 0` identically to yield `4 * c * dv_GR = fwhm^2`. -/
theorem classical_gr_virial_redshift_identity
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {r_BLR fwhm G M c dv_GR : R}
    (hr : 0 < r_BLR)
    (hvir : r_BLR * fwhm ^ 2 = 4 * G * M)
    (hgr : r_BLR * c * dv_GR = G * M) :
    4 * c * dv_GR = fwhm ^ 2 := by
  have hmul : r_BLR * (4 * c * dv_GR - fwhm ^ 2) = 0 := by
    linear_combination 4 * hgr - hvir
  have hdiff : 4 * c * dv_GR - fwhm ^ 2 = 0 :=
    (mul_eq_zero.mp hmul).resolve_left (ne_of_gt hr)
  linarith

/-- **Theorem 6 (Quadratic Monotonicity of Classical GR Redshift in FWHM):**
If `4 c dv₁ = fwhm₁²`, `4 c dv₂ = fwhm₂²`, `c > 0`, and `0 < fwhm₁ < fwhm₂`,
then `dv₁ < dv₂`. -/
theorem classical_gr_redshift_quadratic_monotone
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {c fwhm₁ fwhm₂ dv₁ dv₂ : R}
    (hc : 0 < c) (hf1 : 0 < fwhm₁) (hlt : fwhm₁ < fwhm₂)
    (h1 : 4 * c * dv₁ = fwhm₁ ^ 2) (h2 : 4 * c * dv₂ = fwhm₂ ^ 2) :
    dv₁ < dv₂ := by
  have h4c : 0 < (4 : R) * c := by linarith
  have hsq : fwhm₁ ^ 2 < fwhm₂ ^ 2 := by
    have hdiff : 0 < (fwhm₂ - fwhm₁) * (fwhm₂ + fwhm₁) :=
      mul_pos (by linarith) (by linarith)
    nlinarith
  have hmul : (4 * c) * dv₁ < (4 * c) * dv₂ := by
    linear_combination h1 - h2 + hsq
  exact lt_of_mul_lt_mul_left hmul (le_of_lt h4c)

/-- **Theorem 7 (Excess Causal Red-Lag Positivity Criterion):**
Given classical GR virial shift `4 c dv_GR = fwhm²` (`c > 0`), the GR-subtracted
excess peak lag `dv_excess = dv_obs - dv_GR` is strictly positive if and only if
`fwhm² < 4 c dv_obs`. -/
theorem excess_causal_lag_pos_iff
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {c fwhm dv_obs dv_GR dv_excess : R}
    (hc : 0 < c)
    (hgr : 4 * c * dv_GR = fwhm ^ 2)
    (hex : dv_excess = dv_obs - dv_GR) :
    0 < dv_excess ↔ fwhm ^ 2 < 4 * c * dv_obs := by
  have h4c : 0 < (4 : R) * c := by linarith
  constructor
  · intro hpos
    have hmul : 0 < (4 * c) * dv_excess := mul_pos h4c hpos
    linear_combination hmul - hgr + (4 * c) * hex
  · intro hlt
    have hmul : (4 * c) * 0 < (4 * c) * dv_excess := by
      rw [mul_zero]
      linear_combination hlt + hgr - (4 * c) * hex
    exact lt_of_mul_lt_mul_left hmul (le_of_lt h4c)

/-- **Theorem 8 (Causal-Weaving Horizon Timescale Monotonicity in Black-Hole Mass):**
Under the cleared Schwarzschild horizon relation `c² r_s = 2 G M` and weaving clock
`c t_weave = k r_s` (`c > 0`, `G > 0`, `k > 0`), a larger black-hole mass strictly
yields a longer causal-weaving timescale: `M₁ < M₂ → t_weave₁ < t_weave₂`. -/
theorem causal_weaving_timescale_monotone_in_mass
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {c G k M₁ M₂ rs₁ rs₂ tw₁ tw₂ : R}
    (hc : 0 < c) (hG : 0 < G) (hk : 0 < k)
    (hrs1 : c ^ 2 * rs₁ = 2 * G * M₁) (hrs2 : c ^ 2 * rs₂ = 2 * G * M₂)
    (htw1 : c * tw₁ = k * rs₁) (htw2 : c * tw₂ = k * rs₂)
    (hM : M₁ < M₂) :
    tw₁ < tw₂ := by
  have hc3 : 0 < c ^ 3 := by positivity
  have h2kG : 0 < (2 : R) * k * G := by positivity
  have hmul : c ^ 3 * tw₁ < c ^ 3 * tw₂ := by
    have hdiff : 0 < (2 * k * G) * (M₂ - M₁) := mul_pos h2kG (by linarith)
    linear_combination hdiff - c ^ 2 * htw2 + c ^ 2 * htw1 - k * hrs2 + k * hrs1
  exact lt_of_mul_lt_mul_left hmul (le_of_lt hc3)

/-- **Theorem 9 (Symmetric Thomson Scattering Null vs. Causal Red-Lag Dichotomy):**
Pure symmetric electron scattering predicts equal red/blue wings (`w_r = w_b`) and
no peak lag beyond classical GR (`dv_obs = dv_GR`), forcing `A_red = 0 ∧ dv_excess = 0`;
conversely, any strict excess red wing (`w_b < w_r`) or super-GR peak redshift
(`fwhm² < 4 c dv_obs`) breaks the symmetric Thomson null strictly. -/
theorem thomson_symmetric_null_vs_causal_lag_dichotomy
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {c fwhm w_b w_r A dv_obs dv_GR dv_excess : R}
    (hc : 0 < c) (hwb : 0 < w_b) (hwr : 0 < w_r)
    (hA : A * (w_r + w_b) = w_r - w_b)
    (hgr : 4 * c * dv_GR = fwhm ^ 2)
    (hex : dv_excess = dv_obs - dv_GR) :
    ((w_r = w_b ∧ dv_obs = dv_GR) → (A = 0 ∧ dv_excess = 0)) ∧
    ((w_b < w_r ∨ fwhm ^ 2 < 4 * c * dv_obs) → (0 < A ∨ 0 < dv_excess)) := by
  constructor
  · rintro ⟨hw, hdv⟩
    exact ⟨(asymmetry_zero_iff_symmetric hwb hwr hA).mpr hw, by rw [hex, hdv, sub_self]⟩
  · rintro (hlt | hlag)
    · exact Or.inl ((asymmetry_pos_iff_red_lag hwb hwr hA).mpr hlt)
    · exact Or.inr ((excess_causal_lag_pos_iff hc hgr hex).mpr hlag)

end QOU.StandardModel.JwstLrdPeakShapeCausalLagAndMBHScalingBridge
