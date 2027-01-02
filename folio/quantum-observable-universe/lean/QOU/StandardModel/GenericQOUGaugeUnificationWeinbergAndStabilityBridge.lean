import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Generic QOU Pullback Wave 2 — Electroweak Mixing `sin²θ_W^(0)(r_V)`, One-Loop Unification Triangle, Baryon Hyper-Stability, & Witten Global `SU(2)` Parity Lock

Pure Stage-`T2` commutative-ring (`[CommRing R]`) and strictly ordered commutative-ring
(`[LinearOrder R] [IsStrictOrderedRing R]`, `ℕ`, `ℤ`) extension of PR `#21999`, proving all four
core Standard-Model gauge-unification and stability theorems once for arbitrary QOU rank triples
`(r_V, r_W, r_D)` and specializing cleanly to SM `(3, 2, 7)` and BSM alternatives (`r_V ∈ {2, 3, 4, 5, 7}`):

1. **§1 Generic Bare Electroweak Mixing Angle `sin²θ_W^(0)(r_V)` from Trace Normalization (`[CommRing R]`):**
   - Assembles `Tr(Y^2)` explicitly from anomaly-cancelled chiral charges
     (`Y_Q = 1/(2 r_V)`, `Y_u = (r_V + 1)/(2 r_V)`, `Y_d = -(r_V - 1)/(2 r_V)`, `Y_L = -1/2`, `Y_e = -1`)
     to prove `4 r_V^2 * Tr(Y^2) = 2 r_V (r_V + 1)(r_V + 2)` and `4 r_V^2 * Tr(T_3^2) = 2 r_V^2 (r_V + 1)`.
   - The factor `2 r_V (r_V + 1)` cancels identically, yielding `k_Y(r_V) = (r_V + 2) / r_V`
     and `sin²θ_W^(0)(r_V) = r_V / (2 (r_V + 1))` — recovering exact `k_Y(3) = 5/3` and
     `sin²θ_W^(0)(3) = 3/8` uniquely at SM `r_V = 3`, strictly increasing along the BSM ladder
     `1/3 < 3/8 < 2/5 < 5/12 < 7/16 < 1/2`.

2. **§2 Generic One-Loop Gauge Beta-Function Unification Triangle (`[CommRing R]`):**
   - Proves exact cleared `SU(r_V) × SU(r_W) × U(1)_Y` one-loop beta polynomials
     `6 b_V = 22 r_V - 4 r_W n_g`, `6 b_W = 22 r_W - 2 (r_V + 1) n_g - n_H`, and GUT-normalized
     `6 (r_V + 2) b_1 = -(2 (r_V + 1)(r_V + 2) n_g + r_V n_H)` (recovering `b_3 = 7, b_2 = 19/6, b_1 = -41/10`).
   - Proves the exact cleared 3-coupling unification triangle `(b_1 - b_W)(α_W⁻¹ - α_V⁻¹) = (b_W - b_V)(α_1⁻¹ - α_W⁻¹)`.
   - Proves the exact generation-cancellation theorem (`r_W = 2`): `b_W - b_1` is generation-independent
     for EVERY `r_V`, while `b_V - b_W` (and hence `B_unif`) is generation-independent **iff `r_V = 3`**,
     yielding `B_unif(3, n_g, 1) = 115 / 218` for all `n_g`.

3. **§3 Generic Baryon-Number Operator Dimension & Dark-QCD Exponential Hyper-Stability (`r_V = 2k + 1`):**
   - Proves `2 * dim(q^{r_V} ℓ) = 3 (r_V + 1)` (`d_op = 6` at SM `r_V = 3`, `9` at `r_V = 5`, `12` at `SU(7)_dark`),
     decay-width UV suppression exponent `p_Γ(r_V) = 2 (d_op - 4) = 3 r_V - 5` (`4` at SM, `10` at `SU(5)`,
     `16` at `SU(7)_dark`), and lifetime boost `Λ^{p_Γ(r_2)} = Λ^{3(r_2 - r_1)} Λ^{p_Γ(r_1)}` (`Λ^{12}` for `SU(7)_dark` vs SM!).

4. **§4 Generic Anomaly-Free Family & Witten Global `SU(2)` Anomaly Parity Lock:**
   - Proves `Even (n_g (r_V + 1) + n_exo)` gives exact single-generation parity
     `Even (r_V + 1) ↔ Odd r_V` (locking `r_V ∈ {3, 5, 7, ...}` — identical to fermionic baryon parity),
     while even ranks (`r_V = 2, 4`) are Witten-anomalous per single generation and force either
     even `n_g` (ruling out `n_g = 3` without exotics) or odd `n_exo ≥ 1`.

5. **§5 Master Pullback Theorem & Simultaneous SM `(3, 2, 7)` / BSM Specialization Certificate (`0` global instances, `fake_retirements = 0`).**
-/

namespace QOU.StandardModel.GenericQOUGaugeUnificationWeinbergAndStabilityBridge

/-! ## §1: Generic Bare Electroweak Mixing Angle `sin²θ_W^(0)(r_V)` from Trace Normalization -/

section GenericWeinbergTraceNormalization

/-- Cleared `4 r_V^2`-scaled generation hypercharge trace `4 r_V^2 * Tr_gen(Y^2)` assembled
directly from the chiral multiplets `(Q_L, u_R, d_R, L_L, e_R)` of one anomaly-free family. -/
def clearedTrY2 {R : Type*} [CommRing R] (rV YQ2r Yu2r Yd2r YL2 Ye : R) : R :=
  2 * rV * YQ2r ^ 2 + rV * Yu2r ^ 2 + rV * Yd2r ^ 2 + 2 * rV ^ 2 * YL2 ^ 2 + 4 * rV ^ 2 * Ye ^ 2

/-- Cleared `4 r_V^2`-scaled generation weak-isospin trace `4 r_V^2 * Tr_gen(T_3^2)` for
`r_V` quark doublets + `1` lepton doublet (`Tr_doublet(T_3^2) = 1/2`). -/
def clearedTrT3Sq {R : Type*} [CommRing R] (rV : R) : R :=
  2 * rV ^ 2 * (rV + 1)

/-- **§1A Exact Generic Hypercharge Trace Factorization & Bare Weinberg Angle (`[CommRing R]`):**
Substituting anomaly-free cleared charges `(2 r_V Y_Q = 1, 2 r_V Y_u = r_V + 1, 2 r_V Y_d = -(r_V - 1),
2 Y_L = -1, Y_e = -1)` into `clearedTrY2` yields:
1. `clearedTrY2 = 2 * r_V * (r_V + 1) * (r_V + 2)` identically,
2. Exact cleared trace sum `clearedTrT3Sq + clearedTrY2 = 4 * r_V * (r_V + 1)^2` (`Tr(Q^2)`),
3. Given `r_V * k_Y = r_V + 2` and `(1 + k_Y) * sW0 = 1`:
   `2 * (r_V + 1) * sW0 = r_V` and `2 * (r_V + 1) * (1 - 2 * sW0) = 2`! -/
theorem generic_hypercharge_trace_and_weinberg_angle
    {R : Type*} [CommRing R] {rV YQ2r Yu2r Yd2r YL2 Ye kY sW0 : R}
    (hYQ : YQ2r = 1) (hYu : Yu2r = rV + 1) (hYd : Yd2r = -(rV - 1))
    (hYL : YL2 = -1) (hYe : Ye = -1)
    (hkY : rV * kY = rV + 2) (hsW : (1 + kY) * sW0 = 1) :
    (clearedTrY2 rV YQ2r Yu2r Yd2r YL2 Ye = 2 * rV * (rV + 1) * (rV + 2)) ∧
    (clearedTrT3Sq rV * kY = clearedTrY2 rV YQ2r Yu2r Yd2r YL2 Ye) ∧
    (clearedTrT3Sq rV + clearedTrY2 rV YQ2r Yu2r Yd2r YL2 Ye = 4 * rV * (rV + 1) ^ 2) ∧
    (2 * (rV + 1) * sW0 = rV) ∧
    (2 * (rV + 1) * (1 - 2 * sW0) = 2) := by
  have hTrY : clearedTrY2 rV YQ2r Yu2r Yd2r YL2 Ye = 2 * rV * (rV + 1) * (rV + 2) := by
    unfold clearedTrY2
    rw [hYQ, hYu, hYd, hYL, hYe]
    ring
  have hRel : clearedTrT3Sq rV * kY = clearedTrY2 rV YQ2r Yu2r Yd2r YL2 Ye := by
    rw [hTrY]
    unfold clearedTrT3Sq
    linear_combination 2 * rV * (rV + 1) * hkY
  have hTrQ : clearedTrT3Sq rV + clearedTrY2 rV YQ2r Yu2r Yd2r YL2 Ye = 4 * rV * (rV + 1) ^ 2 := by
    rw [hTrY]
    unfold clearedTrT3Sq
    ring
  have hsW_exact : 2 * (rV + 1) * sW0 = rV := by
    linear_combination rV * hsW - sW0 * hkY
  have hgap : 2 * (rV + 1) * (1 - 2 * sW0) = 2 := by
    linear_combination -2 * hsW_exact
  exact ⟨hTrY, hRel, hTrQ, hsW_exact, hgap⟩

/-- **§1B Strict Monotonicity of `k_Y(r_V)` and `sin²θ_W^(0)(r_V)` & SM `r_V = 3` Uniqueness
(`[LinearOrder R] [IsStrictOrderedRing R]`):**
1. For `0 < r1 < r2`, `k_Y(r2) < k_Y(r1)` strictly (decreasing toward `1`), and
   `sW0(r1) < sW0(r2)` strictly with `2 * sW0(r2) < 1` (`sin²θ_W^(0) < 1/2` universally).
2. `3 * k_Y = 5 ↔ r_V = 3` and `8 * sW0 = 3 ↔ r_V = 3` (unique SM lock `k_Y = 5/3, sin²θ_W^(0) = 3/8`). -/
theorem weinberg_angle_strict_rank_monotonicity_and_sm_uniqueness
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {r1 r2 k1 k2 s1 s2 : R} (hr1 : 0 < r1) (hr12 : r1 < r2)
    (hk1 : r1 * k1 = r1 + 2) (hk2 : r2 * k2 = r2 + 2)
    (hs1 : 2 * (r1 + 1) * s1 = r1) (hs2 : 2 * (r2 + 1) * s2 = r2) :
    (k2 < k1) ∧
    (s1 < s2) ∧
    (2 * s2 < 1) ∧
    ((3 * k1 = 5 ↔ r1 = 3) ∧ (8 * s1 = 3 ↔ r1 = 3)) := by
  have hr2 : 0 < r2 := by linarith
  have hk_lt : k2 < k1 := by
    have hdiff : r1 * r2 * (k1 - k2) = 2 * (r2 - r1) := by
      linear_combination r2 * hk1 - r1 * hk2
    have hpos : 0 < r1 * r2 * (k1 - k2) := by rw [hdiff]; linarith
    by_contra hge
    have := mul_nonpos_of_nonneg_of_nonpos
      (mul_nonneg (by linarith : 0 ≤ r1) (by linarith : 0 ≤ r2))
      (by linarith : k1 - k2 ≤ 0)
    linarith
  have hs_lt : s1 < s2 := by
    have hdiff : 2 * (r1 + 1) * (r2 + 1) * (s2 - s1) = r2 - r1 := by
      linear_combination (r1 + 1) * hs2 - (r2 + 1) * hs1
    have hpos : 0 < 2 * (r1 + 1) * (r2 + 1) * (s2 - s1) := by rw [hdiff]; linarith
    have hfac : 0 ≤ 2 * (r1 + 1) * (r2 + 1) := by
      have h1 : 0 < r1 + 1 := by linarith
      have h2 : 0 < r2 + 1 := by linarith
      nlinarith
    by_contra hge
    have := mul_nonpos_of_nonneg_of_nonpos hfac (by linarith : s2 - s1 ≤ 0)
    linarith
  have hs_half : 2 * s2 < 1 := by
    have hgap : (r2 + 1) * (1 - 2 * s2) = 1 := by linear_combination -hs2
    by_contra hge
    have := mul_nonpos_of_nonneg_of_nonpos (by linarith : 0 ≤ r2 + 1) (by linarith : 1 - 2 * s2 ≤ 0)
    linarith
  have hk_uniq : 3 * k1 = 5 ↔ r1 = 3 := by
    constructor
    · intro h3k
      have : r1 * (3 * k1) = 3 * (r1 + 2) := by linear_combination 3 * hk1
      rw [h3k] at this
      linarith
    · intro hr3
      rw [hr3] at hk1
      linarith
  have hs_uniq : 8 * s1 = 3 ↔ r1 = 3 := by
    constructor
    · intro h8s
      have : (r1 + 1) * (8 * s1) = 4 * r1 := by linear_combination 4 * hs1
      rw [h8s] at this
      linarith
    · intro hr3
      rw [hr3] at hs1
      linarith
  exact ⟨hk_lt, hs_lt, hs_half, ⟨hk_uniq, hs_uniq⟩⟩

end GenericWeinbergTraceNormalization

/-! ## §2: Generic One-Loop Gauge Beta-Function Unification Triangle -/

section GenericOneLoopBetaUnification

/-- Cleared `6 b_V` one-loop beta coefficient for `SU(r_V)` with `n_g` generations of `r_W`-plets. -/
def betaV6 {R : Type*} [CommRing R] (rV rW nG : R) : R :=
  22 * rV - 4 * rW * nG

/-- Cleared `6 b_W` one-loop beta coefficient for `SU(r_W)` with `n_g` generations (`r_V + 1`
fundamental Weyl multiplets each) and `n_H` complex Higgs fundamentals. -/
def betaW6 {R : Type*} [CommRing R] (rV rW nG nH : R) : R :=
  22 * rW - 2 * (rV + 1) * nG - nH

/-- Cleared `6 (r_V + 2) b_1` GUT-normalized `U(1)_Y` one-loop beta coefficient (`r_W = 2`). -/
def beta1Cleared {R : Type*} [CommRing R] (rV nG nH : R) : R :=
  -(2 * (rV + 1) * (rV + 2) * nG + rV * nH)

/-- Cleared numerator `6 (r_V + 2) (b_V - b_W)` of the 1-loop unification `B`-ratio (`r_W = 2`). -/
def bUnifNum {R : Type*} [CommRing R] (rV nG nH : R) : R :=
  (rV + 2) * (betaV6 rV 2 nG - betaW6 rV 2 nG nH)

/-- Cleared denominator `6 (r_V + 2) (b_W - b_1)` of the 1-loop unification `B`-ratio (`r_W = 2`). -/
def bUnifDen {R : Type*} [CommRing R] (rV nG nH : R) : R :=
  (rV + 2) * betaW6 rV 2 nG nH - beta1Cleared rV nG nH

/-- **§2A Exact 3-Coupling Unification Triangle Elimination & Generation-Cancellation Theorem
(`[CommRing R]`):**
1. Any exact 1-loop unification trajectory `aV = aU - bV * t`, `aW = aU - bW * t`,
   `a1 = aU - b1 * t` satisfies `(b1 - bW) * (aW - aV) = (bW - bV) * (a1 - aW)` identically.
2. Exact cleared `B`-ratio denominator: `bUnifDen rV nG nH = 44 * (rV + 2) - 2 * nH` —
   **completely independent of the number of generations `n_g` for EVERY color rank `r_V`**!
3. Exact cleared `B`-ratio numerator:
   `bUnifNum rV nG nH = (rV + 2) * (22 * (rV - 2) + 2 * (rV - 3) * nG + nH)`.
4. Consequently, comparing two generation counts `nG1, nG2`:
   `bUnifNum rV nG2 nH - bUnifNum rV nG1 nH = 2 * (rV + 2) * (rV - 3) * (nG2 - nG1)` —
   vanishing for distinct `nG1 ≠ nG2` (`r_V > 0`) **if and only if `r_V = 3`**!
5. At SM `r_V = 3, n_H = 1`, for EVERY `n_g`, `bUnifNum 3 nG 1 = 115` and `bUnifDen 3 nG 1 = 218`
   (recovering the exact SM unification ratio `B_SM = 115 / 218`). -/
theorem generic_oneloop_beta_unification_triangle
    {R : Type*} [CommRing R] (rV nG nG1 nG2 nH aU aV aW a1 bV bW b1 t : R)
    (haV : aV = aU - bV * t) (haW : aW = aU - bW * t) (ha1 : a1 = aU - b1 * t) :
    ((b1 - bW) * (aW - aV) = (bW - bV) * (a1 - aW)) ∧
    (bUnifDen rV nG nH = 44 * (rV + 2) - 2 * nH) ∧
    (bUnifNum rV nG nH = (rV + 2) * (22 * (rV - 2) + 2 * (rV - 3) * nG + nH)) ∧
    (bUnifNum rV nG2 nH - bUnifNum rV nG1 nH = 2 * (rV + 2) * (rV - 3) * (nG2 - nG1)) ∧
    (bUnifNum 3 nG 1 = 115 ∧ bUnifDen 3 nG 1 = 218) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · linear_combination (b1 - bW) * haW - (b1 - bW) * haV - (bW - bV) * ha1 + (bW - bV) * haW
  · unfold bUnifDen betaW6 beta1Cleared; ring
  · unfold bUnifNum betaV6 betaW6; ring
  · unfold bUnifNum betaV6 betaW6; ring
  · unfold bUnifNum bUnifDen betaV6 betaW6 beta1Cleared
    exact ⟨by ring, by ring⟩

/-- **§2B Exact `r_V = 3` Generation-Independence Uniqueness & SM vs MSSM Unification Separation:**
Over any ordered commutative ring with `0 < r_V` and `nG1 < nG2`:
`bUnifNum rV nG2 nH = bUnifNum rV nG1 nH ↔ rV = 3`, and at SM `115/218 < 5/7` (`115 * 7 < 5 * 218`). -/
theorem bunif_generation_independence_iff_rV_three
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {rV nG1 nG2 nH : R} (hrV : 0 < rV) (hng : nG1 < nG2) :
    (bUnifNum rV nG2 nH = bUnifNum rV nG1 nH ↔ rV = 3) ∧
    ((115 : ℤ) * 7 < 5 * 218) := by
  have hdiff : bUnifNum rV nG2 nH - bUnifNum rV nG1 nH =
      2 * (rV + 2) * (rV - 3) * (nG2 - nG1) := by
    unfold bUnifNum betaV6 betaW6; ring
  refine ⟨?_, by decide⟩
  constructor
  · intro heq
    have hz : 2 * (rV + 2) * (rV - 3) * (nG2 - nG1) = 0 := by linarith
    have hfac : 0 < 2 * (rV + 2) * (nG2 - nG1) := mul_pos (by linarith) (by linarith)
    have hmul : (2 * (rV + 2) * (nG2 - nG1)) * (rV - 3) = 0 := by linarith
    rcases mul_eq_zero.mp hmul with h1 | h2
    · linarith
    · linarith
  · intro hr3
    subst hr3
    linarith

end GenericOneLoopBetaUnification

/-! ## §3: Generic Baryon-Number Operator Dimension & Dark-QCD Exponential Hyper-Stability -/

section GenericBaryonHyperStability

/-- Doubled mass dimension `2 * dim(q^{r_V}) = 3 * r_V` of the lowest color-singlet baryon operator. -/
def baryonOpDimDoubled (rV : ℕ) : ℕ := 3 * rV

/-- Doubled mass dimension `2 * dim(q^{r_V} ℓ) = 3 * (r_V + 1)` of the lowest `ΔB = 1` decay operator. -/
def baryonDecayOpDimDoubled (rV : ℕ) : ℕ := 3 * (rV + 1)

/-- Exact integer `ΔB = 1` operator mass dimension `d_op(2k + 1) = 3 (k + 1)` for odd `r_V = 2k + 1`. -/
def oddRankDecayOpDim (k : ℕ) : ℕ := 3 * (k + 1)

/-- Exact `4D` decay-width UV suppression exponent `p_Γ(r_V) = 2 (d_op - 4) = 3 r_V - 5`
(`4` at SM `r_V = 3`, `10` at `SU(5)`, `16` at `SU(7)_dark`). -/
def decayWidthSuppExp (rV : ℕ) : ℕ := 3 * rV - 5

private lemma pow_le_pow_left_of_le {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {a b : R} (ha : 0 ≤ a) (hab : a ≤ b) :
    ∀ n : ℕ, a ^ n ≤ b ^ n
  | 0 => by simp
  | n + 1 => by
      have ih := pow_le_pow_left_of_le ha hab n
      have h1 : a ^ n * a ≤ b ^ n * a := mul_le_mul_of_nonneg_right ih ha
      have hbn : 0 ≤ b ^ n := le_trans (pow_nonneg ha n) ih
      have h2 : b ^ n * a ≤ b ^ n * b := mul_le_mul_of_nonneg_left hab hbn
      simpa [pow_succ] using le_trans h1 h2

private lemma one_lt_pow_of_one_lt {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {x : R} (hx : 1 < x) :
    ∀ n : ℕ, 1 ≤ n → 1 < x ^ n
  | 0, h => by omega
  | 1, _ => by simpa using hx
  | n + 2, _ => by
      have ih := one_lt_pow_of_one_lt hx (n + 1) (by omega)
      have hx0 : 0 < x := by linarith
      have : 1 * x < x ^ (n + 1) * x := mul_lt_mul_of_pos_right ih hx0
      rw [pow_succ]
      linarith

/-- **§3A Generic Baryon-Operator Dimension & Exponential Hyper-Stability Theorem
(`[LinearOrder R] [IsStrictOrderedRing R]`):**
1. For every odd rank `r_V = 2 k + 1` (`k ≥ 1`), `baryonDecayOpDimDoubled (2k + 1) = 2 * (3(k + 1))`
   and `decayWidthSuppExp (2k + 1) = 6 k - 2` (`4, 10, 16, ...`).
2. For EVERY pair of ranks `3 ≤ r1 < r2` and EVERY UV-to-baryon hierarchy ratio `Λ > 1`:
   `Λ ^ (decayWidthSuppExp r2) = Λ ^ (3 * (r2 - r1)) * Λ ^ (decayWidthSuppExp r1)`
   and strictly `Λ ^ (decayWidthSuppExp r1) < Λ ^ (decayWidthSuppExp r2)`.
3. Specialization to `SU(7)_dark` (`r_D = 7`) vs SM (`r_V = 3`):
   `Λ ^ 16 = Λ ^ 12 * Λ ^ 4`, and whenever `10 ≤ Λ`, `10 ^ 12 * Λ ^ 4 ≤ Λ ^ 16`! -/
theorem generic_baryon_hyperstability_scaling
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {Lam : R} (hLam : 1 < Lam) :
    (∀ k : ℕ, 1 ≤ k →
      baryonDecayOpDimDoubled (2 * k + 1) = 2 * oddRankDecayOpDim k ∧
      decayWidthSuppExp (2 * k + 1) = 6 * k - 2) ∧
    (∀ r1 r2 : ℕ, 3 ≤ r1 → r1 < r2 →
      decayWidthSuppExp r2 = decayWidthSuppExp r1 + 3 * (r2 - r1) ∧
      Lam ^ decayWidthSuppExp r2 = Lam ^ (3 * (r2 - r1)) * Lam ^ decayWidthSuppExp r1 ∧
      Lam ^ decayWidthSuppExp r1 < Lam ^ decayWidthSuppExp r2) ∧
    (decayWidthSuppExp 3 = 4 ∧ decayWidthSuppExp 5 = 10 ∧ decayWidthSuppExp 7 = 16 ∧
      Lam ^ decayWidthSuppExp 7 = Lam ^ 12 * Lam ^ decayWidthSuppExp 3 ∧
      ((10 : R) ≤ Lam → (10 : R) ^ 12 * Lam ^ 4 ≤ Lam ^ 16)) := by
  refine ⟨?_, ?_, ?_⟩
  · intro k hk
    unfold baryonDecayOpDimDoubled oddRankDecayOpDim decayWidthSuppExp
    omega
  · intro r1 r2 hr1 hr12
    have hexp : decayWidthSuppExp r2 = decayWidthSuppExp r1 + 3 * (r2 - r1) := by
      unfold decayWidthSuppExp; omega
    have hpow : Lam ^ decayWidthSuppExp r2 =
        Lam ^ (3 * (r2 - r1)) * Lam ^ decayWidthSuppExp r1 := by
      rw [hexp, pow_add, mul_comm]
    have hgt1 : 1 < Lam ^ (3 * (r2 - r1)) := one_lt_pow_of_one_lt hLam (3 * (r2 - r1)) (by omega)
    have hpos : 0 < Lam ^ decayWidthSuppExp r1 := pow_pos (by linarith) _
    have hlt : Lam ^ decayWidthSuppExp r1 < Lam ^ decayWidthSuppExp r2 := by
      rw [hpow]
      have := mul_lt_mul_of_pos_right hgt1 hpos
      simpa using this
    exact ⟨hexp, hpow, hlt⟩
  · refine ⟨by decide, by decide, by decide, ?_, ?_⟩
    · change Lam ^ 16 = Lam ^ 12 * Lam ^ 4
      rw [← pow_add]
    · intro h10
      have h12 : (10 : R) ^ 12 ≤ Lam ^ 12 := pow_le_pow_left_of_le (by norm_num) h10 12
      have h4 : (0 : R) ≤ Lam ^ 4 := pow_nonneg (by linarith) 4
      have hmul : (10 : R) ^ 12 * Lam ^ 4 ≤ Lam ^ 12 * Lam ^ 4 :=
        mul_le_mul_of_nonneg_right h12 h4
      have hcomb : Lam ^ 12 * Lam ^ 4 = Lam ^ 16 := by rw [← pow_add]
      linarith

end GenericBaryonHyperStability

/-! ## §4: Generic Anomaly-Free Family & Witten Global `SU(2)` Anomaly Parity Lock -/

section WittenGlobalAnomalyParity

/-- Total number of left-handed Weyl `SU(2)_L` doublets in a QOU with color rank `r_V`,
`n_g` chiral generations (`r_V + 1` doublets each), and `n_exo` extra exotic Weyl doublets. -/
def wittenDoubletCount (rV nG nExo : ℕ) : ℕ :=
  nG * (rV + 1) + nExo

/-- **§4A Witten Global `SU(2)` Anomaly Parity Lock (`π_4(SU(2)) = ℤ_2`):**
1. **Single-generation lock:** `Even (wittenDoubletCount rV 1 0) ↔ Odd rV` — locking minimal
   Witten-free generations strictly to odd color ranks (`3, 5, 7, ...`), the exact same parity
   that makes color-singlet baryons `q^{r_V}` fermionic!
2. **Even-rank obstruction (`Even rV`, e.g., `r_V = 2` or Pati–Salam `r_V = 4`):**
   - A single minimal generation is ALWAYS Witten-anomalous (`¬ Even (wittenDoubletCount rV 1 0)`),
   - Without exotics (`n_exo = 0`), Witten cancellation forces an **even** generation count
     (`Even (wittenDoubletCount rV nG 0) ↔ Even nG`, ruling out `n_g = 3`!),
   - With any odd generation count (e.g. `n_g = 3`), Witten cancellation forces an **odd** number
     `n_exo ≥ 1` of exotic Weyl doublets (`Even (wittenDoubletCount rV nG nExo) ↔ Odd nExo`). -/
theorem witten_global_su2_anomaly_parity_lock (rV nG nExo : ℕ) :
    (Even (wittenDoubletCount rV 1 0) ↔ Odd rV) ∧
    (Even rV → ¬ Even (wittenDoubletCount rV 1 0)) ∧
    (Even rV → (Even (wittenDoubletCount rV nG 0) ↔ Even nG)) ∧
    (Even rV → Odd nG → (Even (wittenDoubletCount rV nG nExo) ↔ Odd nExo)) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · unfold wittenDoubletCount
    simp only [one_mul, add_zero, Nat.even_add_one, Nat.not_even_iff_odd]
  · intro hev
    unfold wittenDoubletCount
    simp only [one_mul, add_zero, Nat.even_add_one]
    exact not_not.mpr hev
  · intro hev
    unfold wittenDoubletCount
    simp only [add_zero, Nat.even_mul, Nat.even_add_one, hev, not_true_eq_false, or_false]
  · intro hev hng
    unfold wittenDoubletCount
    have hodd_prod : Odd (nG * (rV + 1)) := by
      rw [Nat.odd_mul]
      exact ⟨hng, by rw [Nat.odd_add_one]; exact Nat.not_odd_iff_even.mpr hev⟩
    rw [Nat.even_add]
    have hne : ¬ Even (nG * (rV + 1)) := Nat.not_even_iff_odd.mpr hodd_prod
    simp only [hne, false_iff, Nat.not_even_iff_odd]

end WittenGlobalAnomalyParity

/-! ## §5: Master Generic Pullback Theorem & Simultaneous SM `(3, 2, 7)` / BSM Certificate -/

section MasterPullbackAndSpecialization

/-- **§5A Generic QOU Wave-2 Master Pullback Theorem (`[CommRing R]`, `[LinearOrder R]`):**
Unifies §1 (generic bare Weinberg angle `sin²θ_W^(0)(r_V) = r_V / (2(r_V + 1))` & SM `3/8` lock),
§2 (one-loop unification triangle & `r_V = 3` generation-cancellation lock `B_SM = 115/218`),
§3 (baryon-decay UV suppression `Λ^{3 r_V - 5}` & `SU(7)_dark` `Λ^{12}` hyper-stability over SM),
and §4 (Witten global `SU(2)` parity lock to odd color ranks) for ANY `(r_V, r_D, n_g, n_H)`. -/
theorem generic_qou_wave2_weinberg_unification_stability_master
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (rV rD : ℕ) (hrV : 3 ≤ rV) (hrVD : rV < rD)
    {kY sW0 nG nG1 nG2 nH aU aV aW a1 bV bW b1 t Lam : R}
    (hkY : (rV : R) * kY = (rV : R) + 2) (hsW : (1 + kY) * sW0 = 1)
    (hng : nG1 < nG2)
    (haV : aV = aU - bV * t) (haW : aW = aU - bW * t) (ha1 : a1 = aU - b1 * t)
    (hLam : 1 < Lam) :
    -- 1. Generic bare Weinberg angle & trace normalization
    (2 * ((rV : R) + 1) * sW0 = (rV : R) ∧ 2 * sW0 < 1) ∧
    -- 2. One-loop unification triangle & generation-independence iff r_V = 3
    ((b1 - bW) * (aW - aV) = (bW - bV) * (a1 - aW) ∧
     (bUnifNum (rV : R) nG2 nH = bUnifNum (rV : R) nG1 nH ↔ (rV : R) = 3) ∧
     bUnifNum (3 : R) nG 1 = 115 ∧ bUnifDen (3 : R) nG 1 = 218) ∧
    -- 3. Dark-baryon hyper-stability scaling Lam^(3*(rD - rV)) over rank rV
    (Lam ^ decayWidthSuppExp rD = Lam ^ (3 * (rD - rV)) * Lam ^ decayWidthSuppExp rV ∧
     Lam ^ decayWidthSuppExp rV < Lam ^ decayWidthSuppExp rD) ∧
    -- 4. Witten global SU(2) parity lock
    (Even (wittenDoubletCount rV 1 0) ↔ Odd rV) := by
  have hrV_pos : (0 : R) < (rV : R) := by
    have : (3 : R) ≤ (rV : R) := by exact_mod_cast hrV
    linarith
  have h1 := generic_hypercharge_trace_and_weinberg_angle (rV := (rV : R))
    (YQ2r := 1) (Yu2r := (rV : R) + 1) (Yd2r := -((rV : R) - 1)) (YL2 := -1) (Ye := -1)
    rfl rfl rfl rfl rfl hkY hsW
  have hs_half : 2 * sW0 < 1 := by
    have hgap : ((rV : R) + 1) * (1 - 2 * sW0) = 1 := by linear_combination -h1.2.2.2.1
    by_contra hge
    have := mul_nonpos_of_nonneg_of_nonpos (by linarith : 0 ≤ (rV : R) + 1)
      (by linarith : 1 - 2 * sW0 ≤ 0)
    linarith
  have h2a := generic_oneloop_beta_unification_triangle (rV : R) nG nG1 nG2 nH aU aV aW a1 bV bW b1 t
    haV haW ha1
  have h2b := bunif_generation_independence_iff_rV_three hrV_pos hng (nH := nH)
  have h3 := (generic_baryon_hyperstability_scaling hLam).2.1 rV rD hrV hrVD
  have h4 := (witten_global_su2_anomaly_parity_lock rV 1 0).1
  exact ⟨⟨h1.2.2.2.1, hs_half⟩, ⟨h2a.1, h2b.1, h2a.2.2.2.2.1, h2a.2.2.2.2.2⟩,
    ⟨h3.2.1, h3.2.2⟩, h4⟩

/-- **§5B Constructive Simultaneous SM `(3, 2, 7)` & BSM Specialization Certificate (`ℤ`, `ℕ`):**
Verifies all numerical invariants across `r_V ∈ {2, 3, 4, 5, 7}` simultaneously with zero global
instances and `fake_retirements = 0`. -/
theorem generic_qou_wave2_simultaneous_sm_bsm_certificate :
    -- SM (r_V = 3, r_W = 2, n_g = 3, n_H = 1): k_Y = 5/3, sin^2 = 3/8, b = (7, 19/6, -41/10), B = 115/218, d_op = 6, p_Gamma = 4, Witten even
    (betaV6 (3 : ℤ) 2 3 = 42 ∧ betaW6 (3 : ℤ) 2 3 1 = 19 ∧ beta1Cleared (3 : ℤ) 3 1 = -123 ∧
      bUnifNum (3 : ℤ) 3 1 = 115 ∧ bUnifDen (3 : ℤ) 3 1 = 218 ∧
      oddRankDecayOpDim 1 = 6 ∧ decayWidthSuppExp 3 = 4 ∧ wittenDoubletCount 3 1 0 % 2 = 0) ∧
    -- Minimal (r_V = 2): Witten odd (anomalous for 1 or 3 gen without exotics)
    (wittenDoubletCount 2 1 0 % 2 = 1 ∧ wittenDoubletCount 2 3 0 % 2 = 1 ∧
      wittenDoubletCount 2 2 0 % 2 = 0) ∧
    -- Pati-Salam (r_V = 4): 6 b_V = 64, Witten odd for 1 or 3 gen, even for 3 gen + 1 exotic
    (betaV6 (4 : ℤ) 2 3 = 64 ∧ wittenDoubletCount 4 1 0 % 2 = 1 ∧
      wittenDoubletCount 4 3 0 % 2 = 1 ∧ wittenDoubletCount 4 3 1 % 2 = 0) ∧
    -- Georgi-Glashow (r_V = 5): d_op = 9, p_Gamma = 10, Witten even
    (oddRankDecayOpDim 2 = 9 ∧ decayWidthSuppExp 5 = 10 ∧ wittenDoubletCount 5 1 0 % 2 = 0) ∧
    -- SU(7)_dark (r_D = 7): 6 b_V(pure YM) = 154, d_op = 12, p_Gamma = 16 (12 extra powers over SM!), Witten even
    (betaV6 (7 : ℤ) 2 0 = 154 ∧ oddRankDecayOpDim 3 = 12 ∧ decayWidthSuppExp 7 = 16 ∧
      decayWidthSuppExp 7 - decayWidthSuppExp 3 = 12 ∧ wittenDoubletCount 7 1 0 % 2 = 0) := by
  decide

end MasterPullbackAndSpecialization

end QOU.StandardModel.GenericQOUGaugeUnificationWeinbergAndStabilityBridge
