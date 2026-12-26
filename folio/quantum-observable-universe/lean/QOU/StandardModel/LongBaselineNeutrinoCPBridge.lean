/-
Copyright (c) 2026 Quantum Observable Universe Project. All rights reserved.
-/
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Wave 25: Zero-Fit Long-Baseline Accelerator Oscillations (T2K 295 km, NOvA 810 km, DUNE 1300 km), Cervera–Freund Matter Appearance & Vacuum/Matter CP Asymmetry

Pure Stage-T2 (`[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`) algebraic
formalization of long-baseline accelerator neutrino appearance (`ν_μ → ν_e` and `ν̄_μ → ν̄_e`),
the Cervera–Freund 3-flavor matter expansion, octant degeneracy breaking, and exact separation
of genuine leptonic CP violation from Earth-crust matter effects:

1. **Exact Vacuum Appearance & CP-Asymmetry Identity (§1):**
   - `P(ν_μ → ν_e) - P(ν̄_μ → ν̄_e) = -16 J_PMNS sin Δ₂₁ sin Δ₃₁ sin Δ₃₂`, manifestly odd
     in `sin δ_CP` and vanishing iff `sin δ_CP = 0` (`δ_CP ∈ {0, π}`) whenever `J_mag ≠ 0`
     and the oscillation factor `sin Δ₂₁ sin Δ₃₁ sin Δ₃₂ ≠ 0`.
   - Exact phase-closure and cosine-law identities for `Δ₃₂ = Δ₃₁ - Δ₂₁`.

2. **Cervera–Freund Matter Appearance Expansion & Positivity (§2):**
   - Exact completion-of-the-square identity
       `P_CF = X² + 2 X Y cos(Φ) + Y² = (X + Y cos Φ)² + (Y sin Φ)² ≥ 0`,
     proving non-negativity identically for all baselines, energies, and matter densities,
     together with sharp phase envelopes `(X - Y)² ≤ P_CF ≤ (X + Y)²`.
   - Exact vacuum CP-odd (`-4 X Y sin Δ sin δ`) vs CP-even (`2(X² + Y² + 2 X Y cos Δ cos δ)`)
     decomposition.
   - Exact Earth-crust matter-enhancement dichotomy: for `0 < x < 1`, `(1 - x)² < (1 + x)²`
     (`(1 + x)² - (1 - x)² = 4 x > 0`), driving `P(ν_μ → ν_e) > P(ν̄_μ → ν̄_e)` in Normal
     Ordering and reversing the matter sign in Inverted Ordering.

3. **Octant Degeneracy (`θ₂₃ ↔ π/2 - θ₂₃`), First Oscillation Maximum & Matter-vs-CP Separation (§3):**
   - Exact invariance of disappearance `4 s₂₃² (1 - s₂₃²)` under `s₂₃² ↦ 1 - s₂₃²`, paired with
     exact linear breaking in appearance `P_atm(s₂₃²) - P_atm(1 - s₂₃²) = (2 s₂₃² - 1) A₁₃`.
   - Exact separation of total CP asymmetry `P_ν - P_ν̄ = Δ_mat + Δ_CP` and universal cleared
     bounds `-(P_ν + P_ν̄) ≤ P_ν - P_ν̄ ≤ P_ν + P_ν̄` (`|A_CP| ≤ 1`).
   - Exact first-oscillation-maximum (`cos Δ₃₁ = 0, sin Δ₃₁ = ±1`) elimination of `cos δ_CP`
     contamination in `P_ν - P_ν̄`.

4. **Concrete `ℤ` Non-Vacuity Witnesses & Wave 25 Capstone (§4).**

Companion certified 85-dps `python-flint` + `mpmath` probe & witness:
  `computations/standard_model/long_baseline_neutrino_cp_bridge_probe.py`
  `computations/standard_model/long-baseline-neutrino-cp-bridge.witness.json`
-/

namespace QOU.StandardModel.LongBaselineNeutrinoCPBridge

/-! ## §1. Exact Vacuum Appearance & CP-Asymmetry Identity -/

/-- **Exact Vacuum CP-Asymmetry Identity (`ΔP_CP = -16 J sin Δ₂₁ sin Δ₃₁ sin Δ₃₂`):**
    Writing `J = J_mag * sDel` and `S_osc = s21 * s31 * s32`, with
    `P_nu = P_even - 8 * J * S_osc` and `P_nubar = P_even + 8 * J * S_osc`:
    1. `P_nu - P_nubar = -16 * J_mag * sDel * s21 * s31 * s32`;
    2. `P_nu + P_nubar = 2 * P_even` (CP-average cancels `sin δ_CP` identically);
    3. Under CP conjugation `sDel ↦ -sDel`, `P_nu(-sDel) = P_nubar(sDel)`;
    4. Whenever `J_mag ≠ 0` and `s21 * s31 * s32 ≠ 0`, `P_nu = P_nubar ↔ sDel = 0`. -/
theorem vacuum_appearance_cp_asymmetry_exact {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (P_even J_mag sDel s21 s31 s32 : R)
    (hJ : J_mag ≠ 0) (hOsc : s21 * s31 * s32 ≠ 0) :
    let J := J_mag * sDel
    let S_osc := s21 * s31 * s32
    let P_nu := P_even - 8 * J * S_osc
    let P_nubar := P_even + 8 * J * S_osc
    P_nu - P_nubar = -(16 * J_mag * sDel * s21 * s31 * s32) ∧
    P_nu + P_nubar = 2 * P_even ∧
    P_even - 8 * (J_mag * (-sDel)) * S_osc = P_nubar ∧
    (P_nu = P_nubar ↔ sDel = 0) := by
  refine ⟨by ring, by ring, by ring, ?_⟩
  constructor
  · intro hEq
    have hzero : 16 * (J_mag * (s21 * s31 * s32)) * sDel = 0 := by
      have : (P_even + 8 * (J_mag * sDel) * (s21 * s31 * s32)) -
             (P_even - 8 * (J_mag * sDel) * (s21 * s31 * s32)) = 0 := by linarith
      linarith [show (P_even + 8 * (J_mag * sDel) * (s21 * s31 * s32)) -
                     (P_even - 8 * (J_mag * sDel) * (s21 * s31 * s32)) =
                     16 * (J_mag * (s21 * s31 * s32)) * sDel by ring]
    rcases mul_eq_zero.mp hzero with h1 | hs
    · rcases mul_eq_zero.mp h1 with h16 | hJO
      · exfalso; have : (16 : R) ≠ 0 := by norm_num
        exact this h16
      · rcases mul_eq_zero.mp hJO with hj0 | ho0
        · exact absurd hj0 hJ
        · exact absurd ho0 hOsc
    · exact hs
  · intro hs; rw [hs]; ring

/-- **Three-Flavor Phase-Closure & Cosine-Law Identity (`Δ₃₂ = Δ₃₁ - Δ₂₁`):**
    Pure `[CommRing R]` identity showing that for unit-circle pairs `(c₂₁, s₂₁)` and `(c₃₁, s₃₁)`,
    the difference-phase pair `c₃₂ = c₃₁ c₂₁ + s₃₁ s₂₁`, `s₃₂ = s₃₁ c₂₁ - c₃₁ s₂₁` satisfies:
    1. Exact unit-circle closure `c₃₂² + s₃₂² = 1`;
    2. Exact cosine-law identity `2 s₂₁ s₃₁ c₃₂ = s₂₁² + s₃₁² - s₃₂²`. -/
theorem three_flavor_phase_sum_trigonometric_identity {R : Type*} [CommRing R]
    (c21 s21 c31 s31 : R)
    (h21 : c21 ^ 2 + s21 ^ 2 = 1) (h31 : c31 ^ 2 + s31 ^ 2 = 1) :
    let c32 := c31 * c21 + s31 * s21
    let s32 := s31 * c21 - c31 * s21
    c32 ^ 2 + s32 ^ 2 = 1 ∧
    2 * s21 * s31 * c32 = s21 ^ 2 + s31 ^ 2 - s32 ^ 2 := by
  constructor
  · calc (c31 * c21 + s31 * s21) ^ 2 + (s31 * c21 - c31 * s21) ^ 2
        = (c31 ^ 2 + s31 ^ 2) * (c21 ^ 2 + s21 ^ 2) := by ring
      _ = 1 * 1 := by rw [h31, h21]
      _ = 1 := one_mul 1
  · calc 2 * s21 * s31 * (c31 * c21 + s31 * s21)
        = s21 ^ 2 * (c31 ^ 2 + s31 ^ 2) + s31 ^ 2 * (c21 ^ 2 + s21 ^ 2) -
          (s31 * c21 - c31 * s21) ^ 2 := by ring
      _ = s21 ^ 2 * 1 + s31 ^ 2 * 1 - (s31 * c21 - c31 * s21) ^ 2 := by rw [h31, h21]
      _ = s21 ^ 2 + s31 ^ 2 - (s31 * c21 - c31 * s21) ^ 2 := by ring

/-! ## §2. Cervera–Freund Matter Appearance Expansion & Positivity -/

/-- **Cervera–Freund Exact Completion-of-the-Square Positivity & Phase Envelopes:**
    For the Cervera–Freund appearance probability `P_CF = X² + 2 X Y cPhi + Y²` with
    unit-circle phase `(cPhi, sPhi)` (`cPhi² + sPhi² = 1`):
    1. Exact sum-of-squares identity `P_CF = (X + Y cPhi)² + (Y sPhi)²`;
    2. Universal non-negativity `0 ≤ P_CF` for all `X, Y`;
    3. Exact envelope `(X - Y)² ≤ P_CF ≤ (X + Y)²` whenever `0 ≤ X` and `0 ≤ Y`;
    4. Exact vanishing characterization `P_CF = 0 ↔ X + Y cPhi = 0 ∧ Y sPhi = 0`. -/
theorem cervera_freund_exact_square_positivity {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (X Y cPhi sPhi : R) (hUnit : cPhi ^ 2 + sPhi ^ 2 = 1) :
    let P_CF := X ^ 2 + 2 * X * Y * cPhi + Y ^ 2
    P_CF = (X + Y * cPhi) ^ 2 + (Y * sPhi) ^ 2 ∧
    0 ≤ P_CF ∧
    (0 ≤ X → 0 ≤ Y → (X - Y) ^ 2 ≤ P_CF ∧ P_CF ≤ (X + Y) ^ 2) ∧
    (P_CF = 0 ↔ X + Y * cPhi = 0 ∧ Y * sPhi = 0) := by
  have hsq : X ^ 2 + 2 * X * Y * cPhi + Y ^ 2 = (X + Y * cPhi) ^ 2 + (Y * sPhi) ^ 2 := by
    calc X ^ 2 + 2 * X * Y * cPhi + Y ^ 2
        = X ^ 2 + 2 * X * Y * cPhi + Y ^ 2 * 1 := by ring
      _ = X ^ 2 + 2 * X * Y * cPhi + Y ^ 2 * (cPhi ^ 2 + sPhi ^ 2) := by rw [← hUnit]
      _ = (X + Y * cPhi) ^ 2 + (Y * sPhi) ^ 2 := by ring
  have hnn : 0 ≤ X ^ 2 + 2 * X * Y * cPhi + Y ^ 2 := by
    rw [hsq]; positivity
  have hc_le : cPhi ≤ 1 := by nlinarith [sq_nonneg sPhi]
  have hc_ge : -1 ≤ cPhi := by nlinarith [sq_nonneg sPhi]
  refine ⟨hsq, hnn, ?_, ?_⟩
  · intro hX hY
    have hXY : 0 ≤ 2 * X * Y := by positivity
    have hlo : 0 ≤ 2 * X * Y * (1 + cPhi) := mul_nonneg hXY (by linarith)
    have hhi : 0 ≤ 2 * X * Y * (1 - cPhi) := mul_nonneg hXY (by linarith)
    constructor
    · have : (X ^ 2 + 2 * X * Y * cPhi + Y ^ 2) - (X - Y) ^ 2 = 2 * X * Y * (1 + cPhi) := by ring
      linarith
    · have : (X + Y) ^ 2 - (X ^ 2 + 2 * X * Y * cPhi + Y ^ 2) = 2 * X * Y * (1 - cPhi) := by ring
      linarith
  · rw [hsq]
    constructor
    · intro h0
      have ha : (X + Y * cPhi) ^ 2 = 0 := by
        linarith [sq_nonneg (X + Y * cPhi), sq_nonneg (Y * sPhi)]
      have hb : (Y * sPhi) ^ 2 = 0 := by
        linarith [sq_nonneg (X + Y * cPhi), sq_nonneg (Y * sPhi)]
      exact ⟨sq_eq_zero_iff.mp ha, sq_eq_zero_iff.mp hb⟩
    · intro ⟨ha, hb⟩; rw [ha, hb]; ring

/-- **Cervera–Freund CP-Odd & CP-Even Vacuum Decomposition:**
    Pure `[CommRing R]` identity for `cos(Δ + δ) = cD cDel - sD sDel` (`ν`) and
    `cos(Δ - δ) = cD cDel + sD sDel` (`ν̄`):
    1. `P_nu - P_nubar = -4 X Y sD sDel` (purely `sin δ`-odd);
    2. `P_nu + P_nubar = 2 (X² + Y² + 2 X Y cD cDel)` (purely `cos δ`-even). -/
theorem cervera_freund_cp_odd_and_even_decomposition {R : Type*} [CommRing R]
    (X Y cD sD cDel sDel : R) :
    let P_nu := X ^ 2 + 2 * X * Y * (cD * cDel - sD * sDel) + Y ^ 2
    let P_nubar := X ^ 2 + 2 * X * Y * (cD * cDel + sD * sDel) + Y ^ 2
    P_nu - P_nubar = -(4 * X * Y * sD * sDel) ∧
    P_nu + P_nubar = 2 * (X ^ 2 + Y ^ 2 + 2 * X * Y * cD * cDel) := by
  exact ⟨by ring, by ring⟩

/-- **Earth-Crust Matter Enhancement Dichotomy (`0 < x < 1`):**
    With dimensionless matter parameter `x = 2 V_CC E / |Δm²₃₁|`, the Normal-Ordering neutrino
    denominator `D_plus = 1 - x` and antineutrino denominator `D_minus = 1 + x` satisfy:
    1. `0 < D_plus < 1 < D_minus`;
    2. `D_minus² - D_plus² = 4 x > 0`, hence strictly `D_plus² < D_minus²`;
    3. Under mass-ordering flip `x ↦ -x` (NO ↔ IO), `D_plus` and `D_minus` swap identically. -/
theorem cervera_freund_matter_enhancement_dichotomy {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (x : R) (hx0 : 0 < x) (hx1 : x < 1) :
    let D_plus := 1 - x
    let D_minus := 1 + x
    0 < D_plus ∧ D_plus < 1 ∧ 1 < D_minus ∧
    D_minus ^ 2 - D_plus ^ 2 = 4 * x ∧
    D_plus ^ 2 < D_minus ^ 2 ∧
    (1 - (-x) = D_minus ∧ 1 + (-x) = D_plus) := by
  have hdiff : (1 + x) ^ 2 - (1 - x) ^ 2 = 4 * x := by ring
  refine ⟨by linarith, by linarith, by linarith, hdiff, by linarith, by ring, by ring⟩

/-! ## §3. Octant Degeneracy, Matter-vs-CP Separation & Oscillation Peak -/

/-- **Atmospheric Octant Degeneracy (`θ₂₃ ↔ π/2 - θ₂₃`) & Appearance Breaking:**
    Under `s23sq ↦ 1 - s23sq`:
    1. Disappearance amplitude `4 s₂₃² (1 - s₂₃²)` is strictly invariant;
    2. Leading appearance `P_atm(s₂₃²) = s₂₃² A₁₃` shifts by `(2 s₂₃² - 1) A₁₃`;
    3. For `0 < A₁₃`, `P_atm(s₂₃²) > P_atm(1 - s₂₃²) ↔ 1 < 2 s₂₃²` (upper octant iff strictly larger
       appearance rate). -/
theorem octant_degeneracy_and_appearance_breaking {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (s23sq A13 : R) (hA : 0 < A13) :
    let disapp := fun s : R => 4 * s * (1 - s)
    let app := fun s : R => s * A13
    disapp (1 - s23sq) = disapp s23sq ∧
    app s23sq - app (1 - s23sq) = (2 * s23sq - 1) * A13 ∧
    (app (1 - s23sq) < app s23sq ↔ 1 < 2 * s23sq) := by
  have hdiff : s23sq * A13 - (1 - s23sq) * A13 = (2 * s23sq - 1) * A13 := by ring
  refine ⟨by ring, hdiff, ?_⟩
  constructor
  · intro hlt
    have hpos : 0 < (2 * s23sq - 1) * A13 := by linarith
    by_contra hle
    have hnonpos : 2 * s23sq - 1 ≤ 0 := by linarith
    have : (2 * s23sq - 1) * A13 ≤ 0 := mul_nonpos_of_nonpos_of_nonneg hnonpos hA.le
    linarith
  · intro hgt
    have hpos : 0 < (2 * s23sq - 1) * A13 := mul_pos (by linarith) hA
    linarith

/-- **Exact Matter-vs-Genuine CP Asymmetry Separation & Universal Bound `|A_CP| ≤ 1`:**
    Decomposing appearance probabilities around their CP-conserving matter baselines
    `P_nu = P_mat_nu + dP_nu`, `P_nubar = P_mat_nubar - dP_nubar`:
    1. Exact additive separation `P_nu - P_nubar = (P_mat_nu - P_mat_nubar) + (dP_nu + dP_nubar)`
       (`S · A_CP = S · A_matter + S · A_CP_genuine` with `S = P_nu + P_nubar`);
    2. Whenever `0 ≤ P_nu` and `0 ≤ P_nubar`, exact cleared asymmetry bounds
       `-(P_nu + P_nubar) ≤ P_nu - P_nubar ≤ P_nu + P_nubar` (i.e. `-1 ≤ A_CP ≤ 1`). -/
theorem matter_vs_genuine_cp_asymmetry_separation {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (P_mat_nu P_mat_nubar dP_nu dP_nubar : R)
    (hnu : 0 ≤ P_mat_nu + dP_nu) (hnubar : 0 ≤ P_mat_nubar - dP_nubar) :
    let P_nu := P_mat_nu + dP_nu
    let P_nubar := P_mat_nubar - dP_nubar
    P_nu - P_nubar = (P_mat_nu - P_mat_nubar) + (dP_nu + dP_nubar) ∧
    -(P_nu + P_nubar) ≤ P_nu - P_nubar ∧
    P_nu - P_nubar ≤ P_nu + P_nubar := by
  exact ⟨by ring, by linarith, by linarith⟩

/-- **First Oscillation Maximum (`cos Δ₃₁ = 0, sin Δ₃₁ = 1`) Zero-`cos δ` Contamination:**
    Pure `[CommRing R]` identity showing that at the first oscillation peak (`cD = 0, sD = 1`,
    such as T2K `0.6 GeV / 295 km` and DUNE `2.5 GeV / 1300 km`), `cos(π/2 ± δ) = ∓ sin δ`,
    so the `cos δ_CP` interference drops out identically from BOTH `P_ν` and `P_ν̄`:
    1. `P_nu(peak) = X² + Y² - 2 X Y sDel`;
    2. `P_nubar(peak) = X² + Y² + 2 X Y sDel`;
    3. `P_nu(peak) - P_nubar(peak) = -4 X Y sDel` (pure `sin δ_CP` sensitivity!). -/
theorem first_oscillation_maximum_resonance_ratio {R : Type*} [CommRing R]
    (X Y cDel sDel : R) :
    let P_nu := X ^ 2 + 2 * X * Y * (0 * cDel - 1 * sDel) + Y ^ 2
    let P_nubar := X ^ 2 + 2 * X * Y * (0 * cDel + 1 * sDel) + Y ^ 2
    P_nu = X ^ 2 + Y ^ 2 - 2 * X * Y * sDel ∧
    P_nubar = X ^ 2 + Y ^ 2 + 2 * X * Y * sDel ∧
    P_nu - P_nubar = -(4 * X * Y * sDel) := by
  exact ⟨by ring, by ring, by ring⟩

/-! ## §4. Concrete `ℤ` Non-Vacuity Witnesses & Wave 25 Capstone -/

/-- Concrete `ℤ` non-vacuity witnesses for §§1–3:
    1. Vacuum CP asymmetry with `J_mag = 1, sDel = -1, s21 = s31 = s32 = 1`: `P_nu - P_nubar = 16`;
    2. Cervera–Freund square identity at `X = 5, Y = 3, cPhi = 0, sPhi = 1`: `5² + 0 + 3² = 34`;
    3. Matter enhancement at cleared `x = 1/4` (`(4+1)² - (4-1)² = 16 > 0`);
    4. Upper octant appearance excess at cleared `s23sq = 3/5`: `(2·3 - 5) = 1 > 0`. -/
theorem nonvacuity_int_witnesses :
    (((50 : ℤ) - 8 * (1 * (-1)) * (1 * 1 * 1)) - ((50 : ℤ) + 8 * (1 * (-1)) * (1 * 1 * 1)) = 16) ∧
    ((5 : ℤ) ^ 2 + 2 * 5 * 3 * 0 + 3 ^ 2 = (5 + 3 * 0) ^ 2 + (3 * 1) ^ 2) ∧
    (((4 : ℤ) + 1) ^ 2 - ((4 : ℤ) - 1) ^ 2 = 4 * 4 * 1) ∧
    ((2 * (3 : ℤ) - 5) = 1) := by
  norm_num

/-- **Wave 25 Capstone Package:**
    Bundles Cervera–Freund non-negativity, Earth-crust matter enhancement (`(1 - x)² < (1 + x)²`),
    upper-octant appearance breaking, and exact matter-vs-CP boundedness (`|A_CP| ≤ 1`). -/
theorem wave25_long_baseline_cp_package {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (X Y cPhi sPhi x s23sq A13 P_mat_nu P_mat_nubar dP_nu dP_nubar : R)
    (hUnit : cPhi ^ 2 + sPhi ^ 2 = 1)
    (hx0 : 0 < x) (hx1 : x < 1)
    (hA : 0 < A13) (hOct : 1 < 2 * s23sq)
    (hnu : 0 ≤ P_mat_nu + dP_nu) (hnubar : 0 ≤ P_mat_nubar - dP_nubar) :
    0 ≤ X ^ 2 + 2 * X * Y * cPhi + Y ^ 2 ∧
    (1 - x) ^ 2 < (1 + x) ^ 2 ∧
    (1 - s23sq) * A13 < s23sq * A13 ∧
    (P_mat_nu + dP_nu) - (P_mat_nubar - dP_nubar) ≤
      (P_mat_nu + dP_nu) + (P_mat_nubar - dP_nubar) := by
  have hCF := cervera_freund_exact_square_positivity X Y cPhi sPhi hUnit
  have hMat := cervera_freund_matter_enhancement_dichotomy x hx0 hx1
  have hO := octant_degeneracy_and_appearance_breaking s23sq A13 hA
  have hSep := matter_vs_genuine_cp_asymmetry_separation P_mat_nu P_mat_nubar dP_nu dP_nubar hnu hnubar
  exact ⟨hCF.2.1, hMat.2.2.2.2.1, hO.2.2.mpr hOct, hSep.2.2⟩

end QOU.StandardModel.LongBaselineNeutrinoCPBridge
