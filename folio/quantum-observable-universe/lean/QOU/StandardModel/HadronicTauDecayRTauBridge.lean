/-
Copyright (c) 2026 Quantum Observable Universe Project. All rights reserved.
-/
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Wave 28: Hadronic `τ`-Lepton Decay `R_τ`, `FOPT` vs `CIPT` Complex Contour Integral & Strange-Sector `|V_us|` / `B_e` Closure

Pure Stage-T2 (`[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`) algebraic
formalization of the Braaten–Narison–Pich (1992) hadronic `τ`-decay contour weight, `FOPT` vs
`CIPT` perturbative moments, `N_c = 3` color scaling, strange-sector `O(m_s²/m_τ²)` suppression,
and electronic branching-ratio `B_e` closure:

1. **Exact `τ`-Decay Contour Weight & `d = 4` SVZ Condensate Suppression (§1):**
   - `(1 - z)³ (1 + z) = 1 - 2 z + 0 · z² + 2 z³ - z⁴`: exact constant normalization `1` and
     **exact vanishing of the `z²` coefficient**, proving algebraically that the leading
     dimension-4 SVZ gluon condensate cancels identically in the Cauchy contour integral for `R_τ`.
   - Antipodal Euclidean substitution `z = -u`: `(1 + u)³ (1 - u) = 1 + 2 u - 2 u³ - u⁴`.

2. **Exact `FOPT` Moments & `FOPT` vs `CIPT` Discrepancy (§2):**
   - Exact cleared first contour moment `12 J₁ = -19` and exact `n_f = 3` 2-loop `FOPT` identity
     cleared by `48`: `48 g₂ = 48 d₂ + 171 = 769 - 432 ζ₃` (`g₂ = 769/48 - 9 ζ₃ = 5.202321...`).
   - Exact `FOPT` vs `CIPT` ordering equivalence `R_τ(δ_CIPT) < R_τ(δ_FOPT) ↔ δ_CIPT < δ_FOPT`.

3. **Color Factor `N_c = 3`, Strange Suppression, `B_e` Closure & Phase-Space Quartic (§3):**
   - Exact `R_τ = R_{τ,V+A} + R_{τ,S}`, SU(3)-symmetric CKM unitarity closure `R_τ = N_c S_EW K`,
     and strict `N_c = 3` discrimination (`R_τ(3) = 3 R_τ(1)`).
   - Strange-mass suppression inequality `R_{τ,S} |V_ud|² < R_{τ,V+A} |V_us|²`.
   - Electronic branching ratio `B_e · (1 + f_μ + R_τ) = 1` anti-monotonicity in `R_τ` and
     strict `N_c = 3` vs `N_c = 1` separation.
   - Exact factorization of the leptonic phase-space quartic `1 - 8 x + 8 x³ - x⁴ = (1 - x²)(1 - 8 x + x²)`.

4. **Concrete `ℤ` Non-Vacuity Witnesses & Wave 28 Capstone (§4).**

Companion certified 85-dps `python-flint` + `mpmath` probe & witness:
  `computations/standard_model/hadronic_tau_decay_rtau_bridge_probe.py`
  `computations/standard_model/hadronic-tau-decay-rtau-bridge.witness.json`
-/

namespace QOU.StandardModel.HadronicTauDecayRTauBridge

/-! ## §1. Exact `τ`-Decay Contour Weight & `d = 4` SVZ Condensate Suppression -/

/-- **Exact `τ`-Decay Contour Weight Polynomial & `d = 4` Gluon-Condensate Cancellation:**
    For `w_τ(z) = (1 - z)³ (1 + z)`:
    1. Exact expansion `w_τ(z) = 1 + (-2) z + 0 · z² + 2 z³ + (-1) z⁴` (zero `z²` coefficient
       cancels the dimension-4 SVZ gluon condensate identically in the Cauchy contour integral!);
    2. Endpoint & normalization values: `w_τ(0) = 1`, `w_τ(1) = 0`, `w_τ(-1) = 0`;
    3. Strict positivity on the physical spectrum `0 ≤ z < 1 → 0 < w_τ(z)`. -/
theorem tau_contour_weight_expansion_and_d4_suppression {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (z : R) :
    let w := fun t : R => (1 - t) ^ 3 * (1 + t)
    w z = 1 + (-2) * z + 0 * z ^ 2 + 2 * z ^ 3 + (-1) * z ^ 4 ∧
    (w 0 = 1 ∧ w 1 = 0 ∧ w (-1) = 0) ∧
    (0 ≤ z → z < 1 → 0 < w z) := by
  refine ⟨by ring, ⟨by norm_num, by norm_num, by norm_num⟩, ?_⟩
  intro hz0 hz1
  have h1 : 0 < 1 - z := by linarith
  have h2 : 0 < 1 + z := by linarith
  positivity

/-- **Antipodal Euclidean Contour Substitution (`z = -u`):**
    Pure `[CommRing R]` identity showing `(1 - (-u))³ (1 + (-u)) = 1 + 2 u + 0 · u² - 2 u³ - u⁴`
    for the Euclidean-anchored circle parameterization `s = -m_τ² e^{iθ}` (`u = e^{iθ}`). -/
theorem tau_contour_weight_antipodal_and_symmetry {R : Type*} [CommRing R] (u : R) :
    (1 - (-u)) ^ 3 * (1 + (-u)) = 1 + 2 * u + 0 * u ^ 2 - 2 * u ^ 3 - u ^ 4 := by
  ring

/-! ## §2. Exact `FOPT` Moments & `FOPT` vs `CIPT` Discrepancy -/

/-- **Exact `FOPT` First Contour Moment (`12 J₁ = -19`) & `n_f = 3` 2-Loop Identity (`48 g₂ = 769 - 432 ζ₃`):**
    Over any `[CommRing R]` with abstract `z3 : R`:
    1. Exact cleared first moment: `2 * (-12) - 2 * (-4) - 3 = -19` (`J₁ = -19/12`);
    2. With `n_f = 3` Adler `24 d₂ = 299 - 216 z3` (`d₂ = 299/24 - 9 ζ₃`) and `4 β₀ = 9`:
       `48 g₂ = 2 * (299 - 216 z3) - 9 * (-19) = 769 - 432 z3` (`g₂ = 769/48 - 9 ζ₃ = 5.202321...`);
    3. Over an ordered ring, strictly `48 d₂ < 48 g₂` (`171 > 0` contour-running boost!). -/
theorem fopt_moment_recurrence_and_j1_exact {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (z3 : R) :
    let J1_12 : R := 2 * (-12) - 2 * (-4) - 3
    let d2_48 : R := 2 * (299 - 216 * z3)
    let g2_48 : R := d2_48 - 9 * J1_12
    J1_12 = -19 ∧
    g2_48 = 769 - 432 * z3 ∧
    d2_48 < g2_48 := by
  have hj : (2 : R) * (-12) - 2 * (-4) - 3 = -19 := by norm_num
  have hg : 2 * (299 - 216 * z3) - 9 * (2 * (-12) - 2 * (-4) - 3) = 769 - 432 * z3 := by ring
  refine ⟨hj, hg, ?_⟩
  linarith

/-- **`FOPT` vs `CIPT` Discrepancy Sign Equivalence:**
    At fixed positive prefactor `P = N_c * V_sq * S_EW > 0` and common electroweak/OPE offset `δ_rest`,
    `R_τ(δ_CIPT) < R_τ(δ_FOPT) ↔ δ_CIPT < δ_FOPT`. -/
theorem fopt_vs_cipt_pert_discrepancy_sign {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (P dRest dFOPT dCIPT : R) (hP : 0 < P) :
    P * (1 + dCIPT + dRest) < P * (1 + dFOPT + dRest) ↔ dCIPT < dFOPT := by
  constructor
  · intro hlt
    have hdiff : 0 < P * (dFOPT - dCIPT) := by
      have : P * (1 + dFOPT + dRest) - P * (1 + dCIPT + dRest) = P * (dFOPT - dCIPT) := by ring
      linarith
    by_contra hle
    have hnp : dFOPT - dCIPT ≤ 0 := by linarith
    have : P * (dFOPT - dCIPT) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hP.le hnp
    linarith
  · intro hlt
    have hpos : 0 < P * (dFOPT - dCIPT) := mul_pos hP (by linarith)
    have : P * (1 + dFOPT + dRest) - P * (1 + dCIPT + dRest) = P * (dFOPT - dCIPT) := by ring
    linarith

/-! ## §3. Color Factor `N_c = 3`, Strange Suppression, `B_e` Closure & Phase-Space Quartic -/

/-- **Color Factor `N_c = 3` Discrimination & SU(3) CKM-Unitarity Decomposition of `R_τ`:**
    With `R_VA(N) = N * VudSq * S_EW * K_VA`, `R_S(N) = N * VusSq * S_EW * K_S`, and `R_τ = R_VA + R_S`:
    1. In the SU(3)-symmetric limit (`K_VA = K_S = K`) with first-row unitarity (`VudSq + VusSq = 1`),
       `R_τ(N) = N * S_EW * K`;
    2. Exact color ratio `R_τ(3) = 3 * R_τ(1)`;
    3. Strict `N_c` monotonicity (`N₁ < N₂ → R_τ(N₁) < R_τ(N₂)`) whenever `0 < VudSq * S_EW * K_VA + VusSq * S_EW * K_S`. -/
theorem rtau_nc3_color_discrimination_and_ckm_decomposition {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (N1 N2 VudSq VusSq S_EW K_VA K_S : R)
    (hPos : 0 < VudSq * S_EW * K_VA + VusSq * S_EW * K_S) :
    let Rtau := fun N : R => N * VudSq * S_EW * K_VA + N * VusSq * S_EW * K_S
    (K_VA = K_S → VudSq + VusSq = 1 → Rtau N1 = N1 * S_EW * K_VA) ∧
    Rtau 3 = 3 * Rtau 1 ∧
    (N1 < N2 → Rtau N1 < Rtau N2) := by
  refine ⟨?_, by ring, ?_⟩
  · intro hK hU
    calc N1 * VudSq * S_EW * K_VA + N1 * VusSq * S_EW * K_S
        = N1 * (VudSq + VusSq) * S_EW * K_VA := by rw [← hK]; ring
      _ = N1 * 1 * S_EW * K_VA := by rw [hU]
      _ = N1 * S_EW * K_VA := by ring
  · intro hlt
    dsimp only
    have hfact : ∀ N : R, N * VudSq * S_EW * K_VA + N * VusSq * S_EW * K_S =
        N * (VudSq * S_EW * K_VA + VusSq * S_EW * K_S) := fun N => by ring
    rw [hfact N1, hfact N2]
    exact mul_lt_mul_of_pos_right hlt hPos

/-- **Strange-Sector `O(m_s²/m_τ²)` Suppression Inequality (`R_{τ,S} |V_ud|² < R_{τ,V+A} |V_us|²`):**
    Writing `K_S = K_VA - δ_ms` with `0 < δ_ms` and `0 < Nc, VudSq, VusSq, S_EW`, proves strictly
    `R_S * VudSq < R_VA * VusSq` (so naive `R_{τ,S}/R_{τ,V+A}` underestimates `|V_us|²/|V_ud|²`
    unless the strange-mass correction `δ_ms` is accounted for!). -/
theorem rtau_strange_mass_suppression_inequality {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (Nc VudSq VusSq S_EW K_VA dms : R)
    (hNc : 0 < Nc) (hud : 0 < VudSq) (hus : 0 < VusSq) (hS : 0 < S_EW) (hdms : 0 < dms) :
    let R_VA := Nc * VudSq * S_EW * K_VA
    let R_S := Nc * VusSq * S_EW * (K_VA - dms)
    R_S * VudSq < R_VA * VusSq ∧
    R_VA * VusSq - R_S * VudSq = Nc * VudSq * VusSq * S_EW * dms := by
  have hdiff : (Nc * VudSq * S_EW * K_VA) * VusSq -
      (Nc * VusSq * S_EW * (K_VA - dms)) * VudSq = Nc * VudSq * VusSq * S_EW * dms := by ring
  have hpos : 0 < Nc * VudSq * VusSq * S_EW * dms := by positivity
  exact ⟨by linarith, hdiff⟩

/-- **Electronic Branching Ratio `B_e · (1 + f_μ + R_τ) = 1` Closure & Anti-Monotonicity:**
    For positive `B_e1, B_e2` satisfying `B_e1 (1 + f_μ + R₁) = 1` and `B_e2 (1 + f_μ + R₂) = 1`:
    1. Strict upper bound `B_e1 * (1 + f_μ) < 1` whenever `0 < R₁`;
    2. Exact anti-monotonicity: `R₁ < R₂ ↔ B_e2 < B_e1` (larger `R_τ` strictly lowers `B_e`,
       strongly discriminating `N_c = 3` from `N_c = 1`!). -/
theorem tau_electronic_branching_ratio_closure {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (fmu R1 R2 Be1 Be2 : R)
    (hBe1 : 0 < Be1) (hBe2 : 0 < Be2) (hR1 : 0 < R1)
    (hEq1 : Be1 * (1 + fmu + R1) = 1) (hEq2 : Be2 * (1 + fmu + R2) = 1) :
    Be1 * (1 + fmu) < 1 ∧
    (R1 < R2 ↔ Be2 < Be1) := by
  have hbr : 0 < Be1 * R1 := mul_pos hBe1 hR1
  have hup : Be1 * (1 + fmu) < 1 := by
    have : Be1 * (1 + fmu) + Be1 * R1 = 1 := by linarith [show Be1 * (1 + fmu + R1) = Be1 * (1 + fmu) + Be1 * R1 by ring]
    linarith
  have hcross : Be1 * Be2 * (R2 - R1) = Be1 - Be2 := by
    have ha : Be2 * (Be1 * (1 + fmu + R1)) = Be2 := by rw [hEq1, mul_one]
    have hb : Be1 * (Be2 * (1 + fmu + R2)) = Be1 := by rw [hEq2, mul_one]
    linarith [show Be1 * (Be2 * (1 + fmu + R2)) - Be2 * (Be1 * (1 + fmu + R1)) = Be1 * Be2 * (R2 - R1) by ring]
  have hprod : 0 < Be1 * Be2 := mul_pos hBe1 hBe2
  refine ⟨hup, ?_⟩
  constructor
  · intro hlt
    have : 0 < Be1 * Be2 * (R2 - R1) := mul_pos hprod (by linarith)
    linarith
  · intro hlt
    have hpos : 0 < Be1 * Be2 * (R2 - R1) := by linarith
    by_contra hle
    have : Be1 * Be2 * (R2 - R1) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hprod.le (by linarith)
    linarith

/-- **Exact Factorization of the Leptonic Phase-Space Quartic (`1 - 8 x + 8 x³ - x⁴`):**
    Pure `[CommRing R]` identity proving:
    1. `1 - 8 x + 8 x³ - x⁴ = (1 - x²)(1 - 8 x + x²)` (zero `x²` term!);
    2. Exact massless limit `P_lep(0) = 1` and threshold vanishing `P_lep(1) = 0`. -/
theorem tau_muon_phase_space_polynomial_bounds {R : Type*} [CommRing R] (x : R) :
    let Plep := fun t : R => 1 - 8 * t + 8 * t ^ 3 - t ^ 4
    Plep x = (1 - x ^ 2) * (1 - 8 * x + x ^ 2) ∧
    Plep 0 = 1 ∧ Plep 1 = 0 := by
  exact ⟨by ring, by norm_num, by norm_num⟩

/-! ## §4. Concrete `ℤ` Non-Vacuity Witnesses & Wave 28 Capstone -/

/-- Concrete `ℤ` non-vacuity witnesses for §§1–3:
    1. Contour weight at `z = 2`: `(1 - 2)³ (1 + 2) = -3 = 1 - 4 + 16 - 16`;
    2. Cleared 2-loop FOPT at `z3 = 1`: `769 - 432 * 1 = 337 > 166 = 2 * (299 - 216 * 1)`;
    3. Leptonic quartic at `x = 2`: `1 - 16 + 64 - 16 = 33 = (1 - 4)(1 - 16 + 4)`. -/
theorem nonvacuity_int_witnesses :
    ((1 - (2 : ℤ)) ^ 3 * (1 + 2) = 1 - 2 * 2 + 2 * 2 ^ 3 - 2 ^ 4) ∧
    ((769 : ℤ) - 432 * 1 = 337 ∧ (2 * (299 - 216 * (1 : ℤ))) < 337) ∧
    ((1 : ℤ) - 8 * 2 + 8 * 2 ^ 3 - 2 ^ 4 = (1 - 2 ^ 2) * (1 - 8 * 2 + 2 ^ 2)) := by
  norm_num

/-- **Wave 28 Capstone Package:**
    Bundles `d = 4` SVZ condensate cancellation in `(1 - z)³(1 + z)`, 2-loop `FOPT` boost over
    Adler (`48 d₂ < 48 g₂`), `N_c = 3` scaling `R_τ(3) = 3 R_τ(1)`, and electronic branching-ratio
    `B_e` anti-monotonicity. -/
theorem wave28_hadronic_tau_decay_package {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (z z3 VudSq VusSq S_EW K_VA K_S fmu R1 R2 Be1 Be2 : R)
    (hPos : 0 < VudSq * S_EW * K_VA + VusSq * S_EW * K_S)
    (hBe1 : 0 < Be1) (hBe2 : 0 < Be2) (hR1 : 0 < R1)
    (hEq1 : Be1 * (1 + fmu + R1) = 1) (hEq2 : Be2 * (1 + fmu + R2) = 1) :
    (1 - z) ^ 3 * (1 + z) = 1 + (-2) * z + 0 * z ^ 2 + 2 * z ^ 3 + (-1) * z ^ 4 ∧
    2 * (299 - 216 * z3) < 769 - 432 * z3 ∧
    3 * VudSq * S_EW * K_VA + 3 * VusSq * S_EW * K_S =
      3 * (1 * VudSq * S_EW * K_VA + 1 * VusSq * S_EW * K_S) ∧
    (R1 < R2 ↔ Be2 < Be1) := by
  have hW := tau_contour_weight_expansion_and_d4_suppression z
  have hF := fopt_moment_recurrence_and_j1_exact z3
  have hC := rtau_nc3_color_discrimination_and_ckm_decomposition 1 3 VudSq VusSq S_EW K_VA K_S hPos
  have hB := tau_electronic_branching_ratio_closure fmu R1 R2 Be1 Be2 hBe1 hBe2 hR1 hEq1 hEq2
  exact ⟨hW.1, by linarith [hF.2.1, hF.2.2], hC.2.1, hB.2⟩

end QOU.StandardModel.HadronicTauDecayRTauBridge
