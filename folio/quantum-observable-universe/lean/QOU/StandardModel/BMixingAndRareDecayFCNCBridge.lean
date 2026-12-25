/-
Copyright (c) 2026 Quantum Observable Universe Project. All rights reserved.
-/
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Wave 22: Zero-Fit Neutral Meson Mixing (Δm_{B_d}, Δm_{B_s}), Indirect CP-Violation |ε_K| & Rare Decay BR(B_s → μ⁺μ⁻)

Pure Stage-T2 (`[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`) algebraic
formalization of Standard Model ΔF = 2 and ΔF = 1 FCNC box/penguin amplitudes:

1. **Exact Cleared Inami–Lim Loop Functions `S₀(x)` & `Y₀(x)` (§1):**
   - Cleared numerators `inamiLimS0Num x L = (4 x - 11 x² + x³)(x - 1) + 6 x³ L` (representing
     `4 (x - 1)³ S₀(x)`) and `inamiLimY0Num x L = x ((x - 4)(x - 1) + 3 x L)` (representing
     `8 (x - 1)² Y₀(x)`), where `L` represents `ln x`.
   - Exact heavy-top asymptotic decompositions:
       * `4 (x - 1)³ S₀(x) - x (x - 1)³ = 6 x³ L - 3 x (x - 1)(3 x - 1)` (`S₀(x) ~ x/4`)
       * `8 (x - 1)² Y₀(x) - x (x - 1)² = 3 x (x L - x + 1)` (`Y₀(x) > x/8` for all `x > 1`)
   - Exact rational lower bounds from the elementary log inequality `2 (x - 1) ≤ (x + 1) L`:
       * `(x + 1) · inamiLimS0Num x L ≥ x (x - 1)³ (x + 4)` (`S₀(x) ≥ x(x+4)/(4(x+1)) > 0`)
       * `(x + 1) · inamiLimY0Num x L ≥ x (x - 1)² (x + 4)` (`Y₀(x) ≥ x(x+4)/(8(x+1)) > x/8`)
   - Removable-singularity algebraic limits at `x = 1`: `S₀(1) = 3/4` and `Y₀(1) = 5/16`.

2. **Neutral B-Meson Oscillations & Buras Double Cancellation (§2):**
   - Exact short-distance cancellation in `Δm_{B_s} / Δm_{B_d}` isolating `|V_ts / V_td|²`.
   - Exact Buras (2003) double cancellation in `BR(B_s → μ⁺μ⁻) / Δm_{B_s}`: BOTH `|V_tb V_ts*|²`
     AND `f_{B_s}²` AND `m_{B_s}` cancel identically!
   - Exact electroweak gauge prefactor equivalence `G_F² α² / (16 π³ sin⁴θ_W) = G_F⁴ M_W⁴ / (8 π⁵)`.
   - Quadratic (`κ²`) vs quartic (`κ⁴`) `|V_cb|` scaling dichotomy between `Δm_{B_q}` and `|ε_K|^{(tt)}`.

3. **Kaon Indirect CP Violation `|ε_K|` & CKM Unitarity `Im(λ_t²)` Identities (§3):**
   - Exact `Im(λ_c) = -Im(λ_t)` from CKM unitarity `λ_u + λ_c + λ_t = 0` (`Im(λ_u) = 0`),
     exact `Im(λ_t²)`, `Im(λ_c²)`, `Im(2 λ_c λ_t)` expansions, and exact `sin(2β)` factorization.

4. **Concrete `ℤ` Non-Vacuity Witnesses & Wave 22 Capstone (§4).**

Companion certified 85-dps `python-flint` + `mpmath` probe & witness:
  `computations/standard_model/b_mixing_and_rare_decay_fcnc_bridge_probe.py`
  `computations/standard_model/b-mixing-and-rare-decay-fcnc-bridge.witness.json`
-/

namespace QOU.StandardModel.BMixingAndRareDecayFCNCBridge

/-! ## §1. Exact Cleared Inami–Lim Loop Functions `S₀(x)` and `Y₀(x)` -/

/-- Cleared Inami–Lim ΔF = 2 box-diagram numerator `4 (x - 1)³ S₀(x)` where `L` represents `ln x`. -/
def inamiLimS0Num {R : Type*} [CommRing R] (x L : R) : R :=
  (4 * x - 11 * x ^ 2 + x ^ 3) * (x - 1) + 6 * x ^ 3 * L

/-- Cleared Inami–Lim ΔF = 1 Z-penguin/box numerator `8 (x - 1)² Y₀(x)` where `L` represents `ln x`. -/
def inamiLimY0Num {R : Type*} [CommRing R] (x L : R) : R :=
  x * ((x - 4) * (x - 1) + 3 * x * L)

/-- **Exact Heavy-Top `x/4` Asymptotic Decomposition of `S₀(x)`:**
    `4 (x - 1)³ S₀(x) - x (x - 1)³ = 6 x³ L - 3 x (x - 1)(3 x - 1)`. -/
theorem inamiLim_S0_asymptotic_x_over_4_decomposition {R : Type*} [CommRing R] (x L : R) :
    inamiLimS0Num x L - x * (x - 1) ^ 3 =
      6 * x ^ 3 * L - 3 * x * (x - 1) * (3 * x - 1) := by
  simp [inamiLimS0Num]; ring

/-- **Exact Heavy-Top `x/8` Asymptotic Decomposition of `Y₀(x)`:**
    `8 (x - 1)² Y₀(x) - x (x - 1)² = 3 x (x L - x + 1)`. -/
theorem inamiLim_Y0_asymptotic_x_over_8_decomposition {R : Type*} [CommRing R] (x L : R) :
    inamiLimY0Num x L - x * (x - 1) ^ 2 =
      3 * x * (x * L - x + 1) := by
  simp [inamiLimY0Num]; ring

/-- **Exact Removable-Singularity Limits at `x = 1` (`S₀(1) = 3/4`, `Y₀(1) = 5/16`):**
    1. Substituting `x = 1 + t` and the exact Taylor 3-jet `6 L = 6 t - 3 t² + 2 t³` yields
       `6 · inamiLimS0Num(1+t, L) = 18 t³ + 6 t⁴ (4 + 3 t + 2 t²)`, so `S₀(1) = 18 / (6 · 4) = 3/4`.
    2. Substituting `x = 1 + t` and the 2-jet `2 L = 2 t - t²` yields
       `2 · inamiLimY0Num(1+t, L) = 5 t² + t³ (2 - 3 t)`, so `Y₀(1) = 5 / (2 · 8) = 5/16`. -/
theorem inamiLim_removable_singularity_limits_at_one {R : Type*} [CommRing R] (t L3 L2 : R)
    (hL3 : 6 * L3 = 6 * t - 3 * t ^ 2 + 2 * t ^ 3)
    (hL2 : 2 * L2 = 2 * t - t ^ 2) :
    6 * inamiLimS0Num (1 + t) L3 = 18 * t ^ 3 + 6 * t ^ 4 * (4 + 3 * t + 2 * t ^ 2) ∧
    2 * inamiLimY0Num (1 + t) L2 = 5 * t ^ 2 + t ^ 3 * (2 - 3 * t) := by
  constructor
  · calc 6 * inamiLimS0Num (1 + t) L3
        = 6 * ((4 * (1 + t) - 11 * (1 + t) ^ 2 + (1 + t) ^ 3) * ((1 + t) - 1)) +
            6 * (1 + t) ^ 3 * (6 * L3) := by simp [inamiLimS0Num]; ring
      _ = 6 * ((4 * (1 + t) - 11 * (1 + t) ^ 2 + (1 + t) ^ 3) * ((1 + t) - 1)) +
            6 * (1 + t) ^ 3 * (6 * t - 3 * t ^ 2 + 2 * t ^ 3) := by rw [hL3]
      _ = 18 * t ^ 3 + 6 * t ^ 4 * (4 + 3 * t + 2 * t ^ 2) := by ring
  · calc 2 * inamiLimY0Num (1 + t) L2
        = 2 * ((1 + t) * (((1 + t) - 4) * ((1 + t) - 1))) +
            3 * (1 + t) ^ 2 * (2 * L2) := by simp [inamiLimY0Num]; ring
      _ = 2 * ((1 + t) * (((1 + t) - 4) * ((1 + t) - 1))) +
            3 * (1 + t) ^ 2 * (2 * t - t ^ 2) := by rw [hL2]
      _ = 5 * t ^ 2 + t ^ 3 * (2 - 3 * t) := by ring

/-- **Universal Rational Lower Bounds & Positivity for `S₀(x)` and `Y₀(x)` (`x > 1`):**
    Assuming ONLY the elementary logarithm inequality `2 (x - 1) ≤ (x + 1) L` (which holds
    for `L = ln x` at every `x ≥ 1`), proves over `[IsStrictOrderedRing R]` that for all `x > 1`:
    1. `(x + 1) · inamiLimS0Num x L ≥ x (x - 1)³ (x + 4)` (hence `S₀(x) ≥ x(x+4)/(4(x+1)) > 0`);
    2. `(x + 1) · inamiLimY0Num x L ≥ x (x - 1)² (x + 4)` (hence `Y₀(x) ≥ x(x+4)/(8(x+1)) > x/8 > 0`);
    3. Strictly `Y₀(x) > x/8` (`inamiLimY0Num x L > x (x - 1)²`). -/
theorem inamiLim_universal_rational_lower_bounds {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (x L : R) (hx : 1 < x) (hLog : 2 * (x - 1) ≤ (x + 1) * L) :
    x * (x - 1) ^ 3 * (x + 4) ≤ (x + 1) * inamiLimS0Num x L ∧
    0 < inamiLimS0Num x L ∧
    x * (x - 1) ^ 2 * (x + 4) ≤ (x + 1) * inamiLimY0Num x L ∧
    x * (x - 1) ^ 2 < inamiLimY0Num x L ∧
    0 < inamiLimY0Num x L := by
  have hx0 : 0 < x := by linarith
  have hxm1 : 0 < x - 1 := by linarith
  have hxp1 : 0 < x + 1 := by linarith
  have hxp4 : 0 < x + 4 := by linarith
  have hS_id : (x + 1) * inamiLimS0Num x L - x * (x - 1) ^ 3 * (x + 4) =
      6 * x ^ 3 * ((x + 1) * L - 2 * (x - 1)) := by
    simp [inamiLimS0Num]; ring
  have hS_ge : x * (x - 1) ^ 3 * (x + 4) ≤ (x + 1) * inamiLimS0Num x L := by
    have h1 : 0 ≤ 6 * x ^ 3 * ((x + 1) * L - 2 * (x - 1)) :=
      mul_nonneg (by positivity) (by linarith)
    linarith
  have hS_pos_prod : 0 < (x + 1) * inamiLimS0Num x L := by
    have : 0 < x * (x - 1) ^ 3 * (x + 4) := by positivity
    linarith
  have hS_pos : 0 < inamiLimS0Num x L := by
    by_contra hle
    push_neg at hle
    have := mul_nonpos_of_nonneg_of_nonpos hxp1.le hle
    linarith
  have hY_id : (x + 1) * inamiLimY0Num x L - x * (x - 1) ^ 2 * (x + 4) =
      3 * x ^ 2 * ((x + 1) * L - 2 * (x - 1)) := by
    simp [inamiLimY0Num]; ring
  have hY_ge : x * (x - 1) ^ 2 * (x + 4) ≤ (x + 1) * inamiLimY0Num x L := by
    have h1 : 0 ≤ 3 * x ^ 2 * ((x + 1) * L - 2 * (x - 1)) :=
      mul_nonneg (by positivity) (by linarith)
    linarith
  have hY_gt_asym_prod : (x + 1) * (x * (x - 1) ^ 2) < (x + 1) * inamiLimY0Num x L := by
    have hdiff : x * (x - 1) ^ 2 * (x + 4) - (x + 1) * (x * (x - 1) ^ 2) =
        3 * x * (x - 1) ^ 2 := by ring
    have h3 : 0 < 3 * x * (x - 1) ^ 2 := by positivity
    linarith
  have hY_gt_asym : x * (x - 1) ^ 2 < inamiLimY0Num x L := by
    by_contra hle
    push_neg at hle
    have := mul_le_mul_of_nonneg_left hle hxp1.le
    linarith
  have hY_pos : 0 < inamiLimY0Num x L := by
    have : 0 < x * (x - 1) ^ 2 := by positivity
    linarith
  exact ⟨hS_ge, hS_pos, hY_ge, hY_gt_asym, hY_pos⟩

/-- **Exact Upper Envelope `Y₀(x) ≤ x / 2` Under `L ≤ x - 1`:**
    Proves `4 x (x - 1)² - inamiLimY0Num x L = 3 x² ((x - 1) - L) ≥ 0`, hence
    `inamiLimY0Num x L ≤ 4 x (x - 1)²` (i.e. `Y₀(x) ≤ x / 2`). -/
theorem inamiLim_Y0_upper_envelope {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (x L : R) (hLogUp : L ≤ x - 1) :
    inamiLimY0Num x L ≤ 4 * x * (x - 1) ^ 2 := by
  have hdiff : 4 * x * (x - 1) ^ 2 - inamiLimY0Num x L =
      3 * x ^ 2 * ((x - 1) - L) := by
    simp [inamiLimY0Num]; ring
  have h1 : 0 ≤ 3 * x ^ 2 * ((x - 1) - L) := mul_nonneg (by positivity) (by linarith)
  linarith

/-! ## §2. Neutral B-Meson Oscillations & Buras Double Cancellation -/

/-- **Exact Short-Distance Cancellation in `Δm_{B_s} / Δm_{B_d}`:**
    All common electroweak and top-loop factors `P_SD = G_F² M_W² η_B S₀(x_t) |V_tb|² / (6 π²)`
    cancel identically in the `B_s / B_d` oscillation ratio, isolating `|V_ts / V_td|²`. -/
theorem b_mixing_ratio_universal_cancellation {R : Type*} [CommRing R]
    (P_SD mBs mBd fBsBBsSq fBdBBdSq VtsSq VtdSq dmBs dmBd : R)
    (hBs : dmBs = P_SD * mBs * fBsBBsSq * VtsSq)
    (hBd : dmBd = P_SD * mBd * fBdBBdSq * VtdSq) :
    dmBs * mBd * fBdBBdSq * VtdSq = dmBd * mBs * fBsBBsSq * VtsSq := by
  rw [hBs, hBd]; ring

/-- **Buras (2003) Division-Free Double Cancellation Identity in `BR(B_s → μ⁺μ⁻) / Δm_{B_s}`:**
    Eliminating `m_{B_s} · f_{B_s}² · |V_tb V_ts*|²` between `Δm_{B_s}` and `BR(B_s → μ⁺μ⁻)`
    over any commutative ring proves that BOTH `|V_tb V_ts*|²` AND `f_{B_s}²` AND `m_{B_s}`
    cancel identically:
      `(B_{B_s} η_B S₀) · (8 π⁵ BR(B_s → μ⁺μ⁻)) = G_F² M_W² m_μ² τ_{B_s}^H β_μ η_Y² Y₀² · (6 π² Δm_{B_s})`. -/
theorem buras_double_cancellation_cleared {R : Type*} [CommRing R]
    (GF MW piVal mBs fBsSq BBs mMuSq tauBsH betaMu VtbVtsSq etaB S0 etaY Y0 dmBs brBsMuMu : R)
    (hDm : 6 * piVal ^ 2 * dmBs = GF ^ 2 * MW ^ 2 * mBs * fBsSq * BBs * etaB * S0 * VtbVtsSq)
    (hBr : 8 * piVal ^ 5 * brBsMuMu =
      GF ^ 4 * MW ^ 4 * mBs * fBsSq * mMuSq * tauBsH * betaMu * VtbVtsSq * etaY ^ 2 * Y0 ^ 2) :
    (BBs * etaB * S0) * (8 * piVal ^ 5 * brBsMuMu) =
      GF ^ 2 * MW ^ 2 * mMuSq * tauBsH * betaMu * etaY ^ 2 * Y0 ^ 2 * (6 * piVal ^ 2 * dmBs) := by
  rw [hBr, hDm]; ring

/-- **Electroweak Gauge Prefactor Equivalence for `B_s → μ⁺μ⁻`:**
    From the cleared tree-level Fermi relation `α² π² = 2 G_F² M_W⁴ sin⁴θ_W`, proves
    `8 π⁵ · (G_F² α²) = 16 π³ sin⁴θ_W · (G_F⁴ M_W⁴)`, unifying the `(G_F² α²)/(16 π³ sin⁴θ_W)`
    and `(G_F⁴ M_W⁴)/(8 π⁵)` normalizations of `BR(B_s → μ⁺μ⁻)`. -/
theorem electroweak_gauge_prefactor_equivalence_bs_mumu {R : Type*} [CommRing R]
    (GF MW alpha piVal sW2 : R)
    (hFermi : alpha ^ 2 * piVal ^ 2 = 2 * GF ^ 2 * MW ^ 4 * sW2 ^ 2) :
    8 * piVal ^ 5 * (GF ^ 2 * alpha ^ 2) =
      16 * piVal ^ 3 * sW2 ^ 2 * (GF ^ 4 * MW ^ 4) := by
  calc 8 * piVal ^ 5 * (GF ^ 2 * alpha ^ 2)
      = 8 * piVal ^ 3 * GF ^ 2 * (alpha ^ 2 * piVal ^ 2) := by ring
    _ = 8 * piVal ^ 3 * GF ^ 2 * (2 * GF ^ 2 * MW ^ 4 * sW2 ^ 2) := by rw [hFermi]
    _ = 16 * piVal ^ 3 * sW2 ^ 2 * (GF ^ 4 * MW ^ 4) := by ring

/-- **Quadratic (`κ²`) vs Quartic (`κ⁴`) `|V_cb|` Scaling Dichotomy (`Δm_{B_q}` vs `|ε_K|^{(tt)}`):**
    Under a rescaling `V_cb' = κ V_cb` (`κ > 1`), `Δm_{B_q}` and `BR(B_s → μ⁺μ⁻)` scale as `κ²`
    while the top-top box contribution to `|ε_K|` scales as `κ⁴`, strictly amplifying the
    relative shift of `|ε_K|` over `Δm_{B_q}` by the factor `κ² > 1`. -/
theorem vcb_quadratic_vs_quartic_scaling_dichotomy {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (kap : R) (hkap : 1 < kap) :
    1 < kap ^ 2 ∧ kap ^ 2 < kap ^ 4 ∧
    kap ^ 4 - 1 = (kap ^ 2 + 1) * (kap ^ 2 - 1) ∧
    2 * (kap ^ 2 - 1) < kap ^ 4 - 1 := by
  have hk2 : 1 < kap ^ 2 := by nlinarith
  have hk4 : kap ^ 2 < kap ^ 4 := by nlinarith
  have hfac : kap ^ 4 - 1 = (kap ^ 2 + 1) * (kap ^ 2 - 1) := by ring
  refine ⟨hk2, hk4, hfac, ?_⟩
  nlinarith

/-! ## §3. Kaon Indirect CP Violation `|ε_K|` & CKM Unitarity `Im(λ_t²)` Identities -/

/-- **CKM Unitarity Imaginary-Part Cancellation (`λ_u + λ_c + λ_t = 0`, `Im(λ_u) = 0`):**
    With real `λ_u = V_ud V_us*`, unitarity forces `Im(λ_c) = -Im(λ_t)` and expresses
    `Im(λ_t²)`, `Im(λ_c²)`, and `Im(2 λ_c λ_t)` directly in terms of `Im(λ_t)` — proving
    that all three short-distance boxes in `|ε_K|` share the common CP-violating factor `Im(λ_t)`. -/
theorem kaon_unitarity_im_lambda_factorization {R : Type*} [CommRing R]
    (reLt imLt reLc imLc : R)
    (hUnitIm : imLc + imLt = 0) :
    imLc = -imLt ∧
    2 * reLt * imLt = (2 * reLt) * imLt ∧
    2 * reLc * imLc = (-2 * reLc) * imLt ∧
    2 * (reLc * imLt + imLc * reLt) = 2 * (reLc - reLt) * imLt := by
  have him : imLc = -imLt := by
    calc imLc = (imLc + imLt) - imLt := by ring
      _ = 0 - imLt := by rw [hUnitIm]
      _ = -imLt := by ring
  refine ⟨him, by ring, ?_, ?_⟩
  · rw [him]; ring
  · rw [him]; ring

/-- **Exact `sin(2 β)` Factorization of the Top-Top `|ε_K|` Box (`Im(λ_t²)`)**:
    In the standard CKM phase convention `Re(λ_t) = -|V_td||V_ts| cos β`,
    `Im(λ_t) = +|V_td||V_ts| sin β`, proves:
    1. `Im(λ_t²) = -|V_td|² |V_ts|² (2 sin β cos β)`;
    2. Whenever `|V_td|, |V_ts|, sin β, cos β > 0`, `Im(λ_t²) < 0` strictly (same sign as
       the `c-t` box `2 Re(λ_c) Im(λ_t) < 0` when `Re(λ_c) < 0`, so top-top and charm-top
       boxes add CONSTRUCTIVELY in `|ε_K|`!). -/
theorem epsilon_k_tt_ct_constructive_interference {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (Vtd Vts sB cB reLc etaTT S0t etaCT S0ct : R)
    (hVtd : 0 < Vtd) (hVts : 0 < Vts) (hsB : 0 < sB) (hcB : 0 < cB)
    (hReLc : reLc < 0)
    (hTT : 0 < etaTT * S0t) (hCT : 0 < etaCT * S0ct) :
    let reLt := -(Vtd * Vts * cB)
    let imLt := Vtd * Vts * sB
    2 * reLt * imLt = -(Vtd ^ 2 * Vts ^ 2 * (2 * sB * cB)) ∧
    2 * reLt * imLt < 0 ∧
    2 * reLc * imLt < 0 ∧
    (2 * reLt * imLt) * (etaTT * S0t) + (2 * reLc * imLt) * (etaCT * S0ct) < 0 := by
  have hid : 2 * (-(Vtd * Vts * cB)) * (Vtd * Vts * sB) = -(Vtd ^ 2 * Vts ^ 2 * (2 * sB * cB)) := by
    ring
  have h1 : 2 * (-(Vtd * Vts * cB)) * (Vtd * Vts * sB) < 0 := by
    rw [hid]
    have : 0 < Vtd ^ 2 * Vts ^ 2 * (2 * sB * cB) := by positivity
    linarith
  have h2 : 2 * reLc * (Vtd * Vts * sB) < 0 := by
    have : 0 < Vtd * Vts * sB := by positivity
    nlinarith
  have h3 : (2 * (-(Vtd * Vts * cB)) * (Vtd * Vts * sB)) * (etaTT * S0t) < 0 :=
    mul_neg_of_neg_of_pos h1 hTT
  have h4 : (2 * reLc * (Vtd * Vts * sB)) * (etaCT * S0ct) < 0 :=
    mul_neg_of_neg_of_pos h2 hCT
  exact ⟨hid, h1, h2, add_neg h3 h4⟩

/-! ## §4. Concrete `ℤ` Non-Vacuity Witnesses & Wave 22 Capstone -/

/-- Concrete `ℤ` non-vacuity witnesses demonstrating simultaneous satisfiability of §§1–3:
    At `x = 4, L = 2` (note `(4+1)*2 = 10 ≥ 6 = 2*(4-1)` and `2 ≤ 3 = 4-1`):
    * `inamiLimS0Num 4 2 = (16 - 176 + 64)*3 + 6*64*2 = 480 > 0` and
      `5 * 480 = 2400 ≥ 864 = 4 * 27 * 8`;
    * `inamiLimY0Num 4 2 = 4 * (0 + 24) = 96 > 36 = 4 * 9` and `96 ≤ 144 = 4 * 4 * 9`;
    * Concrete `κ = 2` satisfies `2 * (4 - 1) = 6 < 15 = 16 - 1`. -/
theorem nonvacuity_int_witnesses :
    (inamiLimS0Num (4 : ℤ) 2 = 480 ∧ 4 * (4 - 1 : ℤ) ^ 3 * (4 + 4) ≤ (4 + 1) * inamiLimS0Num 4 2) ∧
    (inamiLimY0Num (4 : ℤ) 2 = 96 ∧ 4 * (4 - 1 : ℤ) ^ 2 < inamiLimY0Num 4 2) ∧
    (2 * ((2 : ℤ) ^ 2 - 1) < (2 : ℤ) ^ 4 - 1) := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ?_⟩ <;> simp [inamiLimS0Num, inamiLimY0Num]

/-- **Wave 22 Capstone Package:**
    Bundles universal Inami–Lim rational lower bounds & strict positivity (`S₀ > 0`, `Y₀ > x/8`),
    exact `Δm_{B_s}/Δm_{B_d}` short-distance cancellation, Buras double cancellation in
    `BR(B_s → μ⁺μ⁻)/Δm_{B_s}`, and quadratic-vs-quartic `|V_cb|` scaling dichotomy. -/
theorem wave22_b_mixing_and_rare_decay_package {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (x L kap : R) (hx : 1 < x) (hLog : 2 * (x - 1) ≤ (x + 1) * L) (hkap : 1 < kap)
    (P_SD mBs mBd fBsBBsSq fBdBBdSq VtsSq VtdSq dmBs dmBd : R)
    (hBs : dmBs = P_SD * mBs * fBsBBsSq * VtsSq)
    (hBd : dmBd = P_SD * mBd * fBdBBdSq * VtdSq) :
    x * (x - 1) ^ 3 * (x + 4) ≤ (x + 1) * inamiLimS0Num x L ∧
    0 < inamiLimS0Num x L ∧
    x * (x - 1) ^ 2 < inamiLimY0Num x L ∧
    dmBs * mBd * fBdBBdSq * VtdSq = dmBd * mBs * fBsBBsSq * VtsSq ∧
    2 * (kap ^ 2 - 1) < kap ^ 4 - 1 := by
  have hIL := inamiLim_universal_rational_lower_bounds x L hx hLog
  have hRat := b_mixing_ratio_universal_cancellation P_SD mBs mBd fBsBBsSq fBdBBdSq VtsSq VtdSq dmBs dmBd hBs hBd
  have hVcb := vcb_quadratic_vs_quartic_scaling_dichotomy kap hkap
  exact ⟨hIL.1, hIL.2.1, hIL.2.2.2.1, hRat, hVcb.2.2.2⟩

end QOU.StandardModel.BMixingAndRareDecayFCNCBridge
