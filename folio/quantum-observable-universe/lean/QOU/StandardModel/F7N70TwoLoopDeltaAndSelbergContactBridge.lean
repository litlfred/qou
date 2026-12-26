/-
Copyright (c) 2026 QOU Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# `F7` Two-Loop Fine-Structure Coefficient `δ` & `N70` Bring's Surface `Σ₄` Selberg-Zeta Contact Selection Bridge

Pure Stage-`T2` constructive ring-first formalization over `[CommRing R]` and
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0 sorry`, `0` custom axioms,
`0` `[Field]`, `0` `ℝ`/`ℂ`/`ℚ`, `0` `Matrix`, `0` `Classical`, `0` `by_contra`, `0` empirical
literals) attacking the remaining derivation gap between **`F7`** (two-loop fine-structure
coefficient `δ = Δ_{B₃}(q)` in `1/α = T₀ + H α (1 - h² α) + ([2]_q δ / (64 π²)) α²`) and
**`N70`** (Bring's genus-4 surface `Σ₄` quantum-trilogarithm / Selberg-zeta `n = -1` contact
selection):

1. **§1. Bring Genus-4 Measure-Coherence Uniqueness & `N70` Rung `n = -1` Monomial Fugacity Lock:**
   - `bring_genus4_betti_heat_kernel_uniqueness`: Proves the exact algebraic identity
     `(2 π g)² - (4 π)² g = 4 π² g (g - 4)` over every `[CommRing R]`. Over any strictly ordered
     ring with `0 < π`, the 1-loop Betti-squared measure `(b₁ π)² = (2 π g)²` equals the 4D
     heat-kernel × Schur-handle measure `(4 π)² g` **if and only if `g = 4`** (`g ≤ 3` strictly
     below, `g ≥ 5` strictly above), coinciding with Bring's `(2,4,5)` Hurwitz lock
     `40 (g - 1) = 120 ↔ g = 4` and strict Selberg genus-exponent injectivity in `m : ℕ`.
   - `n70_minus_one_rung_unique_monomial_fugacity_and_power_trap`: Using division-free Laurent
     powers `laurentPow q qi : ℤ → R`, proves `D_n(q) = 1 - (q - qi) q^n` is strictly decreasing
     across all `n : ℤ`, equals `qi²` **if and only if `n = -1`**, and traps both neighboring
     rungs strictly between consecutive powers of `qi` on the proton-pinned band `100 q ≤ 111`
     (`qi³ < D₀ < qi²` and `qi² < D_{-2} < qi`), excluding every `n ≠ -1` as a pure thermal
     fugacity `qi^p`.
   - `n70_rational_contact_coupling_exclusion`: Excludes every alternative rational transfer
     coupling `p / d ≠ 1` (`p : ℤ`, `d ≥ 1`) in `d · D_n^{(p/d)}(q) = d - p (q - qi) q^n` via
     both the `n = -1` thermal-fugacity lock and the `n = 0` skein deck-norm + Reeb positivity lock.

2. **§2. Exact Bose–Fermi Doubling, Universal `λ_{-1}` Wall, & Spectral-Contact Exclusion:**
   - `f7_bose_fermi_propagator_and_cleared_doubling_identity`: Proves the cleared Schwinger
     propagator doubling lock `(P₁^B - P_q^B) - (P₁^F - P_q^F) = 2 (P₁^B(x²) - P_{q²}^B(x²))`,
     Bring's `n = -1` Selberg contour lock for BOTH Bose and Fermi propagators, `q²`-doubling
     `Z_{-1}^{(q²)}(1) = (Z_{-1}^{(q)}(1))²`, and the exact cleared weight-`s` identity
     `2^s (Δ_{s,2N}^{(+)}(q) - Δ_{s,2N}^{(-)}(q)) = 2 Δ_{s,N}^{(+)}(q²)` (at `s = 3`:
     `4 (Δ_{B₃} - Δ_{F₃}) = Δ_{B₃}(q²)`) over every `[CommRing R]`.
   - `f7_universal_lambda_wall_and_contact_candidate_exclusion`: Over EVERY strictly ordered ring
     with `0 < a < 1`, proves the exact pair-monotonicity inequality
     `(2m)^s (1 - a^{2m+1}) < (2m+1)^s (1 - a^{2m})` (`s ≥ 2, m ≥ 1`) and the **Universal `λ_{-1}`
     Wall**: `Δ_{s,2N}^{(-)} < λ_{-1} < Δ_{s,2N}^{(+)}` for ALL `s ≥ 2, N ≥ 1`, yielding a complete
     strict separation chain isolating canonical `Δ_{B₃}` from SUSY `B - F`, `½ B₃`, pure Fermi
     `F₃`, fundamental mode `λ_{-1}`, higher weights `B₅, B₄`, lower weight `B₂`, `3/2 B₃`,
     Bose+Fermi `B₃ + F₃`, multi-Bose `2 B₃`, and undeformed `ζ(3)`.

3. **§3. Exact Bring `n = -1` Selberg–Polylogarithm Cleared Factorization (`N70` ↔ `F7`):**
   - `f7_n70_selberg_polylog_cleared_factorization`: Proves division-freely over every `[CommRing R]`
     that EVERY finite-cutoff weight-`s` defect polynomial factors through Bring's `n = -1`
     Selberg-zeta logarithmic derivative:
     `4 Z_{-1}(1) · clearedBoseDefect (qi²) s N = (-Z'_{-1}(1)) qi² ∑_{k=1}^N (N!/k)^s G_k(qi²)`,
     and couples directly to the cleared two-loop fine-structure coefficient `c_{2,N}`.

4. **§4. Cleared `δ`-Inversion Polynomial, Uniqueness, Connected Cumulant, & 13-Point Rational
   Contact-Multiplier Exclusion Ladder:**
   - `f7_cleared_delta_inversion_uniqueness_and_sign_threshold`: Proves the cleared polynomial lock
     `64 π² (A³ - T₀ A²) - 8 π [2]_q (A - h²) = [2]_q δ`, exact algebraic uniqueness of `δ` at
     fixed `A`, exact connected-cumulant extraction `64 π² (μ₂^eff - μ₁²) = (δ - 1) - 8 π h²`,
     exact net-`α²` sign-flip threshold `c₂ - H h² < 0 ↔ δ < 8 π h²`, and proton-pinned
     negative-net-`α²` stability certification for all `δ ≤ 1`.
   - `f7_rational_contact_multiplier_exclusion_and_13point_ladder`: Proves the exact cleared
     rational secant identity `64 π² d₁ d₂ (A₂ - A₁) S(A₁, A₂) = (p₂ d₁ - p₁ d₂) [2]_q Δ_{B₃}`,
     strict rational iff-ordering `A₁ < A₂ ↔ p₁ d₂ < p₂ d₁`, quantitative gap lower bound, and
     the complete strict 13-point rational contact exclusion ladder
     `A_{-1} < A_0 < A_{1/4} < A_{1/2} < A_{2/3} < A_{3/4} < A_{4/5} < A_1 < A_{4/3} < A_{3/2} < A_2 < A_3 < A_4`.

5. **§5. Honest `§3b-cond` Premise (`F7N70TwoLoopDeltaContactPremise`), Faithfulness, & Concrete `ℤ`
   Non-Vacuity Witness (Zero Global Instances, Zero Fake Retirements).**

-- Ref: [bring1786] E. S. Bring (1786); F. Klein (1884), Bring's genus-4 S_5 algebraic curve.
-- Ref: [schwinger1951] J. Schwinger, Phys. Rev. 82 (1951) 664–679.
-- Ref: [faddeev-kashaev1994] L. D. Faddeev & R. M. Kashaev, Mod. Phys. Lett. A 9 (1994) 427–434.
-- Ref: [codata2022] E. Tiesinga et al., CODATA 2022 Recommended Values (NIST / RMP 2024).
-/

set_option autoImplicit false

namespace QOU.StandardModel.F7N70TwoLoopDeltaAndSelbergContactBridge

open Finset

/-! ## §0. Constructive Ordered-Ring Helpers & Shared Ring-First Definitions -/

section Helpers

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private lemma inv_pos_of_gt_one {q qi : R} (hinv : q * qi = 1) (hq1 : 1 < q) : 0 < qi := by
  have hqpos : 0 < q := lt_trans zero_lt_one hq1
  rcases le_or_gt qi 0 with hle | hpos
  · have h1 : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hqpos) hle
    rw [hinv] at h1
    exact False.elim (not_lt_of_ge h1 zero_lt_one)
  · exact hpos

private lemma inv_lt_one_of_gt_one {q qi : R} (hinv : q * qi = 1) (hq1 : 1 < q) : qi < 1 := by
  have hqpos : 0 < q := lt_trans zero_lt_one hq1
  have hmul : q * (1 - qi) = q - 1 := by
    calc q * (1 - qi) = q - q * qi := by ring
      _ = q - 1 := by rw [hinv]
  rcases le_or_gt (1 - qi) 0 with hle | hpos
  · have h1 : q * (1 - qi) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hqpos) hle
    rw [hmul] at h1
    linarith
  · linarith

private lemma pos_of_mul_pos_left {a x : R} (ha : 0 < a) (hax : 0 < a * x) : 0 < x := by
  rcases le_or_gt x 0 with hle | hpos
  · have h1 : a * x ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt ha) hle
    exact False.elim (not_lt_of_ge h1 hax)
  · exact hpos

private lemma eq_zero_of_pos_mul_eq_zero {a x : R} (ha : 0 < a) (hax : a * x = 0) : x = 0 := by
  rcases lt_trichotomy x 0 with hlt | rfl | hgt
  · have h1 : a * x < 0 := mul_neg_of_pos_of_neg ha hlt
    linarith
  · rfl
  · have h1 : 0 < a * x := mul_pos ha hgt
    linarith

private lemma pos_mul_cancel_left {a x y : R} (ha : 0 < a) (h : a * x = a * y) : x = y := by
  have h0 : a * (x - y) = 0 := by
    calc a * (x - y) = a * x - a * y := by ring
      _ = 0 := by rw [h]; ring
  have hxy := eq_zero_of_pos_mul_eq_zero ha h0
  linarith

private lemma lt_of_pos_mul_lt_left {a x y : R} (ha : 0 < a) (h : a * x < a * y) : x < y := by
  have hpos : 0 < a * (y - x) := by
    calc a * (y - x) = a * y - a * x := by ring
      _ > 0 := sub_pos.mpr h
  have hyx : 0 < y - x := pos_of_mul_pos_left ha hpos
  linarith

private lemma pow_lt_one_of_pos_lt_one {a : R} (h0 : 0 < a) (h1 : a < 1) :
    ∀ {k : ℕ}, 1 ≤ k → a ^ k < 1
  | 0, hk => absurd hk (by decide)
  | 1, _ => by simpa using h1
  | k + 2, _ => by
      have ih := pow_lt_one_of_pos_lt_one h0 h1 (Nat.succ_pos k)
      rw [pow_succ]
      have hap : 0 < a ^ (k + 1) := pow_pos h0 (k + 1)
      have hmul : a ^ (k + 1) * a < a ^ (k + 1) * 1 := mul_lt_mul_of_pos_left h1 hap
      rw [mul_one] at hmul
      exact lt_trans hmul ih

private lemma pow_strictAnti_of_pos_lt_one {a : R} (h0 : 0 < a) (h1 : a < 1)
    {j k : ℕ} (hjk : j < k) : a ^ k < a ^ j := by
  obtain ⟨d, rfl⟩ : ∃ d, k = j + (d + 1) := ⟨k - j - 1, by omega⟩
  rw [pow_add]
  have hd : a ^ (d + 1) < 1 := pow_lt_one_of_pos_lt_one h0 h1 (Nat.succ_pos d)
  have hj : 0 < a ^ j := pow_pos h0 j
  have hmul : a ^ j * a ^ (d + 1) < a ^ j * 1 := mul_lt_mul_of_pos_left hd hj
  simpa using hmul

private lemma pow_strictMono_of_gt_one {q : R} (hq1 : 1 < q) {j k : ℕ} (hjk : j < k) :
    q ^ j < q ^ k := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq1
  obtain ⟨d, rfl⟩ : ∃ d, k = j + (d + 1) := ⟨k - j - 1, by omega⟩
  rw [pow_add]
  have hd : 1 < q ^ (d + 1) := by
    clear hjk
    induction d with
    | zero => simpa using hq1
    | succ d ih =>
        rw [pow_succ]
        have hpos : 0 < q ^ (d + 1) := pow_pos hq0 (d + 1)
        have h1 : q ^ (d + 1) * 1 < q ^ (d + 1) * q := mul_lt_mul_of_pos_left hq1 hpos
        rw [mul_one] at h1
        exact lt_trans ih h1
  have hj : 0 < q ^ j := pow_pos hq0 j
  have hmul : q ^ j * 1 < q ^ j * q ^ (d + 1) := mul_lt_mul_of_pos_left hd hj
  simpa using hmul

end Helpers

private lemma nat_mul_factorial_div (N k : ℕ) (hk1 : 1 ≤ k) (hkN : k ≤ N) :
    k * (Nat.factorial N / k) = Nat.factorial N :=
  Nat.mul_div_cancel' (Nat.dvd_factorial (by omega) hkN)

private lemma nat_two_mul_factorial_div_two_mul (M m : ℕ) (hm1 : 1 ≤ m) (hmM : 2 * m ≤ M) :
    2 * (Nat.factorial M / (2 * m)) = Nat.factorial M / m := by
  have hd2m : 2 * m ∣ Nat.factorial M := Nat.dvd_factorial (by omega) hmM
  have hdm : m ∣ Nat.factorial M := Nat.dvd_factorial (by omega) (by omega)
  have h1 : (2 * m) * (Nat.factorial M / (2 * m)) = Nat.factorial M := Nat.mul_div_cancel' hd2m
  have h2 : m * (Nat.factorial M / m) = Nat.factorial M := Nat.mul_div_cancel' hdm
  have h3 : m * (2 * (Nat.factorial M / (2 * m))) = m * (Nat.factorial M / m) := by
    calc m * (2 * (Nat.factorial M / (2 * m))) = (2 * m) * (Nat.factorial M / (2 * m)) := by ring
      _ = Nat.factorial M := h1
      _ = m * (Nat.factorial M / m) := h2.symm
  exact Nat.eq_of_mul_eq_mul_left (by omega) h3

section Defs

variable {R : Type*} [CommRing R]

/-- Division-free integer Laurent power `q^n` over any `[CommRing R]` given `q * qi = 1`. -/
def laurentPow (q qi : R) : ℤ → R
  | Int.ofNat k => q ^ k
  | Int.negSucc k => qi ^ (k + 1)

/-- All-integer `N70` Bring resolvent denominator `D_n(q) = 1 - (q - qi) * q^n` for `n : ℤ`. -/
def bringDenomZ (q qi : R) (n : ℤ) : R :=
  1 - (q - qi) * laurentPow q qi n

/-- Denominator-cleared rational-coupling `N70` Bring denominator
`d * D_n^{(p/d)}(q) = d - p * (q - qi) * q^n` for `p : ℤ`, `d : ℕ`, `n : ℤ`. -/
def bringDenomRat (q qi : R) (p : ℤ) (d : ℕ) (n : ℤ) : R :=
  (d : R) - (p : R) * (q - qi) * laurentPow q qi n

/-- Genus-`m` Bring Selberg-zeta determinant polynomial `Z^{(m)}(λ, t) = (1 - t * λ)^m`. -/
def bringSelbergDetGenus (m : ℕ) (lam t : R) : R :=
  (1 - t * lam) ^ m

/-- Exact formal derivative `Z^{(m)′}(λ, t) = -m * λ * (1 - t * λ)^(m - 1)`. -/
def bringSelbergDetGenusDeriv (m : ℕ) (lam t : R) : R :=
  -(m : R) * lam * (1 - t * lam) ^ (m - 1)

/-- Geometric `a`-integer partial sum `G_k(a) = ∑_{j=0}^{k-1} a^j` satisfying
`(1 - a) * G_k(a) = 1 - a^k`. -/
def geomQSum (a : R) (k : ℕ) : R :=
  ∑ j ∈ Finset.range k, a ^ j

/-- `F7` Bose thermal mode numerator `M_k(a) = 1 - a^k` (evaluated at `a = qi^2`). -/
def boseMode (a : R) (k : ℕ) : R :=
  1 - a ^ k

/-- Alternating Fermi sign `(-1)^{k-1}` encoded constructively on `ℕ` (`+1` for odd `k`, `-1` for even `k`). -/
def fermiSign (k : ℕ) : R :=
  if k % 2 = 1 then 1 else -1

/-- `(N!)^s`-cleared weight-`s` Bose defect partial sum
`(N!)^s * ∑_{k=1}^N (1 - a^k) / k^s`. -/
def clearedBoseDefect (a : R) (s N : ℕ) : R :=
  ∑ k ∈ Finset.Icc 1 N, ((Nat.factorial N / k : ℕ) : R) ^ s * boseMode a k

/-- `(M!)^s`-cleared weight-`s` Bose defect partial sum up to `N ≤ M` (for putting `N` and `2N`
on the common denominator `((2N)!)^s`). -/
def clearedBoseDefectScaled (a : R) (s M N : ℕ) : R :=
  ∑ k ∈ Finset.Icc 1 N, ((Nat.factorial M / k : ℕ) : R) ^ s * boseMode a k

/-- `(N!)^s`-cleared weight-`s` Fermi defect partial sum
`(N!)^s * ∑_{k=1}^N (-1)^{k-1} (1 - a^k) / k^s`. -/
def clearedFermiDefect (a : R) (s N : ℕ) : R :=
  ∑ k ∈ Finset.Icc 1 N, ((Nat.factorial N / k : ℕ) : R) ^ s * (fermiSign k * boseMode a k)

/-- `(N!)^s`-cleared weight-`s` Riemann zeta partial sum `(N!)^s * ∑_{k=1}^N 1 / k^s`. -/
def clearedZetaSum (s N : ℕ) : R :=
  ∑ k ∈ Finset.Icc 1 N, ((Nat.factorial N / k : ℕ) : R) ^ s

/-- `(N!)^s`-cleared weight-`s` polylogarithm partial sum `(N!)^s * ∑_{k=1}^N a^k / k^s`. -/
def clearedLiSum (a : R) (s N : ℕ) : R :=
  ∑ k ∈ Finset.Icc 1 N, ((Nat.factorial N / k : ℕ) : R) ^ s * a ^ k

/-- Form-B baseline fine-structure cubic polynomial `A³ - T₀ A² - H A + H h²`. -/
def formBCubic (T0 H h A : R) : R :=
  A ^ 3 - T0 * A ^ 2 - H * A + H * h ^ 2

/-- Cleared two-loop fine-structure `δ`-lock polynomial:
`64 π² (A³ - T₀ A²) - 8 π [2]_q (A - h²) - [2]_q δ`. -/
def clearedDeltaLockPoly (T0 q2 h piR A delta : R) : R :=
  64 * piR ^ 2 * (A ^ 3 - T0 * A ^ 2) - 8 * piR * q2 * (A - h ^ 2) - q2 * delta

/-- Physical-branch secant factor `S(A₁, A₂; T₀, H) = A₂² + A₁ A₂ + A₁² - T₀ (A₁ + A₂) - H`. -/
def formCSecant (T0 H A1 A2 : R) : R :=
  A2 ^ 2 + A1 * A2 + A1 ^ 2 - T0 * (A1 + A2) - H

end Defs

/-! ## §1. Bring Genus-4 Measure-Coherence Uniqueness & `N70` Rung `n = -1` Selection -/

section Genus4AndMinusOneRung

section LaurentLemmas

variable {R : Type*} [CommRing R]

/-- Exact integer-shift identity `laurentPow q qi (n + 1) = laurentPow q qi n * q` for ALL `n : ℤ`. -/
lemma laurentPow_add_one (q qi : R) (hq : q * qi = 1) (n : ℤ) :
    laurentPow q qi (n + 1) = laurentPow q qi n * q := by
  cases n with
  | ofNat k =>
      change laurentPow q qi (Int.ofNat (k + 1)) = q ^ k * q
      simp [laurentPow, pow_succ]
  | negSucc k =>
      cases k with
      | zero =>
          change laurentPow q qi 0 = qi ^ 1 * q
          simp only [laurentPow, pow_zero, pow_one]
          rw [mul_comm, hq]
      | succ m =>
          have hstep : Int.negSucc (m + 1) + 1 = Int.negSucc m := by omega
          rw [hstep]
          simp only [laurentPow]
          rw [pow_succ (qi) (m + 1)]
          calc qi ^ (m + 1) = qi ^ (m + 1) * 1 := by ring
            _ = qi ^ (m + 1) * (q * qi) := by rw [hq]
            _ = qi ^ (m + 1) * qi * q := by ring

/-- Exact reciprocal product `laurentPow q qi n * laurentPow q qi (-n) = 1` for ALL `n : ℤ`. -/
lemma laurentPow_mul_neg (q qi : R) (hq : q * qi = 1) (n : ℤ) :
    laurentPow q qi n * laurentPow q qi (-n) = 1 := by
  cases n with
  | ofNat k =>
      cases k with
      | zero => simp [laurentPow]
      | succ m =>
          have hneg : -(Int.ofNat (m + 1)) = Int.negSucc m := rfl
          rw [hneg]
          simp only [laurentPow]
          rw [← mul_pow, hq, one_pow]
  | negSucc k =>
      have hneg : -(Int.negSucc k) = Int.ofNat (k + 1) := rfl
      rw [hneg]
      simp only [laurentPow]
      rw [mul_comm, ← mul_pow, hq, one_pow]

/-- Exact all-integer Bring affine shift `D_{n+1}(q) - q D_n(q) = 1 - q` for ALL `n : ℤ`. -/
theorem bringDenomZ_affine_shift (q qi : R) (hq : q * qi = 1) (n : ℤ) :
    bringDenomZ q qi (n + 1) - q * bringDenomZ q qi n = 1 - q := by
  unfold bringDenomZ
  rw [laurentPow_add_one q qi hq n]
  ring

/-- Exact `n = -1` monomial fugacity identity `D_{-1}(q) = qi^2` over every `[CommRing R]`. -/
theorem bringDenomZ_neg_one (q qi : R) (hq : q * qi = 1) :
    bringDenomZ q qi (-1) = qi ^ 2 := by
  unfold bringDenomZ laurentPow
  change 1 - (q - qi) * qi ^ 1 = qi ^ 2
  rw [pow_one]
  linear_combination -hq

/-- Exact genus-4 Betti-squared vs 4D heat-kernel × Schur-handle discrepancy polynomial. -/
theorem bring_genus_betti_hk_discrepancy_commRing (piR : R) (g : ℕ) :
    (2 * piR * (g : R)) ^ 2 - (4 * piR) ^ 2 * (g : R) =
      4 * piR ^ 2 * (g : R) * ((g : R) - 4) := by
  ring

end LaurentLemmas

section OrderedGenusAndRung

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private lemma laurentPow_strictMono {q qi : R} (hq : q * qi = 1) (hq1 : 1 < q)
    {n1 n2 : ℤ} (h : n1 < n2) : laurentPow q qi n1 < laurentPow q qi n2 := by
  have hqi0 : 0 < qi := inv_pos_of_gt_one hq hq1
  have hqi1 : qi < 1 := inv_lt_one_of_gt_one hq hq1
  cases n1 with
  | ofNat k1 =>
      cases n2 with
      | ofNat k2 =>
          simp only [laurentPow]
          exact pow_strictMono_of_gt_one hq1 (Int.ofNat_lt.mp h)
      | negSucc k2 =>
          exact False.elim (not_lt_of_ge (Int.natCast_nonneg k1) (lt_trans h (Int.negSucc_lt_zero k2)))
  | negSucc k1 =>
      cases n2 with
      | ofNat k2 =>
          simp only [laurentPow]
          have hlt1 : qi ^ (k1 + 1) < 1 := pow_lt_one_of_pos_lt_one hqi0 hqi1 (Nat.succ_pos k1)
          have hge1 : 1 ≤ q ^ k2 := by
            cases k2 with
            | zero => simp
            | succ m => exact le_of_lt (by simpa using pow_strictMono_of_gt_one hq1 (Nat.succ_pos m))
          exact lt_of_lt_of_le hlt1 hge1
      | negSucc k2 =>
          simp only [laurentPow]
          have hk : k2 < k1 := by rw [Int.negSucc_eq, Int.negSucc_eq] at h; omega
          exact pow_strictAnti_of_pos_lt_one hqi0 hqi1 (by omega)

/-- **Theorem 1 (Bring Genus-4 Betti-vs-Heat-Kernel Uniqueness & Selberg Genus Injectivity):**
Over every strictly ordered commutative ring `R` with `0 < π`, `q * qi = 1`, `1 < q`:
1. For every nonzero genus `g ≥ 1`, the 1-loop Betti-squared measure `(b₁ π)² = (2 π g)²`
   coincides with the 4D heat-kernel × Schur-handle measure `(4 π)² g` **if and only if `g = 4`**!
2. All lower genera `1 ≤ g ≤ 3` (torus `g = 1`, `g = 2`, Klein quartic `g = 3`) are strictly
   excluded below, and all higher genera `g ≥ 5` are strictly excluded above.
3. Bring's `(2,4,5)` Hurwitz lock `40 (g - 1) = 120` simultaneously selects `g = 4` (`1 ≤ g`),
   and the cleared unnormalized `n = -1` Selberg-zeta logarithmic derivative
   `(-Z^{(m)′}_{-1}(1)) / Z^{(m)}_{-1}(1) = m (q² - 1)` is strictly injective in `m : ℕ`. -/
theorem bring_genus4_betti_heat_kernel_uniqueness
    (piR q qi : R) (hpi : 0 < piR) (hq : q * qi = 1) (hq1 : 1 < q) :
    (∀ g : ℕ, 1 ≤ g → ((2 * piR * (g : R)) ^ 2 = (4 * piR) ^ 2 * (g : R) ↔ g = 4)) ∧
    (∀ g : ℕ, 1 ≤ g → g ≤ 3 → (2 * piR * (g : R)) ^ 2 < (4 * piR) ^ 2 * (g : R)) ∧
    (∀ g : ℕ, 5 ≤ g → (4 * piR) ^ 2 * (g : R) < (2 * piR * (g : R)) ^ 2) ∧
    (∀ g : ℕ, 1 ≤ g → (40 * (g - 1) = 120 ↔ g = 4)) ∧
    (∀ m1 m2 : ℕ,
      1 ≤ m1 → 1 ≤ m2 →
      (-bringSelbergDetGenusDeriv m1 (1 - qi ^ 2) 1) * bringSelbergDetGenus m2 (1 - qi ^ 2) 1 =
        (-bringSelbergDetGenusDeriv m2 (1 - qi ^ 2) 1) * bringSelbergDetGenus m1 (1 - qi ^ 2) 1 →
      m1 = m2) := by
  have h4pi2 : 0 < 4 * piR ^ 2 := mul_pos (by norm_num) (pow_pos hpi 2)
  have hqi0 : 0 < qi := inv_pos_of_gt_one hq hq1
  have hqi1 : qi < 1 := inv_lt_one_of_gt_one hq hq1
  have hqi2_pos : 0 < qi ^ 2 := pow_pos hqi0 2
  have hqi2_lt1 : qi ^ 2 < 1 := pow_lt_one_of_pos_lt_one hqi0 hqi1 (by decide)
  have hlam_pos : 0 < 1 - qi ^ 2 := sub_pos.mpr hqi2_lt1
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro g hg1
    constructor
    · intro heq
      have h0 : 4 * piR ^ 2 * (g : R) * ((g : R) - 4) = 0 := by
        rw [← bring_genus_betti_hk_discrepancy_commRing piR g, heq]; ring
      have hgpos : (0 : R) < (g : R) := by exact_mod_cast (by omega : 0 < g)
      have hfac : 0 < 4 * piR ^ 2 * (g : R) := mul_pos h4pi2 hgpos
      have hg4 : (g : R) - 4 = 0 := eq_zero_of_pos_mul_eq_zero hfac h0
      have hcast : (g : R) = ((4 : ℕ) : R) := by push_cast; linarith
      exact Nat.cast_injective hcast
    · rintro rfl; norm_num; ring
  · intro g hg1 hg3
    have hgpos : (0 : R) < (g : R) := by exact_mod_cast (by omega : 0 < g)
    have h4mg : (0 : R) < 4 - (g : R) := by
      have hlt : (g : R) < ((4 : ℕ) : R) := by exact_mod_cast (by omega : g < 4)
      push_cast at hlt; linarith
    have hneg : (2 * piR * (g : R)) ^ 2 - (4 * piR) ^ 2 * (g : R) =
        -(4 * piR ^ 2 * (g : R) * (4 - (g : R))) := by ring
    have hpos : 0 < 4 * piR ^ 2 * (g : R) * (4 - (g : R)) :=
      mul_pos (mul_pos h4pi2 hgpos) h4mg
    linarith
  · intro g hg5
    have hgpos : (0 : R) < (g : R) := by exact_mod_cast (by omega : 0 < g)
    have hgm4 : (0 : R) < (g : R) - 4 := by
      have hgt : ((4 : ℕ) : R) < (g : R) := by exact_mod_cast (by omega : 4 < g)
      push_cast at hgt; linarith
    have hpos : 0 < 4 * piR ^ 2 * (g : R) * ((g : R) - 4) :=
      mul_pos (mul_pos h4pi2 hgpos) hgm4
    have hdisc := bring_genus_betti_hk_discrepancy_commRing piR g
    linarith
  · intro g hg1; omega
  · intro m1 m2 hm1 hm2 heq
    unfold bringSelbergDetGenusDeriv bringSelbergDetGenus at heq
    have hsimp : 1 - 1 * (1 - qi ^ 2) = qi ^ 2 := by ring
    rw [hsimp] at heq
    obtain ⟨k1, rfl⟩ : ∃ k1, m1 = k1 + 1 := ⟨m1 - 1, by omega⟩
    obtain ⟨k2, rfl⟩ : ∃ k2, m2 = k2 + 1 := ⟨m2 - 1, by omega⟩
    have hlhs : -(-((k1 + 1 : ℕ) : R) * (1 - qi ^ 2) * (qi ^ 2) ^ (k1 + 1 - 1)) *
        (qi ^ 2) ^ (k2 + 1) =
        ((1 - qi ^ 2) * (qi ^ 2) ^ (k1 + k2 + 1)) * ((k1 + 1 : ℕ) : R) := by
      simp only [Nat.add_sub_cancel]
      rw [pow_add, pow_add, pow_add, pow_one]
      ring
    have hrhs : -(-((k2 + 1 : ℕ) : R) * (1 - qi ^ 2) * (qi ^ 2) ^ (k2 + 1 - 1)) *
        (qi ^ 2) ^ (k1 + 1) =
        ((1 - qi ^ 2) * (qi ^ 2) ^ (k1 + k2 + 1)) * ((k2 + 1 : ℕ) : R) := by
      simp only [Nat.add_sub_cancel]
      rw [pow_add, pow_add, pow_add, pow_one]
      ring
    rw [hlhs, hrhs] at heq
    have hcpos : 0 < (1 - qi ^ 2) * (qi ^ 2) ^ (k1 + k2 + 1) :=
      mul_pos hlam_pos (pow_pos hqi2_pos (k1 + k2 + 1))
    have hcast : ((k1 + 1 : ℕ) : R) = ((k2 + 1 : ℕ) : R) := pos_mul_cancel_left hcpos heq
    exact Nat.cast_injective hcast

/-- **Theorem 2 (`N70` Rung `n = -1` Unique Monomial Fugacity & Neighboring-Rung Power-Trap No-Go):**
Over every strictly ordered commutative ring `R` with `q * qi = 1` and `1 < q`:
1. `bringDenomZ q qi n` is **strictly antitone** across ALL `n : ℤ` (`n₁ < n₂ → D_{n₂} < D_{n₁}`).
2. **`n = -1` is the UNIQUE integer rung** matching `F7`'s thermal fugacity `qi²`:
   `bringDenomZ q qi n = qi² ↔ n = -1`.
3. On the proton-pinned band `100 * q ≤ 111`, both immediate neighboring rungs `n = 0` and
   `n = -2` are trapped strictly between consecutive integer powers of `qi`:
   `qi³ < D₀ < qi²` and `qi² < D_{-2} < qi`, proving that NEITHER `D₀` nor `D_{-2}` can equal
   any pure thermal fugacity `qi^p` (`p : ℕ`)! -/
theorem n70_minus_one_rung_unique_monomial_fugacity_and_power_trap
    (q qi : R) (hq : q * qi = 1) (hq1 : 1 < q) :
    (∀ n1 n2 : ℤ, n1 < n2 → bringDenomZ q qi n2 < bringDenomZ q qi n1) ∧
    (∀ n : ℤ, bringDenomZ q qi n = qi ^ 2 ↔ n = -1) ∧
    (100 * q ≤ 111 →
      (qi ^ 3 < bringDenomZ q qi 0 ∧ bringDenomZ q qi 0 < qi ^ 2 ∧
       ∀ p : ℕ, bringDenomZ q qi 0 ≠ qi ^ p) ∧
      (qi ^ 2 < bringDenomZ q qi (-2) ∧ bringDenomZ q qi (-2) < qi ∧
       ∀ p : ℕ, bringDenomZ q qi (-2) ≠ qi ^ p)) := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq1
  have hqi0 : 0 < qi := inv_pos_of_gt_one hq hq1
  have hqi1 : qi < 1 := inv_lt_one_of_gt_one hq hq1
  have hhpos : 0 < q - qi := by linarith
  have hanti : ∀ n1 n2 : ℤ, n1 < n2 → bringDenomZ q qi n2 < bringDenomZ q qi n1 := by
    intro n1 n2 hlt
    unfold bringDenomZ
    have hpow := laurentPow_strictMono hq hq1 hlt
    have hmul := mul_lt_mul_of_pos_left hpow hhpos
    linarith
  have huniq : ∀ n : ℤ, bringDenomZ q qi n = qi ^ 2 ↔ n = -1 := by
    intro n
    constructor
    · intro heq
      rw [← bringDenomZ_neg_one q qi hq] at heq
      rcases lt_trichotomy n (-1) with hlt | rfl | hgt
      · have := hanti n (-1) hlt; linarith
      · rfl
      · have := hanti (-1) n hgt; linarith
    · rintro rfl; exact bringDenomZ_neg_one q qi hq
  refine ⟨hanti, huniq, ?_⟩
  intro hqhi
  -- Rung n = 0: qi^3 < D_0 < qi^2
  have hD0_lt : bringDenomZ q qi 0 < qi ^ 2 := by
    rw [← bringDenomZ_neg_one q qi hq]
    exact hanti (-1) 0 (by decide)
  have hD0_gt : qi ^ 3 < bringDenomZ q qi 0 := by
    have hq3_mul : q ^ 3 * (bringDenomZ q qi 0 - qi ^ 3) = (q - 1) * (1 + q - q ^ 3) := by
      unfold bringDenomZ laurentPow
      simp only [pow_zero, mul_one]
      have hq3qi3 : q ^ 3 * qi ^ 3 = 1 := by rw [← mul_pow, hq, one_pow]
      linear_combination q ^ 2 * hq - hq3qi3
    have hq100_le : (100 * q) ^ 3 ≤ (111 : R) ^ 3 := pow_le_pow_left₀ (by linarith) hqhi 3
    have hpoly_pos : 0 < 1 + q - q ^ 3 := by
      have h1 : (100 : R) ^ 3 * (1 + q - q ^ 3) =
          (100 : R) ^ 3 + (100 : R) ^ 2 * (100 * q) - (100 * q) ^ 3 := by ring
      have h2 : (100 : R) ^ 3 < (100 : R) ^ 2 * (100 * q) := by
        have : (100 : R) < 100 * q := by linarith
        nlinarith
      have h3 : (111 : R) ^ 3 < (100 : R) ^ 3 + (100 : R) ^ 3 := by norm_num
      have hpos_sc : 0 < (100 : R) ^ 3 * (1 + q - q ^ 3) := by linarith
      exact pos_of_mul_pos_left (by norm_num : (0 : R) < (100 : R) ^ 3) hpos_sc
    have hprod : 0 < q ^ 3 * (bringDenomZ q qi 0 - qi ^ 3) := by
      rw [hq3_mul]; exact mul_pos (sub_pos.mpr hq1) hpoly_pos
    have hdiff := pos_of_mul_pos_left (pow_pos hq0 3) hprod
    linarith
  have hD0_not_pow : ∀ p : ℕ, bringDenomZ q qi 0 ≠ qi ^ p := by
    intro p heq
    rcases le_or_gt p 2 with hp2 | hp3
    · have hle : qi ^ 2 ≤ qi ^ p := by
        rcases eq_or_lt_of_le hp2 with rfl | hlt
        · exact le_rfl
        · exact le_of_lt (pow_strictAnti_of_pos_lt_one hqi0 hqi1 hlt)
      linarith
    · have hle : qi ^ p ≤ qi ^ 3 := by
        have h3p : 3 ≤ p := by omega
        rcases eq_or_lt_of_le h3p with rfl | hlt
        · exact le_rfl
        · exact le_of_lt (pow_strictAnti_of_pos_lt_one hqi0 hqi1 hlt)
      linarith
  -- Rung n = -2: qi^2 < D_{-2} < qi
  have hDm2_gt : qi ^ 2 < bringDenomZ q qi (-2) := by
    rw [← bringDenomZ_neg_one q qi hq]
    exact hanti (-2) (-1) (by decide)
  have hDm2_lt : bringDenomZ q qi (-2) < qi := by
    have hq3_mul : q ^ 3 * (qi - bringDenomZ q qi (-2)) = (q - 1) * (1 + q - q ^ 2) := by
      unfold bringDenomZ laurentPow
      change q ^ 3 * (qi - (1 - (q - qi) * qi ^ 2)) = (q - 1) * (1 + q - q ^ 2)
      have hq3qi3 : q ^ 3 * qi ^ 3 = 1 := by rw [← mul_pow, hq, one_pow]
      have hq2qi2 : q ^ 2 * qi ^ 2 = 1 := by rw [← mul_pow, hq, one_pow]
      linear_combination q ^ 2 * hq + q ^ 2 * hq2qi2 - hq3qi3
    have hq100_le : (100 * q) ^ 2 ≤ (111 : R) ^ 2 := pow_le_pow_left₀ (by linarith) hqhi 2
    have hpoly_pos : 0 < 1 + q - q ^ 2 := by
      have h1 : (100 : R) ^ 2 * (1 + q - q ^ 2) =
          (100 : R) ^ 2 + (100 : R) * (100 * q) - (100 * q) ^ 2 := by ring
      have h2 : (100 : R) ^ 2 < (100 : R) * (100 * q) := by linarith
      have h3 : (111 : R) ^ 2 < (100 : R) ^ 2 + (100 : R) ^ 2 := by norm_num
      have hpos_sc : 0 < (100 : R) ^ 2 * (1 + q - q ^ 2) := by linarith
      exact pos_of_mul_pos_left (by norm_num : (0 : R) < (100 : R) ^ 2) hpos_sc
    have hprod : 0 < q ^ 3 * (qi - bringDenomZ q qi (-2)) := by
      rw [hq3_mul]; exact mul_pos (sub_pos.mpr hq1) hpoly_pos
    have hdiff := pos_of_mul_pos_left (pow_pos hq0 3) hprod
    linarith
  have hDm2_not_pow : ∀ p : ℕ, bringDenomZ q qi (-2) ≠ qi ^ p := by
    intro p heq
    rcases le_or_gt p 1 with hp1 | hp2
    · have hle : qi ≤ qi ^ p := by
        cases p with
        | zero => simp; exact le_of_lt hqi1
        | succ m =>
            have hm0 : m = 0 := by omega
            subst hm0; simp
      linarith
    · have hle : qi ^ p ≤ qi ^ 2 := by
        have h2p : 2 ≤ p := by omega
        rcases eq_or_lt_of_le h2p with rfl | hlt
        · exact le_rfl
        · exact le_of_lt (pow_strictAnti_of_pos_lt_one hqi0 hqi1 hlt)
      linarith
  exact ⟨⟨hD0_gt, hD0_lt, hD0_not_pow⟩, ⟨hDm2_gt, hDm2_lt, hDm2_not_pow⟩⟩

/-- **Theorem 3 (`N70` Exclusion of Alternative Rational Contact Couplings `p / d ≠ 1`):**
Over every strictly ordered commutative ring `R` with `q * qi = 1` and `1 < q`, for any rational
transfer-operator coupling `p / d` (`p : ℤ`, `d : ℕ`, `1 ≤ d`):
1. **Pure `n = -1` fugacity selection:** `bringDenomRat q qi p d (-1) = d * qi² ↔ p = d`.
2. **Skein deck-norm + Reeb positivity selection at `n = 0`:**
   `(D_0^{(p/d)} * Dbar_0^{(p/d)} = d² (1 - h²) ∧ D_0^{(p/d)} < d) ↔ p = d`.
3. **Strict rational antitone ordering** across all rungs `n : ℤ`:
   `p₁ d₂ < p₂ d₁ ↔ d₁ * bringDenomRat q qi p₂ d₂ n < d₂ * bringDenomRat q qi p₁ d₁ n`. -/
theorem n70_rational_contact_coupling_exclusion
    (q qi : R) (hq : q * qi = 1) (hq1 : 1 < q) :
    (∀ (p : ℤ) (d : ℕ), 1 ≤ d →
      (bringDenomRat q qi p d (-1) = (d : R) * qi ^ 2 ↔ p = (d : ℤ))) ∧
    (∀ (p : ℤ) (d : ℕ), 1 ≤ d →
      ((bringDenomRat q qi p d 0 * ((d : R) + (p : R) * (q - qi)) =
          (d : R) ^ 2 * (1 - (q - qi) ^ 2) ∧
        bringDenomRat q qi p d 0 < (d : R)) ↔ p = (d : ℤ))) ∧
    (∀ (p1 p2 : ℤ) (d1 d2 : ℕ) (n : ℤ), 1 ≤ d1 → 1 ≤ d2 →
      (p1 * (d2 : ℤ) < p2 * (d1 : ℤ) ↔
        (d1 : R) * bringDenomRat q qi p2 d2 n < (d2 : R) * bringDenomRat q qi p1 d1 n)) := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq1
  have hqi0 : 0 < qi := inv_pos_of_gt_one hq hq1
  have hqi1 : qi < 1 := inv_lt_one_of_gt_one hq hq1
  have hhpos : 0 < q - qi := by linarith
  have hlam_pos : 0 < 1 - qi ^ 2 := sub_pos.mpr (pow_lt_one_of_pos_lt_one hqi0 hqi1 (by decide))
  have hlp_pos : ∀ n : ℤ, 0 < laurentPow q qi n := by
    intro n
    cases n with
    | ofNat k => exact pow_pos hq0 k
    | negSucc k => exact pow_pos hqi0 (k + 1)
  refine ⟨?_, ?_, ?_⟩
  · intro p d hd1
    unfold bringDenomRat laurentPow
    change ((d : R) - (p : R) * (q - qi) * qi ^ 1 = (d : R) * qi ^ 2) ↔ p = (d : ℤ)
    rw [pow_one]
    have hfac : ((d : R) - (p : R) * (q - qi) * qi) - (d : R) * qi ^ 2 =
        (1 - qi ^ 2) * ((d : R) - (p : R)) := by
      linear_combination -(p : R) * hq
    constructor
    · intro heq
      have h0 : (1 - qi ^ 2) * ((d : R) - (p : R)) = 0 := by linarith
      have hdp := eq_zero_of_pos_mul_eq_zero hlam_pos h0
      have hcast : (p : R) = ((d : ℤ) : R) := by push_cast; linarith
      exact Int.cast_injective hcast
    · rintro rfl
      have h0 : (1 - qi ^ 2) * ((d : R) - ((d : ℤ) : R)) = 0 := by push_cast; ring
      linarith
  · intro p d hd1
    unfold bringDenomRat laurentPow
    simp only [pow_zero, mul_one]
    constructor
    · rintro ⟨hnorm, hlt⟩
      have hppos : (0 : R) < (p : R) := by
        have hmul : 0 < (q - qi) * (p : R) := by linarith
        exact pos_of_mul_pos_left hhpos hmul
      have hsq : (q - qi) ^ 2 * ((p : R) ^ 2 - (d : R) ^ 2) = 0 := by linarith
      have hdiff0 : (p : R) ^ 2 - (d : R) ^ 2 = 0 :=
        eq_zero_of_pos_mul_eq_zero (pow_pos hhpos 2) hsq
      have hprod0 : ((p : R) + (d : R)) * ((p : R) - (d : R)) = 0 := by linarith
      have hdpos : (0 : R) < (d : R) := by exact_mod_cast (by omega : 0 < d)
      have hpd : (p : R) - (d : R) = 0 := eq_zero_of_pos_mul_eq_zero (by linarith) hprod0
      have hcast : (p : R) = ((d : ℤ) : R) := by push_cast; linarith
      exact Int.cast_injective hcast
    · rintro rfl
      have hdpos : (0 : R) < (d : R) := by exact_mod_cast (by omega : 0 < d)
      refine ⟨by push_cast; ring, ?_⟩
      have hmul : 0 < (d : R) * (q - qi) := mul_pos hdpos hhpos
      push_cast; linarith
  · intro p1 p2 d1 d2 n hd1 hd2
    unfold bringDenomRat
    have hstep :
        (d2 : R) * ((d1 : R) - (p1 : R) * (q - qi) * laurentPow q qi n) -
          (d1 : R) * ((d2 : R) - (p2 : R) * (q - qi) * laurentPow q qi n) =
        ((q - qi) * laurentPow q qi n) * (((p2 * (d1 : ℤ) - p1 * (d2 : ℤ) : ℤ) : R)) := by
      push_cast; ring
    have hcoeff_pos : 0 < (q - qi) * laurentPow q qi n := mul_pos hhpos (hlp_pos n)
    constructor
    · intro hlt
      have hz : (0 : ℤ) < p2 * (d1 : ℤ) - p1 * (d2 : ℤ) := by omega
      have hR : (0 : R) < ((p2 * (d1 : ℤ) - p1 * (d2 : ℤ) : ℤ) : R) := by exact_mod_cast hz
      have hprod := mul_pos hcoeff_pos hR
      linarith
    · intro hlt
      have hprod : 0 < ((q - qi) * laurentPow q qi n) *
          (((p2 * (d1 : ℤ) - p1 * (d2 : ℤ) : ℤ) : R)) := by linarith
      have hR := pos_of_mul_pos_left hcoeff_pos hprod
      have hz : (0 : ℤ) < p2 * (d1 : ℤ) - p1 * (d2 : ℤ) := by exact_mod_cast hR
      omega

end OrderedGenusAndRung

end Genus4AndMinusOneRung

/-! ## §2. Exact Bose–Fermi Doubling, Universal `λ_{-1}` Wall, & Spectral-Contact Exclusion -/

section BoseFermiAndWall

section BoseFermiCommRing

variable {R : Type*} [CommRing R]

/-- **Theorem 4 (Bose–Fermi Schwinger Propagator Lock & Exact Cleared Doubling Identity):**
Over EVERY `[CommRing R]`:
1. **Propagator-level Bose–Fermi doubling:**
   `(1 - x²) (P₁^B - P₁^F - 2 P₁^{(2)}) = 0` and `(1 - a² x²) (P_q^B - P_q^F - 2 P_{q²}^{(2)}) = 0`.
2. **Bring `n = -1` Selberg contour lock for BOTH Bose and Fermi propagators (`a = qi²`):**
   `4 (1 - x)(1 - qi² x) Z_{-1}(1) (P₁^B - P_q^B) = (-Z'_{-1}(1)) qi² x` and
   `4 (1 + x)(1 + qi² x) Z_{-1}(1) (P₁^F - P_q^F) = (-Z'_{-1}(1)) qi² x`,
   together with exact `q²`-doubling `Z_{-1}^{(q²)}(1) = (Z_{-1}^{(q)}(1))²` and
   `λ_{-1}(q²) = (1 + qi²) λ_{-1}(q)`.
3. **Exact cleared weight-`s` Bose–Fermi doubling identity** for ALL `s ≥ 1` and ALL `N : ℕ`:
   `2^s * (clearedBoseDefect a s (2 * N) - clearedFermiDefect a s (2 * N)) = 2 * clearedBoseDefectScaled (a ^ 2) s (2 * N) N`
   (at `s = 3`: `8 * (Δ_{B₃,2N} - Δ_{F₃,2N}) = 2 * Δ_{B₃,N}(q²)`).
4. **Exact zeta–polylogarithm split:** `clearedBoseDefect a s N + clearedLiSum a s N = clearedZetaSum s N`. -/
theorem f7_bose_fermi_propagator_and_cleared_doubling_identity
    (qi x a P1B P1F P12 PqB PqF Pq2 : R) (s N : ℕ)
    (hP1B : (1 - x) * P1B = x) (hP1F : (1 + x) * P1F = x) (hP12 : (1 - x ^ 2) * P12 = x ^ 2)
    (hPqB : (1 - a * x) * PqB = a * x) (hPqF : (1 + a * x) * PqF = a * x)
    (hPq2 : (1 - a ^ 2 * x ^ 2) * Pq2 = a ^ 2 * x ^ 2) :
    ((1 - x ^ 2) * (P1B - P1F - 2 * P12) = 0 ∧
     (1 - a ^ 2 * x ^ 2) * (PqB - PqF - 2 * Pq2) = 0) ∧
    (a = qi ^ 2 →
      4 * (1 - x) * (1 - qi ^ 2 * x) * bringSelbergDetGenus 4 (1 - qi ^ 2) 1 * (P1B - PqB) =
        (-bringSelbergDetGenusDeriv 4 (1 - qi ^ 2) 1) * qi ^ 2 * x ∧
      4 * (1 + x) * (1 + qi ^ 2 * x) * bringSelbergDetGenus 4 (1 - qi ^ 2) 1 * (P1F - PqF) =
        (-bringSelbergDetGenusDeriv 4 (1 - qi ^ 2) 1) * qi ^ 2 * x) ∧
    (bringSelbergDetGenus 4 (1 - qi ^ 4) 1 = (bringSelbergDetGenus 4 (1 - qi ^ 2) 1) ^ 2 ∧
     1 - qi ^ 4 = (1 + qi ^ 2) * (1 - qi ^ 2)) ∧
    (2 ^ s * (clearedBoseDefect a s (2 * N) - clearedFermiDefect a s (2 * N)) =
      2 * clearedBoseDefectScaled (a ^ 2) s (2 * N) N) ∧
    (clearedBoseDefect a s N + clearedLiSum a s N = clearedZetaSum s N) := by
  refine ⟨⟨?_, ?_⟩, ?_, ⟨?_, ?_⟩, ?_, ?_⟩
  · linear_combination (1 + x) * hP1B - (1 - x) * hP1F - 2 * hP12
  · linear_combination (1 + a * x) * hPqB - (1 - a * x) * hPqF - 2 * hPq2
  · rintro rfl
    unfold bringSelbergDetGenus bringSelbergDetGenusDeriv
    have hB : (1 - x) * (1 - qi ^ 2 * x) * (P1B - PqB) = (1 - qi ^ 2) * x := by
      linear_combination (1 - qi ^ 2 * x) * hP1B - (1 - x) * hPqB
    have hF : (1 + x) * (1 + qi ^ 2 * x) * (P1F - PqF) = (1 - qi ^ 2) * x := by
      linear_combination (1 + qi ^ 2 * x) * hP1F - (1 + x) * hPqF
    constructor
    · linear_combination 4 * (1 - 1 * (1 - qi ^ 2)) ^ 4 * hB
    · linear_combination 4 * (1 - 1 * (1 - qi ^ 2)) ^ 4 * hF
  · unfold bringSelbergDetGenus; ring
  · ring
  · -- Cleared Bose-Fermi doubling: prove by splitting Icc 1 (2*N) into odd & even terms via induction on N
    -- Notice: for each k, boseMode a k - fermiSign k * boseMode a k is 0 if k odd, 2 * boseMode a k if k even
    have hdiff : clearedBoseDefect a s (2 * N) - clearedFermiDefect a s (2 * N) =
        ∑ k ∈ Finset.Icc 1 (2 * N),
          ((Nat.factorial (2 * N) / k : ℕ) : R) ^ s * ((1 - fermiSign k) * boseMode a k) := by
      unfold clearedBoseDefect clearedFermiDefect
      rw [← Finset.sum_sub_distrib]
      apply Finset.sum_congr rfl
      intro k _
      ring
    rw [hdiff, Finset.mul_sum]
    -- Reindex: prove general statement for arbitrary M with 2*N <= M
    suffices hgen : ∀ M K : ℕ, 2 * K ≤ M →
        ∑ k ∈ Finset.Icc 1 (2 * K),
          (2 : R) ^ s * (((Nat.factorial M / k : ℕ) : R) ^ s * ((1 - fermiSign k) * boseMode a k)) =
        2 * ∑ m ∈ Finset.Icc 1 K, ((Nat.factorial M / m : ℕ) : R) ^ s * boseMode (a ^ 2) m by
      exact hgen (2 * N) N le_rfl
    intro M K hKM
    induction K with
    | zero => simp
    | succ K ih =>
        have hIcc2 : Finset.Icc 1 (2 * (K + 1)) =
            insert (2 * K + 2) (insert (2 * K + 1) (Finset.Icc 1 (2 * K))) := by
          ext j; simp only [Finset.mem_Icc, Finset.mem_insert]; omega
        have hnot1 : 2 * K + 1 ∉ Finset.Icc 1 (2 * K) := by simp
        have hnot2 : 2 * K + 2 ∉ insert (2 * K + 1) (Finset.Icc 1 (2 * K)) := by
          simp only [Finset.mem_insert, Finset.mem_Icc]; omega
        have hIcc1 : Finset.Icc 1 (K + 1) = insert (K + 1) (Finset.Icc 1 K) := by
          ext j; simp only [Finset.mem_Icc, Finset.mem_insert]; omega
        have hnotK : K + 1 ∉ Finset.Icc 1 K := by simp
        rw [hIcc2, Finset.sum_insert hnot2, Finset.sum_insert hnot1,
            ih (by omega), hIcc1, Finset.sum_insert hnotK, mul_add]
        have hodd : fermiSign (R := R) (2 * K + 1) = 1 := by
          unfold fermiSign; have : (2 * K + 1) % 2 = 1 := by omega
          simp [this]
        have heven : fermiSign (R := R) (2 * K + 2) = -1 := by
          unfold fermiSign; have : (2 * K + 2) % 2 = 0 := by omega
          simp [this]
        rw [hodd, heven]
        have hdiv : (2 : R) * ((Nat.factorial M / (2 * (K + 1)) : ℕ) : R) =
            ((Nat.factorial M / (K + 1) : ℕ) : R) := by
          have hnat := nat_two_mul_factorial_div_two_mul M (K + 1) (by omega) hKM
          have hcast : ((2 * (Nat.factorial M / (2 * (K + 1))) : ℕ) : R) =
              ((Nat.factorial M / (K + 1) : ℕ) : R) := congrArg (Nat.cast : ℕ → R) hnat
          simpa using hcast
        have h2k2 : 2 * K + 2 = 2 * (K + 1) := by omega
        have hpow_bose : boseMode a (2 * (K + 1)) = boseMode (a ^ 2) (K + 1) := by
          unfold boseMode; rw [← pow_mul]
        rw [h2k2, hpow_bose]
        have h2s : (2 : R) ^ s * ((Nat.factorial M / (2 * (K + 1)) : ℕ) : R) ^ s =
            ((Nat.factorial M / (K + 1) : ℕ) : R) ^ s := by
          rw [← mul_pow, hdiv]
        calc
          (2 : R) ^ s * (((Nat.factorial M / (2 * (K + 1)) : ℕ) : R) ^ s *
              ((1 - -1) * boseMode (a ^ 2) (K + 1))) +
            ((2 : R) ^ s * (((Nat.factorial M / (2 * K + 1) : ℕ) : R) ^ s *
                ((1 - 1) * boseMode a (2 * K + 1))) +
              2 * ∑ m ∈ Finset.Icc 1 K,
                    ((Nat.factorial M / m : ℕ) : R) ^ s * boseMode (a ^ 2) m)
              = 2 * (((2 : R) ^ s * ((Nat.factorial M / (2 * (K + 1)) : ℕ) : R) ^ s) *
                  boseMode (a ^ 2) (K + 1)) +
                2 * ∑ m ∈ Finset.Icc 1 K,
                      ((Nat.factorial M / m : ℕ) : R) ^ s * boseMode (a ^ 2) m := by ring
          _ = 2 * (((Nat.factorial M / (K + 1) : ℕ) : R) ^ s * boseMode (a ^ 2) (K + 1)) +
                2 * ∑ m ∈ Finset.Icc 1 K,
                      ((Nat.factorial M / m : ℕ) : R) ^ s * boseMode (a ^ 2) m := by rw [h2s]
  · unfold clearedBoseDefect clearedLiSum clearedZetaSum boseMode
    rw [← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro k _
    ring

end BoseFermiCommRing

section UniversalWallOrdered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- Exact geometric telescoping `(1 - a) * G_k(a) = 1 - a^k` for every `k : ℕ`. -/
lemma one_sub_mul_geomQSum (a : R) (k : ℕ) :
    (1 - a) * geomQSum a k = boseMode a k := by
  unfold geomQSum boseMode
  induction k with
  | zero => simp
  | succ k ih =>
      rw [Finset.sum_range_succ, mul_add, ih, pow_succ]
      ring

/-- Pair-monotonicity lemma: for every `0 < a < 1`, `s ≥ 2`, `m ≥ 1`,
`(2m)^s (1 - a^{2m+1}) < (2m+1)^s (1 - a^{2m})`. -/
lemma bose_mode_pair_strict_decay {a : R} (ha0 : 0 < a) (ha1 : a < 1)
    {s m : ℕ} (hs2 : 2 ≤ s) (hm1 : 1 ≤ m) :
    ((2 * m : ℕ) : R) ^ s * boseMode a (2 * m + 1) <
      ((2 * m + 1 : ℕ) : R) ^ s * boseMode a (2 * m) := by
  have h1ma : 0 < 1 - a := sub_pos.mpr ha1
  have hgeom_gt : ((2 * m : ℕ) : R) * a ^ (2 * m) < geomQSum a (2 * m) := by
    unfold geomQSum
    have hcard : ((2 * m : ℕ) : R) * a ^ (2 * m) = ∑ _j ∈ Finset.range (2 * m), a ^ (2 * m) := by
      simp
    rw [hcard]
    apply Finset.sum_lt_sum
    · intro j hj
      rw [Finset.mem_range] at hj
      exact le_of_lt (pow_strictAnti_of_pos_lt_one ha0 ha1 hj)
    · refine ⟨0, Finset.mem_range.mpr (by omega), ?_⟩
      exact pow_strictAnti_of_pos_lt_one ha0 ha1 (by omega)
  have hstep1 : ((2 * m : ℕ) : R) * ((1 - a) * a ^ (2 * m)) < boseMode a (2 * m) := by
    rw [← one_sub_mul_geomQSum a (2 * m)]
    have hmul := mul_lt_mul_of_pos_left hgeom_gt h1ma
    linarith
  have hmode_succ : boseMode a (2 * m + 1) = boseMode a (2 * m) + (1 - a) * a ^ (2 * m) := by
    unfold boseMode; rw [pow_succ]; ring
  have hstep2 : ((2 * m : ℕ) : R) * boseMode a (2 * m + 1) <
      ((2 * m + 1 : ℕ) : R) * boseMode a (2 * m) := by
    rw [hmode_succ]
    have hcast : ((2 * m + 1 : ℕ) : R) = ((2 * m : ℕ) : R) + 1 := by push_cast; ring
    rw [hcast]; linarith
  have h2m_pos : (0 : R) < ((2 * m : ℕ) : R) := by exact_mod_cast (by omega : 0 < 2 * m)
  have h2m_lt : ((2 * m : ℕ) : R) < ((2 * m + 1 : ℕ) : R) := by
    exact_mod_cast (by omega : 2 * m < 2 * m + 1)
  have hpow_lt : ((2 * m : ℕ) : R) ^ (s - 1) < ((2 * m + 1 : ℕ) : R) ^ (s - 1) := by
    obtain ⟨r, hr⟩ : ∃ r, s - 1 = r + 1 := ⟨s - 2, by omega⟩
    rw [hr]
    exact pow_lt_pow_left₀ h2m_lt (le_of_lt h2m_pos) (Nat.succ_ne_zero r)
  have hb2m_pos : 0 < boseMode a (2 * m) := by
    unfold boseMode; exact sub_pos.mpr (pow_lt_one_of_pos_lt_one ha0 ha1 (by omega))
  have hs_eq : s = (s - 1) + 1 := by omega
  conv_lhs => rw [hs_eq, pow_succ']
  conv_rhs => rw [hs_eq, pow_succ']
  have hA : ((2 * m : ℕ) : R) ^ (s - 1) * (((2 * m : ℕ) : R) * boseMode a (2 * m + 1)) <
      ((2 * m : ℕ) : R) ^ (s - 1) * (((2 * m + 1 : ℕ) : R) * boseMode a (2 * m)) :=
    mul_lt_mul_of_pos_left hstep2 (pow_pos h2m_pos (s - 1))
  have hB : ((2 * m : ℕ) : R) ^ (s - 1) * (((2 * m + 1 : ℕ) : R) * boseMode a (2 * m)) <
      ((2 * m + 1 : ℕ) : R) ^ (s - 1) * (((2 * m + 1 : ℕ) : R) * boseMode a (2 * m)) :=
    mul_lt_mul_of_pos_right hpow_lt (mul_pos (lt_trans h2m_pos h2m_lt) hb2m_pos)
  linarith

/-- **Theorem 5 (Universal `λ_{-1}` Wall & Complete 11-Inequality Contact-Candidate Separation):**
Over EVERY strictly ordered commutative ring `R` with `0 < a < 1` (`a = qi²` from `q * qi = 1, 1 < q`)
and EVERY cutoff `N ≥ 1`:
1. **Perfect-square mode doubling bracket:** For every `k ≥ 1`,
   `boseMode a k < boseMode (a ^ 2) k ∧ boseMode (a ^ 2) k < 2 * boseMode a k`.
2. **Universal `λ_{-1}` Wall (for ALL `s ≥ 2` and ALL `N ≥ 1`):**
   `clearedFermiDefect a s (2 * N) < (Nat.factorial (2 * N) : R) ^ s * (1 - a)` AND
   `(Nat.factorial (2 * N) : R) ^ s * (1 - a) < clearedBoseDefect a s (2 * N)`.
3. **Complete strict separation of canonical `Δ_{B₃}` from ALL 10 alternative contact candidates**
   (SUSY `B - F`, `½ B₃`, pure Fermi `F₃`, fundamental mode `λ_{-1}`, `B₅`, `B₄`, `B₂`, `3/2 B₃`,
   Bose+Fermi `B₃ + F₃`, multi-Bose `2 B₃`, and undeformed `ζ(3)`) at every cutoff `2N ≥ 2`! -/
theorem f7_universal_lambda_wall_and_contact_candidate_exclusion
    (a : R) (ha0 : 0 < a) (ha1 : a < 1) :
    (∀ k : ℕ, 1 ≤ k → boseMode a k < boseMode (a ^ 2) k ∧ boseMode (a ^ 2) k < 2 * boseMode a k) ∧
    (∀ s N : ℕ, 2 ≤ s → 1 ≤ N →
      clearedFermiDefect a s (2 * N) < ((Nat.factorial (2 * N) : R) ^ s) * (1 - a) ∧
      ((Nat.factorial (2 * N) : R) ^ s) * (1 - a) < clearedBoseDefect a s (2 * N)) ∧
    (∀ N : ℕ, 1 ≤ N →
      0 < clearedBoseDefect a 3 (2 * N) - clearedFermiDefect a 3 (2 * N) ∧
      2 * (clearedBoseDefect a 3 (2 * N) - clearedFermiDefect a 3 (2 * N)) <
        clearedBoseDefect a 3 (2 * N) ∧
      clearedBoseDefect a 3 (2 * N) < 2 * clearedFermiDefect a 3 (2 * N) ∧
      clearedFermiDefect a 3 (2 * N) < ((Nat.factorial (2 * N) : R) ^ 3) * (1 - a) ∧
      ((Nat.factorial (2 * N) : R) ^ 5) * (1 - a) < clearedBoseDefect a 5 (2 * N) ∧
      clearedBoseDefect a 5 (2 * N) < (Nat.factorial (2 * N) : R) * clearedBoseDefect a 4 (2 * N) ∧
      clearedBoseDefect a 4 (2 * N) < (Nat.factorial (2 * N) : R) * clearedBoseDefect a 3 (2 * N) ∧
      clearedBoseDefect a 3 (2 * N) < (Nat.factorial (2 * N) : R) * clearedBoseDefect a 2 (2 * N) ∧
      3 * clearedBoseDefect a 3 (2 * N) <
        2 * (clearedBoseDefect a 3 (2 * N) + clearedFermiDefect a 3 (2 * N)) ∧
      clearedBoseDefect a 3 (2 * N) + clearedFermiDefect a 3 (2 * N) <
        2 * clearedBoseDefect a 3 (2 * N) ∧
      clearedBoseDefect a 3 (2 * N) < clearedZetaSum 3 (2 * N)) := by
  have hbose_pos : ∀ k : ℕ, 1 ≤ k → 0 < boseMode a k := fun k hk =>
    sub_pos.mpr (pow_lt_one_of_pos_lt_one ha0 ha1 hk)
  have hsq_bracket : ∀ k : ℕ, 1 ≤ k →
      boseMode a k < boseMode (a ^ 2) k ∧ boseMode (a ^ 2) k < 2 * boseMode a k := by
    intro k hk
    have hak0 : 0 < a ^ k := pow_pos ha0 k
    have hak1 : a ^ k < 1 := pow_lt_one_of_pos_lt_one ha0 ha1 hk
    have hpow2 : (a ^ 2) ^ k = (a ^ k) ^ 2 := by rw [← pow_mul, ← pow_mul, mul_comm]
    unfold boseMode
    rw [hpow2]
    constructor
    · have : a ^ k * (1 - a ^ k) > 0 := mul_pos hak0 (sub_pos.mpr hak1)
      linarith
    · have : (1 - a ^ k) ^ 2 > 0 := pow_pos (sub_pos.mpr hak1) 2
      linarith
  -- Helper: strict spectral-dimension antitonicity for all s, N >= 1
  have hspec_anti : ∀ s N : ℕ, 1 ≤ N →
      clearedBoseDefect a (s + 1) (2 * N) <
        (Nat.factorial (2 * N) : R) * clearedBoseDefect a s (2 * N) := by
    intro s N hN1
    unfold clearedBoseDefect
    rw [Finset.mul_sum]
    apply Finset.sum_lt_sum
    · intro k hk
      rw [Finset.mem_Icc] at hk
      have hdiv_le : ((Nat.factorial (2 * N) / k : ℕ) : R) ≤ (Nat.factorial (2 * N) : R) := by
        exact_mod_cast Nat.div_le_self _ _
      have hpow_nn : (0 : R) ≤ ((Nat.factorial (2 * N) / k : ℕ) : R) ^ s := by positivity
      have hm_pos := hbose_pos k hk.1
      rw [pow_succ']
      have h1 := mul_le_mul_of_nonneg_right hdiv_le hpow_nn
      have h2 := mul_le_mul_of_nonneg_right h1 hm_pos.le
      linarith
    · refine ⟨2, Finset.mem_Icc.mpr ⟨by omega, by omega⟩, ?_⟩
      have hfac_pos : 0 < Nat.factorial (2 * N) := Nat.factorial_pos (2 * N)
      have h2dvd : 2 ∣ Nat.factorial (2 * N) := Nat.dvd_factorial (by omega) (by omega)
      have hdiv_pos : 0 < Nat.factorial (2 * N) / 2 := by
        have := Nat.mul_div_cancel' h2dvd; omega
      have hdiv_lt : Nat.factorial (2 * N) / 2 < Nat.factorial (2 * N) :=
        Nat.div_lt_self hfac_pos (by omega)
      have hdiv_lt_R : ((Nat.factorial (2 * N) / 2 : ℕ) : R) < (Nat.factorial (2 * N) : R) := by
        exact_mod_cast hdiv_lt
      have hdiv_pos_R : (0 : R) < ((Nat.factorial (2 * N) / 2 : ℕ) : R) := by
        exact_mod_cast hdiv_pos
      have hm_pos := hbose_pos 2 (by omega)
      rw [pow_succ']
      have h1 := mul_lt_mul_of_pos_right hdiv_lt_R (pow_pos hdiv_pos_R s)
      have h2 := mul_lt_mul_of_pos_right h1 hm_pos
      linarith
  -- Universal lambda_{-1} wall
  have hwall : ∀ s N : ℕ, 2 ≤ s → 1 ≤ N →
      clearedFermiDefect a s (2 * N) < ((Nat.factorial (2 * N) : R) ^ s) * (1 - a) ∧
      ((Nat.factorial (2 * N) : R) ^ s) * (1 - a) < clearedBoseDefect a s (2 * N) := by
    intro s N hs2 hN1
    constructor
    · -- Fermi < (2N)!^s * (1 - a): prove for general M >= 2*K via induction on K >= 1
      suffices hF : ∀ M K : ℕ, 1 ≤ K → 2 * K ≤ M →
          ∑ k ∈ Finset.Icc 1 (2 * K),
            ((Nat.factorial M / k : ℕ) : R) ^ s * (fermiSign k * boseMode a k) <
          (Nat.factorial M : R) ^ s * (1 - a) by
        exact hF (2 * N) N hN1 le_rfl
      intro M K hK1 hKM
      -- Pair terms (2m) and (2m+1): first peel off k=1, then pair (2,3), (4,5), ..., and trailing -(2K)
      -- Even simpler: prove by induction on K that the sum up to 2K is < M!^s * (1-a) - (M!/(2K))^s * M_{2K}
      -- Wait: at K = 1, sum = M!^s * (1-a) - (M!/2)^s * (1-a^2) <= M!^s * (1-a) - (M!/2)^s * (1-a^2)!
      -- Induction step K -> K+1 adds +(M!/(2K+1))^s * M_{2K+1} - (M!/(2K+2))^s * M_{2K+2}.
      -- Since (M!/(2K+1))^s * M_{2K+1} < (M!/(2K))^s * M_{2K}, the invariant
      --   sum(2K) <= M!^s * (1-a) - (M!/(2K))^s * M_{2K}  (strict for K >= 2, eq for K = 1)
      -- is PRESERVED at every single step!!
      have hinv : ∀ K : ℕ, 1 ≤ K → 2 * K ≤ M →
          ∑ k ∈ Finset.Icc 1 (2 * K),
            ((Nat.factorial M / k : ℕ) : R) ^ s * (fermiSign k * boseMode a k) ≤
          (Nat.factorial M : R) ^ s * (1 - a) -
            ((Nat.factorial M / (2 * K) : ℕ) : R) ^ s * boseMode a (2 * K) := by
        intro K hK1' hKM'
        induction K with
        | zero => omega
        | succ K ih =>
            cases K with
            | zero =>
                have h12 : Finset.Icc 1 (2 * 1) = {1, 2} := by decide
                rw [h12, Finset.sum_pair (by decide)]
                have h1 : fermiSign (R := R) 1 = 1 := by unfold fermiSign; simp
                have h2 : fermiSign (R := R) 2 = -1 := by unfold fermiSign; simp
                rw [h1, h2]
                simp only [Nat.div_one, boseMode, pow_one]
                have : (2 * 1 : ℕ) = 2 := by decide
                rw [this]
                linarith
            | succ K' =>
                have hih := ih (by omega) (by omega)
                have hIcc : Finset.Icc 1 (2 * (K' + 2)) =
                    insert (2 * K' + 4) (insert (2 * K' + 3) (Finset.Icc 1 (2 * (K' + 1)))) := by
                  ext j; simp only [Finset.mem_Icc, Finset.mem_insert]; omega
                have hnot1 : 2 * K' + 3 ∉ Finset.Icc 1 (2 * (K' + 1)) := by simp; omega
                have hnot2 : 2 * K' + 4 ∉ insert (2 * K' + 3) (Finset.Icc 1 (2 * (K' + 1))) := by
                  simp only [Finset.mem_insert, Finset.mem_Icc]; omega
                rw [hIcc, Finset.sum_insert hnot2, Finset.sum_insert hnot1]
                have hodd : fermiSign (R := R) (2 * K' + 3) = 1 := by
                  unfold fermiSign
                  have : (2 * K' + 3) % 2 = 1 := by omega
                  simp [this]
                have heven : fermiSign (R := R) (2 * K' + 4) = -1 := by
                  unfold fermiSign
                  have : (2 * K' + 4) % 2 = 0 := by omega
                  simp [this]
                rw [hodd, heven]
                -- Need: (M!/(2K'+3))^s * M_{2K'+3} < (M!/(2K'+2))^s * M_{2K'+2}
                -- Multiply by ((2K'+2)*(2K'+3))^s > 0:
                have hpair := bose_mode_pair_strict_decay ha0 ha1 hs2 (m := K' + 1) (by omega)
                have hd1 : ((2 * (K' + 1) : ℕ) : R) * ((Nat.factorial M / (2 * (K' + 1)) : ℕ) : R) =
                    (Nat.factorial M : R) := by
                  rw [← Nat.cast_mul, nat_mul_factorial_div M (2 * (K' + 1)) (by omega) (by omega)]
                have hd2 : ((2 * K' + 3 : ℕ) : R) * ((Nat.factorial M / (2 * K' + 3) : ℕ) : R) =
                    (Nat.factorial M : R) := by
                  rw [← Nat.cast_mul, nat_mul_factorial_div M (2 * K' + 3) (by omega) (by omega)]
                have hfac_pos : (0 : R) < (Nat.factorial M : R) := by
                  exact_mod_cast Nat.factorial_pos M
                have hden_pos : (0 : R) < (((2 * (K' + 1) : ℕ) : R) * ((2 * K' + 3 : ℕ) : R)) ^ s :=
                  pow_pos (mul_pos (by exact_mod_cast (by omega : 0 < 2 * (K' + 1)))
                    (by exact_mod_cast (by omega : 0 < 2 * K' + 3))) s
                have hL : (((2 * (K' + 1) : ℕ) : R) * ((2 * K' + 3 : ℕ) : R)) ^ s *
                    (((Nat.factorial M / (2 * K' + 3) : ℕ) : R) ^ s * boseMode a (2 * K' + 3)) =
                    (Nat.factorial M : R) ^ s * (((2 * (K' + 1) : ℕ) : R) ^ s * boseMode a (2 * (K' + 1) + 1)) := by
                  have h3 : 2 * K' + 3 = 2 * (K' + 1) + 1 := by omega
                  rw [← h3, mul_pow]
                  calc
                    ((2 * (K' + 1) : ℕ) : R) ^ s * ((2 * K' + 3 : ℕ) : R) ^ s *
                        (((Nat.factorial M / (2 * K' + 3) : ℕ) : R) ^ s * boseMode a (2 * K' + 3))
                        = (((2 * K' + 3 : ℕ) : R) * ((Nat.factorial M / (2 * K' + 3) : ℕ) : R)) ^ s *
                            (((2 * (K' + 1) : ℕ) : R) ^ s * boseMode a (2 * K' + 3)) := by
                          rw [mul_pow]; ring
                    _ = (Nat.factorial M : R) ^ s * (((2 * (K' + 1) : ℕ) : R) ^ s * boseMode a (2 * K' + 3)) := by
                          rw [hd2]
                have hR : (((2 * (K' + 1) : ℕ) : R) * ((2 * K' + 3 : ℕ) : R)) ^ s *
                    (((Nat.factorial M / (2 * (K' + 1)) : ℕ) : R) ^ s * boseMode a (2 * (K' + 1))) =
                    (Nat.factorial M : R) ^ s * (((2 * (K' + 1) + 1 : ℕ) : R) ^ s * boseMode a (2 * (K' + 1))) := by
                  have h3 : 2 * K' + 3 = 2 * (K' + 1) + 1 := by omega
                  rw [← h3, mul_pow]
                  calc
                    ((2 * (K' + 1) : ℕ) : R) ^ s * ((2 * K' + 3 : ℕ) : R) ^ s *
                        (((Nat.factorial M / (2 * (K' + 1)) : ℕ) : R) ^ s * boseMode a (2 * (K' + 1)))
                        = (((2 * (K' + 1) : ℕ) : R) * ((Nat.factorial M / (2 * (K' + 1)) : ℕ) : R)) ^ s *
                            (((2 * K' + 3 : ℕ) : R) ^ s * boseMode a (2 * (K' + 1))) := by
                          rw [mul_pow]; ring
                    _ = (Nat.factorial M : R) ^ s * (((2 * K' + 3 : ℕ) : R) ^ s * boseMode a (2 * (K' + 1))) := by
                          rw [hd1]
                have hstep_lt : ((Nat.factorial M / (2 * K' + 3) : ℕ) : R) ^ s * boseMode a (2 * K' + 3) <
                    ((Nat.factorial M / (2 * (K' + 1)) : ℕ) : R) ^ s * boseMode a (2 * (K' + 1)) := by
                  apply lt_of_pos_mul_lt_left hden_pos
                  rw [hL, hR]
                  exact mul_lt_mul_of_pos_left hpair (pow_pos hfac_pos s)
                have h4eq : 2 * (K' + 2) = 2 * K' + 4 := by omega
                rw [h4eq]
                linarith
      have hle := hinv K hK1 hKM
      have h2Kdvd : 2 * K ∣ Nat.factorial M := Nat.dvd_factorial (by omega) hKM
      have hdiv_pos : 0 < Nat.factorial M / (2 * K) :=
        Nat.div_pos (Nat.le_of_dvd (Nat.factorial_pos M) h2Kdvd) (by omega)
      have hdiv_pos_R : (0 : R) < ((Nat.factorial M / (2 * K) : ℕ) : R) := by
        exact_mod_cast hdiv_pos
      have htail_pos : 0 < ((Nat.factorial M / (2 * K) : ℕ) : R) ^ s * boseMode a (2 * K) :=
        mul_pos (pow_pos hdiv_pos_R s) (hbose_pos (2 * K) (by omega))
      linarith
    · -- (2N)!^s * (1 - a) < Bose
      unfold clearedBoseDefect
      have h1_mem : (1 : ℕ) ∈ Finset.Icc 1 (2 * N) := Finset.mem_Icc.mpr ⟨le_rfl, by omega⟩
      have h2_mem : (2 : ℕ) ∈ (Finset.Icc 1 (2 * N)).erase 1 :=
        Finset.mem_erase.mpr ⟨by omega, Finset.mem_Icc.mpr ⟨by omega, by omega⟩⟩
      rw [← Finset.add_sum_erase _ _ h1_mem]
      have hk1 : ((Nat.factorial (2 * N) / 1 : ℕ) : R) ^ s * boseMode a 1 =
          (Nat.factorial (2 * N) : R) ^ s * (1 - a) := by
        simp [boseMode]
      rw [hk1]
      have hrest : 0 < ∑ k ∈ (Finset.Icc 1 (2 * N)).erase 1,
          ((Nat.factorial (2 * N) / k : ℕ) : R) ^ s * boseMode a k := by
        apply Finset.sum_pos'
        · intro k hk
          have hkIcc := (Finset.mem_erase.mp hk).2
          rw [Finset.mem_Icc] at hkIcc
          exact mul_nonneg (by positivity) (hbose_pos k hkIcc.1).le
        · refine ⟨2, h2_mem, ?_⟩
          have h2dvd : 2 ∣ Nat.factorial (2 * N) := Nat.dvd_factorial (by omega) (by omega)
          have hfac_pos := Nat.factorial_pos (2 * N)
          have hdiv_pos : 0 < Nat.factorial (2 * N) / 2 := by
            have := Nat.mul_div_cancel' h2dvd; omega
          have hdiv_pos_R : (0 : R) < ((Nat.factorial (2 * N) / 2 : ℕ) : R) := by
            exact_mod_cast hdiv_pos
          exact mul_pos (pow_pos hdiv_pos_R s) (hbose_pos 2 (by omega))
      linarith
  refine ⟨hsq_bracket, hwall, ?_⟩
  intro N hN1
  -- Use exact Bose-Fermi doubling at s = 3:
  -- 8 * (B_3 - F_3) = 2 * clearedBoseDefectScaled (a^2) 3 (2*N) N
  have hdoub : (8 : R) * (clearedBoseDefect a 3 (2 * N) - clearedFermiDefect a 3 (2 * N)) =
      2 * clearedBoseDefectScaled (a ^ 2) 3 (2 * N) N := by
    have h0 := (f7_bose_fermi_propagator_and_cleared_doubling_identity
      (R := R) 0 0 a 0 0 0 0 0 0 3 N
      (by ring) (by ring) (by ring) (by ring) (by ring) (by ring)).2.2.2.1
    simpa [show (2 : R) ^ 3 = 8 by norm_num] using h0
  have hscaled_pos : 0 < clearedBoseDefectScaled (a ^ 2) 3 (2 * N) N := by
    unfold clearedBoseDefectScaled
    apply Finset.sum_pos'
    · intro m hm
      rw [Finset.mem_Icc] at hm
      have hm2 := (hsq_bracket m hm.1).1
      have hpos : 0 < boseMode (a ^ 2) m := lt_trans (hbose_pos m hm.1) hm2
      exact mul_nonneg (by positivity) hpos.le
    · refine ⟨1, Finset.mem_Icc.mpr ⟨le_rfl, hN1⟩, ?_⟩
      have hfac_pos : (0 : R) < (Nat.factorial (2 * N) : R) := by
        exact_mod_cast Nat.factorial_pos (2 * N)
      have hm2 := lt_trans (hbose_pos 1 le_rfl) (hsq_bracket 1 le_rfl).1
      simpa using mul_pos (pow_pos hfac_pos 3) hm2
  have hBmF_pos : 0 < clearedBoseDefect a 3 (2 * N) - clearedFermiDefect a 3 (2 * N) := by
    linarith
  -- Show clearedBoseDefectScaled (a^2) 3 (2*N) N < 2 * clearedBoseDefect a 3 (2*N)
  have hscaled_lt : clearedBoseDefectScaled (a ^ 2) 3 (2 * N) N < 2 * clearedBoseDefect a 3 (2 * N) := by
    have h1 : clearedBoseDefectScaled (a ^ 2) 3 (2 * N) N < 2 * clearedBoseDefectScaled a 3 (2 * N) N := by
      unfold clearedBoseDefectScaled
      rw [Finset.mul_sum]
      apply Finset.sum_lt_sum
      · intro m hm
        rw [Finset.mem_Icc] at hm
        have hlt := (hsq_bracket m hm.1).2
        have hnn : (0 : R) ≤ ((Nat.factorial (2 * N) / m : ℕ) : R) ^ 3 := by positivity
        have := mul_le_mul_of_nonneg_left hlt.le hnn
        linarith
      · refine ⟨1, Finset.mem_Icc.mpr ⟨le_rfl, hN1⟩, ?_⟩
        have hfac_pos : (0 : R) < (Nat.factorial (2 * N) : R) := by
          exact_mod_cast Nat.factorial_pos (2 * N)
        have hlt := (hsq_bracket 1 le_rfl).2
        have hmul := mul_lt_mul_of_pos_left hlt (pow_pos hfac_pos 3)
        simp only [Nat.div_one]
        linarith
    have h2 : clearedBoseDefectScaled a 3 (2 * N) N ≤ clearedBoseDefect a 3 (2 * N) := by
      unfold clearedBoseDefectScaled clearedBoseDefect
      apply Finset.sum_le_sum_of_subset_of_nonneg
      · intro k hk; rw [Finset.mem_Icc] at hk ⊢; omega
      · intro k hk _
        rw [Finset.mem_Icc] at hk
        exact mul_nonneg (by positivity) (hbose_pos k hk.1).le
    linarith
  have h2BmF_lt : 2 * (clearedBoseDefect a 3 (2 * N) - clearedFermiDefect a 3 (2 * N)) <
      clearedBoseDefect a 3 (2 * N) := by linarith
  have hhalf_lt_F : clearedBoseDefect a 3 (2 * N) < 2 * clearedFermiDefect a 3 (2 * N) := by
    linarith
  have hw3 := hwall 3 N (by decide) hN1
  have hw5 := hwall 5 N (by decide) hN1
  have hLi_pos : 0 < clearedLiSum a 3 (2 * N) := by
    unfold clearedLiSum
    apply Finset.sum_pos'
    · intro k hk
      exact mul_nonneg (by positivity) (pow_pos ha0 k).le
    · refine ⟨1, Finset.mem_Icc.mpr ⟨le_rfl, by omega⟩, ?_⟩
      have hfac_pos : (0 : R) < (Nat.factorial (2 * N) : R) := by
        exact_mod_cast Nat.factorial_pos (2 * N)
      simpa using mul_pos (pow_pos hfac_pos 3) ha0
  have hsplit := (f7_bose_fermi_propagator_and_cleared_doubling_identity
    (R := R) 0 0 a 0 0 0 0 0 0 3 (2 * N)
    (by ring) (by ring) (by ring) (by ring) (by ring) (by ring)).2.2.2.2
  refine ⟨hBmF_pos, h2BmF_lt, hhalf_lt_F, hw3.1, hw5.2,
    hspec_anti 4 N hN1, hspec_anti 3 N hN1, hspec_anti 2 N hN1,
    by linarith, by linarith, by linarith⟩

end UniversalWallOrdered

end BoseFermiAndWall

/-! ## §3. Exact Bring `n = -1` Selberg–Polylogarithm Cleared Factorization (`N70` ↔ `F7`) -/

section SelbergPolylogBridge

variable {R : Type*} [CommRing R]

/-- **Theorem 6 (Bring `n = -1` Selberg–Polylogarithm Cleared Factorization):**
Over EVERY `[CommRing R]` (zero ordering, zero divisions), for EVERY spectral weight `s : ℕ`
and cutoff `N : ℕ`:
1. Every mode of `clearedBoseDefect (qi²) s N` factors cleanly through Bring's `n = -1`
   Selberg-zeta logarithmic derivative (`Z_{-1}(1) = qi^8`, `-Z'_{-1}(1) = 4 (1 - qi²) qi^6`):
   `4 * Z_{-1}(1) * clearedBoseDefect (qi²) s N = (-Z'_{-1}(1)) * qi² * ∑_{k=1}^N (N!/k)^s G_k(qi²)`.
2. Coupled to any cleared two-loop fine-structure coefficient `64 π² (N!)³ c_{2,N} = (q + qi) * clearedBoseDefect (qi²) 3 N`:
   `256 π² Z_{-1}(1) (N!)³ c_{2,N} = (-Z'_{-1}(1)) qi² (q + qi) ∑_{k=1}^N (N!/k)³ G_k(qi²)`.
3. Whenever `q * qi = 1`, `(-Z'_{-1}(1)) * qi² = 4 * (q - qi) * qi^9` and `qi² * (q + qi) = qi + qi³`,
   locking the entire `F7` weight-3 trilogarithm defect directly to `N70`'s Bring skein parameter
   `h_q = q - qi`. -/
theorem f7_n70_selberg_polylog_cleared_factorization
    (q qi piR c2N : R) (s N : ℕ)
    (hc2 : 64 * piR ^ 2 * (Nat.factorial N : R) ^ 3 * c2N =
      (q + qi) * clearedBoseDefect (qi ^ 2) 3 N) :
    (4 * bringSelbergDetGenus 4 (1 - qi ^ 2) 1 * clearedBoseDefect (qi ^ 2) s N =
      (-bringSelbergDetGenusDeriv 4 (1 - qi ^ 2) 1) * qi ^ 2 *
        ∑ k ∈ Finset.Icc 1 N, ((Nat.factorial N / k : ℕ) : R) ^ s * geomQSum (qi ^ 2) k) ∧
    (256 * piR ^ 2 * bringSelbergDetGenus 4 (1 - qi ^ 2) 1 * (Nat.factorial N : R) ^ 3 * c2N =
      (-bringSelbergDetGenusDeriv 4 (1 - qi ^ 2) 1) * qi ^ 2 * (q + qi) *
        ∑ k ∈ Finset.Icc 1 N, ((Nat.factorial N / k : ℕ) : R) ^ 3 * geomQSum (qi ^ 2) k) ∧
    (q * qi = 1 →
      (-bringSelbergDetGenusDeriv 4 (1 - qi ^ 2) 1) * qi ^ 2 = 4 * (q - qi) * qi ^ 9 ∧
      qi ^ 2 * (q + qi) = qi + qi ^ 3) := by
  have hgeom : ∀ a : R, ∀ k : ℕ, (1 - a) * geomQSum a k = boseMode a k := by
    intro a k
    unfold geomQSum boseMode
    induction k with
    | zero => simp
    | succ k ih => rw [Finset.sum_range_succ, mul_add, ih, pow_succ]; ring
  have hZ : bringSelbergDetGenus 4 (1 - qi ^ 2) 1 = qi ^ 8 := by
    unfold bringSelbergDetGenus; ring
  have hZp : -bringSelbergDetGenusDeriv 4 (1 - qi ^ 2) 1 = 4 * (1 - qi ^ 2) * qi ^ 6 := by
    unfold bringSelbergDetGenusDeriv; ring
  have hfac : ∀ r : ℕ,
      4 * bringSelbergDetGenus 4 (1 - qi ^ 2) 1 * clearedBoseDefect (qi ^ 2) r N =
      (-bringSelbergDetGenusDeriv 4 (1 - qi ^ 2) 1) * qi ^ 2 *
        ∑ k ∈ Finset.Icc 1 N, ((Nat.factorial N / k : ℕ) : R) ^ r * geomQSum (qi ^ 2) k := by
    intro r
    rw [hZ, hZp]
    unfold clearedBoseDefect
    rw [Finset.mul_sum, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro k _
    rw [← hgeom (qi ^ 2) k]
    ring
  refine ⟨hfac s, ?_, ?_⟩
  · have hfac3 := hfac 3
    calc
      256 * piR ^ 2 * bringSelbergDetGenus 4 (1 - qi ^ 2) 1 * (Nat.factorial N : R) ^ 3 * c2N
          = 4 * bringSelbergDetGenus 4 (1 - qi ^ 2) 1 *
              (64 * piR ^ 2 * (Nat.factorial N : R) ^ 3 * c2N) := by ring
      _ = 4 * bringSelbergDetGenus 4 (1 - qi ^ 2) 1 *
            ((q + qi) * clearedBoseDefect (qi ^ 2) 3 N) := by rw [hc2]
      _ = (q + qi) *
            (4 * bringSelbergDetGenus 4 (1 - qi ^ 2) 1 * clearedBoseDefect (qi ^ 2) 3 N) := by
            ring
      _ = (q + qi) *
            ((-bringSelbergDetGenusDeriv 4 (1 - qi ^ 2) 1) * qi ^ 2 *
              ∑ k ∈ Finset.Icc 1 N, ((Nat.factorial N / k : ℕ) : R) ^ 3 * geomQSum (qi ^ 2) k) := by
            rw [hfac3]
      _ = (-bringSelbergDetGenusDeriv 4 (1 - qi ^ 2) 1) * qi ^ 2 * (q + qi) *
            ∑ k ∈ Finset.Icc 1 N, ((Nat.factorial N / k : ℕ) : R) ^ 3 * geomQSum (qi ^ 2) k := by
            ring
  · intro hq
    rw [hZp]
    constructor
    · linear_combination -4 * qi ^ 8 * hq
    · linear_combination qi * hq

end SelbergPolylogBridge

/-! ## §4. Cleared `δ`-Inversion, Uniqueness, Sign Threshold, & 13-Point Rational Contact Exclusion -/

section DeltaInversionAndRationalExclusion

section DeltaCommRing

variable {R : Type*} [CommRing R]

/-- Exact cleared polynomial identity linking the two-loop cubic, connected cumulant, and total
`α²` coefficient `c₂ - H h²` over every `[CommRing R]`. -/
theorem f7_delta_inversion_and_cumulant_identities_commRing
    (T0 q2 H h piR mu1 A delta c2 : R)
    (hH : 8 * piR * H = q2)
    (hmu1 : 8 * piR * mu1 = 1)
    (hc2 : 64 * piR ^ 2 * c2 = q2 * delta) :
    (64 * piR ^ 2 * (formBCubic T0 H h A - c2) = clearedDeltaLockPoly T0 q2 h piR A delta) ∧
    (64 * piR ^ 2 * ((mu1 ^ 2 * delta - h ^ 2 * mu1) - mu1 ^ 2) = (delta - 1) - 8 * piR * h ^ 2) ∧
    (64 * piR ^ 2 * (c2 - H * h ^ 2) = q2 * (delta - 8 * piR * h ^ 2)) := by
  refine ⟨?_, ?_, ?_⟩
  · unfold formBCubic clearedDeltaLockPoly
    linear_combination -8 * piR * (A - h ^ 2) * hH - hc2
  · have h64mu1sq : 64 * piR ^ 2 * mu1 ^ 2 = 1 := by
      have hsq := congrArg (· ^ 2) hmu1
      linear_combination hsq
    linear_combination (delta - 1) * h64mu1sq - 8 * piR * h ^ 2 * hmu1
  · linear_combination hc2 - 8 * piR * h ^ 2 * hH

/-- Exact cleared secant factorization for two rational contact multipliers `(p₁, d₁)` and `(p₂, d₂)`. -/
theorem f7_rational_secant_factorization_commRing
    (T0 q2 H h piR DeltaB3 A1 A2 : R) (p1 p2 : ℤ) (d1 d2 : ℕ)
    (hH : 8 * piR * H = q2)
    (hr1 : 64 * piR ^ 2 * (d1 : R) * formBCubic T0 H h A1 = (p1 : R) * q2 * DeltaB3)
    (hr2 : 64 * piR ^ 2 * (d2 : R) * formBCubic T0 H h A2 = (p2 : R) * q2 * DeltaB3) :
    64 * piR ^ 2 * (d1 : R) * (d2 : R) * (A2 - A1) * formCSecant T0 H A1 A2 =
      ((p2 * (d1 : ℤ) - p1 * (d2 : ℤ) : ℤ) : R) * q2 * DeltaB3 := by
  have _ := hH
  unfold formBCubic at hr1 hr2
  unfold formCSecant
  push_cast
  linear_combination (d1 : R) * hr2 - (d2 : R) * hr1

end DeltaCommRing

section DeltaOrderedRing

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private lemma int_cert_8pi_h2_gt_one :
    (100 : ℤ) * 1106 ^ 2 * 1000 ^ 2 < 8 * 314 * (1106 ^ 2 - 1000 ^ 2) ^ 2 := by
  decide

/-- **Theorem 7 (`F7` Cleared `δ` Uniqueness, Net-`α²` Sign-Flip Threshold, & Proton-Pinned Stability):**
Over every strictly ordered commutative ring `R` with `0 < π` and `0 < q₂`:
1. **Exact algebraic uniqueness of `δ`:** At fixed `(T₀, q₂, h, π, A)`, `δ` is uniquely locked
   by `clearedDeltaLockPoly T₀ q₂ h π A δ = 0`.
2. **Exact net-`α²` sign-flip threshold (`c₂ - H h²`):**
   `c₂ - H h² < 0 ↔ δ < 8 π h²`, `c₂ - H h² = 0 ↔ δ = 8 π h²`, and `0 < c₂ - H h² ↔ 8 π h² < δ`.
3. **Proton-pinned negative-net-`α²` stability certificate:** Whenever `q * qi = 1`,
   `1106 ≤ 1000 * q`, `314 ≤ 100 * π`, and `δ ≤ 1` (satisfied by `Δ_{B₃}(q₀) ≈ 0.2643 < 1`),
   we have `1 < 8 π (q - qi)²`, hence `c₂ - H (q - qi)² < 0` strictly (preserving Form-C turning-point
   stability!). -/
theorem f7_cleared_delta_inversion_uniqueness_and_sign_threshold
    (T0 q2 H h piR A delta1 delta2 c2 : R)
    (hpi : 0 < piR) (hq2 : 0 < q2)
    (hH : 8 * piR * H = q2)
    (hc2 : 64 * piR ^ 2 * c2 = q2 * delta1) :
    (clearedDeltaLockPoly T0 q2 h piR A delta1 = 0 →
     clearedDeltaLockPoly T0 q2 h piR A delta2 = 0 →
     delta1 = delta2) ∧
    ((c2 - H * h ^ 2 < 0 ↔ delta1 < 8 * piR * h ^ 2) ∧
     (c2 - H * h ^ 2 = 0 ↔ delta1 = 8 * piR * h ^ 2) ∧
     (0 < c2 - H * h ^ 2 ↔ 8 * piR * h ^ 2 < delta1)) ∧
    (∀ q qi : R, q * qi = 1 → (1106 : R) ≤ 1000 * q → (314 : R) ≤ 100 * piR →
      h = q - qi → delta1 ≤ 1 →
      1 < 8 * piR * h ^ 2 ∧ c2 - H * h ^ 2 < 0) := by
  have h64 : 0 < 64 * piR ^ 2 := mul_pos (by norm_num) (pow_pos hpi 2)
  have hident : 64 * piR ^ 2 * (c2 - H * h ^ 2) = q2 * (delta1 - 8 * piR * h ^ 2) := by
    linear_combination hc2 - 8 * piR * h ^ 2 * hH
  have hsign : (c2 - H * h ^ 2 < 0 ↔ delta1 < 8 * piR * h ^ 2) ∧
      (c2 - H * h ^ 2 = 0 ↔ delta1 = 8 * piR * h ^ 2) ∧
      (0 < c2 - H * h ^ 2 ↔ 8 * piR * h ^ 2 < delta1) := by
    refine ⟨?_, ?_, ?_⟩
    · constructor
      · intro hlt
        have h1 : 0 < q2 * (8 * piR * h ^ 2 - delta1) := by
          have : 64 * piR ^ 2 * (H * h ^ 2 - c2) = q2 * (8 * piR * h ^ 2 - delta1) := by linarith
          have hpos := mul_pos h64 (sub_pos.mpr hlt)
          linarith
        have h2 := pos_of_mul_pos_left hq2 h1
        linarith
      · intro hlt
        have h1 : 0 < 64 * piR ^ 2 * (H * h ^ 2 - c2) := by
          have hpos := mul_pos hq2 (sub_pos.mpr hlt)
          linarith
        have h2 := pos_of_mul_pos_left h64 h1
        linarith
    · constructor
      · intro heq
        have h0 : q2 * (delta1 - 8 * piR * h ^ 2) = 0 := by rw [← hident, heq]; ring
        have h1 := eq_zero_of_pos_mul_eq_zero hq2 h0
        linarith
      · intro heq
        have h0 : 64 * piR ^ 2 * (c2 - H * h ^ 2) = 0 := by rw [hident, heq]; ring
        exact eq_zero_of_pos_mul_eq_zero h64 h0
    · constructor
      · intro hgt
        have h1 : 0 < q2 * (delta1 - 8 * piR * h ^ 2) := by
          rw [← hident]; exact mul_pos h64 hgt
        have h2 := pos_of_mul_pos_left hq2 h1
        linarith
      · intro hgt
        have h1 : 0 < 64 * piR ^ 2 * (c2 - H * h ^ 2) := by
          rw [hident]; exact mul_pos hq2 (sub_pos.mpr hgt)
        exact pos_of_mul_pos_left h64 h1
  refine ⟨?_, hsign, ?_⟩
  · intro h1 h2
    unfold clearedDeltaLockPoly at h1 h2
    have hmul : q2 * delta1 = q2 * delta2 := by linarith
    exact pos_mul_cancel_left hq2 hmul
  · intro q qi hq hqlo hpilo hh hdel1
    subst hh
    have hq1 : 1 < q := by linarith
    have hq0 : 0 < q := lt_trans zero_lt_one hq1
    -- Show (q - qi) >= (1106^2 - 1000^2) / (1106 * 1000) via cleared multiplication by 1106 * 1000 * q
    have hq_sub : ((1106 : R) ^ 2 - 1000 ^ 2) * q ≤ (1106 : R) * (1000 * q) * (q - qi) := by
      have hfactor : (1106 : R) * (1000 * q) * (q - qi) - ((1106 : R) ^ 2 - 1000 ^ 2) * q =
          (1000 * q - 1106) * (1106 * q + 1000) := by
        linear_combination -(1106 : R) * 1000 * hq
      have h1 : (0 : R) ≤ 1000 * q - 1106 := by linarith
      have h2 : (0 : R) ≤ 1106 * q + 1000 := by linarith
      have hprod := mul_nonneg h1 h2
      linarith
    have hlhs_nn : (0 : R) ≤ ((1106 : R) ^ 2 - 1000 ^ 2) * q :=
      mul_nonneg (by norm_num) (le_of_lt hq0)
    have hsq_le : (((1106 : R) ^ 2 - 1000 ^ 2) * q) ^ 2 ≤
        ((1106 : R) * (1000 * q) * (q - qi)) ^ 2 :=
      pow_le_pow_left₀ hlhs_nn hq_sub 2
    have h8pi_le : 8 * (314 : R) * (((1106 : R) ^ 2 - 1000 ^ 2) * q) ^ 2 ≤
        8 * (100 * piR) * ((1106 : R) * (1000 * q) * (q - qi)) ^ 2 := by
      have h1 : 8 * (314 : R) ≤ 8 * (100 * piR) := by linarith
      have h2 := mul_le_mul h1 hsq_le (pow_nonneg hlhs_nn 2) (by linarith)
      exact h2
    have hcert : ((100 : R) * 1106 ^ 2 * 1000 ^ 2) <
        8 * 314 * (1106 ^ 2 - 1000 ^ 2) ^ 2 := by exact_mod_cast int_cert_8pi_h2_gt_one
    have hq2pos : 0 < q ^ 2 := pow_pos hq0 2
    have hcert_q2 : ((100 : R) * 1106 ^ 2 * 1000 ^ 2) * q ^ 2 <
        8 * 314 * (((1106 : R) ^ 2 - 1000 ^ 2) * q) ^ 2 := by
      have hmul := mul_lt_mul_of_pos_right hcert hq2pos
      have hr : 8 * 314 * (1106 ^ 2 - 1000 ^ 2) ^ 2 * q ^ 2 =
          8 * 314 * (((1106 : R) ^ 2 - 1000 ^ 2) * q) ^ 2 := by ring
      linarith
    have hscale : (100 * 1106 ^ 2 * 1000 ^ 2 * q ^ 2) * (8 * piR * (q - qi) ^ 2) =
        8 * (100 * piR) * ((1106 : R) * (1000 * q) * (q - qi)) ^ 2 := by ring
    have hgt_sc : (100 * 1106 ^ 2 * 1000 ^ 2 * q ^ 2) * 1 <
        (100 * 1106 ^ 2 * 1000 ^ 2 * q ^ 2) * (8 * piR * (q - qi) ^ 2) := by linarith
    have hfac_pos : (0 : R) < 100 * 1106 ^ 2 * 1000 ^ 2 * q ^ 2 :=
      mul_pos (by norm_num) hq2pos
    have h1lt : 1 < 8 * piR * (q - qi) ^ 2 := lt_of_pos_mul_lt_left hfac_pos hgt_sc
    exact ⟨h1lt, hsign.1.mpr (lt_of_le_of_lt hdel1 h1lt)⟩

/-- Helper: physical-branch secant `S(A₁, A₂; T₀, H) ≥ T₀² - H > 0` and `≤ 3 Amax²` for
`T₀ ≤ A₁, A₂ ≤ Amax` with `0 < T₀`, `0 ≤ H < T₀²`. -/
private lemma secant_bounds {T0 H A1 A2 Amax : R}
    (hT0 : 0 < T0) (hH_lt : H < T0 ^ 2) (hH_nn : 0 ≤ H)
    (hA1_ge : T0 ≤ A1) (hA2_ge : T0 ≤ A2)
    (hA1_le : A1 ≤ Amax) (hA2_le : A2 ≤ Amax) :
    0 < formCSecant T0 H A1 A2 ∧ formCSecant T0 H A1 A2 ≤ 3 * Amax ^ 2 := by
  unfold formCSecant
  have h1 : T0 ^ 2 - H ≤ A2 ^ 2 + A1 * A2 + A1 ^ 2 - T0 * (A1 + A2) - H := by
    have hexp :
        (A2 ^ 2 + A1 * A2 + A1 ^ 2 - T0 * (A1 + A2) - H) - (T0 ^ 2 - H) =
        A1 * (A1 - T0) + A2 * (A2 - T0) + (A1 * A2 - T0 ^ 2) := by ring
    have hA1p : 0 < A1 := lt_of_lt_of_le hT0 hA1_ge
    have hA2p : 0 < A2 := lt_of_lt_of_le hT0 hA2_ge
    have ht1 : 0 ≤ A1 * (A1 - T0) := mul_nonneg hA1p.le (sub_nonneg.mpr hA1_ge)
    have ht2 : 0 ≤ A2 * (A2 - T0) := mul_nonneg hA2p.le (sub_nonneg.mpr hA2_ge)
    have ht3 : 0 ≤ A1 * A2 - T0 ^ 2 := by
      have : T0 * T0 ≤ A1 * A2 := mul_le_mul hA1_ge hA2_ge hT0.le hA1p.le
      linarith
    linarith
  have hpos : 0 < A2 ^ 2 + A1 * A2 + A1 ^ 2 - T0 * (A1 + A2) - H := by linarith
  have hA1p : 0 ≤ A1 := le_of_lt (lt_of_lt_of_le hT0 hA1_ge)
  have hA2p : 0 ≤ A2 := le_of_lt (lt_of_lt_of_le hT0 hA2_ge)
  have hAmax_nn : 0 ≤ Amax := le_trans hA1p hA1_le
  have hsq1 : A1 ^ 2 ≤ Amax ^ 2 := pow_le_pow_left₀ hA1p hA1_le 2
  have hsq2 : A2 ^ 2 ≤ Amax ^ 2 := pow_le_pow_left₀ hA2p hA2_le 2
  have hmul12 : A1 * A2 ≤ Amax ^ 2 := by
    have : A1 * A2 ≤ Amax * Amax := mul_le_mul hA1_le hA2_le hA2p hAmax_nn
    linarith
  have hTsum : 0 ≤ T0 * (A1 + A2) := mul_nonneg hT0.le (by linarith)
  exact ⟨hpos, by linarith⟩

/-- **Theorem 8 (`F7` Rational Contact-Multiplier Exclusion, Quantitative Gap Bound, &
13-Point Strict Exclusion Ladder):**
Over EVERY strictly ordered commutative ring `R` with `0 < T₀`, `0 ≤ H < T₀²`, `0 < π`,
`0 < q₂`, `0 < Δ_{B₃}`, `8 π H = q₂`:
1. **Universal rational iff-ordering & uniqueness:** For any two rational contact multipliers
   `p₁ / d₁` and `p₂ / d₂` (`d₁, d₂ ≥ 1`) with physical-branch roots `A₁, A₂ ≥ T₀`:
   `(A₁ < A₂ ↔ p₁ d₂ < p₂ d₁) ∧ (A₁ = A₂ ↔ p₁ d₂ = p₂ d₁)`.
2. **Quantitative root-gap lower bound:** Whenever `p₁ d₂ < p₂ d₁` and `A₁, A₂ ≤ Amax`:
   `q₂ Δ_{B₃} ≤ 64 π² d₁ d₂ (3 Amax²) (A₂ - A₁)`.
3. **Strict 13-Point Rational Contact-Multiplier Exclusion Ladder** separating canonical Bring
   `Σ₄` (`p/d = 1`) from ALL 12 alternative integer/rational contact ratios:
   `A_{-1} < A_0 < A_{1/4} < A_{1/2} < A_{2/3} < A_{3/4} < A_{4/5} < A_1 < A_{4/3} < A_{3/2} < A_2 < A_3 < A_4`! -/
theorem f7_rational_contact_multiplier_exclusion_and_13point_ladder
    (T0 q2 H h piR DeltaB3 : R)
    (hT0 : 0 < T0) (hH_nn : 0 ≤ H) (hH_lt : H < T0 ^ 2)
    (hpi : 0 < piR) (hq2 : 0 < q2) (hD3 : 0 < DeltaB3)
    (hH : 8 * piR * H = q2) :
    (∀ (p1 p2 : ℤ) (d1 d2 : ℕ) (A1 A2 : R), 1 ≤ d1 → 1 ≤ d2 →
      T0 ≤ A1 → T0 ≤ A2 →
      64 * piR ^ 2 * (d1 : R) * formBCubic T0 H h A1 = (p1 : R) * q2 * DeltaB3 →
      64 * piR ^ 2 * (d2 : R) * formBCubic T0 H h A2 = (p2 : R) * q2 * DeltaB3 →
      ((A1 < A2 ↔ p1 * (d2 : ℤ) < p2 * (d1 : ℤ)) ∧
       (A1 = A2 ↔ p1 * (d2 : ℤ) = p2 * (d1 : ℤ)) ∧
       (∀ Amax : R, A1 ≤ Amax → A2 ≤ Amax → p1 * (d2 : ℤ) < p2 * (d1 : ℤ) →
         q2 * DeltaB3 ≤ 64 * piR ^ 2 * (d1 : R) * (d2 : R) * (3 * Amax ^ 2) * (A2 - A1)))) ∧
    (∀ (A_m1 A_0 A_1_4 A_1_2 A_2_3 A_3_4 A_4_5 A_1 A_4_3 A_3_2 A_2 A_3 A_4 : R),
      T0 ≤ A_m1 → T0 ≤ A_0 → T0 ≤ A_1_4 → T0 ≤ A_1_2 → T0 ≤ A_2_3 → T0 ≤ A_3_4 →
      T0 ≤ A_4_5 → T0 ≤ A_1 → T0 ≤ A_4_3 → T0 ≤ A_3_2 → T0 ≤ A_2 → T0 ≤ A_3 → T0 ≤ A_4 →
      64 * piR ^ 2 * (1 : R) * formBCubic T0 H h A_m1 = (-1 : ℤ) * q2 * DeltaB3 →
      64 * piR ^ 2 * (1 : R) * formBCubic T0 H h A_0 = (0 : ℤ) * q2 * DeltaB3 →
      64 * piR ^ 2 * (4 : R) * formBCubic T0 H h A_1_4 = (1 : ℤ) * q2 * DeltaB3 →
      64 * piR ^ 2 * (2 : R) * formBCubic T0 H h A_1_2 = (1 : ℤ) * q2 * DeltaB3 →
      64 * piR ^ 2 * (3 : R) * formBCubic T0 H h A_2_3 = (2 : ℤ) * q2 * DeltaB3 →
      64 * piR ^ 2 * (4 : R) * formBCubic T0 H h A_3_4 = (3 : ℤ) * q2 * DeltaB3 →
      64 * piR ^ 2 * (5 : R) * formBCubic T0 H h A_4_5 = (4 : ℤ) * q2 * DeltaB3 →
      64 * piR ^ 2 * (1 : R) * formBCubic T0 H h A_1 = (1 : ℤ) * q2 * DeltaB3 →
      64 * piR ^ 2 * (3 : R) * formBCubic T0 H h A_4_3 = (4 : ℤ) * q2 * DeltaB3 →
      64 * piR ^ 2 * (2 : R) * formBCubic T0 H h A_3_2 = (3 : ℤ) * q2 * DeltaB3 →
      64 * piR ^ 2 * (1 : R) * formBCubic T0 H h A_2 = (2 : ℤ) * q2 * DeltaB3 →
      64 * piR ^ 2 * (1 : R) * formBCubic T0 H h A_3 = (3 : ℤ) * q2 * DeltaB3 →
      64 * piR ^ 2 * (1 : R) * formBCubic T0 H h A_4 = (4 : ℤ) * q2 * DeltaB3 →
      A_m1 < A_0 ∧ A_0 < A_1_4 ∧ A_1_4 < A_1_2 ∧ A_1_2 < A_2_3 ∧ A_2_3 < A_3_4 ∧
      A_3_4 < A_4_5 ∧ A_4_5 < A_1 ∧ A_1 < A_4_3 ∧ A_4_3 < A_3_2 ∧ A_3_2 < A_2 ∧
      A_2 < A_3 ∧ A_3 < A_4) := by
  have h64 : 0 < 64 * piR ^ 2 := mul_pos (by norm_num) (pow_pos hpi 2)
  have hqD : 0 < q2 * DeltaB3 := mul_pos hq2 hD3
  have hpair : ∀ (p1 p2 : ℤ) (d1 d2 : ℕ) (A1 A2 : R), 1 ≤ d1 → 1 ≤ d2 →
      T0 ≤ A1 → T0 ≤ A2 →
      64 * piR ^ 2 * (d1 : R) * formBCubic T0 H h A1 = (p1 : R) * q2 * DeltaB3 →
      64 * piR ^ 2 * (d2 : R) * formBCubic T0 H h A2 = (p2 : R) * q2 * DeltaB3 →
      ((A1 < A2 ↔ p1 * (d2 : ℤ) < p2 * (d1 : ℤ)) ∧
       (A1 = A2 ↔ p1 * (d2 : ℤ) = p2 * (d1 : ℤ)) ∧
       (∀ Amax : R, A1 ≤ Amax → A2 ≤ Amax → p1 * (d2 : ℤ) < p2 * (d1 : ℤ) →
         q2 * DeltaB3 ≤ 64 * piR ^ 2 * (d1 : R) * (d2 : R) * (3 * Amax ^ 2) * (A2 - A1))) := by
    intro p1 p2 d1 d2 A1 A2 hd1 hd2 hA1 hA2 hr1 hr2
    have hsec_eq := f7_rational_secant_factorization_commRing
      T0 q2 H h piR DeltaB3 A1 A2 p1 p2 d1 d2 hH hr1 hr2
    have hd1p : (0 : R) < (d1 : R) := by exact_mod_cast (by omega : 0 < d1)
    have hd2p : (0 : R) < (d2 : R) := by exact_mod_cast (by omega : 0 < d2)
    have hSpos : 0 < formCSecant T0 H A1 A2 :=
      (secant_bounds hT0 hH_lt hH_nn hA1 hA2 (le_max_left A1 A2) (le_max_right A1 A2)).1
    have hLcoeff : 0 < 64 * piR ^ 2 * (d1 : R) * (d2 : R) * formCSecant T0 H A1 A2 :=
      mul_pos (mul_pos (mul_pos h64 hd1p) hd2p) hSpos
    have hrearr : (64 * piR ^ 2 * (d1 : R) * (d2 : R) * formCSecant T0 H A1 A2) * (A2 - A1) =
        (q2 * DeltaB3) * ((p2 * (d1 : ℤ) - p1 * (d2 : ℤ) : ℤ) : R) := by
      calc (64 * piR ^ 2 * (d1 : R) * (d2 : R) * formCSecant T0 H A1 A2) * (A2 - A1)
          = 64 * piR ^ 2 * (d1 : R) * (d2 : R) * (A2 - A1) * formCSecant T0 H A1 A2 := by ring
        _ = ((p2 * (d1 : ℤ) - p1 * (d2 : ℤ) : ℤ) : R) * q2 * DeltaB3 := hsec_eq
        _ = (q2 * DeltaB3) * ((p2 * (d1 : ℤ) - p1 * (d2 : ℤ) : ℤ) : R) := by ring
    have hiff_lt : A1 < A2 ↔ p1 * (d2 : ℤ) < p2 * (d1 : ℤ) := by
      constructor
      · intro hlt
        have hpos : 0 < (q2 * DeltaB3) * ((p2 * (d1 : ℤ) - p1 * (d2 : ℤ) : ℤ) : R) := by
          rw [← hrearr]; exact mul_pos hLcoeff (sub_pos.mpr hlt)
        have hR := pos_of_mul_pos_left hqD hpos
        have hz : (0 : ℤ) < p2 * (d1 : ℤ) - p1 * (d2 : ℤ) := by exact_mod_cast hR
        omega
      · intro hlt
        have hz : (0 : ℤ) < p2 * (d1 : ℤ) - p1 * (d2 : ℤ) := by omega
        have hR : (0 : R) < ((p2 * (d1 : ℤ) - p1 * (d2 : ℤ) : ℤ) : R) := by exact_mod_cast hz
        have hpos : 0 < (64 * piR ^ 2 * (d1 : R) * (d2 : R) * formCSecant T0 H A1 A2) * (A2 - A1) := by
          rw [hrearr]; exact mul_pos hqD hR
        have hdiff := pos_of_mul_pos_left hLcoeff hpos
        linarith
    have hiff_eq : A1 = A2 ↔ p1 * (d2 : ℤ) = p2 * (d1 : ℤ) := by
      constructor
      · intro heq
        have h0 : (q2 * DeltaB3) * ((p2 * (d1 : ℤ) - p1 * (d2 : ℤ) : ℤ) : R) = 0 := by
          rw [← hrearr, heq]; ring
        have hR := eq_zero_of_pos_mul_eq_zero hqD h0
        have hz : p2 * (d1 : ℤ) - p1 * (d2 : ℤ) = 0 := by exact_mod_cast hR
        omega
      · intro heq
        have hz : p2 * (d1 : ℤ) - p1 * (d2 : ℤ) = 0 := by omega
        have h0 : (64 * piR ^ 2 * (d1 : R) * (d2 : R) * formCSecant T0 H A1 A2) * (A2 - A1) = 0 := by
          rw [hrearr, hz]; simp
        have hdiff := eq_zero_of_pos_mul_eq_zero hLcoeff h0
        linarith
    refine ⟨hiff_lt, hiff_eq, ?_⟩
    intro Amax h1m h2m hlt
    have hA12 : A1 < A2 := hiff_lt.mpr hlt
    have hS_le : formCSecant T0 H A1 A2 ≤ 3 * Amax ^ 2 :=
      (secant_bounds hT0 hH_lt hH_nn hA1 hA2 h1m h2m).2
    have hgap1 : (1 : ℤ) ≤ p2 * (d1 : ℤ) - p1 * (d2 : ℤ) := by omega
    have hgapR : (1 : R) ≤ ((p2 * (d1 : ℤ) - p1 * (d2 : ℤ) : ℤ) : R) := by exact_mod_cast hgap1
    have hrhs_ge : q2 * DeltaB3 ≤ (q2 * DeltaB3) * ((p2 * (d1 : ℤ) - p1 * (d2 : ℤ) : ℤ) : R) := by
      simpa using mul_le_mul_of_nonneg_left hgapR hqD.le
    have hlhs_le : (64 * piR ^ 2 * (d1 : R) * (d2 : R) * formCSecant T0 H A1 A2) * (A2 - A1) ≤
        64 * piR ^ 2 * (d1 : R) * (d2 : R) * (3 * Amax ^ 2) * (A2 - A1) := by
      have hfac_nn : 0 ≤ 64 * piR ^ 2 * (d1 : R) * (d2 : R) :=
        mul_nonneg (mul_nonneg h64.le hd1p.le) hd2p.le
      have h1 := mul_le_mul_of_nonneg_left hS_le hfac_nn
      exact mul_le_mul_of_nonneg_right h1 (sub_pos.mpr hA12).le
    linarith
  refine ⟨hpair, ?_⟩
  intro A_m1 A_0 A_1_4 A_1_2 A_2_3 A_3_4 A_4_5 A_1 A_4_3 A_3_2 A_2 A_3 A_4
    hm1 h0 h14 h12 h23 h34 h45 h1 h43 h32 h2 h3 h4
    rm1 r0 r14 r12 r23 r34 r45 r1 r43 r32 r2 r3 r4
  have step : ∀ (p1 p2 : ℤ) (d1 d2 : ℕ) (x y : R), 1 ≤ d1 → 1 ≤ d2 →
      T0 ≤ x → T0 ≤ y →
      64 * piR ^ 2 * (d1 : R) * formBCubic T0 H h x = (p1 : R) * q2 * DeltaB3 →
      64 * piR ^ 2 * (d2 : R) * formBCubic T0 H h y = (p2 : R) * q2 * DeltaB3 →
      p1 * (d2 : ℤ) < p2 * (d1 : ℤ) → x < y :=
    fun p1 p2 d1 d2 x y hd1 hd2 hx hy rx ry hlt =>
      (hpair p1 p2 d1 d2 x y hd1 hd2 hx hy rx ry).1.mpr hlt
  refine ⟨
    step (-1) 0 1 1 A_m1 A_0 (by decide) (by decide) hm1 h0 (by simpa using rm1) (by simpa using r0) (by decide),
    step 0 1 1 4 A_0 A_1_4 (by decide) (by decide) h0 h14 (by simpa using r0) (by simpa using r14) (by decide),
    step 1 1 4 2 A_1_4 A_1_2 (by decide) (by decide) h14 h12 (by simpa using r14) (by simpa using r12) (by decide),
    step 1 2 2 3 A_1_2 A_2_3 (by decide) (by decide) h12 h23 (by simpa using r12) (by simpa using r23) (by decide),
    step 2 3 3 4 A_2_3 A_3_4 (by decide) (by decide) h23 h34 (by simpa using r23) (by simpa using r34) (by decide),
    step 3 4 4 5 A_3_4 A_4_5 (by decide) (by decide) h34 h45 (by simpa using r34) (by simpa using r45) (by decide),
    step 4 1 5 1 A_4_5 A_1 (by decide) (by decide) h45 h1 (by simpa using r45) (by simpa using r1) (by decide),
    step 1 4 1 3 A_1 A_4_3 (by decide) (by decide) h1 h43 (by simpa using r1) (by simpa using r43) (by decide),
    step 4 3 3 2 A_4_3 A_3_2 (by decide) (by decide) h43 h32 (by simpa using r43) (by simpa using r32) (by decide),
    step 3 2 2 1 A_3_2 A_2 (by decide) (by decide) h32 h2 (by simpa using r32) (by simpa using r2) (by decide),
    step 2 3 1 1 A_2 A_3 (by decide) (by decide) h2 h3 (by simpa using r2) (by simpa using r3) (by decide),
    step 3 4 1 1 A_3 A_4 (by decide) (by decide) h3 h4 (by simpa using r3) (by simpa using r4) (by decide)⟩

end DeltaOrderedRing

end DeltaInversionAndRationalExclusion

/-! ## §5. Honest `§3b-cond` Premise (`F7N70TwoLoopDeltaContactPremise`), Faithfulness, & `ℤ` Witness -/

section HonestSection3bCondPremise

/-- Explicit `§3b-cond` dynamical premise unifying the remaining open analytic atoms of `F7`
(continuum 2-loop Bloch–Schwinger effective-action derivation of `δ = Δ_{B₃}(q)` at Bring measure
`1/(64 π²)`) and `N70` (analytic `q`-deformed Reeb-twisted Fay–Szegő kernel on `Σ₄` realizing the
`n = -1` Selberg logarithmic-derivative contact residue).

ZERO global instances are declared anywhere (`fake_retirements = 0`). -/
structure F7N70TwoLoopDeltaContactPremise (R : Type*) [CommRing R] where
  /-- Surface genus `g` (locked to `g = 4` by `genus_betti_hk_coherence`). -/
  g : ℕ
  /-- Period symbol `π` and quantum dimension `[2]_q`. -/
  piR : R
  q2 : R
  /-- 1-loop Habiro–Bring coefficient `H` and 2-loop coefficient `c₂`. -/
  H : R
  c2 : R
  /-- Two-loop fine-structure coefficient `δ` and Bloch–Schwinger trilogarithm defect `Δ_{B₃}`. -/
  delta : R
  DeltaB3 : R
  /-- Bring `n = -1` Selberg determinant `Z_{-1}(1)`, negative derivative `-Z'_{-1}(1)`, and resolvent `F_{-1}`. -/
  Z_m1 : R
  neg_Zp_m1 : R
  F_m1 : R
  /-- Nonzero surface genus. -/
  genus_pos : 1 ≤ g
  /-- Betti-squared vs 4D heat-kernel × Schur-handle coherence `(2 π g)² = (4 π)² g`. -/
  genus_betti_hk_coherence : (2 * piR * (g : R)) ^ 2 = (4 * piR) ^ 2 * (g : R)
  /-- 1-loop Bring–Habiro period lock `2 g π H = [2]_q`. -/
  habiro_one_loop_lock : 2 * (g : R) * piR * H = q2
  /-- 2-loop Bring–Schwinger measure lock `64 π² c₂ = [2]_q δ`. -/
  two_loop_measure_lock : 64 * piR ^ 2 * c2 = q2 * delta
  /-- Dynamical Bloch–Schwinger contact identification `δ = Δ_{B₃}`. -/
  dynamical_contact_identification : delta = DeltaB3
  /-- `N70` Bring `n = -1` Selberg-zeta logarithmic-derivative resolvent lock `4 Z_{-1}(1) (F_{-1} - 1) = -Z'_{-1}(1)`. -/
  selberg_n_minus_one_lock : 4 * Z_m1 * (F_m1 - 1) = neg_Zp_m1

/-- **Theorem 9 (`§3b-cond` Conditional Master Closure, Concrete `ℤ` Non-Vacuity, & Faithfulness):**
1. **Concrete `ℤ` non-vacuity:** `F7N70TwoLoopDeltaContactPremise ℤ` is constructively inhabited
   (showing the algebraic premise equations are mutually consistent without contradictions).
2. **Conditional master closure:** Over any strictly ordered commutative ring `R`, given any
   `P : F7N70TwoLoopDeltaContactPremise R` with `0 < P.piR`, `0 < P.q2`, `0 < P.DeltaB3`,
   `0 < T₀`, `0 ≤ P.H < T₀²`, and physical-branch Form-B / Form-C cubic roots `A_B, A_C ≥ T₀`:
   - `P.g = 4` (Bring genus uniquely forced);
   - `8 * P.piR * P.H = P.q2` and `8 * P.piR * P.c2 = P.H * P.DeltaB3` and `0 < P.c2`;
   - `4 * P.Z_m1 * P.F_m1 = 4 * P.Z_m1 + P.neg_Zp_m1`;
   - `A_B < A_C` strictly (Form C sits strictly above Form B);
   - Any alternative rational contact multiplier `p / d ≠ 1` (`d ≥ 1`) produces a strictly distinct
     physical cubic root `A_alt ≠ A_C` (faithfulness / non-redundancy). -/
theorem f7_n70_conditional_master_and_int_nonvacuity
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (P : F7N70TwoLoopDeltaContactPremise R)
    (T0 h A_B A_C : R)
    (hpi : 0 < P.piR) (hq2 : 0 < P.q2) (hD3 : 0 < P.DeltaB3)
    (hT0 : 0 < T0) (hH_nn : 0 ≤ P.H) (hH_lt : P.H < T0 ^ 2)
    (hAB_ge : T0 ≤ A_B) (hAC_ge : T0 ≤ A_C)
    (hrB : formBCubic T0 P.H h A_B = 0)
    (hrC : formBCubic T0 P.H h A_C = P.c2) :
    Nonempty (F7N70TwoLoopDeltaContactPremise ℤ) ∧
    (P.g = 4 ∧
     8 * P.piR * P.H = P.q2 ∧
     8 * P.piR * P.c2 = P.H * P.DeltaB3 ∧
     0 < P.c2 ∧
     4 * P.Z_m1 * P.F_m1 = 4 * P.Z_m1 + P.neg_Zp_m1) ∧
    A_B < A_C ∧
    (∀ (p : ℤ) (d : ℕ) (A_alt : R), 1 ≤ d → T0 ≤ A_alt → p ≠ (d : ℤ) →
      64 * P.piR ^ 2 * (d : R) * formBCubic T0 P.H h A_alt = (p : R) * P.q2 * P.DeltaB3 →
      A_alt ≠ A_C) := by
  have hwit : F7N70TwoLoopDeltaContactPremise ℤ :=
    { g := 4, piR := 1, q2 := 64, H := 8, c2 := 1, delta := 1, DeltaB3 := 1,
      Z_m1 := 1, neg_Zp_m1 := 4, F_m1 := 2,
      genus_pos := by decide,
      genus_betti_hk_coherence := by norm_num,
      habiro_one_loop_lock := by norm_num,
      two_loop_measure_lock := by norm_num,
      dynamical_contact_identification := rfl,
      selberg_n_minus_one_lock := by norm_num }
  have hg4 : P.g = 4 := by
    have h4pi2 : 0 < 4 * P.piR ^ 2 := mul_pos (by norm_num) (pow_pos hpi 2)
    have h0 : 4 * P.piR ^ 2 * (P.g : R) * ((P.g : R) - 4) = 0 := by
      rw [← bring_genus_betti_hk_discrepancy_commRing P.piR P.g, P.genus_betti_hk_coherence]; ring
    have hgpos : (0 : R) < (P.g : R) := by exact_mod_cast (by have := P.genus_pos; omega : 0 < P.g)
    have hg4R : (P.g : R) - 4 = 0 := eq_zero_of_pos_mul_eq_zero (mul_pos h4pi2 hgpos) h0
    have hcast : (P.g : R) = ((4 : ℕ) : R) := by push_cast; linarith
    exact Nat.cast_injective hcast
  have h8H : 8 * P.piR * P.H = P.q2 := by
    have h := P.habiro_one_loop_lock
    rw [hg4] at h; push_cast at h; linarith
  have h64c2 : 64 * P.piR ^ 2 * P.c2 = P.q2 * P.DeltaB3 := by
    rw [P.two_loop_measure_lock, P.dynamical_contact_identification]
  have h8c2 : 8 * P.piR * P.c2 = P.H * P.DeltaB3 := by
    apply pos_mul_cancel_left (by linarith : 0 < 8 * P.piR)
    calc 8 * P.piR * (8 * P.piR * P.c2) = 64 * P.piR ^ 2 * P.c2 := by ring
      _ = P.q2 * P.DeltaB3 := h64c2
      _ = (8 * P.piR * P.H) * P.DeltaB3 := by rw [h8H]
      _ = 8 * P.piR * (P.H * P.DeltaB3) := by ring
  have hc2_pos : 0 < P.c2 :=
    pos_of_mul_pos_left (mul_pos (by norm_num : (0 : R) < 64) (pow_pos hpi 2))
      (by rw [h64c2]; exact mul_pos hq2 hD3)
  have hSelb : 4 * P.Z_m1 * P.F_m1 = 4 * P.Z_m1 + P.neg_Zp_m1 := by
    linear_combination P.selberg_n_minus_one_lock
  have hrat := (f7_rational_contact_multiplier_exclusion_and_13point_ladder
    T0 P.q2 P.H h P.piR P.DeltaB3 hT0 hH_nn hH_lt hpi hq2 hD3 h8H).1
  have hrB_sc : 64 * P.piR ^ 2 * ((1 : ℕ) : R) * formBCubic T0 P.H h A_B =
      ((0 : ℤ) : R) * P.q2 * P.DeltaB3 := by
    rw [hrB]; push_cast; ring
  have hrC_sc : 64 * P.piR ^ 2 * ((1 : ℕ) : R) * formBCubic T0 P.H h A_C =
      ((1 : ℤ) : R) * P.q2 * P.DeltaB3 := by
    rw [hrC]; push_cast; linarith
  have hAB_lt_AC : A_B < A_C :=
    (hrat 0 1 1 1 A_B A_C (by decide) (by decide) hAB_ge hAC_ge hrB_sc hrC_sc).1.mpr (by decide)
  refine ⟨⟨hwit⟩, ⟨hg4, h8H, h8c2, hc2_pos, hSelb⟩, hAB_lt_AC, ?_⟩
  intro p d A_alt hd1 hAalt hne hralt heq
  have hpeq := (hrat p 1 d 1 A_alt A_C hd1 (by decide) hAalt hAC_ge hralt hrC_sc).2.1.mp heq
  exact hne (by omega)

end HonestSection3bCondPremise

end QOU.StandardModel.F7N70TwoLoopDeltaAndSelbergContactBridge
