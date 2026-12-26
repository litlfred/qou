import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.GroupWithZero.Unbundled.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum

/-!
# Wave-24: Eddington Luminosity, Salpeter Timescale, Eddington Quartic, Kumar HBMM & Carter–Carr–Rees Stellar Window

Pure Stage-T2 `[CommRing R]` / `[IsStrictOrderedRing K]` algebraic certification of:
1. Eddington force-balance luminosity `σ_T L = 4 π G M m_p c`, linear mass scaling, pure-helium
   `2×` factor (`L_Edd(He) = 2 L_Edd(H)`), and exact Salpeter–Eddington product `L_Edd · t_Sal = ε M c²`
   with black-hole mass independence of `t_Sal`,
2. Exact **Eddington Quartic Anti-Monotonicity**: `(1 - β₂) β₁⁴ < (1 - β₁) β₂⁴` for `0 < β₁ < β₂ ≤ 1`,
   proving heavier stars strictly decrease gas-pressure fraction `β` and increase radiation-pressure
   fraction `1 - β`, with exact `β = 1/2` crossover threshold at `K = 8`,
3. Exact **Eddington–Chandrasekhar Planck-Cube Bridge**: `π⁴ M_{Edd,0}² = 960 M_{Ch}(Y_e=1)²`
   (proving BOTH scales share the exact `α_G^{-3/2} m_p = M_Pl³ / m_p²` micro-macro law with
   `M_{Ch}(Y_e=1) < M_{Edd,0}` strictly for `π < 4`),
4. Exact **Kumar (1963) Hydrogen-Burning Minimum Mass** quadratic degeneracy peak
   (`a² - 4 b (a y - b y²) = (a - 2 b y)² ≥ 0`), Sommerfeld + ion-gas stationarity
   `1 - c₁ u - 3 c₂ u² = 0` & positive-root uniqueness, fundamental-constant scaling,
   ignition-temperature monotonicity, and the Carter–Carr–Rees stellar existence window.

All 18 theorems are proved over arbitrary commutative or strictly ordered rings
(zero `sorry`, zero custom axioms, zero floating-point approximations).
-/

namespace QOU.StandardModel.EddingtonLuminosityAndStellarMassBoundsBridge

private lemma pow2_lt_of_pos {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {a b : K} (ha : 0 < a) (hab : a < b) : a ^ 2 < b ^ 2 := by
  have h : b ^ 2 - a ^ 2 = (b - a) * (b + a) := by ring
  have hp : 0 < (b - a) * (b + a) := mul_pos (by linarith) (by linarith)
  linarith

private lemma pow2_le_of_nonneg {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {a b : K} (ha : 0 ≤ a) (hab : a ≤ b) : a ^ 2 ≤ b ^ 2 := by
  have h : b ^ 2 - a ^ 2 = (b - a) * (b + a) := by ring
  have hp : 0 ≤ (b - a) * (b + a) := mul_nonneg (by linarith) (by linarith)
  linarith

private lemma pow3_lt_of_pos {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {a b : K} (ha : 0 < a) (hab : a < b) : a ^ 3 < b ^ 3 := by
  have hb : 0 < b := lt_trans ha hab
  have h : b ^ 3 - a ^ 3 = (b - a) * (b ^ 2 + b * a + a ^ 2) := by ring
  have hp : 0 < (b - a) * (b ^ 2 + b * a + a ^ 2) := mul_pos (by linarith) (by positivity)
  linarith

private lemma pow4_lt_of_pos {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {a b : K} (ha : 0 < a) (hab : a < b) : a ^ 4 < b ^ 4 := by
  have h2 : a ^ 2 < b ^ 2 := pow2_lt_of_pos ha hab
  have h4 : (a ^ 2) ^ 2 < (b ^ 2) ^ 2 := pow2_lt_of_pos (by positivity) h2
  have heq1 : (a ^ 2) ^ 2 = a ^ 4 := by ring
  have heq2 : (b ^ 2) ^ 2 = b ^ 4 := by ring
  linarith

private lemma pow4_le_of_nonneg {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {a b : K} (ha : 0 ≤ a) (hab : a ≤ b) : a ^ 4 ≤ b ^ 4 := by
  have h2 : a ^ 2 ≤ b ^ 2 := pow2_le_of_nonneg ha hab
  have h4 : (a ^ 2) ^ 2 ≤ (b ^ 2) ^ 2 := pow2_le_of_nonneg (by positivity) h2
  have heq1 : (a ^ 2) ^ 2 = a ^ 4 := by ring
  have heq2 : (b ^ 2) ^ 2 = b ^ 4 := by ring
  linarith

private lemma pow6_lt_of_pos {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {a b : K} (ha : 0 < a) (hab : a < b) : a ^ 6 < b ^ 6 := by
  have h3 : a ^ 3 < b ^ 3 := pow3_lt_of_pos ha hab
  have h6 : (a ^ 3) ^ 2 < (b ^ 3) ^ 2 := pow2_lt_of_pos (by positivity) h3
  have heq1 : (a ^ 3) ^ 2 = a ^ 6 := by ring
  have heq2 : (b ^ 3) ^ 2 = b ^ 6 := by ring
  linarith

/-! ## Section 1: Eddington Luminosity & Salpeter Accretion Timescale -/

/-- Theorem 1: Eddington force balance `σ_T L = 4 π G M m_p c` scales linearly in mass (`M₁ < M₂ ⟹ L₁ < L₂`). -/
theorem eddington_luminosity_linear_mass_scaling {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (pi G mp c sigT M1 M2 L1 L2 : K)
    (hpi : 0 < pi) (hG : 0 < G) (hmp : 0 < mp) (hc : 0 < c) (hsig : 0 < sigT)
    (hlt : M1 < M2)
    (h1 : sigT * L1 = 4 * pi * G * M1 * mp * c)
    (h2 : sigT * L2 = 4 * pi * G * M2 * mp * c) :
    L1 * M2 = L2 * M1 ∧ L1 < L2 := by
  have hmul : sigT * (L1 * M2 - L2 * M1) = 0 := by
    linear_combination M2 * h1 - M1 * h2
  have heq : L1 * M2 = L2 * M1 := by
    have h0 := (mul_eq_zero.mp hmul).resolve_left (ne_of_gt hsig)
    linarith
  have hdiff : sigT * (L2 - L1) = (4 * pi * G * mp * c) * (M2 - M1) := by
    linear_combination h2 - h1
  have hrhs : 0 < (4 * pi * G * mp * c) * (M2 - M1) := mul_pos (by positivity) (by linarith)
  have hLlt : L1 < L2 := by
    by_contra hle
    push_neg at hle
    have : sigT * (L2 - L1) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hsig) (by linarith)
    linarith
  exact ⟨heq, hLlt⟩

/-- Theorem 2: Pure ionized helium (`μ_e = 2`) strictly doubles the hydrogen Eddington luminosity (`L_He = 2 L_H`). -/
theorem eddington_pure_helium_double_hydrogen {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (pi G M mp c sigT LH LHe : K)
    (hpi : 0 < pi) (hG : 0 < G) (hM : 0 < M) (hmp : 0 < mp) (hc : 0 < c) (hsig : 0 < sigT)
    (hH : sigT * LH = 4 * pi * G * M * mp * c)
    (hHe : sigT * LHe = 4 * pi * G * M * (2 * mp) * c) :
    LHe = 2 * LH ∧ LH < LHe := by
  have hmul : sigT * (LHe - 2 * LH) = 0 := by linear_combination hHe - 2 * hH
  have heq : LHe = 2 * LH := by
    have h0 := (mul_eq_zero.mp hmul).resolve_left (ne_of_gt hsig)
    linarith
  have hLH_pos : 0 < LH := by
    have hrhs : 0 < 4 * pi * G * M * mp * c := by positivity
    by_contra hle
    push_neg at hle
    have : sigT * LH ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hsig) hle
    linarith
  exact ⟨heq, by linarith⟩

/-- Theorem 3: Exact Salpeter–Eddington product identity `L_Edd · t_Sal = ε M c²`. -/
theorem salpeter_eddington_product_identity {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (pi G M mp c sigT eps LEdd tSal : K)
    (hpi : 0 < pi) (hG : 0 < G) (hmp : 0 < mp) (hsig : 0 < sigT)
    (hL : sigT * LEdd = 4 * pi * G * M * mp * c)
    (ht : 4 * pi * G * mp * tSal = eps * sigT * c) :
    LEdd * tSal = eps * M * c ^ 2 := by
  have hden : 0 < (4 * pi * G * mp) * sigT := by positivity
  have hmul : ((4 * pi * G * mp) * sigT) * (LEdd * tSal - eps * M * c ^ 2) = 0 := by
    linear_combination (4 * pi * G * mp * tSal) * hL + (4 * pi * G * M * mp * c) * ht
  have h0 := (mul_eq_zero.mp hmul).resolve_left (ne_of_gt hden)
  linarith

/-- Theorem 4: Mass independence of the Salpeter accretion timescale `t_Sal` at fixed radiative efficiency `ε`. -/
theorem salpeter_timescale_mass_independence {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (pi G mp c sigT eps t1 t2 : K)
    (hpi : 0 < pi) (hG : 0 < G) (hmp : 0 < mp)
    (h1 : 4 * pi * G * mp * t1 = eps * sigT * c)
    (h2 : 4 * pi * G * mp * t2 = eps * sigT * c) :
    t1 = t2 := by
  have hden : 0 < 4 * pi * G * mp := by positivity
  have hmul : (4 * pi * G * mp) * (t1 - t2) = 0 := by linear_combination h1 - h2
  have h0 := (mul_eq_zero.mp hmul).resolve_left (ne_of_gt hden)
  linarith

/-! ## Section 2: Eddington Quartic Anti-Monotonicity & Radiation-Pressure Crossover -/

/-- Theorem 5: Strict anti-monotonicity of Eddington's quartic function `f(β) = (1 - β) / β⁴` on `0 < β ≤ 1`:
`β₁ < β₂ ⟹ (1 - β₂) β₁⁴ < (1 - β₁) β₂⁴`. -/
theorem eddington_quartic_anti_monotonicity {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (b1 b2 : K) (hb1 : 0 < b1) (hlt : b1 < b2) (hb2_le : b2 ≤ 1) :
    (1 - b2) * b1 ^ 4 < (1 - b1) * b2 ^ 4 := by
  have hb2 : 0 < b2 := lt_trans hb1 hlt
  have h1mb2 : 0 ≤ 1 - b2 := by linarith
  have hpow : b1 ^ 4 < b2 ^ 4 := pow4_lt_of_pos hb1 hlt
  have hdiff : (1 - b1) * b2 ^ 4 - (1 - b2) * b1 ^ 4 =
      (b2 - b1) * b2 ^ 4 + (1 - b2) * (b2 ^ 4 - b1 ^ 4) := by ring
  have ht1 : 0 < (b2 - b1) * b2 ^ 4 := mul_pos (by linarith) (by positivity)
  have ht2 : 0 ≤ (1 - b2) * (b2 ^ 4 - b1 ^ 4) := mul_nonneg h1mb2 (by linarith)
  linarith

/-- Theorem 6: Heavier stars (`K₁ < K₂`) strictly reduce gas-pressure fraction `β` and raise radiation-pressure fraction `1 - β`. -/
theorem eddington_quartic_higher_mass_lower_beta {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (b1 b2 K1 K2 : K)
    (hb1 : 0 < b1) (hb2 : 0 < b2) (hb2_le : b2 ≤ 1)
    (hKlt : K1 < K2)
    (hq1 : b1 ^ 4 * K1 = 1 - b1)
    (hq2 : b2 ^ 4 * K2 = 1 - b2) :
    b2 < b1 ∧ 1 - b1 < 1 - b2 := by
  have hlt : b2 < b1 := by
    by_contra hge
    push_neg at hge
    rcases eq_or_lt_of_le hge with heq | hlt12
    · rw [heq] at hq1
      have hdiff : b2 ^ 4 * (K2 - K1) = 0 := by linear_combination hq2 - hq1
      have hpos : 0 < b2 ^ 4 * (K2 - K1) := mul_pos (by positivity) (by linarith)
      linarith
    · have hanti := eddington_quartic_anti_monotonicity b1 b2 hb1 hlt12 hb2_le
      have hmul : (1 - b1) * b2 ^ 4 - (1 - b2) * b1 ^ 4 = b1 ^ 4 * b2 ^ 4 * (K1 - K2) := by
        linear_combination -b2 ^ 4 * hq1 + b1 ^ 4 * hq2
      have hneg : b1 ^ 4 * b2 ^ 4 * (K1 - K2) < 0 := mul_neg_of_pos_of_neg (by positivity) (by linarith)
      linarith
  exact ⟨hlt, by linarith⟩

/-- Theorem 7: Gas-pressure dominance threshold: `K < 8` forces `1 < 2 β` (`β > 1/2`, gas pressure > radiation pressure). -/
theorem eddington_quartic_gas_pressure_dominance {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (b Kval : K) (hb : 0 < b) (hK : Kval < 8)
    (hq : b ^ 4 * Kval = 1 - b) :
    1 < 2 * b := by
  by_contra hle
  push_neg at hle
  have h2b4 : (2 * b) ^ 4 ≤ 1 ^ 4 := pow4_le_of_nonneg (by linarith) hle
  have h16 : 16 * b ^ 4 ≤ 1 := by
    have heq : (2 * b) ^ 4 = 16 * b ^ 4 := by ring
    have h14 : (1 : K) ^ 4 = 1 := by ring
    linarith
  have hgap : 0 < b ^ 4 * (8 - Kval) := mul_pos (by positivity) (by linarith)
  have hmul : 2 * (1 - b) = 16 * b ^ 4 - 2 * (b ^ 4 * (8 - Kval)) := by
    linear_combination -2 * hq
  linarith

/-- Theorem 8: Radiation-pressure dominance threshold: `8 < K` forces `2 β < 1` (`β < 1/2`, radiation pressure > gas pressure). -/
theorem eddington_quartic_radiation_pressure_dominance {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (b Kval : K) (hb : 0 < b) (hK : 8 < Kval)
    (hq : b ^ 4 * Kval = 1 - b) :
    2 * b < 1 := by
  by_contra hge
  push_neg at hge
  have h2b4 : 1 ^ 4 ≤ (2 * b) ^ 4 := pow4_le_of_nonneg (by norm_num) hge
  have h16 : 1 ≤ 16 * b ^ 4 := by
    have heq : (2 * b) ^ 4 = 16 * b ^ 4 := by ring
    have h14 : (1 : K) ^ 4 = 1 := by ring
    linarith
  have hgap : 0 < b ^ 4 * (Kval - 8) := mul_pos (by positivity) (by linarith)
  have hmul : 2 * (1 - b) = 16 * b ^ 4 + 2 * (b ^ 4 * (Kval - 8)) := by
    linear_combination -2 * hq
  linarith

/-! ## Section 3: Exact Eddington–Chandrasekhar Planck-Cube Bridge (`π⁴ M_{Edd,0}² = 960 M_{Ch}²`) -/

/-- Theorem 9: Exact pure-number bridge uniting Eddington's quartic mass scale and Chandrasekhar's mass:
`π⁴ M_{Edd,0}² = 960 M_{Ch}(Y_e = 1)²` (identical `M_Pl³ / m_u²` scaling!). -/
theorem eddington_chandrasekhar_exact_ratio_960 {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (pi mu om3 MPl MEdd0 MCh1 : K) (hmu : 0 < mu)
    (hEdd : pi ^ 3 * mu ^ 4 * MEdd0 ^ 2 = 720 * om3 ^ 2 * MPl ^ 6)
    (hCh : 4 * mu ^ 4 * MCh1 ^ 2 = 3 * pi * om3 ^ 2 * MPl ^ 6) :
    pi ^ 4 * MEdd0 ^ 2 = 960 * MCh1 ^ 2 := by
  have hmu4 : 0 < mu ^ 4 := by positivity
  have hmul : mu ^ 4 * (pi ^ 4 * MEdd0 ^ 2 - 960 * MCh1 ^ 2) = 0 := by
    linear_combination pi * hEdd - 240 * hCh
  have h0 := (mul_eq_zero.mp hmul).resolve_left (ne_of_gt hmu4)
  linarith

/-- Theorem 10: Since `π < 4 ⟹ π⁴ < 256 < 960`, Eddington's mass scale strictly exceeds Chandrasekhar's (`M_{Ch,1} < M_{Edd,0}`). -/
theorem eddington_scale_strictly_exceeds_chandrasekhar {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (pi MEdd0 MCh1 : K) (hpi_pos : 0 < pi) (hpi_lt : pi < 4)
    (hE : 0 < MEdd0) (hC : 0 < MCh1)
    (hrat : pi ^ 4 * MEdd0 ^ 2 = 960 * MCh1 ^ 2) :
    MCh1 < MEdd0 := by
  have hpi4 : pi ^ 4 < 256 := by
    have h4 : pi ^ 4 < 4 ^ 4 := pow4_lt_of_pos hpi_pos hpi_lt
    have h256 : (4 : K) ^ 4 = 256 := by norm_num
    linarith
  have hlt1 : 960 * MCh1 ^ 2 < 256 * MEdd0 ^ 2 := by
    have hgap : 0 < (256 - pi ^ 4) * MEdd0 ^ 2 := mul_pos (by linarith) (by positivity)
    linarith
  have hsq : MCh1 ^ 2 < MEdd0 ^ 2 := by
    have hC2 : 0 < MCh1 ^ 2 := by positivity
    linarith
  have hdiff : (MEdd0 - MCh1) * (MEdd0 + MCh1) = MEdd0 ^ 2 - MCh1 ^ 2 := by ring
  by_contra hle
  push_neg at hle
  have : (MEdd0 - MCh1) * (MEdd0 + MCh1) ≤ 0 := mul_nonpos_of_nonpos_of_nonneg (by linarith) (by linarith)
  linarith

/-- Theorem 11: Exact micro-macro gravitational coupling identity `α_G M_Pl² = m_p² ⟹ α_G³ M_Pl⁶ = m_p⁶`. -/
theorem planck_cube_gravitational_alpha_equivalence {R : Type*} [CommRing R]
    (alphaG MPl mp : R) (h : alphaG * MPl ^ 2 = mp ^ 2) :
    alphaG ^ 3 * MPl ^ 6 = mp ^ 6 := by
  have h3 : (alphaG * MPl ^ 2) ^ 3 = (mp ^ 2) ^ 3 := by rw [h]
  linear_combination h3

/-! ## Section 4: Kumar (1963) Hydrogen-Burning Minimum Mass & Carter–Carr–Rees Window -/

/-- Theorem 12: Exact Kumar degeneracy-peak quadratic maximum `a² - 4 b (a y - b y²) = (a - 2 b y)²`. -/
theorem kumar_quadratic_temperature_maximum_exact {R : Type*} [CommRing R] (a b y : R) :
    a ^ 2 - 4 * b * (a * y - b * y ^ 2) = (a - 2 * b * y) ^ 2 := by
  ring

/-- Theorem 13: Exact Sommerfeld + ideal-ion polytrope stationarity numerator
`(1 + c₁ u + c₂ u²) - 2 u (c₁ + 2 c₂ u) = 1 - c₁ u - 3 c₂ u²`. -/
theorem kumar_sommerfeld_peak_stationarity_identity {R : Type*} [CommRing R] (c1 c2 u : R) :
    (1 + c1 * u + c2 * u ^ 2) - 2 * u * (c1 + 2 * c2 * u) = 1 - c1 * u - 3 * c2 * u ^ 2 := by
  ring

/-- Theorem 14: Uniqueness of the positive Sommerfeld degeneracy peak root `3 c₂ u² + c₁ u = 1` for `c₁, c₂ > 0`. -/
theorem kumar_sommerfeld_peak_uniqueness_positive_root {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (c1 c2 u1 u2 : K) (hc1 : 0 < c1) (hc2 : 0 < c2) (hu1 : 0 < u1) (hu2 : 0 < u2)
    (h1 : 3 * c2 * u1 ^ 2 + c1 * u1 = 1)
    (h2 : 3 * c2 * u2 ^ 2 + c1 * u2 = 1) :
    u1 = u2 := by
  have hfac : (u1 - u2) * (3 * c2 * (u1 + u2) + c1) = 0 := by linear_combination h1 - h2
  have hpos : 0 < 3 * c2 * (u1 + u2) + c1 := by positivity
  have h0 := (mul_eq_zero.mp hfac).resolve_right (ne_of_gt hpos)
  linarith

/-- Theorem 15: Fundamental-constant Kumar scaling: increasing `α` strictly increases the hydrogen-burning minimum mass. -/
theorem kumar_hbmm_monotone_in_alpha {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (CK mp me Mstar a1 a2 M1 M2 : K)
    (hCK : 0 < CK) (hmp : 0 < mp) (hme : 0 < me) (hMs : 0 < Mstar)
    (ha1 : 0 < a1) (halt : a1 < a2) (hM1 : 0 < M1) (hM2 : 0 < M2)
    (h1 : me ^ 3 * M1 ^ 4 = CK * a1 ^ 6 * mp ^ 3 * Mstar ^ 4)
    (h2 : me ^ 3 * M2 ^ 4 = CK * a2 ^ 6 * mp ^ 3 * Mstar ^ 4) :
    M1 < M2 := by
  have ha6 : a1 ^ 6 < a2 ^ 6 := pow6_lt_of_pos ha1 halt
  have hM4 : M1 ^ 4 < M2 ^ 4 := by
    have hdiff : me ^ 3 * (M2 ^ 4 - M1 ^ 4) = (CK * mp ^ 3 * Mstar ^ 4) * (a2 ^ 6 - a1 ^ 6) := by
      linear_combination h2 - h1
    have hpos : 0 < (CK * mp ^ 3 * Mstar ^ 4) * (a2 ^ 6 - a1 ^ 6) := mul_pos (by positivity) (by linarith)
    have hme3 : 0 < me ^ 3 := by positivity
    by_contra hle
    push_neg at hle
    have : me ^ 3 * (M2 ^ 4 - M1 ^ 4) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hme3) (by linarith)
    linarith
  by_contra hle
  push_neg at hle
  have h4' : M2 ^ 4 ≤ M1 ^ 4 := pow4_le_of_nonneg (le_of_lt hM2) hle
  linarith

/-- Theorem 16: Higher hydrogen ignition temperature strictly increases the Kumar minimum stellar mass. -/
theorem kumar_hbmm_monotone_in_ignition_temperature {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (M1 M2 T1 T2 : K) (hM1 : 0 < M1) (hM2 : 0 < M2) (hT1 : 0 < T1) (hlt : T1 < T2)
    (hrel : M1 ^ 4 * T2 ^ 3 = M2 ^ 4 * T1 ^ 3) :
    M1 < M2 := by
  have hT3 : T1 ^ 3 < T2 ^ 3 := pow3_lt_of_pos hT1 hlt
  have hM4 : M1 ^ 4 < M2 ^ 4 := by
    have hdiff : T1 ^ 3 * (M2 ^ 4 - M1 ^ 4) = M1 ^ 4 * (T2 ^ 3 - T1 ^ 3) := by linear_combination -hrel
    have hrhs : 0 < M1 ^ 4 * (T2 ^ 3 - T1 ^ 3) := mul_pos (by positivity) (by linarith)
    have hT13 : 0 < T1 ^ 3 := by positivity
    by_contra hle
    push_neg at hle
    have : T1 ^ 3 * (M2 ^ 4 - M1 ^ 4) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hT13) (by linarith)
    linarith
  by_contra hle
  push_neg at hle
  have h4 : M2 ^ 4 ≤ M1 ^ 4 := pow4_le_of_nonneg (le_of_lt hM2) hle
  linarith

/-- Theorem 17: Carter–Carr–Rees stellar existence window sandwich (`M_BD < M_HBMM < M_⊙ < M_Ch < M_Edd^*`). -/
theorem carter_carr_rees_stellar_existence_window {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (MBD MHBMM Msun MCh MEdd : K)
    (h1 : MBD < MHBMM) (h2 : MHBMM < Msun) (h3 : Msun < MCh) (h4 : MCh < MEdd) :
    MBD < MEdd ∧ MHBMM < MEdd :=
  ⟨lt_trans h1 (lt_trans h2 (lt_trans h3 h4)), lt_trans h2 (lt_trans h3 h4)⟩

/-- Theorem 18: Sub-Eddington radiative stability margin (`0 < L < L_Edd ⟹ 0 < L_Edd - L`). -/
theorem sub_eddington_radiative_stability_margin {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (L LEdd : K) (hlt : L < LEdd) :
    0 < LEdd - L := by
  linarith

end QOU.StandardModel.EddingtonLuminosityAndStellarMassBoundsBridge
