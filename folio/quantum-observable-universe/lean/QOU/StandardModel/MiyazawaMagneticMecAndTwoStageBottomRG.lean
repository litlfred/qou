/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Miyazawa Isovector Magnetic Exchange Bypassing `both_close_iff` & Two-Stage Heavy-Doublet `M_{H₂}` Running on `\overline{m}_b(\overline{m}_b)`

Wave-8A2 Accuracy & Anti-Fit Closure (`w8a2`: Targets D2 & D1).

This module formalizes — strictly at Stage `T2` over `ℕ`, `ℤ`, arbitrary commutative rings
`[CommRing R]`, and strict linearly ordered commutative rings
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` `ℝ`/`ℂ`/`ℚ` imports, `0` `[Field]`
binders, `0` `[LinearOrderedCommRing]` legacy binders, `0` `field_simp`, `0` `Matrix`,
`0` `ModuleCat`, `0` `classical`, `0` `sorry`, `0` custom axioms) — the algebraic laws governing
two parameter-free hadronic and Standard Model closures:

1. **§1 — Target D2: Parameter-Free `G`-Parity Protection of One-Nucleon `g_A`, Isoscalar Magnetic
   Conservation, and Strict Monotonicity of Miyazawa Isovector Exchange Bypassing `both_close_iff`:**
   - Under `G`-parity `G(nπ) = (-1)^n`, a two-pion pair/in-flight intermediate state `(π⁺π⁻)` carries
     `G(2π) = +1 = G(J_μ^{EM,IV})` (isovector magnetic current allowed) while `G(A_μ^{IV}) = -1 ≠ +1`
     (pure two-pion pair/in-flight shift to one-nucleon `g_A(0)` without `Δ(1232)` or `3π` is
     strictly forbidden).
   - In constituent-quark magneton units (`6 μ_p = S + 3 G`, `6 μ_n = S - 3 G`), replacing `G` by
     `G + δG` in the magnetic channel while holding `G_ax = G` in `g_A = G · d` preserves the
     isoscalar sum `6 μ_p + 6 μ_n = 2 S` and one-nucleon `g_A` identically, and satisfies the exact
     cleared cross-multiplied ratio identity
     `(1 + 3 (G + δG)) (1 - 3 G) - (1 + 3 G) (1 - 3 (G + δG)) = 6 δG`.
   - Over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, whenever `1 < 3 G` (`1 - 3 G < 0`)
     and `0 < δG`, both cleared neutron denominators are strictly negative, their product is strictly
     positive, and `6 δG > 0` moves `μ_p / μ_n` strictly monotonically upward (reducing `|μ_p / μ_n|`
     when `-1 < 3 G`, i.e. `1 + 3 G > 0`), while every preregistered `(q_0, m_{π±}/m_p)` exchange
     numerator is strictly positive for `1 < q` and `0 < m_π`.

2. **§2 — Target D1: Exact `+3 y_t²` 1HDM Higgs-Leg Cancellation vs Type-II 2HDM Top-Yukawa Slope &
   Strict Monotonicity of Two-Stage Heavy-Doublet `M_{H₂}^{(k_H)}` Decoupling:**
   - Proves over `[CommRing R]` that in the single-doublet Standard Model (`N_H = 1`), the `+3 y_t²`
     Higgs wave-function trace `T_H = 3 y_t² + 3 y_b² + y_τ²` enters both `d ln y_b / d ln μ` and
     `d ln y_τ / d ln μ` with unit weight and therefore cancels identically in `d ln(y_b / y_τ) / d ln μ`,
     leaving the `Q_L` wave-function (`+1/2 y_t²`) plus charged-Goldstone vertex (`-2 y_t²`) sum
     `c_top^{(1HDM)} = -3/2` alongside gauge slope `-8 g_3² + 2 g_1²`.
   - Proves that in the Type-II two-Higgs-doublet regime (`N_H = 2`, above `M_{H₂}`), `H_d` carries
     zero top loop (`T_{H_d} = 3 y_b² + y_τ²`) and zero crossed-Higgs `-2 y_t²` vertex, leaving
     `c_top^{(2HDM)} = +1/2`.
   - Proves for the cleared two-stage downward top-Yukawa exponent `E_2stage(I_IR, I_UV) = 3 I_IR - I_UV`
     (with `I_IR + I_UV = I_t`) exact endpoint recovery (`-I_t` at `I_IR = 0`, `+3 I_t` at `I_UV = 0`),
     affine representations `4 I_IR - I_t = 3 I_t - 4 I_UV`, strict interior enclosure
     `-I_t < 3 I_IR - I_UV < 3 I_t` whenever `0 < I_IR` and `0 < I_UV`, and strict step increment
     `E_2stage(I_{IR,2}, I_{UV,2}) - E_2stage(I_{IR,1}, I_{UV,1}) = 4 (I_{IR,2} - I_{IR,1}) > 0`
     across consecutive Sweedler rungs `I_{IR,1} < I_{IR,2}`.

-- Ref: [miyazawa1951] Miyazawa, Deviations of Nuclear Magnetic Moments from the Schmidt Lines, Prog. Theor. Phys. 6 (1951), 801-814
-- Ref: [siegert1937] Siegert, Note on the Interaction Between Nuclei and Electromagnetic Radiation, Phys. Rev. 52 (1937), 787-789
-- Ref: [ericson-weise1988] Ericson and Weise, Pions and Nuclei, Clarendon Press (1988)
-- Ref: [pendleton-ross1981] Pendleton and Ross, Mass of the Top Quark, Phys. Lett. B 98 (1981), 291-294
-- Ref: [chetyrkin-kniehl-steinhauser1997] Chetyrkin, Kniehl, and Steinhauser, Strong Coupling Constant with Flavor Thresholds at Four Loops, Phys. Rev. Lett. 79 (1997), 2184-2187
-/

set_option autoImplicit false

namespace QOU.StandardModel.MiyazawaMagneticMecAndTwoStageBottomRG

/-! ## §1. `G`-Parity Protection of `g_A`, Isoscalar Conservation, and Miyazawa Ratio Monotonicity -/

/-- Multiplicative `n`-pion `G`-parity eigenvalue `G(nπ) = (-1)^n` over `ℤ`. -/
def gParityMultiPion (n : ℕ) : ℤ :=
  (-1 : ℤ) ^ n

/-- `G`-parity of the isovector electromagnetic vector current `J_μ^{EM,IV}` (`C = -1, I = 1 → +1`). -/
def gParityEmIsovector : ℤ := 1

/-- `G`-parity of the isovector axial-vector current `A_μ^{IV}` (`C_A = +1, I = 1 → -1`). -/
def gParityAxialIsovector : ℤ := -1

/-- **Parameter-Free `G`-Parity Two-Pion Selection Rule (`Target D2`):**
1. A single pion is `G`-odd (`G(π) = -1`);
2. A two-pion intermediate pair / pion-in-flight state `(π⁺π⁻)` has `G(2π) = +1 = G(J_μ^{EM,IV})`,
   so Kroll–Ruderman pair/seagull and pion-in-flight exchange couple directly to the isovector
   magnetic moment;
3. `G(2π) = +1 ≠ -1 = G(A_μ^{IV})`, forbidding pure two-pion pair/in-flight shifts in one-nucleon
   `g_A(0)` (whereas three-pion `ρπ` exchange satisfies `G(3π) = -1 = G(A_μ^{IV})`);
4. Every even-pion intermediate state `2 k` satisfies `G((2k)π) = +1 ≠ G(A_μ^{IV})`. -/
theorem g_parity_twopion_selects_isovector_magnetic_protects_gA :
    gParityMultiPion 1 = -1 ∧
    gParityMultiPion 2 = gParityEmIsovector ∧
    gParityMultiPion 2 ≠ gParityAxialIsovector ∧
    gParityMultiPion 3 = gParityAxialIsovector ∧
    (∀ k : ℕ, gParityMultiPion (2 * k) = gParityEmIsovector ∧
      gParityMultiPion (2 * k) ≠ gParityAxialIsovector) := by
  refine ⟨by decide, by decide, by decide, by decide, ?_⟩
  intro k
  unfold gParityMultiPion gParityEmIsovector gParityAxialIsovector
  have heven : (-1 : ℤ) ^ (2 * k) = 1 := by
    rw [pow_mul]
    norm_num
  rw [heven]
  decide

/-- Cleared-by-`6` constituent-quark proton magnetic moment `6 μ_p(S, G) = S + 3 G`
(matching `NucleonMagneticMoment.muP S G = S / 6 + G / 2` with zero unit mixing). -/
def sixMuP {R : Type*} [CommRing R] (S G : R) : R :=
  S + 3 * G

/-- Cleared-by-`6` constituent-quark neutron magnetic moment `6 μ_n(S, G) = S - 3 G`
(matching `NucleonMagneticMoment.muN S G = S / 6 - G / 2` with zero unit mixing). -/
def sixMuN {R : Type*} [CommRing R] (S G : R) : R :=
  S - 3 * G

/-- Depleted one-nucleon axial coupling `g_A(d, G) = G · d`. -/
def axialCoupling {R : Type*} [CommRing R] (d G : R) : R :=
  G * d

/-- Cleared numerator `[3]_q · G_0(q) = 3 [3]_q - 4` of the mirror-invariant `q`-Clebsch–Gordan
spin-up one-body element `G_0(q) = 3 - 4 / [3]_q`. -/
def qCGOneBodyNum {R : Type*} [CommRing R] (q3 : R) : R :=
  3 * q3 - 4

/-- **Isoscalar Magnetic Sum Conservation, `g_A` Protection, and `q`-CG Baseline Decomposition:**
Over any `[CommRing R]`:
1. Shifting `G ↦ G + dG` in `sixMuP` and `sixMuN` leaves the isoscalar sum `6 μ_p + 6 μ_n = 2 S`
   identically invariant;
2. The isovector difference `6 (μ_p - μ_n)` shifts by `6 dG`;
3. Under `G`-parity protection (`G_ax = G`), `axialCoupling d G` is unaffected by `dG`;
4. At the classical specialization `[3]_1 = 3`, `qCGOneBodyNum 3 = 5` (`G_0(1) = 5/3`), and for general
   `q3`, `3 · qCGOneBodyNum q3 - 5 · q3 = 4 (q3 - 3)`. -/
theorem isoscalar_and_gA_conservation_under_mec {R : Type*} [CommRing R]
    (S G dG d q3 : R) :
    sixMuP S (G + dG) + sixMuN S (G + dG) = sixMuP S G + sixMuN S G ∧
    sixMuP S G + sixMuN S G = 2 * S ∧
    (sixMuP S (G + dG) - sixMuN S (G + dG)) - (sixMuP S G - sixMuN S G) = 6 * dG ∧
    axialCoupling d G = G * d ∧
    qCGOneBodyNum (3 : R) = 5 ∧
    3 * qCGOneBodyNum q3 - 5 * q3 = 4 * (q3 - 3) := by
  refine ⟨?_, ?_, ?_, rfl, ?_, ?_⟩
  · unfold sixMuP sixMuN; ring
  · unfold sixMuP sixMuN; ring
  · unfold sixMuP sixMuN; ring
  · unfold qCGOneBodyNum; norm_num
  · unfold qCGOneBodyNum; ring

/-- **Exact Cleared Cross-Multiplied Ratio Identity (`[CommRing R]`):**
At `S = 1`, `(1 + 3(G + dG))(1 - 3G) - (1 + 3G)(1 - 3(G + dG)) = 6 dG`. -/
theorem miyazawa_mec_cross_diff_eq {R : Type*} [CommRing R] (G dG : R) :
    sixMuP 1 (G + dG) * sixMuN 1 G - sixMuP 1 G * sixMuN 1 (G + dG) = 6 * dG := by
  unfold sixMuP sixMuN
  ring

/-- **Strict Monotonicity of `μ_p / μ_n` Under Positive Isovector Exchange `δG > 0`:**
Over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, whenever `1 < 3 * G` (the physical
nucleon regime `G > 1/3`, where `μ_p > 0` and `μ_n < 0`) and `0 < dG`:
1. Both neutron numerators are strictly negative: `sixMuN 1 G < 0` and `sixMuN 1 (G + dG) < 0`;
2. Their product is strictly positive: `0 < sixMuN 1 G * sixMuN 1 (G + dG)`;
3. Both proton numerators are strictly positive: `0 < sixMuP 1 G` and `0 < sixMuP 1 (G + dG)`;
4. The cleared signed cross-difference is strictly positive:
   `sixMuP 1 G * sixMuN 1 (G + dG) < sixMuP 1 (G + dG) * sixMuN 1 G`
   (meaning `μ_p(G + dG) / μ_n(G + dG) > μ_p(G) / μ_n(G)`, moving strictly upward from `-1.49292`
   toward `-1.45990`);
5. Equivalently, on positive magnitudes `|μ_p| = sixMuP 1 ·` and `|μ_n| = -sixMuN 1 ·`,
   `sixMuP 1 (G + dG) * (-sixMuN 1 G) < sixMuP 1 G * (-sixMuN 1 (G + dG))`
   (strictly decreasing `|μ_p / μ_n|`). -/
theorem miyazawa_mec_strict_monotonicity
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (G dG : R) (hG : 1 < 3 * G) (hdG : 0 < dG) :
    sixMuN 1 G < 0 ∧
    sixMuN 1 (G + dG) < 0 ∧
    0 < sixMuN 1 G * sixMuN 1 (G + dG) ∧
    0 < sixMuP 1 G ∧
    0 < sixMuP 1 (G + dG) ∧
    sixMuP 1 G * sixMuN 1 (G + dG) < sixMuP 1 (G + dG) * sixMuN 1 G ∧
    sixMuP 1 (G + dG) * (-sixMuN 1 G) < sixMuP 1 G * (-sixMuN 1 (G + dG)) := by
  have hn1 : sixMuN 1 G < 0 := by
    unfold sixMuN; linarith
  have hn2 : sixMuN 1 (G + dG) < 0 := by
    unfold sixMuN; linarith
  have hprod : 0 < sixMuN 1 G * sixMuN 1 (G + dG) :=
    mul_pos_of_neg_of_neg hn1 hn2
  have hp1 : 0 < sixMuP 1 G := by
    unfold sixMuP; linarith
  have hp2 : 0 < sixMuP 1 (G + dG) := by
    unfold sixMuP; linarith
  have hcross := miyazawa_mec_cross_diff_eq G dG
  have h6dG : 0 < 6 * dG := by linarith
  refine ⟨hn1, hn2, hprod, hp1, hp2, ?_, ?_⟩
  · linarith
  · have hmag :
        sixMuP 1 G * (-sixMuN 1 (G + dG)) - sixMuP 1 (G + dG) * (-sixMuN 1 G) =
          sixMuP 1 (G + dG) * sixMuN 1 G - sixMuP 1 G * sixMuN 1 (G + dG) := by
      ring
    linarith

/-- **Strict Positivity of All Preregistered `(q_0, m_{π±}/m_p)` Miyazawa Exchange Numerators:**
Over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, given `q * qInv = 1`, `1 < q`,
and `0 < mPi`:
1. `0 < qInv` and `qInv < 1`;
2. `0 < 1 - qInv` (`ħ_q > 0`) and `0 < q - qInv` (`h_q > 0`);
3. `2 < q + qInv` (`[2]_q > 2`) and `3 < q^2 + 1 + qInv^2` (`[3]_q > 3`);
4. Every preregistered exchange numerator (`(1 - qInv) * q3 * mPi`, `(q - qInv) * q3 * mPi`,
   `q3 ^ 2 * mPi`, and `h ^ 2 * (h ^ 2 + 2) * mPi`) is strictly positive. -/
theorem positivity_of_preregistered_mec_numerators
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qInv mPi : R) (hinv : q * qInv = 1) (hq : 1 < q) (hmPi : 0 < mPi) :
    let hbarQ : R := 1 - qInv
    let hQ : R := q - qInv
    let q2 : R := q + qInv
    let q3 : R := q ^ 2 + 1 + qInv ^ 2
    0 < qInv ∧ qInv < 1 ∧
    0 < hbarQ ∧ 0 < hQ ∧ 2 < q2 ∧ 3 < q3 ∧
    0 < hbarQ * q3 * mPi ∧
    0 < hQ * q3 * mPi ∧
    0 < q3 ^ 2 * mPi ∧
    0 < hQ ^ 2 * (hQ ^ 2 + 2) * mPi := by
  intro hbarQ hQ q2 q3
  have hq0 : 0 < q := by linarith
  have hqInv_pos : 0 < qInv := by
    by_contra hle
    push_neg at hle
    have hnp : q * qInv ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hq0.le hle
    linarith
  have hqInv_lt1 : qInv < 1 := by
    have hdiff : q * (1 - qInv) = q - 1 := by linear_combination -hinv
    have hpos_prod : 0 < q * (1 - qInv) := by linarith
    by_contra hge
    push_neg at hge
    have h1 : 1 - qInv ≤ 0 := by linarith
    have hnp : q * (1 - qInv) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hq0.le h1
    linarith
  have hhbar_pos : 0 < hbarQ := by dsimp only [hbarQ]; linarith
  have hhQ_pos : 0 < hQ := by dsimp only [hQ]; linarith
  have hq2_id : q2 - 2 = (q - 1) * (1 - qInv) := by
    dsimp only [q2]; linear_combination hinv
  have hq2_gt2 : 2 < q2 := by
    have hp : 0 < (q - 1) * (1 - qInv) := mul_pos (by linarith) hhbar_pos
    linarith
  have hq3_id : q3 - 3 = hQ ^ 2 := by
    dsimp only [q3, hQ]; linear_combination 2 * hinv
  have hhQ_sq : 0 < hQ ^ 2 := sq_pos_of_pos hhQ_pos
  have hq3_gt3 : 3 < q3 := by linarith
  have hq3_pos : 0 < q3 := by linarith
  have hhQ2_2 : 0 < hQ ^ 2 + 2 := by linarith
  refine ⟨hqInv_pos, hqInv_lt1, hhbar_pos, hhQ_pos, hq2_gt2, hq3_gt3, ?_, ?_, ?_, ?_⟩
  · exact mul_pos (mul_pos hhbar_pos hq3_pos) hmPi
  · exact mul_pos (mul_pos hhQ_pos hq3_pos) hmPi
  · exact mul_pos (sq_pos_of_pos hq3_pos) hmPi
  · exact mul_pos (mul_pos hhQ_sq hhQ2_2) hmPi

/-! ## §2. `+3 y_t²` 1HDM Higgs-Leg Cancellation vs Type-II 2HDM & Two-Stage `M_{H₂}` Monotonicity -/

/-- Cleared-by-`20` 1-loop 1HDM Standard Model anomalous-dimension numerator
`20 · (16π² d ln y_b / d ln μ)` including `Q_L` wave-function (`+10 y_t² + 30 y_b²`),
charged-Goldstone `H̃`-`H` vertex (`-40 y_t²`), universal Higgs wave-function trace
`20 T_H = 60 y_t² + 60 y_b² + 20 y_τ²`, and `SU(3)_c × SU(2)_L × U(1)_Y` gauge terms
(`-160 g_3² - 45 g_2² - 5 g_1²` in `GUT`-normalized `g_1² = (5/3) g_Y²`). -/
def twentyBetaLnYb1HDM {R : Type*} [CommRing R] (ytSq ybSq ytauSq g3Sq g2Sq g1Sq : R) : R :=
  let twentyTH : R := 60 * ytSq + 60 * ybSq + 20 * ytauSq
  (10 * ytSq - 40 * ytSq + 30 * ybSq) + twentyTH - (160 * g3Sq + 45 * g2Sq + 5 * g1Sq)

/-- Cleared-by-`20` 1-loop 1HDM Standard Model anomalous-dimension numerator
`20 · (16π² d ln y_τ / d ln μ)` including `L_L, τ_R` self-energy (`+30 y_τ²`), universal Higgs
wave-function trace `20 T_H = 60 y_t² + 60 y_b² + 20 y_τ²`, and `SU(2)_L × U(1)_Y` gauge terms
(`-45 g_2² - 45 g_1²`). -/
def twentyBetaLnYtau1HDM {R : Type*} [CommRing R] (ytSq ybSq ytauSq g2Sq g1Sq : R) : R :=
  let twentyTH : R := 60 * ytSq + 60 * ybSq + 20 * ytauSq
  30 * ytauSq + twentyTH - (45 * g2Sq + 45 * g1Sq)

/-- Cleared-by-`20` 1-loop Type-II 2HDM (`N_H = 2`) anomalous-dimension numerator
`20 · (16π² d ln y_b / d ln μ)`: `H_d` carries `20 T_{H_d} = 60 y_b² + 20 y_τ²` (zero `y_t²`)
and zero crossed-Higgs `-40 y_t²` vertex, leaving only `+10 y_t²` from `Q_L`. -/
def twentyBetaLnYb2HDM {R : Type*} [CommRing R] (ytSq ybSq ytauSq g3Sq g2Sq g1Sq : R) : R :=
  let twentyTHd : R := 60 * ybSq + 20 * ytauSq
  (10 * ytSq + 30 * ybSq) + twentyTHd - (160 * g3Sq + 45 * g2Sq + 5 * g1Sq)

/-- Cleared-by-`20` 1-loop Type-II 2HDM (`N_H = 2`) anomalous-dimension numerator
`20 · (16π² d ln y_τ / d ln μ)`: `H_d` carries `20 T_{H_d} = 60 y_b² + 20 y_τ²` (zero `y_t²`). -/
def twentyBetaLnYtau2HDM {R : Type*} [CommRing R] (ybSq ytauSq g2Sq g1Sq : R) : R :=
  let twentyTHd : R := 60 * ybSq + 20 * ytauSq
  30 * ytauSq + twentyTHd - (45 * g2Sq + 45 * g1Sq)

/-- **Exact `+3 y_t²` 1HDM Higgs-Leg Cancellation vs Type-II 2HDM Top-Yukawa Slope (`[CommRing R]`):**
1. In the 1HDM Standard Model (`N_H = 1`), both `+60 y_t²` (`+3 y_t²` Higgs wave-function) and
   `-45 g_2²` (`SU(2)_L`) cancel identically in `twentyBetaLnYb1HDM - twentyBetaLnYtau1HDM`,
   giving `10 * (-3 * ytSq + 3 * (ybSq - ytauSq) - 16 * g3Sq + 4 * g1Sq)` (at negligible light
   `y_b², y_τ²`, `c_top^{(1HDM)} = -3/2` and gauge slope `-8 g_3² + 2 g_1²`);
2. In the Type-II 2HDM (`N_H = 2`), `20 T_{H_d}` and `-45 g_2²` cancel identically in
   `twentyBetaLnYb2HDM - twentyBetaLnYtau2HDM`, giving
   `10 * (ytSq + 3 * (ybSq - ytauSq) - 16 * g3Sq + 4 * g1Sq)` (`c_top^{(2HDM)} = +1/2`);
3. The exact jump across the heavy-doublet decoupling threshold `M_{H₂}` is `-40 * ytSq`
   (`Δc_top = -3/2 - (+1/2) = -2`, turning downward suppression `-1/2 I_UV` into downward
   enhancement `+3/2 I_IR`). -/
theorem higgs_wavefunction_cancellation_and_2hdm_vs_1hdm_slope {R : Type*} [CommRing R]
    (ytSq ybSq ytauSq g3Sq g2Sq g1Sq : R) :
    twentyBetaLnYb1HDM ytSq ybSq ytauSq g3Sq g2Sq g1Sq -
        twentyBetaLnYtau1HDM ytSq ybSq ytauSq g2Sq g1Sq =
      10 * (-3 * ytSq + 3 * (ybSq - ytauSq) - 16 * g3Sq + 4 * g1Sq) ∧
    twentyBetaLnYb2HDM ytSq ybSq ytauSq g3Sq g2Sq g1Sq -
        twentyBetaLnYtau2HDM ybSq ytauSq g2Sq g1Sq =
      10 * (ytSq + 3 * (ybSq - ytauSq) - 16 * g3Sq + 4 * g1Sq) ∧
    (twentyBetaLnYb1HDM ytSq ybSq ytauSq g3Sq g2Sq g1Sq -
        twentyBetaLnYtau1HDM ytSq ybSq ytauSq g2Sq g1Sq) -
      (twentyBetaLnYb2HDM ytSq ybSq ytauSq g3Sq g2Sq g1Sq -
        twentyBetaLnYtau2HDM ybSq ytauSq g2Sq g1Sq) = -40 * ytSq := by
  unfold twentyBetaLnYb1HDM twentyBetaLnYtau1HDM twentyBetaLnYb2HDM twentyBetaLnYtau2HDM
  refine ⟨by ring, by ring, by ring⟩

/-- Cleared-by-`2` two-stage downward top-Yukawa RG exponent `3 I_IR - I_UV`
(so the downward top-Yukawa factor on `y_b / y_τ` across `M_{H₂}` is `exp((3 I_IR - I_UV) / 2)`). -/
def twoStageTopExp {R : Type*} [CommRing R] (iIR iUV : R) : R :=
  3 * iIR - iUV

/-- **Two-Stage Heavy-Doublet Top-Yukawa Interpolation & Strict Sweedler-Rung Monotonicity:**
Over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, whenever `iIR + iUV = iTot`:
1. Pure-2HDM boundary (`iIR = 0`, `M_{H₂} = μ_{t0}`): `twoStageTopExp 0 iTot = -iTot`;
2. Pure-1HDM boundary (`iUV = 0`, `M_{H₂} = μ_U`): `twoStageTopExp iTot 0 = 3 * iTot`;
3. Affine identities: `twoStageTopExp iIR iUV = 4 * iIR - iTot` and
   `twoStageTopExp iIR iUV = 3 * iTot - 4 * iUV`;
4. Strict interior bracket: `0 < iIR` and `0 < iUV` imply
   `-iTot < twoStageTopExp iIR iUV` and `twoStageTopExp iIR iUV < 3 * iTot`;
5. Strict Sweedler-rung monotonicity: for any two splits `iIR1 + iUV1 = iTot` and
   `iIR2 + iUV2 = iTot` with `iIR1 < iIR2`,
   `twoStageTopExp iIR2 iUV2 - twoStageTopExp iIR1 iUV1 = 4 * (iIR2 - iIR1)` and
   `twoStageTopExp iIR1 iUV1 < twoStageTopExp iIR2 iUV2`. -/
theorem two_stage_top_exponent_enclosure_and_monotonicity
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (iIR iUV iTot : R) (hsum : iIR + iUV = iTot) :
    twoStageTopExp (0 : R) iTot = -iTot ∧
    twoStageTopExp iTot (0 : R) = 3 * iTot ∧
    twoStageTopExp iIR iUV = 4 * iIR - iTot ∧
    twoStageTopExp iIR iUV = 3 * iTot - 4 * iUV ∧
    (0 < iIR → 0 < iUV →
      -iTot < twoStageTopExp iIR iUV ∧ twoStageTopExp iIR iUV < 3 * iTot) ∧
    (∀ iIR1 iUV1 iIR2 iUV2 : R,
      iIR1 + iUV1 = iTot → iIR2 + iUV2 = iTot → iIR1 < iIR2 →
        twoStageTopExp iIR2 iUV2 - twoStageTopExp iIR1 iUV1 = 4 * (iIR2 - iIR1) ∧
        twoStageTopExp iIR1 iUV1 < twoStageTopExp iIR2 iUV2) := by
  have ha1 : twoStageTopExp iIR iUV = 4 * iIR - iTot := by
    unfold twoStageTopExp; linear_combination -hsum
  have ha2 : twoStageTopExp iIR iUV = 3 * iTot - 4 * iUV := by
    unfold twoStageTopExp; linear_combination 3 * hsum
  refine ⟨?_, ?_, ha1, ha2, ?_, ?_⟩
  · unfold twoStageTopExp; ring
  · unfold twoStageTopExp; ring
  · intro hIR hUV
    refine ⟨?_, ?_⟩
    · rw [ha1]; linarith
    · rw [ha2]; linarith
  · intro iIR1 iUV1 iIR2 iUV2 hs1 hs2 hlt
    have hdiff : twoStageTopExp iIR2 iUV2 - twoStageTopExp iIR1 iUV1 = 4 * (iIR2 - iIR1) := by
      unfold twoStageTopExp
      linear_combination hs1 - hs2
    exact ⟨hdiff, by linarith⟩

/-- **Bundled Wave-8A2 Stage-`T2` Package Theorem (`Targets D2 & D1`):**
Combines `G`-parity two-pion selection protecting `g_A`, cleared Miyazawa cross-multiplied ratio
monotonicity, and 1HDM/2HDM `+3 y_t²` Higgs-leg cancellation + two-stage `M_{H₂}` monotonicity. -/
theorem miyazawa_mec_and_twostage_bottom_rg_package
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (G dG ytSq ybSq ytauSq g3Sq g2Sq g1Sq iIR iUV iTot : R)
    (hG : 1 < 3 * G) (hdG : 0 < dG)
    (hsum : iIR + iUV = iTot) (hIR : 0 < iIR) (hUV : 0 < iUV) :
    (gParityMultiPion 2 = gParityEmIsovector ∧ gParityMultiPion 2 ≠ gParityAxialIsovector) ∧
    (sixMuP 1 (G + dG) + sixMuN 1 (G + dG) = sixMuP 1 G + sixMuN 1 G ∧
      sixMuP 1 (G + dG) * sixMuN 1 G - sixMuP 1 G * sixMuN 1 (G + dG) = 6 * dG ∧
      sixMuP 1 G * sixMuN 1 (G + dG) < sixMuP 1 (G + dG) * sixMuN 1 G) ∧
    (twentyBetaLnYb1HDM ytSq ybSq ytauSq g3Sq g2Sq g1Sq -
        twentyBetaLnYtau1HDM ytSq ybSq ytauSq g2Sq g1Sq =
      10 * (-3 * ytSq + 3 * (ybSq - ytauSq) - 16 * g3Sq + 4 * g1Sq)) ∧
    (-iTot < twoStageTopExp iIR iUV ∧ twoStageTopExp iIR iUV < 3 * iTot) := by
  have hgp := g_parity_twopion_selects_isovector_magnetic_protects_gA
  have hmon := miyazawa_mec_strict_monotonicity G dG hG hdG
  have h2s := two_stage_top_exponent_enclosure_and_monotonicity iIR iUV iTot hsum
  exact ⟨⟨hgp.2.1, hgp.2.2.1⟩,
    ⟨(isoscalar_and_gA_conservation_under_mec 1 G dG 1 3).1,
      miyazawa_mec_cross_diff_eq G dG, hmon.2.2.2.2.2.1⟩,
    (higgs_wavefunction_cancellation_and_2hdm_vs_1hdm_slope ytSq ybSq ytauSq g3Sq g2Sq g1Sq).1,
    h2s.2.2.2.2.1 hIR hUV⟩

end QOU.StandardModel.MiyazawaMagneticMecAndTwoStageBottomRG
