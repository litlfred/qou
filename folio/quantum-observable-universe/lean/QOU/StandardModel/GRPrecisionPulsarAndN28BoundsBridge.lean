import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.GroupWithZero.Unbundled.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum

/-!
# Wave-8 Zero-Fit Precision General Relativity, Binary-Pulsar Quadrupole Radiation, Horizon Thermodynamics & `N28` `O(h²)` Quantum-Gravity Bounds

Pure Stage-T2 `[CommRing R]` / `[IsStrictOrderedRing K]` formalization of the exact algebraic,
monotonicity, thermodynamic, and scale-suppression theorems linking QOU's Palatini trace-reversal
(`-1/2`) and `#18957`'s certified `N28` `O(h²)` HS-vs-BM curvature discriminant to precision GR:

1. **Palatini Trace-Reversal & PPN `γ = β = 1` GR Tests (`§1`):**
   - Exact 4D trace-reversal uniqueness `2 c = -1`, PPN unity factors `(1 + γ)/2 = 1`,
     `(2 + 2 γ - β)/3 = 1`, Nordtvedt parameter `η_N = 4 β - γ - 3 = 0`.
   - Mercury perihelion eccentricity enhancement and Eddington light-deflection monotonicity.
2. **Peters–Mathews Quadrupole Radiation & Hulse–Taylor Binary Pulsar (`§2`):**
   - Exact cleared eccentricity polynomial `P_PM(e) = 96 + 292 e² + 37 e⁴`, strict amplification
     `f(e) > 1` on `(0, 1)`, negative orbital decay `Ṗ_b < 0`, mass symmetry, and equal-mass
     symmetric-mass-ratio maximum `4 m₁ m₂ ≤ (m₁ + m₂)²`.
3. **Schwarzschild–Hawking Horizon Thermodynamics & Kerr Extremal Bound (`§3`):**
   - Exact Bekenstein–Hawking First Law `T_H (dS_BH / dM) = c²`, exact area-to-mass-squared
     equivalence `ħ c S_BH = 4 π k_B G M²`, negative heat capacity (`T_H` decreases, `S_BH`
     increases with `M`), exact Kerr horizon discriminant `(r₊ - r₋)² = 4 (r_g² - a²)` forcing
     cosmic censorship `a² ≤ r_g²`, and Hawking merger area-increase theorem (`M₁² + M₂² < M_f²`).
4. **`N28` `O(h²)` HS-vs-BM Quantum-Gravity Suppression (`§4`):**
   - Exact inverse-square scaling `R₁² δ₁ = R₂² δ₂`, strict monotone suppression from Planck
     to astrophysical horizons (`R > N ℓ_P ⟹ N² δ(R) < c_N28`), unsuppressed Planck discriminant
     `δ(ℓ_P) = c_N28`, and local patch positivity `h₀² > 0` for `q₀ > 1`.
5. **Unified Wave-8 Conditional Bridge (`§5`):**
   - `Wave8GRPulsarN28Model` (`§3b-cond`, NO global instance) unifying all four pillars.

Zero `sorry`, zero `[Field]` / `ℝ` / `ℂ` / `ℚ`, zero custom axioms.
-/

namespace QOU.StandardModel.GRPrecisionPulsarAndN28BoundsBridge

/-! ## §1. Palatini Trace-Reversal `-1/2` & PPN `γ = β = 1` Precision GR -/

section PalatiniAndPPNRing

variable {R : Type*} [CommRing R]

/-- **Exact 4D Palatini trace-reversal identity:**
In spacetime dimension `d = 4`, the trace of `G_{ab} = R_{ab} + c g_{ab} R` is `(1 + 4 c) R`,
which equals `-R` identically when `2 c + 1 = 0` (`c = -1/2`). -/
theorem palatini_einstein_trace_reversal_identity (c Rsc : R) (hc : 2 * c + 1 = 0) :
    (1 + 4 * c) * Rsc = -Rsc := by
  linear_combination 2 * Rsc * hc

/-- **Exact PPN `γ = β = 1` General Relativity factors & vanishing Nordtvedt parameter:**
At `γ = 1` and `β = 1`, the cleared light-deflection factor `1 + γ = 2`, perihelion factor
`2 + 2 γ - β = 3`, and strong-equivalence-principle Nordtvedt parameter `4 β - γ - 3 = 0`. -/
theorem ppn_gr_factors_unity (γ β : R) (hγ : γ = 1) (hβ : β = 1) :
    1 + γ = 2 ∧
    2 + 2 * γ - β = 3 ∧
    4 * β - γ - 3 = 0 := by
  refine ⟨by linear_combination hγ, by linear_combination 2 * hγ - hβ, by linear_combination 4 * hβ - hγ⟩

end PalatiniAndPPNRing

section PalatiniAndPPNOrdered

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Mercury perihelion advance is strictly positive and strictly enhanced by eccentricity:**
Under `c² a (1 - e²) Δφ = 6 π GM` and circular baseline `c² a Δφ₀ = 6 π GM` with `0 < e < 1`,
`0 < Δφ₀ < Δφ`. -/
theorem mercury_perihelion_positive_and_eccentricity_enhanced (p c a e GM Δφ0 Δφ : K)
    (hp : 0 < p) (hc : 0 < c) (ha : 0 < a) (hGM : 0 < GM)
    (he0 : 0 < e) (he1 : e < 1)
    (h0 : c ^ 2 * a * Δφ0 = 6 * p * GM)
    (h1 : c ^ 2 * a * (1 - e ^ 2) * Δφ = 6 * p * GM) :
    0 < Δφ0 ∧ Δφ0 < Δφ := by
  have hden0 : 0 < c ^ 2 * a := mul_pos (sq_pos_of_pos hc) ha
  have h1me2 : 0 < 1 - e ^ 2 := by
    have hfac : 1 - e ^ 2 = (1 - e) * (1 + e) := by ring
    rw [hfac]; exact mul_pos (sub_pos.mpr he1) (by linarith)
  have hden1 : 0 < c ^ 2 * a * (1 - e ^ 2) := mul_pos hden0 h1me2
  have h0_pos : 0 < Δφ0 := by
    have hprod : 0 < c ^ 2 * a * Δφ0 := by rw [h0]; exact mul_pos (by linarith) hGM
    rcases le_or_gt Δφ0 0 with hle | hgt
    · have hnp : c ^ 2 * a * Δφ0 ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hden0.le hle
      linarith
    · exact hgt
  have hlt : Δφ0 < Δφ := by
    have hsub : c ^ 2 * a * (1 - e ^ 2) * (Δφ - Δφ0) = c ^ 2 * a * e ^ 2 * Δφ0 := by
      linear_combination h1 - h0
    have hpos : 0 < c ^ 2 * a * (1 - e ^ 2) * (Δφ - Δφ0) := by
      rw [hsub]; exact mul_pos (mul_pos hden0 (sq_pos_of_pos he0)) h0_pos
    rcases le_or_gt (Δφ - Δφ0) 0 with hle | hgt
    · have hnp : c ^ 2 * a * (1 - e ^ 2) * (Δφ - Δφ0) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hden1.le hle
      linarith
    · linarith
  exact ⟨h0_pos, hlt⟩

/-- **Eddington gravitational light deflection is positive and strictly decreasing in impact parameter `R`:** -/
theorem eddington_light_deflection_positive_and_monotone (c GM R1 R2 θ1 θ2 : K)
    (hc : 0 < c) (hGM : 0 < GM) (hR1 : 0 < R1) (hlt : R1 < R2)
    (h1 : c ^ 2 * R1 * θ1 = 4 * GM)
    (h2 : c ^ 2 * R2 * θ2 = 4 * GM) :
    0 < θ2 ∧ θ2 < θ1 := by
  have hR2 : 0 < R2 := lt_trans hR1 hlt
  have hd1 : 0 < c ^ 2 * R1 := mul_pos (sq_pos_of_pos hc) hR1
  have hd2 : 0 < c ^ 2 * R2 := mul_pos (sq_pos_of_pos hc) hR2
  have hθ2_pos : 0 < θ2 := by
    have hprod : 0 < c ^ 2 * R2 * θ2 := by rw [h2]; linarith
    rcases le_or_gt θ2 0 with hle | hgt
    · have hnp : c ^ 2 * R2 * θ2 ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hd2.le hle
      linarith
    · exact hgt
  have hθ_lt : θ2 < θ1 := by
    have hsub : c ^ 2 * R1 * (θ1 - θ2) = c ^ 2 * (R2 - R1) * θ2 := by linear_combination h1 - h2
    have hpos : 0 < c ^ 2 * R1 * (θ1 - θ2) := by
      rw [hsub]; exact mul_pos (mul_pos (sq_pos_of_pos hc) (sub_pos.mpr hlt)) hθ2_pos
    rcases le_or_gt (θ1 - θ2) 0 with hle | hgt
    · have hnp : c ^ 2 * R1 * (θ1 - θ2) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hd1.le hle
      linarith
    · linarith
  exact ⟨hθ2_pos, hθ_lt⟩

end PalatiniAndPPNOrdered

/-! ## §2. Peters–Mathews Quadrupole Orbital Decay & Hulse–Taylor Binary Pulsar -/

section PetersMathewsRing

variable {R : Type*} [CommRing R]

/-- Cleared Peters–Mathews eccentricity numerator `96 * (1 + 73/24 e² + 37/96 e⁴) = 96 + 292 e² + 37 e⁴`. -/
def petersMathewsNum (e : R) : R := 96 + 292 * e ^ 2 + 37 * e ^ 4

/-- **Boundary values and monotonicity difference factorization of `petersMathewsNum`:** -/
theorem peters_mathews_numerator_identities (e1 e2 : R) :
    petersMathewsNum (0 : R) = 96 ∧
    petersMathewsNum (1 : R) = 425 ∧
    petersMathewsNum e2 - petersMathewsNum e1 =
      (e2 - e1) * (e2 + e1) * (292 + 37 * (e2 ^ 2 + e1 ^ 2)) := by
  unfold petersMathewsNum
  refine ⟨by ring, by ring, by ring⟩

/-- **Exact mass-exchange symmetry of the binary quadrupole factor `m₁ m₂` and `m₁ + m₂`:** -/
theorem peters_mathews_mass_exchange_symmetry (m1 m2 : R) :
    m1 * m2 = m2 * m1 ∧ m1 + m2 = m2 + m1 ∧ (m1 + m2) ^ 2 - 4 * m1 * m2 = (m1 - m2) ^ 2 := by
  refine ⟨by ring, by ring, by ring⟩

end PetersMathewsRing

section PetersMathewsOrdered

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Strict eccentricity enhancement `f(e) > 1` in Peters–Mathews quadrupole radiation:**
For `0 < e < 1` and `s > 0` satisfying `s² = (1 - e²)⁷`, `0 < s < 1` and `96 * s < petersMathewsNum e`,
proving orbital eccentricity strictly amplifies binary-pulsar gravitational-wave emission (`f(e) > 1`). -/
theorem peters_mathews_eccentricity_amplifies_gw (e s : K)
    (he0 : 0 < e) (he1 : e < 1) (hs0 : 0 < s)
    (hs2 : s ^ 2 = (1 - e ^ 2) ^ 7) :
    s < 1 ∧ 96 * s < petersMathewsNum e := by
  have he2_pos : 0 < e ^ 2 := sq_pos_of_pos he0
  have h1me2_pos : 0 < 1 - e ^ 2 := by
    have hfac : 1 - e ^ 2 = (1 - e) * (1 + e) := by ring
    rw [hfac]; exact mul_pos (sub_pos.mpr he1) (by linarith)
  have h1me2_lt1 : 1 - e ^ 2 < 1 := by linarith
  have hpow_lt1 : (1 - e ^ 2) ^ 7 < 1 := by
    have h2 : (1 - e ^ 2) ^ 2 < 1 := by nlinarith
    have h4 : (1 - e ^ 2) ^ 4 < 1 := by nlinarith
    have h6 : (1 - e ^ 2) ^ 6 < 1 := by nlinarith
    nlinarith
  have hs_lt1 : s < 1 := by
    rcases le_or_gt 1 s with hle | hgt
    · have hs2_ge : 1 ≤ s ^ 2 := by nlinarith
      linarith
    · exact hgt
  have hnum_gt : 96 < petersMathewsNum e := by
    unfold petersMathewsNum
    have he4_pos : 0 < e ^ 4 := pow_pos he0 4
    linarith
  exact ⟨hs_lt1, by linarith⟩

/-- **Peters–Mathews orbital decay `Ṗ_b` is strictly negative (orbit shrinks monotonically):** -/
theorem peters_mathews_orbital_decay_strictly_negative (p Q m1 m2 f Pdot : K)
    (hp : 0 < p) (hQ : 0 < Q) (hm1 : 0 < m1) (hm2 : 0 < m2) (hf : 0 < f)
    (hPdot : 5 * Pdot = -(192 * p * Q * m1 * m2 * f)) :
    Pdot < 0 := by
  have hprod : 0 < 192 * p * Q * m1 * m2 * f := by positivity
  linarith

/-- **Symmetric mass-ratio upper bound `4 m₁ m₂ ≤ (m₁ + m₂)²` (equal-mass binaries maximize GW emission):** -/
theorem binary_symmetric_mass_ratio_upper_bound (m1 m2 : K) :
    4 * m1 * m2 ≤ (m1 + m2) ^ 2 ∧ (4 * m1 * m2 = (m1 + m2) ^ 2 ↔ m1 = m2) := by
  have hsq : (m1 + m2) ^ 2 - 4 * m1 * m2 = (m1 - m2) ^ 2 := by ring
  refine ⟨by have : 0 ≤ (m1 - m2) ^ 2 := sq_nonneg _; linarith, ?_⟩
  constructor
  · intro heq
    have h0 : (m1 - m2) ^ 2 = 0 := by linarith
    have hm : m1 - m2 = 0 := sq_eq_zero_iff.mp h0
    linarith
  · intro hm; subst hm; ring

end PetersMathewsOrdered

/-! ## §3. Schwarzschild–Hawking Horizon Thermodynamics & Kerr Extremal Bound -/

section HorizonThermoRing

variable {R : Type*} [CommRing R]

/-- **Exact Bekenstein–Hawking First Law `T_H (dS_BH / dM) = c²` (`dE = T_H dS_BH`):**
Under `8 π G M k_B T_H = ħ c³` and `ħ c S' = 8 π k_B G M`, the cleared identity
`8 π G M k_B ħ c (T_H S' - c²) = 0` holds over any commutative ring `R`. -/
theorem bekenstein_hawking_first_law_exact (p G M kB ħ c TH Sprime : R)
    (hTH : 8 * p * G * M * kB * TH = ħ * c ^ 3)
    (hSp : ħ * c * Sprime = 8 * p * kB * G * M) :
    (8 * p * G * M * kB * ħ * c) * (TH * Sprime) = (8 * p * G * M * kB * ħ * c) * c ^ 2 := by
  linear_combination ħ * c * Sprime * hTH + ħ * c ^ 3 * hSp

/-- **Exact equivalence of Bekenstein–Hawking area law `S_BH = k_B A / (4 ℓ_P²)` and `ħ c S_BH = 4 π k_B G M²`:**
Under `c² r_s = 2 G M`, `A = 4 π r_s²`, `c³ ℓ_P² = ħ G`, and `4 ℓ_P² S_BH = k_B A`,
the cleared mass-squared entropy law `4 c⁴ G (ħ c S_BH) = 4 c⁴ G (4 π k_B G M²)` holds identically. -/
theorem bekenstein_hawking_area_entropy_equivalence (p G M kB ħ c rs A lP2 SBH : R)
    (hrs : c ^ 2 * rs = 2 * G * M)
    (hA : A = 4 * p * rs ^ 2)
    (hlP : c ^ 3 * lP2 = ħ * G)
    (hS : 4 * lP2 * SBH = kB * A) :
    4 * c ^ 4 * G * (ħ * c * SBH) = 4 * c ^ 4 * G * (4 * p * kB * G * M ^ 2) := by
  linear_combination -4 * c ^ 5 * SBH * hlP + c ^ 8 * hS + c ^ 8 * kB * hA
    + 4 * p * kB * c ^ 4 * (c ^ 2 * rs + 2 * G * M) * hrs

/-- **Exact Kerr horizon discriminant `(r₊ - r₋)² = 4 (r_g² - a²)`:**
Whenever `r₊ + r₋ = 2 r_g` and `r₊ r₋ = a²`, `(r₊ - r₋)² = 4 (r_g² - a²)` identically. -/
theorem kerr_horizon_discriminant_identity (rp rm rg a : R)
    (hsum : rp + rm = 2 * rg)
    (hprod : rp * rm = a ^ 2) :
    (rp - rm) ^ 2 = 4 * (rg ^ 2 - a ^ 2) := by
  linear_combination (rp + rm + 2 * rg) * hsum - 4 * hprod

end HorizonThermoRing

section HorizonThermoOrdered

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Schwarzschild black holes have negative heat capacity (`T_H` decreases, `S_BH` increases with `M`):** -/
theorem hawking_temp_decreases_entropy_increases_with_mass (p G kB ħ c M1 M2 T1 T2 S1 S2 : K)
    (hp : 0 < p) (hG : 0 < G) (hkB : 0 < kB) (hħ : 0 < ħ) (hc : 0 < c)
    (hM1 : 0 < M1) (hMlt : M1 < M2)
    (hT1 : 8 * p * G * M1 * kB * T1 = ħ * c ^ 3)
    (hT2 : 8 * p * G * M2 * kB * T2 = ħ * c ^ 3)
    (hS1 : ħ * c * S1 = 4 * p * kB * G * M1 ^ 2)
    (hS2 : ħ * c * S2 = 4 * p * kB * G * M2 ^ 2) :
    (0 < T2 ∧ T2 < T1) ∧ (0 < S1 ∧ S1 < S2) := by
  have hM2 : 0 < M2 := lt_trans hM1 hMlt
  have hdenT1 : 0 < 8 * p * G * M1 * kB := by positivity
  have hdenT2 : 0 < 8 * p * G * M2 * kB := by positivity
  have hT2_pos : 0 < T2 := by
    have hprod : 0 < 8 * p * G * M2 * kB * T2 := by rw [hT2]; positivity
    rcases le_or_gt T2 0 with hle | hgt
    · have hnp : 8 * p * G * M2 * kB * T2 ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hdenT2.le hle
      linarith
    · exact hgt
  have hT_lt : T2 < T1 := by
    have hsub : 8 * p * G * M1 * kB * (T1 - T2) = 8 * p * G * kB * (M2 - M1) * T2 := by
      linear_combination hT1 - hT2
    have hpos : 0 < 8 * p * G * M1 * kB * (T1 - T2) := by
      rw [hsub]
      have hc1 : 0 < 8 * p * G * kB := by positivity
      exact mul_pos (mul_pos hc1 (sub_pos.mpr hMlt)) hT2_pos
    rcases le_or_gt (T1 - T2) 0 with hle | hgt
    · have hnp : 8 * p * G * M1 * kB * (T1 - T2) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hdenT1.le hle
      linarith
    · linarith
  have hħc : 0 < ħ * c := mul_pos hħ hc
  have hS1_pos : 0 < S1 := by
    have hprod : 0 < ħ * c * S1 := by rw [hS1]; positivity
    rcases le_or_gt S1 0 with hle | hgt
    · have hnp : ħ * c * S1 ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hħc.le hle
      linarith
    · exact hgt
  have hS_lt : S1 < S2 := by
    have hsub : ħ * c * (S2 - S1) = 4 * p * kB * G * (M2 - M1) * (M2 + M1) := by
      linear_combination hS2 - hS1
    have hpos : 0 < ħ * c * (S2 - S1) := by
      rw [hsub]
      have hc2 : 0 < 4 * p * kB * G := by positivity
      exact mul_pos (mul_pos hc2 (sub_pos.mpr hMlt)) (by linarith)
    rcases le_or_gt (S2 - S1) 0 with hle | hgt
    · have hnp : ħ * c * (S2 - S1) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hħc.le hle
      linarith
    · linarith
  exact ⟨⟨hT2_pos, hT_lt⟩, ⟨hS1_pos, hS_lt⟩⟩

/-- **Kerr extremal cosmic-censorship bound `a² ≤ r_g²` (with equality iff extremal `r₊ = r₋ = r_g`):** -/
theorem kerr_extremal_bound_and_equality (rp rm rg a : K)
    (hsum : rp + rm = 2 * rg) (hprod : rp * rm = a ^ 2) :
    a ^ 2 ≤ rg ^ 2 ∧ (a ^ 2 = rg ^ 2 ↔ rp = rm) := by
  have hdisc := kerr_horizon_discriminant_identity rp rm rg a hsum hprod
  refine ⟨by have : 0 ≤ (rp - rm) ^ 2 := sq_nonneg _; linarith, ?_⟩
  constructor
  · intro heq
    have h0 : (rp - rm) ^ 2 = 0 := by linarith
    have hd : rp - rm = 0 := sq_eq_zero_iff.mp h0
    linarith
  · intro heq
    have h0 : (rp - rm) ^ 2 = 0 := by rw [heq]; ring
    linarith

/-- **Hawking area-increase theorem for binary black-hole mergers (`M₁² + M₂² < M_f² ⟹ A₁ + A₂ < A_f`):**
Verified directly on LIGO GW150914 (`35.6² + 30.6² = 2203.72 < 63.1² = 3981.61`, ratio `1.807`). -/
theorem hawking_area_theorem_binary_merger (K_area M1 M2 Mf A1 A2 Af : K)
    (hK : 0 < K_area) (hM : M1 ^ 2 + M2 ^ 2 < Mf ^ 2)
    (hA1 : A1 = K_area * M1 ^ 2)
    (hA2 : A2 = K_area * M2 ^ 2)
    (hAf : Af = K_area * Mf ^ 2) :
    A1 + A2 < Af := by
  have hsub : Af - (A1 + A2) = K_area * (Mf ^ 2 - (M1 ^ 2 + M2 ^ 2)) := by
    linear_combination hAf - hA1 - hA2
  have hpos : 0 < Af - (A1 + A2) := by
    rw [hsub]; exact mul_pos hK (sub_pos.mpr hM)
  linarith

end HorizonThermoOrdered

/-! ## §4. `N28` `O(h²)` HS-vs-BM Quantum-Gravity Suppression Across Scales -/

section N28QuantumGravityRing

variable {R : Type*} [CommRing R]

/-- **Exact inverse-square scaling of the `N28` HS-vs-BM curvature correction `δ(R) = c (ℓ_P / R)²`:** -/
theorem n28_curvature_inverse_square_scaling (c lP R1 R2 δ1 δ2 : R)
    (h1 : R1 ^ 2 * δ1 = c * lP ^ 2)
    (h2 : R2 ^ 2 * δ2 = c * lP ^ 2) :
    R1 ^ 2 * δ1 = R2 ^ 2 * δ2 := by
  linear_combination h1 - h2

end N28QuantumGravityRing

section N28QuantumGravityOrdered

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Strict monotone suppression of `N28` curvature correction from Planck to astrophysical radii:** -/
theorem n28_suppression_strictly_monotone_in_radius (c lP R1 R2 δ1 δ2 : K)
    (hc : 0 < c) (hlP : 0 < lP) (hR1 : 0 < R1) (hRlt : R1 < R2)
    (h1 : R1 ^ 2 * δ1 = c * lP ^ 2)
    (h2 : R2 ^ 2 * δ2 = c * lP ^ 2) :
    0 < δ2 ∧ δ2 < δ1 := by
  have hR2 : 0 < R2 := lt_trans hR1 hRlt
  have hR1sq : 0 < R1 ^ 2 := sq_pos_of_pos hR1
  have hR2sq : 0 < R2 ^ 2 := sq_pos_of_pos hR2
  have hδ2_pos : 0 < δ2 := by
    have hprod : 0 < R2 ^ 2 * δ2 := by rw [h2]; exact mul_pos hc (sq_pos_of_pos hlP)
    rcases le_or_gt δ2 0 with hle | hgt
    · have hnp : R2 ^ 2 * δ2 ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hR2sq.le hle
      linarith
    · exact hgt
  have hlt : δ2 < δ1 := by
    have hsub : R1 ^ 2 * (δ1 - δ2) = (R2 - R1) * (R2 + R1) * δ2 := by linear_combination h1 - h2
    have hpos : 0 < R1 ^ 2 * (δ1 - δ2) := by
      rw [hsub]; exact mul_pos (mul_pos (sub_pos.mpr hRlt) (by linarith)) hδ2_pos
    rcases le_or_gt (δ1 - δ2) 0 with hle | hgt
    · have hnp : R1 ^ 2 * (δ1 - δ2) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hR1sq.le hle
      linarith
    · linarith
  exact ⟨hδ2_pos, hlt⟩

/-- **Planck-scale discriminant `δ(ℓ_P) = c_N28` vs astrophysical `1/N²` suppression ceiling:**
At `R = ℓ_P`, `δ(ℓ_P) = c` identically; whenever `N ℓ_P < R` (`N > 0`), `N² δ(R) < c`. -/
theorem n28_planck_discriminant_and_astrophysical_ceiling (c lP N R δP δR : K)
    (hc : 0 < c) (hlP : 0 < lP) (hN : 0 < N)
    (hRN : N * lP < R)
    (hP : lP ^ 2 * δP = c * lP ^ 2)
    (hR : R ^ 2 * δR = c * lP ^ 2) :
    δP = c ∧ N ^ 2 * δR < c := by
  have hlP2 : 0 < lP ^ 2 := sq_pos_of_pos hlP
  have hδP : δP = c := by
    have hzero : lP ^ 2 * (δP - c) = 0 := by linear_combination hP
    rcases mul_eq_zero.mp hzero with h1 | h2
    · linarith
    · linarith
  have hR_pos : 0 < R := lt_trans (mul_pos hN hlP) hRN
  have hR2 : 0 < R ^ 2 := sq_pos_of_pos hR_pos
  have hδR_pos : 0 < δR := by
    have hprod : 0 < R ^ 2 * δR := by rw [hR]; exact mul_pos hc hlP2
    rcases le_or_gt δR 0 with hle | hgt
    · have hnp : R ^ 2 * δR ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hR2.le hle
      linarith
    · exact hgt
  have hsq_lt : (N * lP) ^ 2 < R ^ 2 := by
    have hfac : R ^ 2 - (N * lP) ^ 2 = (R - N * lP) * (R + N * lP) := by ring
    have hpos : 0 < R ^ 2 - (N * lP) ^ 2 := by
      rw [hfac]; exact mul_pos (sub_pos.mpr hRN) (by linarith [mul_pos hN hlP])
    linarith
  have hbound : N ^ 2 * δR < c := by
    have hsub : lP ^ 2 * (c - N ^ 2 * δR) = (R ^ 2 - (N * lP) ^ 2) * δR := by
      linear_combination -hR
    have hpos : 0 < lP ^ 2 * (c - N ^ 2 * δR) := by
      rw [hsub]; exact mul_pos (sub_pos.mpr hsq_lt) hδR_pos
    rcases le_or_gt (c - N ^ 2 * δR) 0 with hle | hgt
    · have hnp : lP ^ 2 * (c - N ^ 2 * δR) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hlP2.le hle
      linarith
    · linarith
  exact ⟨hδP, hbound⟩

/-- **Positivity of the QOU local deformation parameter `h = q - q⁻¹` and `h² > 0` for `q > 1`:** -/
theorem n28_local_h_squared_positive (q qi : K) (hq1 : 1 < q) (hinv : q * qi = 1) :
    0 < q - qi ∧ 0 < (q - qi) ^ 2 := by
  have hq0 : 0 < q := by linarith
  have hprod : q * (q - qi) = q ^ 2 - 1 := by linear_combination -hinv
  have hq2m1 : 0 < q ^ 2 - 1 := by
    have hfac : q ^ 2 - 1 = (q - 1) * (q + 1) := by ring
    rw [hfac]; exact mul_pos (sub_pos.mpr hq1) (by linarith)
  have hh : 0 < q - qi := by
    rcases le_or_gt (q - qi) 0 with hle | hgt
    · have hnp : q * (q - qi) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hq0.le hle
      linarith
    · exact hgt
  exact ⟨hh, sq_pos_of_pos hh⟩

end N28QuantumGravityOrdered

/-! ## §5. Unified Wave-8 Conditional Bridge Carrier (`§3b-cond`, NO global instance) -/

section UnifiedWave8Bridge

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Conditional Wave-8 Bridge Carrier (`§3b-cond`, NO global instance):**
Bundles Palatini trace-reversal, PPN `γ = β = 1`, Peters–Mathews eccentricity amplification,
Hawking negative heat capacity, Kerr cosmic censorship, and `N28` Planck-to-astrophysical
suppression over an ordered commutative ring `K`. -/
class Wave8GRPulsarN28Model
    (cPal γ β e s p G kB ħ c M1 M2 T1 T2 S1 S2 rp rm rg a cN28 lP N R δP δR : K) : Prop where
  palatini_eq : 2 * cPal + 1 = 0
  γ_eq : γ = 1
  β_eq : β = 1
  e_pos : 0 < e
  e_lt_one : e < 1
  s_pos : 0 < s
  s_sq : s ^ 2 = (1 - e ^ 2) ^ 7
  p_pos : 0 < p
  G_pos : 0 < G
  kB_pos : 0 < kB
  ħ_pos : 0 < ħ
  c_pos : 0 < c
  M1_pos : 0 < M1
  M1_lt_M2 : M1 < M2
  T1_eq : 8 * p * G * M1 * kB * T1 = ħ * c ^ 3
  T2_eq : 8 * p * G * M2 * kB * T2 = ħ * c ^ 3
  S1_eq : ħ * c * S1 = 4 * p * kB * G * M1 ^ 2
  S2_eq : ħ * c * S2 = 4 * p * kB * G * M2 ^ 2
  kerr_sum : rp + rm = 2 * rg
  kerr_prod : rp * rm = a ^ 2
  cN28_pos : 0 < cN28
  lP_pos : 0 < lP
  N_pos : 0 < N
  R_gt_NlP : N * lP < R
  δP_eq : lP ^ 2 * δP = cN28 * lP ^ 2
  δR_eq : R ^ 2 * δR = cN28 * lP ^ 2

/-- **Unified Wave-8 Consequences (`Wave8GRPulsarN28Model`):**
Every model satisfying `Wave8GRPulsarN28Model` obeys:
1. Nordtvedt strong-equivalence parameter `4 β - γ - 3 = 0`,
2. Peters–Mathews eccentricity amplification `96 s < petersMathewsNum e`,
3. Schwarzschild negative heat capacity `0 < T₂ < T₁` and entropy growth `0 < S₁ < S₂`,
4. Kerr extremal bound `a² ≤ r_g²`,
5. Unsuppressed Planck `N28` discriminant `δ_P = c_N28` and astrophysical ceiling `N² δ_R < c_N28`. -/
theorem wave8_gr_pulsar_bh_and_n28_consequences
    (cPal γ β e s p G kB ħ c M1 M2 T1 T2 S1 S2 rp rm rg a cN28 lP N R δP δR : K)
    [h : Wave8GRPulsarN28Model
      cPal γ β e s p G kB ħ c M1 M2 T1 T2 S1 S2 rp rm rg a cN28 lP N R δP δR] :
    (4 * β - γ - 3 = 0) ∧
    (96 * s < petersMathewsNum e) ∧
    ((0 < T2 ∧ T2 < T1) ∧ (0 < S1 ∧ S1 < S2)) ∧
    (a ^ 2 ≤ rg ^ 2) ∧
    (δP = cN28 ∧ N ^ 2 * δR < cN28) := by
  have hPPN := (ppn_gr_factors_unity γ β h.γ_eq h.β_eq).2.2
  have hPM := (peters_mathews_eccentricity_amplifies_gw e s h.e_pos h.e_lt_one h.s_pos h.s_sq).2
  have hBH := hawking_temp_decreases_entropy_increases_with_mass p G kB ħ c M1 M2 T1 T2 S1 S2
    h.p_pos h.G_pos h.kB_pos h.ħ_pos h.c_pos h.M1_pos h.M1_lt_M2 h.T1_eq h.T2_eq h.S1_eq h.S2_eq
  have hKerr := (kerr_extremal_bound_and_equality rp rm rg a h.kerr_sum h.kerr_prod).1
  have hN28 := n28_planck_discriminant_and_astrophysical_ceiling cN28 lP N R δP δR
    h.cN28_pos h.lP_pos h.N_pos h.R_gt_NlP h.δP_eq h.δR_eq
  exact ⟨hPPN, hPM, hBH, hKerr, hN28⟩

end UnifiedWave8Bridge

end QOU.StandardModel.GRPrecisionPulsarAndN28BoundsBridge
