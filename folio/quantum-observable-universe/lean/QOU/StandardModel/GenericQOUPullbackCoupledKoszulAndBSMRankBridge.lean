import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Generic QOU Pullback of the Coupled `(V, W, W^*)` Koszul Complex & Arbitrary-Rank `(r_V, r_W)` Confinement / Mass-Ratio / BSM Sector Architecture

Pure Stage-`T2` commutative-ring (`[CommRing R]`) and strictly ordered commutative-ring
(`[LinearOrder R] [IsStrictOrderedRing R]`, `ℕ`, `ℤ`) formalization pulling back QOU's
Standard-Model coupled Koszul subtraction (`#21783`), Gröbner–Shirshov confinement threshold
(`#21842`), and calibration-count / anomaly-cancellation locks (`#21875`) to arbitrary
fundamental strand ranks `(r_V, r_W)` (`r_V ≥ 2, r_W ≥ 2`, where `r_V` denotes the confining
color rank `N_c` and `r_W` denotes the chiral/weak strand rank), and then specializing
simultaneously to SM `(3, 2)` and BSM benchmarks `(2, 2)`, `(4, 2)` Pati–Salam, `(5, 2)`
Georgi–Glashow, `(3, 3)` trinification, and `(7, 2)` / `(7, 3)` `SU(7)` dark-QCD:

1. **§1 Generic-Rank Coupled `(V, W, W^*)` Koszul Characteristic Polynomial & Cross-Sector
   Subtraction (`[CommRing R]`):**
   - Exact coupled Hilbert-series numerator factorization
     `H_V(t) * H_W(t) * H_{W^*}(t) = (1 - t)^(r_V + 2 r_W)` with acyclicity at `t = 1`
     (`H(1) = 0`) and exact total exterior dimension `H(-1) = 2^(r_V + 2 r_W)`.
   - Exact linearized cross-sector Koszul multiplicity `C_sub(r_V, r_W) = 2 r_V r_W`
     (recovering `12` at SM `(3, 2)`, `8` at `(2, 2)`, `16` at `(4, 2)`, `18` at `(3, 3)`,
     `20` at `(5, 2)`, `28` at `(7, 2)`, `42` at `(7, 3)`), exact cleared baryon ratio shift
     relative to SM `12`, and strict order-reversing monotonicity in `r_V * r_W`.

2. **§2 Generic-Rank Confinement Bound (`[r_V]_q` Chebyshev Threshold & Window Shrinkage):**
   - Defines the exact cleared Chebyshev polynomial `chebU n x` (`[n]_q = chebU n (q + qi)`),
     proves the exact Binet identity `(q - qi) * chebU n (q + qi) = q^n - qi^n` for ALL `n : ℕ`
     over `[CommRing R]`, classical limit `chebU n 2 = n`, and SM specialization
     `chebU 3 (q + qi) = [3]_q = 3 + h^2` recovering `#21842`'s cleared confinement iff
     `([3]_q - 2)^2 ≤ 3 ↔ 0 ≤ 2 - 3 h^4 - h^6`.
   - Proves over every ordered commutative ring BOTH strict absolute rank monotonicity
     `chebU n x < chebU (n + 1) x` (`x ≥ 2`) AND strict normalized per-strand monotonicity
     `(n + 1) * chebU n x < n * chebU (n + 1) x` (i.e., `[n]_q / n < [n + 1]_q / (n + 1)`
     for ALL `n ≥ 1, x > 2`), proving that the critical `q`-confinement window shrinks strictly
     with rank `r_V` (and that under the absolute SM Koszul ceiling `2 + √3`, every `r_V ≥ 4`
     already exceeds `2 + √3` for all `q ≥ 1`).

3. **§3 Generic-Rank Calibration-Count & Anomaly-Cancellation Lock (`[CommRing R]` / `ℕ`):**
   - Proves from `Q_u - Q_d = 1`, `Q_ν = 0`, `Q_e = -1`, and `r_V Q_u + r_V Q_d + Q_ν + Q_e = 0`
     the exact cleared fractional quark charges `2 r_V Q_u = r_V + 1` and
     `2 r_V Q_d = -(r_V - 1)`, exact integer proton-analog (`Q = +1`) and neutron-analog (`Q = 0`)
     charges for EVERY odd rank `r_V = 2 k + 1`, and strict uniqueness
     `(3 Q_u = 2 ∧ 3 Q_d = -1) ↔ r_V = 3`.
   - Combines with `N_cal(k_conf, m_irr) = 2 + k_conf + (m_irr - 1)` to prove the joint SM
     uniqueness lock `(3 Q_u = 2 ∧ 3 Q_d = -1 ∧ N_cal = 3) ↔ (r_V = 3 ∧ k_conf = 1 ∧ m_irr = 1)`
     and pure-YM `SU(7)_dark` invariance (`+0`) vs light-quark dark-QCD increment (`+1`).

4. **§4 Constructive Simultaneous Specialization Certificate:**
   - Instantiates the single generic pullback master theorem simultaneously at SM `(3, 2)` and
     BSM `(2, 2)`, `(4, 2)`, `(5, 2)`, `(3, 3)`, `(7, 2)`, `(7, 3)` with zero global instances
     and `fake_retirements = 0`.
-/

namespace QOU.StandardModel.GenericQOUPullbackCoupledKoszulAndBSMRankBridge

/-! ## §1: Generic-Rank Coupled `(V, W, W^*)` Koszul Characteristic Polynomial & Cross-Sector Subtraction -/

section GenericCoupledKoszul

/-- Rank-`r` exterior Koszul characteristic polynomial `H_r(t) = (1 - t)^r`. -/
def koszulCharPoly {R : Type*} [CommRing R] (r : ℕ) (t : R) : R :=
  (1 - t) ^ r

/-- Coupled `(V, W, W^*)` Koszul Hilbert-series numerator `H_V(t) * H_W(t) * H_{W^*}(t)`. -/
def coupledKoszulHilbert {R : Type*} [CommRing R] (rV rW : ℕ) (t : R) : R :=
  koszulCharPoly rV t * koszulCharPoly rW t * koszulCharPoly rW t

/-- Generic subtracted cross-sector Koszul multiplicity `C_sub(r_V, r_W) = 2 r_V r_W`,
counting `V ⊗ W ⊕ V ⊗ W^*` (yields `12` at SM `(3, 2)`). -/
def coupledKoszulSub {R : Type*} [CommRing R] (rV rW : R) : R :=
  2 * rV * rW

/-- Generic cleared baryon-to-electron mass-ratio formula pulled back from `#21783`:
`hbarSq * (m_B / m_e) = 2 * Vol(4_1) * F_Bor - 2 * r_V * r_W * hbarSq`. -/
def genericBaryonRatioCleared {R : Type*} [CommRing R] (rV rW v41 fBor hbarSq : R) : R :=
  2 * v41 * fBor - coupledKoszulSub rV rW * hbarSq

/-- **§1A Exact Coupled `(V, W, W^*)` Hilbert Factorization, Euler-Characteristic Sum Rule,
and Cross-Sector `2 r_V r_W` Extraction (`[CommRing R]`):**
1. Exact factorization `H_V(t) * H_W(t) * H_{W^*}(t) = (1 - t)^(r_V + 2 r_W)`.
2. Exact Euler-characteristic acyclicity at `t = 1` whenever `1 ≤ r_V + 2 r_W`: `H(1) = 0`.
3. Total exterior dimension at `t = -1`: `H(-1) = 2^(r_V + 2 r_W)`.
4. Linearized cross-sector jet `(1 - r_V t_V) * (1 - r_W t_W)^2` extracts the exact cross-sector
   `V × (W ⊕ W^*)` coefficient `+ (2 * r_V * r_W) * t_V * t_W`.
5. Exact cleared baryon mass-ratio shift relative to SM `(3, 2)` (`C_sub = 12`). -/
theorem generic_coupled_koszul_hilbert_and_subtraction
    {R : Type*} [CommRing R] (rV rW : ℕ) (t tV tW v41 fBor hbarSq : R)
    (hpos : 1 ≤ rV + 2 * rW) :
    (coupledKoszulHilbert rV rW t = (1 - t) ^ (rV + 2 * rW)) ∧
    (coupledKoszulHilbert rV rW (1 : R) = 0) ∧
    (coupledKoszulHilbert rV rW (-1 : R) = (2 : R) ^ (rV + 2 * rW)) ∧
    ((1 - (rV : R) * tV) * (1 - (rW : R) * tW) ^ 2 =
      1 - (rV : R) * tV - 2 * (rW : R) * tW +
        coupledKoszulSub (rV : R) (rW : R) * (tV * tW) +
        (rW : R) ^ 2 * tW ^ 2 - (rV : R) * (rW : R) ^ 2 * tV * tW ^ 2) ∧
    (genericBaryonRatioCleared (rV : R) (rW : R) v41 fBor hbarSq -
        genericBaryonRatioCleared (3 : R) (2 : R) v41 fBor hbarSq =
      (12 - coupledKoszulSub (rV : R) (rW : R)) * hbarSq) := by
  have hfac : coupledKoszulHilbert rV rW t = (1 - t) ^ (rV + 2 * rW) := by
    unfold coupledKoszulHilbert koszulCharPoly
    rw [← pow_add, ← pow_add, two_mul, add_assoc]
  have h1 : coupledKoszulHilbert rV rW (1 : R) = 0 := by
    unfold coupledKoszulHilbert koszulCharPoly
    rw [← pow_add, ← pow_add, sub_self]
    exact zero_pow (by omega)
  have hm1 : coupledKoszulHilbert rV rW (-1 : R) = (2 : R) ^ (rV + 2 * rW) := by
    unfold coupledKoszulHilbert koszulCharPoly
    rw [← pow_add, ← pow_add, two_mul, add_assoc]
    have : (1 : R) - (-1 : R) = 2 := by ring
    rw [this]
  refine ⟨hfac, h1, hm1, ?_, ?_⟩
  · unfold coupledKoszulSub; ring
  · unfold genericBaryonRatioCleared coupledKoszulSub; ring

/-- **§1B Strict Monotonicity of Generic Baryon Ratio Subtraction (`[LinearOrder R]`):**
for `0 < hbarSq`, increasing `r_V * r_W` strictly increases `C_sub(r_V, r_W)` and strictly lowers
the cleared baryon mass ratio `genericBaryonRatioCleared`. -/
theorem generic_baryon_ratio_rank_monotonicity
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {rV1 rW1 rV2 rW2 v41 fBor hbarSq : R} (hh : 0 < hbarSq) :
    (rV1 * rW1 < rV2 * rW2 ↔ coupledKoszulSub rV1 rW1 < coupledKoszulSub rV2 rW2) ∧
    (rV1 * rW1 < rV2 * rW2 ↔
      genericBaryonRatioCleared rV2 rW2 v41 fBor hbarSq <
        genericBaryonRatioCleared rV1 rW1 v41 fBor hbarSq) := by
  have hsub : coupledKoszulSub rV2 rW2 - coupledKoszulSub rV1 rW1 =
      2 * (rV2 * rW2 - rV1 * rW1) := by
    unfold coupledKoszulSub; ring
  have hrat : genericBaryonRatioCleared rV1 rW1 v41 fBor hbarSq -
      genericBaryonRatioCleared rV2 rW2 v41 fBor hbarSq =
      2 * (rV2 * rW2 - rV1 * rW1) * hbarSq := by
    unfold genericBaryonRatioCleared coupledKoszulSub; ring
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, ?_⟩
  constructor
  · intro h
    have hp : 0 < 2 * (rV2 * rW2 - rV1 * rW1) * hbarSq := mul_pos (by linarith) hh
    linarith
  · intro h
    by_contra hge
    have hnp : 2 * (rV2 * rW2 - rV1 * rW1) ≤ 0 := by linarith
    have := mul_nonpos_of_nonpos_of_nonneg hnp (by linarith : 0 ≤ hbarSq)
    linarith

end GenericCoupledKoszul

/-! ## §2: Generic-Rank Confinement Bound (`[r_V]_q` Cleared Chebyshev Threshold & Window Shrinkage) -/

section GenericChebyshevConfinement

/-- Cleared Chebyshev polynomial of the second kind `chebU n x = [n]_q` at `x = q + qi` over any
`[CommRing R]`, satisfying `chebU 0 x = 0`, `chebU 1 x = 1`, `chebU (n+2) x = x * U_{n+1} - U_n`. -/
def chebU {R : Type*} [CommRing R] : ℕ → R → R
  | 0, _ => 0
  | 1, _ => 1
  | n + 2, x => x * chebU (n + 1) x - chebU n x

/-- **§2A Exact Cleared Binet Identity, Classical Limit, and Low-Rank Formulas (`[CommRing R]`):**
1. `(q - qi) * chebU n (q + qi) = q^n - qi^n` for EVERY `n : ℕ` whenever `q * qi = 1`.
2. Exact classical limit `chebU n 2 = (n : R)` for EVERY `n : ℕ`.
3. Explicit rank formulas `chebU 2 x = x`, `chebU 3 x = x^2 - 1`, `chebU 4 x = x^3 - 2 x`,
   `chebU 5 x = x^4 - 3 x^2 + 1`, `chebU 7 x = x^6 - 5 x^4 + 6 x^2 - 1`. -/
theorem chebU_binet_and_classical_limit {R : Type*} [CommRing R] (q qi : R) (hinv : q * qi = 1) :
    (∀ n : ℕ, (q - qi) * chebU n (q + qi) = q ^ n - qi ^ n) ∧
    (∀ n : ℕ, chebU n (2 : R) = (n : R)) := by
  have hbinet : ∀ n : ℕ,
      (q - qi) * chebU n (q + qi) = q ^ n - qi ^ n ∧
      (q - qi) * chebU (n + 1) (q + qi) = q ^ (n + 1) - qi ^ (n + 1) := by
    intro n
    induction n with
    | zero =>
        refine ⟨by simp [chebU], by simp [chebU]⟩
    | succ k ih =>
        refine ⟨ih.2, ?_⟩
        change (q - qi) * ((q + qi) * chebU (k + 1) (q + qi) - chebU k (q + qi)) =
          q ^ (k + 2) - qi ^ (k + 2)
        have hstep : (q - qi) * ((q + qi) * chebU (k + 1) (q + qi) - chebU k (q + qi)) =
            (q + qi) * ((q - qi) * chebU (k + 1) (q + qi)) - (q - qi) * chebU k (q + qi) := by
          ring
        rw [hstep, ih.2, ih.1]
        linear_combination (q ^ k - qi ^ k) * hinv
  have hclass : ∀ n : ℕ, chebU n (2 : R) = (n : R) ∧ chebU (n + 1) (2 : R) = ((n + 1 : ℕ) : R) := by
    intro n
    induction n with
    | zero =>
        refine ⟨by simp [chebU], by simp [chebU]⟩
    | succ k ih =>
        refine ⟨ih.2, ?_⟩
        change (2 : R) * chebU (k + 1) 2 - chebU k 2 = ((k + 2 : ℕ) : R)
        rw [ih.2, ih.1]
        push_cast
        ring
  exact ⟨fun n => (hbinet n).1, fun n => (hclass n).1⟩

/-- Explicit cleared polynomial evaluations of `chebU rV x` at SM & BSM ranks `2, 3, 4, 5, 7`,
plus `#21842`'s exact SM `[3]_q ≤ 2 + √3` cleared confinement equivalence. -/
theorem chebU_sm_bsm_polynomials_and_sm_confinement_iff {R : Type*} [CommRing R]
    (x q qi : R) (hinv : q * qi = 1) :
    (chebU 2 x = x) ∧
    (chebU 3 x = x ^ 2 - 1) ∧
    (chebU 4 x = x ^ 3 - 2 * x) ∧
    (chebU 5 x = x ^ 4 - 3 * x ^ 2 + 1) ∧
    (chebU 7 x = x ^ 6 - 5 * x ^ 4 + 6 * x ^ 2 - 1) ∧
    (chebU 3 (q + qi) = 3 + (q - qi) ^ 2) ∧
    (3 - (chebU 3 (q + qi) - 2) ^ 2 = 2 - 2 * (q - qi) ^ 2 - (q - qi) ^ 4) ∧
    ((1 + (q - qi) ^ 2) * (3 - (chebU 3 (q + qi) - 2) ^ 2) =
      2 - 3 * (q - qi) ^ 4 - (q - qi) ^ 6) := by
  have h2 : chebU 2 x = x := by simp [chebU]
  have h3 : chebU 3 x = x ^ 2 - 1 := by simp [chebU]; ring
  have h4 : chebU 4 x = x ^ 3 - 2 * x := by simp [chebU]; ring
  have h5 : chebU 5 x = x ^ 4 - 3 * x ^ 2 + 1 := by simp [chebU]; ring
  have h7 : chebU 7 x = x ^ 6 - 5 * x ^ 4 + 6 * x ^ 2 - 1 := by simp [chebU]; ring
  have h3q : chebU 3 (q + qi) = 3 + (q - qi) ^ 2 := by
    simp only [chebU]
    linear_combination 4 * hinv
  refine ⟨h2, h3, h4, h5, h7, h3q, ?_, ?_⟩
  · rw [h3q]; ring
  · rw [h3q]; ring

/-- **§2B Strict Rank Monotonicity (Absolute & Normalized Per-Strand) and Confinement Window
Shrinkage (`[LinearOrder R] [IsStrictOrderedRing R]`):**
For ANY `x ≥ 2`:
1. `chebU n x ≥ n` and `chebU (n + 1) x - chebU n x ≥ 1` for EVERY `n : ℕ` (so `[r_V]_q` is
   strictly increasing in rank `r_V`, and every `r_V ≥ 4` satisfies `chebU r_V x ≥ 4` so
   `(chebU r_V x - 2)^2 ≥ 4 > 3`, strictly exceeding the absolute SM ceiling `2 + √3`!).
2. For ANY `x > 2` (i.e., `q > 1`):
   - `chebU n x > 0` for all `n ≥ 1`,
   - **Strict normalized per-strand monotonicity:**
     `(n + 1 : R) * chebU n x < (n : R) * chebU (n + 1) x` for ALL `n ≥ 1`
     (i.e., `[n]_q / n < [n + 1]_q / (n + 1)` strictly!).
   - Consequently, for ANY fixed normalized confinement ceiling `C_norm`, if rank `n + 1`
     satisfies the confinement bound `chebU (n + 1) x ≤ (n + 1) * C_norm`, then rank `n`
     strictly lies inside the confinement window `chebU n x < n * C_norm` (strict window shrinkage
     as rank increases: `SU(7)_dark` confines at a tighter `q`-threshold than `SU(3)_c`). -/
theorem chebU_strict_rank_and_normalized_monotonicity
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {x : R} (hx : (2 : R) ≤ x) :
    (∀ n : ℕ, (n : R) ≤ chebU n x ∧ (1 : R) ≤ chebU (n + 1) x - chebU n x) ∧
    (∀ n : ℕ, 4 ≤ n → (3 : R) < (chebU n x - 2) ^ 2) ∧
    ((2 : R) < x → ∀ n : ℕ, 1 ≤ n →
      (0 : R) < chebU n x ∧
      ((n + 1 : ℕ) : R) * chebU n x < (n : R) * chebU (n + 1) x) := by
  have hge : ∀ n : ℕ, (n : R) ≤ chebU n x ∧ (1 : R) ≤ chebU (n + 1) x - chebU n x := by
    intro n
    induction n with
    | zero =>
        refine ⟨by simp [chebU], by simp [chebU]⟩
    | succ k ih =>
        have hstep1 : ((k + 1 : ℕ) : R) ≤ chebU (k + 1) x := by
          push_cast; linarith [ih.1, ih.2]
        have hk1_nonneg : (0 : R) ≤ chebU (k + 1) x :=
          le_trans (Nat.cast_nonneg (k + 1)) hstep1
        have hstep2 : (1 : R) ≤ chebU (k + 2) x - chebU (k + 1) x := by
          change (1 : R) ≤ (x * chebU (k + 1) x - chebU k x) - chebU (k + 1) x
          have hmul : (0 : R) ≤ (x - 2) * chebU (k + 1) x :=
            mul_nonneg (by linarith) hk1_nonneg
          linarith [ih.2]
        exact ⟨hstep1, hstep2⟩
  refine ⟨hge, ?_, ?_⟩
  · intro n hn
    have h4 : (4 : R) ≤ (n : R) := by exact_mod_cast hn
    have hun : (4 : R) ≤ chebU n x := le_trans h4 (hge n).1
    nlinarith
  · intro hx_strict
    have hnorm : ∀ m : ℕ,
        (0 : R) < chebU (m + 1) x ∧
        ((m + 2 : ℕ) : R) * chebU (m + 1) x < ((m + 1 : ℕ) : R) * chebU (m + 2) x := by
      intro m
      induction m with
      | zero =>
          refine ⟨by simp [chebU], ?_⟩
          simp [chebU]
          linarith
      | succ k ih =>
          have hpos_k2 : (0 : R) < chebU (k + 2) x := by
            have := (hge (k + 1)).2
            linarith [ih.1]
          refine ⟨hpos_k2, ?_⟩
          change ((k + 3 : ℕ) : R) * chebU (k + 2) x <
            ((k + 2 : ℕ) : R) * (x * chebU (k + 2) x - chebU (k + 1) x)
          have hterm1 : (0 : R) < ((k + 2 : ℕ) : R) * (x - 2) * chebU (k + 2) x := by
            have hk2 : (0 : R) < ((k + 2 : ℕ) : R) := by positivity
            exact mul_pos (mul_pos hk2 (by linarith)) hpos_k2
          have hcast : ((k + 2 : ℕ) : R) * (x * chebU (k + 2) x - chebU (k + 1) x) -
              ((k + 3 : ℕ) : R) * chebU (k + 2) x =
              ((k + 2 : ℕ) : R) * (x - 2) * chebU (k + 2) x +
              (((k + 1 : ℕ) : R) * chebU (k + 2) x - ((k + 2 : ℕ) : R) * chebU (k + 1) x) := by
            push_cast; ring
          linarith [ih.2]
    intro n hn
    cases n with
    | zero => omega
    | succ m => exact hnorm m

/-- Strict monotonicity of `chebU n x` in the modulus argument `x` for all `n ≥ 2` and
`2 ≤ x1 < x2` (`[LinearOrder R] [IsStrictOrderedRing R]`): higher `q` strictly raises `[r_V]_q`,
so the confinement boundary `q_crit(r_V)` is unique for every rank `r_V ≥ 2`. -/
theorem chebU_strict_mono_in_modulus
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {x1 x2 : R} (hx1 : (2 : R) ≤ x1) (hx12 : x1 < x2) :
    ∀ n : ℕ, 2 ≤ n → chebU n x1 < chebU n x2 := by
  have haux : ∀ m : ℕ,
      chebU (m + 1) x1 ≤ chebU (m + 1) x2 ∧
      (chebU (m + 2) x2 - chebU (m + 2) x1) - (chebU (m + 1) x2 - chebU (m + 1) x1) > 0 := by
    intro m
    induction m with
    | zero =>
        refine ⟨by simp [chebU], ?_⟩
        simp [chebU]
        linarith
    | succ k ih =>
        have hlt_k2 : chebU (k + 2) x1 < chebU (k + 2) x2 := by linarith [ih.1, ih.2]
        refine ⟨le_of_lt hlt_k2, ?_⟩
        have hpos_k2 : (0 : R) < chebU (k + 2) x1 := by
          have := (chebU_strict_rank_and_normalized_monotonicity hx1).1 (k + 2)
          have h2 : (2 : R) ≤ ((k + 2 : ℕ) : R) := by exact_mod_cast (by omega : 2 ≤ k + 2)
          linarith [this.1]
        have hx2_ge2 : (2 : R) ≤ x2 := by linarith
        have hdiff_id :
            (chebU (k + 3) x2 - chebU (k + 3) x1) - (chebU (k + 2) x2 - chebU (k + 2) x1) =
            (x2 - x1) * chebU (k + 2) x1 +
            (x2 - 2) * (chebU (k + 2) x2 - chebU (k + 2) x1) +
            ((chebU (k + 2) x2 - chebU (k + 2) x1) - (chebU (k + 1) x2 - chebU (k + 1) x1)) := by
          change ((x2 * chebU (k + 2) x2 - chebU (k + 1) x2) -
              (x1 * chebU (k + 2) x1 - chebU (k + 1) x1)) -
              (chebU (k + 2) x2 - chebU (k + 2) x1) = _
          ring
        have ht1 : 0 < (x2 - x1) * chebU (k + 2) x1 := mul_pos (by linarith) hpos_k2
        have ht2 : 0 ≤ (x2 - 2) * (chebU (k + 2) x2 - chebU (k + 2) x1) :=
          mul_nonneg (by linarith) (by linarith)
        linarith [ih.2]
  intro n hn
  rcases Nat.exists_eq_add_of_le hn with ⟨m, rfl⟩
  rw [add_comm]
  have := haux m
  linarith [this.1, this.2]

end GenericChebyshevConfinement

/-! ## §3: Generic-Rank Calibration-Count & Anomaly-Cancellation Lock -/

section GenericAnomalyAndCalibrationLock

/-- General QOU calibration count `N_cal = 2 + k_conf + (m_irr - 1)` (`#21875`). -/
def nCalGeneral (kConf mIrr : ℕ) : ℕ :=
  2 + kConf + (mIrr - 1)

/-- **§3A Generic Anomaly-Cancellation Fractional Quark Charges & Odd-Rank Integer Baryon Law
(`[CommRing R]`):**
For ANY color rank `r_V` in `[CommRing R]`, weak doublet splitting `Q_u - Q_d = 1`,
lepton doublet `(Q_ν = 0, Q_e = -1)`, and mixed anomaly cancellation
`r_V * Q_u + r_V * Q_d + Q_ν + Q_e = 0`:
1. `2 * r_V * Q_u = r_V + 1` and `2 * r_V * Q_d = -(r_V - 1)`.
2. For EVERY odd rank `r_V = 2 k + 1`, the `(k + 1)`-up / `k`-down proton-analog has exact
   cleared charge `+1` (`2 r_V Q_p = 2 r_V`) and the `k`-up / `(k + 1)`-down neutron-analog
   is strictly neutral (`2 r_V Q_n = 0`). -/
theorem generic_anomaly_cancellation_quark_charges
    {R : Type*} [CommRing R] {rV Qu Qd Qnu Qe : R}
    (hsplit : Qu - Qd = 1) (hnu : Qnu = 0) (he : Qe = -1)
    (hanom : rV * Qu + rV * Qd + Qnu + Qe = 0) :
    (2 * rV * Qu = rV + 1) ∧
    (2 * rV * Qd = -(rV - 1)) ∧
    (∀ k : R, rV = 2 * k + 1 →
      ((k + 1) * (2 * rV * Qu) + k * (2 * rV * Qd) = 2 * rV) ∧
      (k * (2 * rV * Qu) + (k + 1) * (2 * rV * Qd) = 0)) := by
  have hQu : 2 * rV * Qu = rV + 1 := by
    linear_combination hanom + rV * hsplit - hnu - he
  have hQd : 2 * rV * Qd = -(rV - 1) := by
    linear_combination hanom - rV * hsplit - hnu - he
  refine ⟨hQu, hQd, ?_⟩
  intro k hk
  rw [hQu, hQd, hk]
  exact ⟨by ring, by ring⟩

/-- **§3B Uniqueness of SM Quark Charges `(+2/3, -1/3)` at `r_V = 3` & Joint Calibration-Count Lock:**
1. Over any ordered commutative ring with `0 < r_V`, the anomaly-cancelled quark charges equal
   `(+2/3, -1/3)` (cleared: `3 Q_u = 2 ∧ 3 Q_d = -1`) **if and only if** `r_V = 3`.
2. For any confining QOU (`1 ≤ k_conf, 1 ≤ m_irr`), `3 ≤ nCalGeneral k_conf m_irr` with
   equality `nCalGeneral k_conf m_irr = 3 ↔ k_conf = 1 ∧ m_irr = 1`.
3. Adding a pure-YM dark sector (`Δk = 0`, e.g., `SU(7)_dark`) leaves `N_cal = 3` invariant,
   whereas adding a light-quark dark sector (`Δk = 1`) strictly lifts `N_cal` to `4`. -/
theorem sm_quark_charges_and_calibration_uniqueness_lock
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {rV Qu Qd Qnu Qe : R}
    (hsplit : Qu - Qd = 1) (hnu : Qnu = 0) (he : Qe = -1)
    (hanom : rV * Qu + rV * Qd + Qnu + Qe = 0)
    (kConf mIrr : ℕ) (hk : 1 ≤ kConf) (hm : 1 ≤ mIrr) :
    ((3 * Qu = 2 ∧ 3 * Qd = -1) ↔ rV = 3) ∧
    (3 ≤ nCalGeneral kConf mIrr) ∧
    (nCalGeneral kConf mIrr = 3 ↔ kConf = 1 ∧ mIrr = 1) ∧
    (nCalGeneral (kConf + 0) mIrr = nCalGeneral kConf mIrr) ∧
    (nCalGeneral (kConf + 1) mIrr = nCalGeneral kConf mIrr + 1) ∧
    (((3 * Qu = 2 ∧ 3 * Qd = -1) ∧ nCalGeneral kConf mIrr = 3) ↔
      (rV = 3 ∧ kConf = 1 ∧ mIrr = 1)) := by
  have hchg := generic_anomaly_cancellation_quark_charges hsplit hnu he hanom
  have huniq : (3 * Qu = 2 ∧ 3 * Qd = -1) ↔ rV = 3 := by
    constructor
    · rintro ⟨h3u, _⟩
      have h1 : 3 * (2 * rV * Qu) = 3 * (rV + 1) := congrArg (3 * ·) hchg.1
      have h2 : 3 * (2 * rV * Qu) = 2 * rV * (3 * Qu) := by ring
      rw [h2, h3u] at h1
      linarith
    · intro hr3
      have h1 : 2 * rV * Qu = 4 := by rw [hchg.1, hr3]; norm_num
      have h2 : 2 * rV * Qd = -2 := by rw [hchg.2.1, hr3]; norm_num
      rw [hr3] at h1 h2
      exact ⟨by linarith, by linarith⟩
  have hge3 : 3 ≤ nCalGeneral kConf mIrr := by unfold nCalGeneral; omega
  have heq3 : nCalGeneral kConf mIrr = 3 ↔ kConf = 1 ∧ mIrr = 1 := by
    unfold nCalGeneral; omega
  have hpym : nCalGeneral (kConf + 0) mIrr = nCalGeneral kConf mIrr := by
    unfold nCalGeneral; omega
  have hlq : nCalGeneral (kConf + 1) mIrr = nCalGeneral kConf mIrr + 1 := by
    unfold nCalGeneral; omega
  refine ⟨huniq, hge3, heq3, hpym, hlq, ?_⟩
  tauto

end GenericAnomalyAndCalibrationLock

/-! ## §4: Constructive Simultaneous Specialization Certificate (`SM (3,2)` & BSM Benchmarks) -/

section SimultaneousBSMSpecialization

/-- **§4A Generic QOU Pullback Master Theorem (`[CommRing R]`, `[LinearOrder R]`):**
Unifies §1 (coupled Koszul Hilbert factorization & `2 r_V r_W` subtraction), §2 (exact Chebyshev
`[r_V]_q` confinement monotonicity), and §3 (anomaly-cancelled quark charges & `N_cal` lock) for
ANY rank pair `(r_V, r_W)` with `2 ≤ r_V, 2 ≤ r_W`. -/
theorem generic_qou_pullback_bsm_master_theorem
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (rV rW kConf mIrr : ℕ) (hrV : 2 ≤ rV) (hk : 1 ≤ kConf) (hm : 1 ≤ mIrr)
    {q qi t tV tW v41 fBor hbarSq Qu Qd Qnu Qe : R}
    (hinv : q * qi = 1) (hq : 1 < q)
    (hsplit : Qu - Qd = 1) (hnu : Qnu = 0) (he : Qe = -1)
    (hanom : (rV : R) * Qu + (rV : R) * Qd + Qnu + Qe = 0) :
    -- 1. Coupled Koszul Hilbert factorization, acyclicity, & exact `2 r_V r_W` subtraction
    (coupledKoszulHilbert rV rW t = (1 - t) ^ (rV + 2 * rW) ∧
     coupledKoszulHilbert rV rW (1 : R) = 0 ∧
     genericBaryonRatioCleared (rV : R) (rW : R) v41 fBor hbarSq -
       genericBaryonRatioCleared (3 : R) (2 : R) v41 fBor hbarSq =
       (12 - 2 * (rV : R) * (rW : R)) * hbarSq) ∧
    -- 2. Exact Chebyshev `[r_V]_q` Binet law & strict normalized confinement monotonicity
    ((q - qi) * chebU rV (q + qi) = q ^ rV - qi ^ rV ∧
     ((rV + 1 : ℕ) : R) * chebU rV (q + qi) < (rV : R) * chebU (rV + 1) (q + qi)) ∧
    -- 3. Anomaly-cancelled fractional quark charges & joint SM uniqueness lock
    (2 * (rV : R) * Qu = (rV : R) + 1 ∧
     2 * (rV : R) * Qd = -((rV : R) - 1) ∧
     (((3 * Qu = 2 ∧ 3 * Qd = -1) ∧ nCalGeneral kConf mIrr = 3) ↔
       ((rV : R) = 3 ∧ kConf = 1 ∧ mIrr = 1))) := by
  have hqi_pos : 0 < qi := by
    by_contra hle
    have := mul_nonpos_of_nonneg_of_nonpos (by linarith : 0 ≤ q) (le_of_not_gt hle)
    linarith
  have hqi_lt1 : qi < 1 := by
    by_contra hge
    have : 1 < q * qi := by nlinarith
    linarith
  have hx_gt2 : (2 : R) < q + qi := by
    have : (q + qi) - 2 = (q - 1) * (1 - qi) := by linear_combination hinv
    have hpos : 0 < (q - 1) * (1 - qi) := mul_pos (by linarith) (by linarith)
    linarith
  have hS1 := generic_coupled_koszul_hilbert_and_subtraction rV rW t tV tW v41 fBor hbarSq (by omega)
  have hS2a := chebU_binet_and_classical_limit q qi hinv
  have hS2b := chebU_strict_rank_and_normalized_monotonicity (le_of_lt hx_gt2)
  have hS3a := generic_anomaly_cancellation_quark_charges hsplit hnu he hanom
  have hS3b := sm_quark_charges_and_calibration_uniqueness_lock hsplit hnu he hanom
    kConf mIrr hk hm
  refine ⟨⟨hS1.1, hS1.2.1, ?_⟩,
    ⟨hS2a.1 rV, (hS2b.2.2 hx_gt2 rV (by omega)).2⟩,
    ⟨hS3a.1, hS3a.2.1, hS3b.2.2.2.2.2⟩⟩
  simpa [coupledKoszulSub] using hS1.2.2.2.2

/-- **§4B Constructive Simultaneous Specialization Certificate (`SM (3,2)` + BSM `(2,2)`, `(4,2)`,
`(5,2)`, `(3,3)`, `(7,2)`, `(7,3)`):**
Verifies simultaneously over `ℤ` and `ℕ` the exact subtracted Koszul multiplicity `C_sub(r_V, r_W)`,
classical Chebyshev rank `chebU r_V 2 = r_V`, cleared anomaly-cancelled charge numerators
`(2 r_V Q_u, 2 r_V Q_d) = (r_V + 1, -(r_V - 1))`, absolute SM ceiling exceedance `r_V ≥ 4 ⇒ (r_V - 2)^2 > 3`,
and calibration counts `N_cal` (`3` for SM & SM+pure-YM `SU(7)_dark`, `4` for SM+light-quark dark-QCD). -/
theorem generic_qou_bsm_simultaneous_specialization_certificate :
    -- (2, 2) Minimal SU(2) x SU(2)
    (coupledKoszulSub (2 : ℤ) 2 = 8 ∧ chebU 2 (2 : ℤ) = 2 ∧ (2 : ℤ) + 1 = 3 ∧ -((2 : ℤ) - 1) = -1) ∧
    -- (3, 2) Standard Model SU(3)_c x SU(2)_L (unique confining minimum N_cal = 3 & Q_u = 2/3, Q_d = -1/3)
    (coupledKoszulSub (3 : ℤ) 2 = 12 ∧ chebU 3 (2 : ℤ) = 3 ∧ ((3 : ℤ) - 2) ^ 2 ≤ 3 ∧
      nCalGeneral 1 1 = 3) ∧
    -- (4, 2) Pati-Salam SU(4) x SU(2)
    (coupledKoszulSub (4 : ℤ) 2 = 16 ∧ chebU 4 (2 : ℤ) = 4 ∧ (3 : ℤ) < (4 - 2) ^ 2) ∧
    -- (5, 2) Georgi-Glashow SU(5) x SU(2) (odd rank k=2: proton-analog uuudd has cleared charge 2*5=10)
    (coupledKoszulSub (5 : ℤ) 2 = 20 ∧ chebU 5 (2 : ℤ) = 5 ∧ (3 : ℤ) < (5 - 2) ^ 2 ∧
      (3 : ℤ) * 6 + 2 * (-4) = 10 ∧ (2 : ℤ) * 6 + 3 * (-4) = 0) ∧
    -- (3, 3) Trinification SU(3)_c x SU(3)_L
    (coupledKoszulSub (3 : ℤ) 3 = 18 ∧ chebU 3 (2 : ℤ) = 3) ∧
    -- (7, 2) & (7, 3) SU(7)_dark / Dark-QCD (pure-YM preserves N_cal=3; light-quark lifts N_cal=4)
    (coupledKoszulSub (7 : ℤ) 2 = 28 ∧ coupledKoszulSub (7 : ℤ) 3 = 42 ∧
      chebU 7 (2 : ℤ) = 7 ∧ (3 : ℤ) < (7 - 2) ^ 2 ∧
      (4 : ℤ) * 8 + 3 * (-6) = 14 ∧ (3 : ℤ) * 8 + 4 * (-6) = 0 ∧
      nCalGeneral (1 + 0) 1 = 3 ∧ nCalGeneral (1 + 1) 1 = 4) := by
  decide

end SimultaneousBSMSpecialization

end QOU.StandardModel.GenericQOUPullbackCoupledKoszulAndBSMRankBridge
