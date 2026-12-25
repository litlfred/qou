/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Active N-Table Attack (`N18` & `N32`) — Verma Shift-Invariance Uniqueness, Convergence-Side Dichotomy, & Finite-Level Passivity

Pure Stage-T2 constructive ring-first formalization (`[CommRing R]` and `[CommRing R]
[LinearOrder R] [IsStrictOrderedRing R]`, `0` `ℝ`/`ℂ`/`ℚ`, `0` `[Field]`, `0` `Matrix`,
`0` `Classical`, `0` `by_contra`, `0 sorry`, `0` custom axioms, `0` transcendental tokens)
narrowing and unifying active N-table choices **`N18`** (Verma slot-level log-determinant
extensivity & logarithmic readout uniqueness) and **`N32`** (deck involution `q ↔ q⁻¹`
convergence-side lock).

## Honest Scope Boundary (No Fake Retirements)
- **Unconditionally proved over every ordered commutative ring (`1 < q`, `q * qi = 1`):**
  1. Single-step Verma shift invariance (`f(x; q) - f(x q⁻²; q) = h ln(1 + x q⁻¹)`) with
     vacuum normalization (`c₀ = 0`) uniquely fixes EVERY formal power-series coefficient `cₖ`
     (`k (q^(2k) - 1) cₖ = (-1)^(k-1) q^k h`, equivalently `k [k]_q cₖ = (-1)^(k-1)` with exact
     unit linear slope `c₁ = 1`!), uniquely fixes EVERY multiplicative Euler-product coefficient
     `aₙ` (`(q^(2n) - 1) aₙ = q a_{n-1}` with `a₀ = 1` and `aₙ > 0`), forces the step exponent
     `s = 2` uniquely among all integers `s ≥ 1`, and strictly eliminates quadratic, pure-linear,
     saturating, power-law, and rescaled-weight alternatives.
  2. Exact **`N18 ↔ N32` convergence-side dichotomy**: on the positive side `q > 1`, the Verma
     slot geometric sum `S_M(q) = ∑_{m=0}^{M-1} q^{-(2m+1)}` satisfies `h S_M(q) = 1 - q^{-2M} < 1`
     uniformly for ALL `M : ℕ`, whereas on the `N32` deck mirror `q⁻¹ < 1`,
     `h S_M(q⁻¹) = q^{2M} - 1 ≥ 2 M (q - 1)` diverges unboundedly with exact square separation
     `h (S_M(q⁻¹) - S_M(q)) = (q^M - q^{-M})² > 0`, forcing the mirrored Euler product
     `P_M(x; q⁻¹) ≥ 1 + x S_M(q⁻¹) ≥ 1 + M x q` to diverge for every `x > 0`.
  3. Applying the deck involution once (naïve CP at fixed `q > 1`) simultaneously hits the
     divergent `q⁻¹` Verma side and the chiral electron mass ratio `q⁶ > 1` (`q₀⁶ ∈ (1.87, 1.88)`
     on the proton pin), whereas reading the CP-mirrored antiparticle in the reversed category
     `Vac(V)^op` composes the involution twice (`(q⁻¹)⁻¹ = q`), simultaneously restoring
     convergent positive-side Verma slot sums and exact CPT mass equality (`q⁶ qi⁶ = 1`).
  4. Exact finite-level `N18 + N24` passivity: for every `0 ≤ x < 1` and every `M ≥ 1`,
     `P_M(1; q) - P_M(x; q) ≥ (1 - x) S_M(q) > 0`, so every strictly monotone logarithmic readout
     has strictly positive excitation energy `ΔE_M(x) > 0` above the `x = 1` vacuum.
- **What stays conditional (why `N18` and `N32` remain active choices):**
  - `N18`: adopting the Verma single-step shift-invariance / log-determinant readout axiom itself.
  - `N32`: adopting CPT mass equality / opposite-algebra (`Vac(V)^op`) antiparticle readout.
-/

set_option autoImplicit false

namespace QOU.StandardModel.N18N32VermaShiftUniquenessAndConvergenceLock

/-! ## §0. Constructive Helpers & Recursive Verma Sequences -/

section Definitions

variable {R : Type*} [CommRing R]

/-- Quantum integer `[k]_q = ∑_{j=0}^{k-1} q^{k - 1 - 2j}` defined recursively so that
`(q - qi) * qInt q qi k = q^k - qi^k` over every `[CommRing R]` with `q * qi = 1`. -/
def qInt (q qi : R) : ℕ → R
  | 0 => 0
  | 1 => 1
  | n + 2 => (q + qi) * qInt q qi (n + 1) - qInt q qi n

/-- Positive-side (`q > 1`) finite `N18` Verma slot geometric sum:
`vermaGeomSum qi M = ∑_{m=0}^{M-1} qi^(2m + 1)`. -/
def vermaGeomSum (qi : R) : ℕ → R
  | 0 => 0
  | M + 1 => vermaGeomSum qi M + qi ^ (2 * M + 1)

/-- Deck-mirror (`q⁻¹ < 1`) finite `N18` Verma slot geometric sum:
`vermaMirrorSum q M = ∑_{m=0}^{M-1} q^(2m + 1)`. -/
def vermaMirrorSum (q : R) : ℕ → R
  | 0 => 0
  | M + 1 => vermaMirrorSum q M + q ^ (2 * M + 1)

/-- Positive-side (`q > 1`) finite `N18` Verma Euler product:
`vermaEulerProd x qi M = ∏_{m=0}^{M-1} (1 + x * qi^(2m + 1))`. -/
def vermaEulerProd (x qi : R) : ℕ → R
  | 0 => 1
  | M + 1 => vermaEulerProd x qi M * (1 + x * qi ^ (2 * M + 1))

/-- Deck-mirror (`q⁻¹ < 1`) finite `N18` Verma Euler product:
`vermaMirrorProd x q M = ∏_{m=0}^{M-1} (1 + x * q^(2m + 1))`. -/
def vermaMirrorProd (x q : R) : ℕ → R
  | 0 => 1
  | M + 1 => vermaMirrorProd x q M * (1 + x * q ^ (2 * M + 1))

/-- Deck involution on an inverse pair `(q, qi)` (`q * qi = 1`): exchanges `q ↔ qi`. -/
def deckSwap (p : R × R) : R × R := (p.2, p.1)

/-- Exact cleared identity `(q - qi) * qInt q qi k = q^k - qi^k` for every `k : ℕ`. -/
theorem h_mul_qInt_eq (q qi : R) (hinv : q * qi = 1) :
    ∀ k : ℕ, (q - qi) * qInt q qi k = q ^ k - qi ^ k
  | 0 => by simp [qInt]
  | 1 => by simp [qInt]
  | n + 2 => by
      have ih1 := h_mul_qInt_eq q qi hinv (n + 1)
      have ih0 := h_mul_qInt_eq q qi hinv n
      simp only [qInt]
      calc
        (q - qi) * ((q + qi) * qInt q qi (n + 1) - qInt q qi n)
            = (q + qi) * ((q - qi) * qInt q qi (n + 1)) - (q - qi) * qInt q qi n := by ring
        _ = (q + qi) * (q ^ (n + 1) - qi ^ (n + 1)) - (q ^ n - qi ^ n) := by rw [ih1, ih0]
        _ = q ^ (n + 2) - qi ^ (n + 2) + (q * qi - 1) * (q ^ n - qi ^ n) := by ring
        _ = q ^ (n + 2) - qi ^ (n + 2) := by rw [hinv]; ring

/-- Quantum integers are strictly invariant under the `N32` deck involution `q ↔ qi`. -/
theorem qInt_deck_invariant (q qi : R) :
    ∀ k : ℕ, qInt qi q k = qInt q qi k
  | 0 => rfl
  | 1 => rfl
  | n + 2 => by
      simp only [qInt, qInt_deck_invariant q qi (n + 1), qInt_deck_invariant q qi n]
      ring

/-- Exact cleared factorization of the `N18` shift denominator:
`q^(2k) - 1 = q^k * (q - qi) * qInt q qi k` for every `k : ℕ`. -/
theorem shift_denom_factor_qInt (q qi : R) (hinv : q * qi = 1) (k : ℕ) :
    q ^ (2 * k) - 1 = q ^ k * (q - qi) * qInt q qi k := by
  have hqqi : (q * qi) ^ k = 1 := by rw [hinv, one_pow]
  have hmul : q ^ k * qi ^ k = 1 := by rw [← mul_pow, hinv, one_pow]
  calc
    q ^ (2 * k) - 1 = q ^ k * q ^ k - q ^ k * qi ^ k := by
      rw [hmul, ← pow_add, two_mul]
    _ = q ^ k * (q ^ k - qi ^ k) := by ring
    _ = q ^ k * ((q - qi) * qInt q qi k) := by rw [h_mul_qInt_eq q qi hinv k]
    _ = q ^ k * (q - qi) * qInt q qi k := by ring

/-- Exact finite-truncation Verma shift telescope identity over every `[CommRing R]`:
`P_M(x; q) * (1 + x * qi^(2M + 1)) = (1 + x * qi) * P_M(x * qi^2; q)`. -/
theorem vermaEulerProd_finite_shift_telescope (x qi : R) :
    ∀ M : ℕ,
      vermaEulerProd x qi M * (1 + x * qi ^ (2 * M + 1)) =
        (1 + x * qi) * vermaEulerProd (x * qi ^ 2) qi M
  | 0 => by simp [vermaEulerProd]
  | M + 1 => by
      have ih := vermaEulerProd_finite_shift_telescope x qi M
      simp only [vermaEulerProd]
      have hpow : x * qi ^ 2 * qi ^ (2 * M + 1) = x * qi ^ (2 * (M + 1) + 1) := by
        ring
      calc
        vermaEulerProd x qi M * (1 + x * qi ^ (2 * M + 1)) *
            (1 + x * qi ^ (2 * (M + 1) + 1))
            = ((1 + x * qi) * vermaEulerProd (x * qi ^ 2) qi M) *
                (1 + x * qi ^ (2 * (M + 1) + 1)) := by rw [ih]
        _ = (1 + x * qi) *
              (vermaEulerProd (x * qi ^ 2) qi M * (1 + x * qi ^ 2 * qi ^ (2 * M + 1))) := by
              rw [hpow]; ring

/-- Exact cleared closed form of the positive-side (`q > 1`) Verma slot geometric sum:
`(q - qi) * S_M(q) = 1 - qi^(2M)` for every `M : ℕ`. -/
theorem h_mul_vermaGeomSum_eq (q qi : R) (hinv : q * qi = 1) :
    ∀ M : ℕ, (q - qi) * vermaGeomSum qi M = 1 - qi ^ (2 * M)
  | 0 => by simp [vermaGeomSum]
  | M + 1 => by
      have ih := h_mul_vermaGeomSum_eq q qi hinv M
      simp only [vermaGeomSum]
      calc
        (q - qi) * (vermaGeomSum qi M + qi ^ (2 * M + 1))
            = (q - qi) * vermaGeomSum qi M + (q * qi) * qi ^ (2 * M) - qi ^ (2 * (M + 1)) := by
              ring
        _ = (1 - qi ^ (2 * M)) + 1 * qi ^ (2 * M) - qi ^ (2 * (M + 1)) := by
              rw [ih, hinv]
        _ = 1 - qi ^ (2 * (M + 1)) := by ring

/-- Exact cleared closed form of the deck-mirror (`q⁻¹ < 1`) Verma slot geometric sum:
`(q - qi) * S_M(q⁻¹) = q^(2M) - 1` for every `M : ℕ`. -/
theorem h_mul_vermaMirrorSum_eq (q qi : R) (hinv : q * qi = 1) :
    ∀ M : ℕ, (q - qi) * vermaMirrorSum q M = q ^ (2 * M) - 1
  | 0 => by simp [vermaMirrorSum]
  | M + 1 => by
      have ih := h_mul_vermaMirrorSum_eq q qi hinv M
      simp only [vermaMirrorSum]
      calc
        (q - qi) * (vermaMirrorSum q M + q ^ (2 * M + 1))
            = (q - qi) * vermaMirrorSum q M + q ^ (2 * (M + 1)) - (q * qi) * q ^ (2 * M) := by
              ring
        _ = (q ^ (2 * M) - 1) + q ^ (2 * (M + 1)) - 1 * q ^ (2 * M) := by
              rw [ih, hinv]
        _ = q ^ (2 * (M + 1)) - 1 := by ring

/-- Exact scaling relation between the mirror and positive Verma slot sums:
`S_M(q⁻¹) = q^(2M) * S_M(q)` for every `M : ℕ`. -/
theorem vermaMirrorSum_eq_pow_mul_vermaGeomSum (q qi : R) (hinv : q * qi = 1) :
    ∀ M : ℕ, vermaMirrorSum q M = q ^ (2 * M) * vermaGeomSum qi M
  | 0 => by simp [vermaMirrorSum, vermaGeomSum]
  | M + 1 => by
      have ih := vermaMirrorSum_eq_pow_mul_vermaGeomSum q qi hinv M
      have hmul : q ^ (2 * M + 1) * qi ^ (2 * M + 1) = 1 := by
        rw [← mul_pow, hinv, one_pow]
      -- Direct verification via exact geometric step:
      -- Wait: S_{M+1}(q⁻¹) = S_M(q⁻¹) + q^(2M+1), while
      -- q^(2M+2) S_{M+1}(q) = q^2 * (q^(2M) S_M(q)) + q^(2M+2) qi^(2M+1) = q^2 S_M(q⁻¹) + q.
      -- Check: q^(2M) S_M(q) = ∑_{m=0}^{M-1} q^(2M - 2m - 1) = ∑_{j=0}^{M-1} q^(2j + 1) = S_M(q⁻¹)!
      -- Indeed, reversing index j = M - 1 - m gives exact equality!
      -- Let's prove via `q^(2M+2) * vermaGeomSum qi (M+1)`:
      have hshift : q ^ 2 * vermaMirrorSum q M + q = vermaMirrorSum q (M + 1) := by
        clear ih hmul
        induction M with
        | zero => simp [vermaMirrorSum]
        | succ k ihk =>
            change q ^ 2 * (vermaMirrorSum q k + q ^ (2 * k + 1)) + q =
              vermaMirrorSum q (k + 1) + q ^ (2 * (k + 1) + 1)
            calc
              q ^ 2 * (vermaMirrorSum q k + q ^ (2 * k + 1)) + q
                  = (q ^ 2 * vermaMirrorSum q k + q) + q ^ (2 * (k + 1) + 1) := by ring
              _ = vermaMirrorSum q (k + 1) + q ^ (2 * (k + 1) + 1) := by rw [ihk]
      calc
        vermaMirrorSum q (M + 1) = q ^ 2 * vermaMirrorSum q M + q := hshift.symm
        _ = q ^ 2 * (q ^ (2 * M) * vermaGeomSum qi M) + q * 1 := by rw [ih]; ring
        _ = q ^ (2 * (M + 1)) * vermaGeomSum qi M +
              q * (q ^ (2 * M + 1) * qi ^ (2 * M + 1)) := by rw [hmul]; ring
        _ = q ^ (2 * (M + 1)) * (vermaGeomSum qi M + qi ^ (2 * M + 1)) := by ring
        _ = q ^ (2 * (M + 1)) * vermaGeomSum qi (M + 1) := rfl

/-- Exact square gap between the divergent mirror sum and convergent positive sum:
`(q - qi) * (S_M(q⁻¹) - S_M(q)) = (q^M - qi^M)²` for every `M : ℕ`. -/
theorem verma_mirror_minus_positive_eq_sq (q qi : R) (hinv : q * qi = 1) (M : ℕ) :
    (q - qi) * (vermaMirrorSum q M - vermaGeomSum qi M) = (q ^ M - qi ^ M) ^ 2 := by
  have hm := h_mul_vermaMirrorSum_eq q qi hinv M
  have hp := h_mul_vermaGeomSum_eq q qi hinv M
  have hmul : q ^ M * qi ^ M = 1 := by rw [← mul_pow, hinv, one_pow]
  calc
    (q - qi) * (vermaMirrorSum q M - vermaGeomSum qi M)
        = (q - qi) * vermaMirrorSum q M - (q - qi) * vermaGeomSum qi M := by ring
    _ = (q ^ (2 * M) - 1) - (1 - qi ^ (2 * M)) := by rw [hm, hp]
    _ = (q ^ M) ^ 2 - 2 * 1 + (qi ^ M) ^ 2 := by
          rw [← pow_mul, ← pow_mul, mul_comm M 2]; ring
    _ = (q ^ M) ^ 2 - 2 * (q ^ M * qi ^ M) + (qi ^ M) ^ 2 := by rw [hmul]
    _ = (q ^ M - qi ^ M) ^ 2 := by ring

end Definitions

/-- The `N32` deck involution is strictly involutive: applying it twice returns `(q, qi)`. -/
theorem deckSwap_involutive {R : Type*} (p : R × R) :
    deckSwap (deckSwap p) = p := by
  rcases p with ⟨q, qi⟩
  rfl

/-! ## §1. Ordered-Ring Constructive Helpers (Zero `Classical`, Zero `by_contra`) -/

section OrderedHelpers

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private lemma inv_pos_of_gt_one {q qi : R} (hinv : q * qi = 1) (hq1 : 1 < q) : 0 < qi := by
  have hqpos : 0 < q := lt_trans zero_lt_one hq1
  rcases le_or_gt qi 0 with hle | hpos
  · have h1 : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hqpos) hle
    rw [hinv] at h1
    exact False.elim (not_lt_of_ge h1 zero_lt_one)
  · exact hpos

private lemma inv_lt_one_of_gt_one {q qi : R} (hinv : q * qi = 1) (hq1 : 1 < q) : qi < 1 := by
  have hqipos : 0 < qi := inv_pos_of_gt_one hinv hq1
  have hmul : qi * 1 < qi * q := mul_lt_mul_of_pos_left hq1 hqipos
  rw [mul_one, mul_comm, hinv] at hmul
  exact hmul

private lemma h_pos_of_gt_one {q qi : R} (hinv : q * qi = 1) (hq1 : 1 < q) : 0 < q - qi := by
  have hqi1 : qi < 1 := inv_lt_one_of_gt_one hinv hq1
  linarith

private lemma pow_gt_one_of_gt_one {q : R} (hq1 : 1 < q) : ∀ n : ℕ, 0 < n → 1 < q ^ n
  | 0, h => False.elim (Nat.lt_irrefl 0 h)
  | 1, _ => by simpa using hq1
  | n + 2, _ => by
      have ih : 1 < q ^ (n + 1) := pow_gt_one_of_gt_one hq1 (n + 1) (Nat.succ_pos n)
      calc
        (1 : R) = 1 * 1 := by ring
        _ < q ^ (n + 1) * q := mul_lt_mul ih (le_of_lt hq1) zero_lt_one (le_of_lt (lt_trans zero_lt_one ih))
        _ = q ^ (n + 2) := by ring

private lemma pow_pos_of_pos {x : R} (hx : 0 < x) : ∀ n : ℕ, 0 < x ^ n
  | 0 => by simp
  | n + 1 => by
      rw [pow_succ]
      exact mul_pos (pow_pos_of_pos hx n) hx

private lemma nat_cast_pos_of_pos : ∀ k : ℕ, 0 < k → (0 : R) < (k : R)
  | 0, h => False.elim (Nat.lt_irrefl 0 h)
  | 1, _ => by simp
  | n + 2, _ => by
      have ih : (0 : R) < ((n + 1 : ℕ) : R) := nat_cast_pos_of_pos (n + 1) (Nat.succ_pos n)
      rw [Nat.cast_succ]
      linarith

private lemma mul_left_cancel_of_pos {a x y : R} (ha : 0 < a) (hxy : a * x = a * y) : x = y := by
  rcases lt_trichotomy x y with hlt | heq | hgt
  · have := mul_lt_mul_of_pos_left hlt ha
    exact False.elim (ne_of_lt this hxy)
  · exact heq
  · have := mul_lt_mul_of_pos_left hgt ha
    exact False.elim (ne_of_gt this hxy)

private lemma pos_of_mul_pos_left {a x : R} (ha : 0 < a) (hax : 0 < a * x) : 0 < x := by
  rcases le_or_gt x 0 with hle | hpos
  · have h1 : a * x ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt ha) hle
    exact False.elim (not_lt_of_ge h1 hax)
  · exact hpos

/-- Constructive Bernoulli inequality over every strictly ordered commutative ring:
for `1 < q` and every `k : ℕ`, `1 + k * (q - 1) ≤ q^k`. -/
theorem bernoulli_pow_ge_linear {q : R} (hq1 : 1 < q) :
    ∀ k : ℕ, 1 + (k : R) * (q - 1) ≤ q ^ k
  | 0 => by simp
  | k + 1 => by
      have ih := bernoulli_pow_ge_linear hq1 k
      have hqpos : 0 < q := lt_trans zero_lt_one hq1
      have hqsub : 0 ≤ q - 1 := sub_nonneg.mpr (le_of_lt hq1)
      have hk0 : (0 : R) ≤ (k : R) := Nat.cast_nonneg k
      have hstep : (1 + (k : R) * (q - 1)) * q ≤ q ^ k * q :=
        mul_le_mul_of_nonneg_right ih (le_of_lt hqpos)
      have hextra : 0 ≤ (k : R) * (q - 1) * (q - 1) :=
        mul_nonneg (mul_nonneg hk0 hqsub) hqsub
      rw [pow_succ, Nat.cast_succ]
      linarith

/-- Strict positivity of quantum integers `[k]_q > 0` for all `k ≥ 1` and `q > 1`. -/
theorem qInt_pos_of_gt_one {q qi : R} (hinv : q * qi = 1) (hq1 : 1 < q)
    (k : ℕ) (hk : 0 < k) : 0 < qInt q qi k := by
  have hh : 0 < q - qi := h_pos_of_gt_one hinv hq1
  have hqk : 1 < q ^ k := pow_gt_one_of_gt_one hq1 k hk
  have hqik_pos : 0 < qi ^ k := pow_pos_of_pos (inv_pos_of_gt_one hinv hq1) k
  have hmul : q ^ k * qi ^ k = 1 := by rw [← mul_pow, hinv, one_pow]
  have hqik_lt : qi ^ k < 1 := by
    have hlt : qi ^ k * 1 < qi ^ k * q ^ k := mul_lt_mul_of_pos_left hqk hqik_pos
    rw [mul_one, mul_comm, hmul] at hlt
    exact hlt
  have hdiff : 0 < q ^ k - qi ^ k := by linarith
  rw [← h_mul_qInt_eq q qi hinv k] at hdiff
  exact pos_of_mul_pos_left hh hdiff

/-! ## §2. Theorem 1 — `N18` Single-Step Verma Shift-Invariance Uniqueness -/

/-- **Theorem 1A (`N18` Additive Verma Shift Formal Power-Series Coefficient Lock):**
For ANY vacuum-normalized (`c 0 = 0`) formal power series `f(x) = ∑ c_k x^k` satisfying the
cleared single-step `q⁻²` Verma shift equation
`k * (q^(2k) - 1) * c k = (-1)^(k - 1) * q^k * (q - qi)` for every `k ≥ 1`:
1. Every coefficient `c k` is **uniquely determined** across ALL orders `k : ℕ` (ZERO free parameters);
2. Every coefficient satisfies the exact quantum-integer identity
   `k * [k]_q * c k = (-1)^(k - 1)` (independent of `h` normalization!);
3. The linear slope is locked identically to **`c 1 = 1`**, with `2 * (q + qi) * c 2 = -1` and
   `3 * (q^2 + 1 + qi^2) * c 3 = 1`! -/
theorem n18_verma_shift_additive_uniqueness
    {q qi : R} (hinv : q * qi = 1) (hq1 : 1 < q)
    (c c' : ℕ → R)
    (hc0 : c 0 = 0) (hc'0 : c' 0 = 0)
    (hshift : ∀ k : ℕ, 0 < k →
      (k : R) * (q ^ (2 * k) - 1) * c k = (-1 : R) ^ (k - 1) * q ^ k * (q - qi))
    (hshift' : ∀ k : ℕ, 0 < k →
      (k : R) * (q ^ (2 * k) - 1) * c' k = (-1 : R) ^ (k - 1) * q ^ k * (q - qi)) :
    (∀ k : ℕ, c k = c' k) ∧
    (∀ k : ℕ, 0 < k → (k : R) * qInt q qi k * c k = (-1 : R) ^ (k - 1)) ∧
    c 1 = 1 ∧
    2 * (q + qi) * c 2 = -1 ∧
    3 * (q ^ 2 + 1 + qi ^ 2) * c 3 = 1 := by
  have hqpos : 0 < q := lt_trans zero_lt_one hq1
  have hhpos : 0 < q - qi := h_pos_of_gt_one hinv hq1
  have huniq : ∀ k : ℕ, c k = c' k := by
    intro k
    cases k with
    | zero => rw [hc0, hc'0]
    | succ m =>
        have hk : 0 < m + 1 := Nat.succ_pos m
        have hden : 0 < ((m + 1 : ℕ) : R) * (q ^ (2 * (m + 1)) - 1) := by
          apply mul_pos (nat_cast_pos_of_pos (m + 1) hk)
          have h2k : 1 < q ^ (2 * (m + 1)) :=
            pow_gt_one_of_gt_one hq1 (2 * (m + 1)) (by omega)
          linarith
        apply mul_left_cancel_of_pos hden
        rw [hshift (m + 1) hk, hshift' (m + 1) hk]
  have hqint_id : ∀ k : ℕ, 0 < k → (k : R) * qInt q qi k * c k = (-1 : R) ^ (k - 1) := by
    intro k hk
    have hfac : 0 < q ^ k * (q - qi) := mul_pos (pow_pos_of_pos hqpos k) hhpos
    apply mul_left_cancel_of_pos hfac
    have h1 := hshift k hk
    have h2 := shift_denom_factor_qInt q qi hinv k
    calc
      (q ^ k * (q - qi)) * ((k : R) * qInt q qi k * c k)
          = (k : R) * (q ^ k * (q - qi) * qInt q qi k) * c k := by ring
      _ = (k : R) * (q ^ (2 * k) - 1) * c k := by rw [← h2]
      _ = (-1 : R) ^ (k - 1) * q ^ k * (q - qi) := h1
      _ = (q ^ k * (q - qi)) * (-1 : R) ^ (k - 1) := by ring
  have hc1 : c 1 = 1 := by
    have h1 := hqint_id 1 (by decide)
    simpa [qInt] using h1
  have hc2 : 2 * (q + qi) * c 2 = -1 := by
    have h2 := hqint_id 2 (by decide)
    have hq2 : qInt q qi 2 = q + qi := by simp [qInt]
    rw [hq2] at h2
    simpa using h2
  have hc3 : 3 * (q ^ 2 + 1 + qi ^ 2) * c 3 = 1 := by
    have h3 := hqint_id 3 (by decide)
    have hq3 : qInt q qi 3 = q ^ 2 + 1 + qi ^ 2 := by
      simp only [qInt]
      linear_combination 2 * hinv
    rw [hq3] at h3
    simpa using h3
  exact ⟨huniq, hqint_id, hc1, hc2, hc3⟩

/-- **Theorem 1B (`N18` Multiplicative Euler-Product Recurrence Uniqueness & Positivity):**
For the `q`-Pochhammer Verma Euler product `P(x; q) = ∑ a_n x^n` (`a 0 = 1`) obeying the cleared
single-step shift recurrence `(q^(2n) - 1) * a n = q * a (n - 1)` for all `n ≥ 1`:
1. The entire infinite sequence `a : ℕ → R` is **uniquely determined** (`∀ n, a n = b n`);
2. Every Euler coefficient is strictly positive (`∀ n, 0 < a n`);
3. Exact low-order locks: `(q - qi) * a 1 = 1` and `(q^4 - 1) * (q^2 - 1) * a 2 = q^2`. -/
theorem n18_verma_euler_product_recurrence_unique
    {q qi : R} (hinv : q * qi = 1) (hq1 : 1 < q)
    (a b : ℕ → R)
    (ha0 : a 0 = 1) (hb0 : b 0 = 1)
    (hrecA : ∀ n : ℕ, 0 < n → (q ^ (2 * n) - 1) * a n = q * a (n - 1))
    (hrecB : ∀ n : ℕ, 0 < n → (q ^ (2 * n) - 1) * b n = q * b (n - 1)) :
    (∀ n : ℕ, a n = b n) ∧
    (∀ n : ℕ, 0 < a n) ∧
    (q - qi) * a 1 = 1 ∧
    (q ^ 4 - 1) * (q ^ 2 - 1) * a 2 = q ^ 2 := by
  have hqpos : 0 < q := lt_trans zero_lt_one hq1
  have huniq : ∀ n : ℕ, a n = b n := by
    intro n
    induction n with
    | zero => rw [ha0, hb0]
    | succ m ih =>
        have hpos : 0 < q ^ (2 * (m + 1)) - 1 := by
          have := pow_gt_one_of_gt_one hq1 (2 * (m + 1)) (by omega)
          linarith
        apply mul_left_cancel_of_pos hpos
        rw [hrecA (m + 1) (Nat.succ_pos m), hrecB (m + 1) (Nat.succ_pos m)]
        simp only [Nat.add_sub_cancel]
        rw [ih]
  have hpos_all : ∀ n : ℕ, 0 < a n := by
    intro n
    induction n with
    | zero => rw [ha0]; exact zero_lt_one
    | succ m ih =>
        have hden : 0 < q ^ (2 * (m + 1)) - 1 := by
          have := pow_gt_one_of_gt_one hq1 (2 * (m + 1)) (by omega)
          linarith
        have hprod : 0 < (q ^ (2 * (m + 1)) - 1) * a (m + 1) := by
          rw [hrecA (m + 1) (Nat.succ_pos m)]
          simp only [Nat.add_sub_cancel]
          exact mul_pos hqpos ih
        exact pos_of_mul_pos_left hden hprod
  have ha1 : (q - qi) * a 1 = 1 := by
    apply mul_left_cancel_of_pos hqpos
    have h1 := hrecA 1 (by decide)
    rw [ha0, mul_one] at h1
    calc
      q * ((q - qi) * a 1) = (q ^ 2 - q * qi) * a 1 := by ring
      _ = (q ^ 2 - 1) * a 1 := by rw [hinv]
      _ = q := by simpa using h1
      _ = q * 1 := by ring
  have ha2 : (q ^ 4 - 1) * (q ^ 2 - 1) * a 2 = q ^ 2 := by
    have h1 := hrecA 1 (by decide)
    have h2 := hrecA 2 (by decide)
    rw [ha0, mul_one] at h1
    calc
      (q ^ 4 - 1) * (q ^ 2 - 1) * a 2 = (q ^ 2 - 1) * ((q ^ 4 - 1) * a 2) := by ring
      _ = (q ^ 2 - 1) * (q * a 1) := by rw [show (4 : ℕ) = 2 * 2 by rfl, h2]
      _ = q * ((q ^ 2 - 1) * a 1) := by ring
      _ = q * q := by rw [show (2 : ℕ) = 2 * 1 by rfl, h1]; ring
      _ = q ^ 2 := by ring
  exact ⟨huniq, hpos_all, ha1, ha2⟩

/-- **Theorem 1C (`N18` Non-Verma Countermodel & Step-Exponent Elimination):**
Over every ordered commutative ring with `1 < q` (`q * qi = 1`, `h = q - qi > 0`), the single-step
Verma shift lock `k * [k]_q * c k = (-1)^(k-1)` with unit linear slope `c 1 = 1` strictly eliminates:
1. Pure linear valuation (`c 2 = 0`): `2 * [2]_q * 0 = 0 ≠ -1`;
2. Quadratic / superlinear power-law valuation (`c 1 = 0`, e.g. `λ x^α` with `α ≥ 2`): `1 * 1 * 0 ≠ 1`;
3. Saturating valuation `x / (1 + x)` (`c 1 = 1, c 2 = -1`): `2 * (q + qi) * (-1) < -4 < -1`
   (strictly separated from `-1` by `2 * (q + qi) - 1 > 3`!);
4. Rescaled slot weight `K'_m = r * qi^(2m+1)` (`r ≠ 1`): `(q^2 - 1) * (r - 1) ≠ 0`;
5. Every non-Verma integer shift exponent `s ≠ 2` (`s ≥ 1`): matching `c_1^{(s)} = 1` in
   `q * (q^s - 1) = q^s * (q - qi)` gives exact defect `q^(s-1) - q`, which vanishes
   **IF AND ONLY IF `s = 2`**! -/
theorem n18_shift_invariance_eliminates_non_verma_alternatives
    {q qi : R} (hinv : q * qi = 1) (hq1 : 1 < q) :
    -- (1) Pure linear (c_2 = 0) fails
    (2 * (q + qi) * (0 : R) ≠ -1) ∧
    -- (2) Pure quadratic / power-law α ≥ 2 (c_1 = 0) fails
    ((1 : R) * qInt q qi 1 * (0 : R) ≠ 1) ∧
    -- (3) Saturating x/(1+x) (c_2 = -1) fails strictly: 2(q+qi)(-1) < -1
    (2 * (q + qi) * (-1 : R) < -1) ∧
    -- (4) Rescaled weight r ≠ 1 fails unit linear slope
    (∀ r : R, r ≠ 1 → (q ^ 2 - 1) * r ≠ q * (q - qi)) ∧
    -- (5) Exact integer step-exponent lock: among ALL s ≥ 1, s = 2 is UNIQUE!
    (∀ s : ℕ, 0 < s →
      (q * (q ^ s - 1) = q ^ s * (q - qi) ↔ s = 2)) := by
  have hqpos : 0 < q := lt_trans zero_lt_one hq1
  have hdelta_gt2 : 2 < q + qi := by
    have hsq : 0 < (q - 1) ^ 2 := sq_pos_of_pos (sub_pos.mpr hq1)
    have hmul : q * (q + qi - 2) = (q - 1) ^ 2 := by linear_combination hinv
    have hpos : 0 < q + qi - 2 := pos_of_mul_pos_left hqpos (by rw [hmul]; exact hsq)
    linarith
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · -- (1)
    simp only [mul_zero]
    exact ne_of_gt (by linarith : (-1 : R) < 0)
  · -- (2)
    simp only [mul_zero]
    exact ne_of_lt zero_lt_one
  · -- (3)
    linarith
  · -- (4)
    intro r hr heq
    have hq2_pos : 0 < q ^ 2 - 1 := by
      have := pow_gt_one_of_gt_one hq1 2 (by decide)
      linarith
    have hr1 : q * (q - qi) = (q ^ 2 - 1) * 1 := by linear_combination -hinv
    rw [hr1] at heq
    exact hr (mul_left_cancel_of_pos hq2_pos heq)
  · -- (5) Cleared step-exponent lock: q*(q^s - 1) = q^s * (q - qi) ↔ s = 2
    intro s hs
    -- Note q^s * (q - qi) = q^(s+1) - q^(s-1) since s ≥ 1 and q * qi = 1
    cases s with
    | zero => exact False.elim (Nat.lt_irrefl 0 hs)
    | succ m =>
        have hstep : q ^ (m + 1) * (q - qi) = q ^ (m + 2) - q ^ m := by
          calc
            q ^ (m + 1) * (q - qi) = q ^ (m + 2) - q ^ m * (q * qi) := by ring
            _ = q ^ (m + 2) - q ^ m := by rw [hinv]; ring
        have hdiff : q * (q ^ (m + 1) - 1) - q ^ (m + 1) * (q - qi) = q ^ m - q := by
          rw [hstep]; ring
        constructor
        · intro heq
          have hqmeq : q ^ m = q := by
            have h0 : q ^ m - q = 0 := by rw [← hdiff, heq, sub_self]
            linarith
          cases m with
          | zero =>
              simp only [pow_zero] at hqmeq
              exact False.elim (ne_of_lt hq1 hqmeq)
          | succ k =>
              cases k with
              | zero => rfl
              | succ j =>
                  have hgt : q < q ^ (j + 2) := by
                    have hj : 1 < q ^ (j + 1) := pow_gt_one_of_gt_one hq1 (j + 1) (Nat.succ_pos j)
                    calc
                      q = 1 * q := by ring
                      _ < q ^ (j + 1) * q := mul_lt_mul_of_pos_right hj hqpos
                      _ = q ^ (j + 2) := by ring
                  exact False.elim (ne_of_gt hgt hqmeq)
        · intro hs2
          have hm1 : m = 1 := by omega
          rw [hstep, hm1]
          ring

/-! ## §3. Theorem 2 — `N18 ↔ N32` Convergence-Side Dichotomy & Opposite-Algebra CPT Lock -/

/-- **Theorem 2A (`N18` Positive-Side Uniform Bound & Convergence Envelope):**
At `q > 1` (`q * qi = 1`, `h = q - qi > 0`), for EVERY truncation depth `M : ℕ`:
1. `0 ≤ h * S_M(q) < 1` (uniformly bounded above by `1/h` for ALL `M`!);
2. `S_M(q)` is strictly increasing (`S_M(q) < S_{M+1}(q)`) with positive tail `1 - h * S_M(q) = qi^(2M) > 0`;
3. For every `x > 0`, the Verma linear envelope satisfies `0 ≤ h * (x * S_M(q)) < x` uniformly! -/
theorem n18_positive_side_uniformly_bounded
    {q qi : R} (hinv : q * qi = 1) (hq1 : 1 < q) (M : ℕ) :
    0 ≤ (q - qi) * vermaGeomSum qi M ∧
    (q - qi) * vermaGeomSum qi M < 1 ∧
    vermaGeomSum qi M < vermaGeomSum qi (M + 1) ∧
    (∀ x : R, 0 < x → (q - qi) * (x * vermaGeomSum qi M) < x) := by
  have hqipos : 0 < qi := inv_pos_of_gt_one hinv hq1
  have hqi1 : qi < 1 := inv_lt_one_of_gt_one hinv hq1
  have hpow_pos : 0 < qi ^ (2 * M) := pow_pos_of_pos hqipos (2 * M)
  have hpow_le1 : qi ^ (2 * M) ≤ 1 := by
    clear hpow_pos
    induction M with
    | zero => simp
    | succ k ih =>
        have hqi2 : qi ^ 2 ≤ 1 := by
          have : qi * qi ≤ 1 * 1 :=
            mul_le_mul (le_of_lt hqi1) (le_of_lt hqi1) (le_of_lt hqipos) zero_le_one
          simpa [sq] using this
        have h1 : qi ^ (2 * k) * qi ^ 2 ≤ 1 * 1 :=
          mul_le_mul ih hqi2 (pow_nonneg (le_of_lt hqipos) 2) zero_le_one
        have hexp : qi ^ (2 * (k + 1)) = qi ^ (2 * k) * qi ^ 2 := by ring
        rw [hexp]
        simpa using h1
  have hclosed := h_mul_vermaGeomSum_eq q qi hinv M
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [hclosed]; linarith
  · rw [hclosed]; linarith
  · simp only [vermaGeomSum]
    have ht : 0 < qi ^ (2 * M + 1) := pow_pos_of_pos hqipos (2 * M + 1)
    linarith
  · intro x hx
    have hlt1 : (q - qi) * vermaGeomSum qi M < 1 := by rw [hclosed]; linarith
    calc
      (q - qi) * (x * vermaGeomSum qi M) = x * ((q - qi) * vermaGeomSum qi M) := by ring
      _ < x * 1 := mul_lt_mul_of_pos_left hlt1 hx
      _ = x := mul_one x

private lemma vermaMirrorSum_ge_mul {q : R} (hq1 : 1 < q) :
    ∀ M : ℕ, (M : R) * q ≤ vermaMirrorSum q M
  | 0 => by simp [vermaMirrorSum]
  | k + 1 => by
      have ih := vermaMirrorSum_ge_mul hq1 k
      have hqpos : 0 < q := lt_trans zero_lt_one hq1
      simp only [vermaMirrorSum, Nat.cast_succ]
      have hq2k : 1 ≤ q ^ (2 * k) := by
        cases k with
        | zero => simp
        | succ j => exact le_of_lt (pow_gt_one_of_gt_one hq1 (2 * (j + 1)) (by omega))
      have hqstep : q ≤ q ^ (2 * k + 1) := by
        calc
          q = 1 * q := by ring
          _ ≤ q ^ (2 * k) * q := mul_le_mul_of_nonneg_right hq2k (le_of_lt hqpos)
          _ = q ^ (2 * k + 1) := by ring
      linarith

private lemma vermaMirrorProd_ge_one_add_sum {q : R} (hq1 : 1 < q) (x : R) (hx : 0 ≤ x) :
    ∀ M : ℕ, 1 + x * vermaMirrorSum q M ≤ vermaMirrorProd x q M
  | 0 => by simp [vermaMirrorSum, vermaMirrorProd]
  | k + 1 => by
      have ih := vermaMirrorProd_ge_one_add_sum hq1 x hx k
      have hqpos : 0 < q := lt_trans zero_lt_one hq1
      simp only [vermaMirrorSum, vermaMirrorProd]
      have hpow : 0 ≤ q ^ (2 * k + 1) := pow_nonneg (le_of_lt hqpos) (2 * k + 1)
      have h1xw : 0 ≤ 1 + x * q ^ (2 * k + 1) := by nlinarith
      have hsum_nn : 0 ≤ vermaMirrorSum q k := by
        have hk0 : (0 : R) ≤ (k : R) := Nat.cast_nonneg k
        have htk := vermaMirrorSum_ge_mul hq1 k
        nlinarith
      have hmul := mul_le_mul_of_nonneg_right ih h1xw
      have hcross : 0 ≤ x * vermaMirrorSum q k * (x * q ^ (2 * k + 1)) :=
        mul_nonneg (mul_nonneg hx hsum_nn) (mul_nonneg hx hpow)
      linarith

/-- **Theorem 2B (`N32` Deck-Mirror Unbounded Divergence of Verma Sum & Euler Product):**
At the deck mirror `q⁻¹ < 1` (evaluated with `q > 1`), for EVERY `M : ℕ`:
1. `(q - qi) * S_M(q⁻¹) = q^(2M) - 1 ≥ (2 * M : R) * (q - 1)` (unbounded linear + exponential growth);
2. Direct termwise lower bound: `(M : R) * q ≤ S_M(q⁻¹)`;
3. Product lower bound: for EVERY `0 ≤ x`,
   `1 + x * S_M(q⁻¹) ≤ P_M(x; q⁻¹)` and hence `1 + (M : R) * (x * q) ≤ P_M(x; q⁻¹)`
   and `(q - qi) * (P_M(x; q⁻¹) - 1) ≥ x * (q^(2M) - 1) ≥ (2 * M : R) * x * (q - 1)` —
   diverging strictly to `+∞` for EVERY `x > 0`! -/
theorem n32_mirror_side_unbounded_divergence
    {q qi : R} (hinv : q * qi = 1) (hq1 : 1 < q) (M : ℕ) :
    ((2 * M : ℕ) : R) * (q - 1) ≤ (q - qi) * vermaMirrorSum q M ∧
    (M : R) * q ≤ vermaMirrorSum q M ∧
    (∀ x : R, 0 ≤ x →
      1 + x * vermaMirrorSum q M ≤ vermaMirrorProd x q M ∧
      1 + (M : R) * (x * q) ≤ vermaMirrorProd x q M ∧
      ((2 * M : ℕ) : R) * x * (q - 1) ≤ (q - qi) * (vermaMirrorProd x q M - 1)) := by
  have hhpos : 0 < q - qi := h_pos_of_gt_one hinv hq1
  have hbern : ((2 * M : ℕ) : R) * (q - 1) ≤ (q - qi) * vermaMirrorSum q M := by
    rw [h_mul_vermaMirrorSum_eq q qi hinv M]
    have hb := bernoulli_pow_ge_linear hq1 (2 * M)
    linarith
  have hterm : (M : R) * q ≤ vermaMirrorSum q M := vermaMirrorSum_ge_mul hq1 M
  refine ⟨hbern, hterm, ?_⟩
  intro x hx
  have hp1 : 1 + x * vermaMirrorSum q M ≤ vermaMirrorProd x q M :=
    vermaMirrorProd_ge_one_add_sum hq1 x hx M
  refine ⟨hp1, ?_, ?_⟩
  · have hmul : x * ((M : R) * q) ≤ x * vermaMirrorSum q M :=
      mul_le_mul_of_nonneg_left hterm hx
    linarith
  · have h1 : (q - qi) * (x * vermaMirrorSum q M) ≤ (q - qi) * (vermaMirrorProd x q M - 1) :=
      mul_le_mul_of_nonneg_left (by linarith) (le_of_lt hhpos)
    have h2 : x * (((2 * M : ℕ) : R) * (q - 1)) ≤ x * ((q - qi) * vermaMirrorSum q M) :=
      mul_le_mul_of_nonneg_left hbern hx
    calc
      ((2 * M : ℕ) : R) * x * (q - 1) = x * (((2 * M : ℕ) : R) * (q - 1)) := by ring
      _ ≤ x * ((q - qi) * vermaMirrorSum q M) := h2
      _ = (q - qi) * (x * vermaMirrorSum q M) := by ring
      _ ≤ (q - qi) * (vermaMirrorProd x q M - 1) := h1

/-- **Theorem 2C (`N18 ↔ N32` Convergence-Side Dichotomy & Opposite-Algebra CPT Reconciliation):**
At fixed `q > 1` (`q * qi = 1`):
1. For every `M ≥ 1`, the mirror sum strictly exceeds the positive sum by an exact positive square:
   `(q - qi) * (S_M(q⁻¹) - S_M(q)) = (q^M - qi^M)² > 0`, while `h * S_M(q) < 1`;
2. Naïve CP at fixed `q` incurs the strict chiral electron mass obstruction `0 < qi^6 < 1 < q^6`;
3. Double deck-involution (CP mirror word evaluated in `Vac(V)^op` at `q⁻¹`) satisfies
   `deckSwap (deckSwap (q, qi)) = (q, qi)` AND `q^6 * qi^6 = 1`, simultaneously restoring
   positive-side Verma convergence AND exact CPT mass equality! -/
theorem n18_n32_convergence_dichotomy_and_cpt_reconciliation
    {q qi : R} (hinv : q * qi = 1) (hq1 : 1 < q) (M : ℕ) (hM : 0 < M) :
    (q - qi) * vermaGeomSum qi M < 1 ∧
    0 < (q - qi) * (vermaMirrorSum q M - vermaGeomSum qi M) ∧
    (q - qi) * (vermaMirrorSum q M - vermaGeomSum qi M) = (q ^ M - qi ^ M) ^ 2 ∧
    0 < qi ^ 6 ∧ qi ^ 6 < 1 ∧ 1 < q ^ 6 ∧
    q ^ 6 * qi ^ 6 = 1 ∧
    deckSwap (deckSwap (q, qi)) = (q, qi) := by
  have hqipos : 0 < qi := inv_pos_of_gt_one hinv hq1
  have hqi1 : qi < 1 := inv_lt_one_of_gt_one hinv hq1
  have hqM : 1 < q ^ M := pow_gt_one_of_gt_one hq1 M hM
  have hqiM_pos : 0 < qi ^ M := pow_pos_of_pos hqipos M
  have hmulM : q ^ M * qi ^ M = 1 := by rw [← mul_pow, hinv, one_pow]
  have hqiM_lt1 : qi ^ M < 1 := by
    have hlt : qi ^ M * 1 < qi ^ M * q ^ M := mul_lt_mul_of_pos_left hqM hqiM_pos
    rw [mul_one, mul_comm, hmulM] at hlt
    exact hlt
  have hsq_pos : 0 < (q ^ M - qi ^ M) ^ 2 := sq_pos_of_pos (by linarith)
  have hgap := verma_mirror_minus_positive_eq_sq q qi hinv M
  have hbound := (n18_positive_side_uniformly_bounded hinv hq1 M).2.1
  have hq6 : 1 < q ^ 6 := pow_gt_one_of_gt_one hq1 6 (by decide)
  have hqi6_pos : 0 < qi ^ 6 := pow_pos_of_pos hqipos 6
  have hmul6 : q ^ 6 * qi ^ 6 = 1 := by rw [← mul_pow, hinv, one_pow]
  have hqi6_lt1 : qi ^ 6 < 1 := by
    have hlt : qi ^ 6 * 1 < qi ^ 6 * q ^ 6 := mul_lt_mul_of_pos_left hq6 hqi6_pos
    rw [mul_one, mul_comm, hmul6] at hlt
    exact hlt
  exact ⟨hbound, by rw [hgap]; exact hsq_pos, hgap, hqi6_pos, hqi6_lt1, hq6, hmul6, rfl⟩

/-! ## §4. Theorem 3 — Exact Finite-Level `N18 + N24` Passivity & Proton-Pin `q₀⁶` Obstruction -/

/-- **Theorem 3A (`N18 + N24` Exact Finite-Level Verma Passivity & Monotonicity):**
At `q > 1` (`q * qi = 1`), for EVERY truncation depth `M : ℕ`:
1. `1 ≤ P_M(x; q)` for every `0 ≤ x`;
2. Exact constructive difference lower bound: for every `0 ≤ x ≤ y`,
   `(y - x) * S_M(q) ≤ P_M(y; q) - P_M(x; q)`;
3. Strict passivity above the `x = 1` vacuum: for every `0 ≤ x < 1` and `M ≥ 1`,
   `1 ≤ P_M(x; q) < P_M(1; q)` with strictly positive gap `(1 - x) * S_M(q) > 0`;
4. Therefore for ANY strictly monotone logarithmic readout `L : R → R` (`u < v → L u < L v`),
   the `N18` excitation energy `ΔE_M(x) = (q - qi) * (L(P_M(1; q)) - L(P_M(x; q)))` satisfies
   `ΔE_M(1) = 0`, `0 < ΔE_M(x)` for all `0 ≤ x < 1`, and strict antitone ordering
   `0 ≤ x < y ≤ 1 → ΔE_M(y) < ΔE_M(x)`! -/
theorem n18_n24_finite_level_passivity_and_monotonicity
    {q qi : R} (hinv : q * qi = 1) (hq1 : 1 < q) :
    (∀ M : ℕ, ∀ x : R, 0 ≤ x → 1 ≤ vermaEulerProd x qi M) ∧
    (∀ M : ℕ, ∀ x y : R, 0 ≤ x → x ≤ y →
      (y - x) * vermaGeomSum qi M ≤ vermaEulerProd y qi M - vermaEulerProd x qi M) ∧
    (∀ M : ℕ, 0 < M → ∀ x : R, 0 ≤ x → x < 1 →
      0 < (1 - x) * vermaGeomSum qi M ∧ vermaEulerProd x qi M < vermaEulerProd 1 qi M) ∧
    (∀ L : R → R, (∀ u v : R, u < v → L u < L v) →
      ∀ M : ℕ, 0 < M → ∀ x y : R, 0 ≤ x → x < y → y ≤ 1 →
        (q - qi) * (L (vermaEulerProd 1 qi M) - L (vermaEulerProd 1 qi M)) = 0 ∧
        0 < (q - qi) * (L (vermaEulerProd 1 qi M) - L (vermaEulerProd x qi M)) ∧
        (q - qi) * (L (vermaEulerProd 1 qi M) - L (vermaEulerProd y qi M)) <
          (q - qi) * (L (vermaEulerProd 1 qi M) - L (vermaEulerProd x qi M))) := by
  have hqipos : 0 < qi := inv_pos_of_gt_one hinv hq1
  have hhpos : 0 < q - qi := h_pos_of_gt_one hinv hq1
  have hge1 : ∀ M : ℕ, ∀ x : R, 0 ≤ x → 1 ≤ vermaEulerProd x qi M := by
    intro M x hx
    induction M with
    | zero => simp [vermaEulerProd]
    | succ k ih =>
        simp only [vermaEulerProd]
        have hw : 0 < qi ^ (2 * k + 1) := pow_pos_of_pos hqipos (2 * k + 1)
        have h1xw : 1 ≤ 1 + x * qi ^ (2 * k + 1) := by nlinarith
        nlinarith
  have hdiff_lb : ∀ M : ℕ, ∀ x y : R, 0 ≤ x → x ≤ y →
      (y - x) * vermaGeomSum qi M ≤ vermaEulerProd y qi M - vermaEulerProd x qi M := by
    intro M x y hx hxy
    induction M with
    | zero => simp [vermaGeomSum, vermaEulerProd]
    | succ k ih =>
        simp only [vermaGeomSum, vermaEulerProd]
        have hw : 0 < qi ^ (2 * k + 1) := pow_pos_of_pos hqipos (2 * k + 1)
        have hy : 0 ≤ y := le_trans hx hxy
        have hPy : 1 ≤ vermaEulerProd y qi k := hge1 k y hy
        have hS_nn : 0 ≤ vermaGeomSum qi k := by
          have hb := (n18_positive_side_uniformly_bounded hinv hq1 k).1
          rcases le_or_gt 0 (vermaGeomSum qi k) with hnn | hneg
          · exact hnn
          · have h1 : (q - qi) * vermaGeomSum qi k < 0 :=
              mul_neg_of_pos_of_neg hhpos hneg
            exact False.elim (not_lt_of_ge hb h1)
        have hPdiff_nn : 0 ≤ vermaEulerProd y qi k - vermaEulerProd x qi k :=
          le_trans (mul_nonneg (sub_nonneg.mpr hxy) hS_nn) ih
        have h1xw : 1 ≤ 1 + x * qi ^ (2 * k + 1) := by nlinarith
        have hstep1 :
            vermaEulerProd y qi k - vermaEulerProd x qi k ≤
              (vermaEulerProd y qi k - vermaEulerProd x qi k) * (1 + x * qi ^ (2 * k + 1)) := by
          nlinarith
        have hstep2 :
            (y - x) * qi ^ (2 * k + 1) ≤ vermaEulerProd y qi k * (y - x) * qi ^ (2 * k + 1) := by
          have h1 : 1 * ((y - x) * qi ^ (2 * k + 1)) ≤
              vermaEulerProd y qi k * ((y - x) * qi ^ (2 * k + 1)) :=
            mul_le_mul_of_nonneg_right hPy (mul_nonneg (sub_nonneg.mpr hxy) (le_of_lt hw))
          linarith
        have hid :
            vermaEulerProd y qi k * (1 + y * qi ^ (2 * k + 1)) -
              vermaEulerProd x qi k * (1 + x * qi ^ (2 * k + 1)) =
            (vermaEulerProd y qi k - vermaEulerProd x qi k) * (1 + x * qi ^ (2 * k + 1)) +
              vermaEulerProd y qi k * (y - x) * qi ^ (2 * k + 1) := by ring
        linarith
  have hS_pos : ∀ M : ℕ, 0 < M → 0 < vermaGeomSum qi M := by
    intro M hM
    cases M with
    | zero => exact False.elim (Nat.lt_irrefl 0 hM)
    | succ k =>
        have h1 := (n18_positive_side_uniformly_bounded hinv hq1 k).1
        have h2 := (n18_positive_side_uniformly_bounded hinv hq1 k).2.2.1
        have hSk : 0 ≤ vermaGeomSum qi k := by
          rcases le_or_gt 0 (vermaGeomSum qi k) with hnn | hneg
          · exact hnn
          · exact False.elim (not_lt_of_ge h1 (mul_neg_of_pos_of_neg hhpos hneg))
        exact lt_of_le_of_lt hSk h2
  refine ⟨hge1, hdiff_lb, ?_, ?_⟩
  · intro M hM x hx hx1
    have hgap : 0 < (1 - x) * vermaGeomSum qi M :=
      mul_pos (sub_pos.mpr hx1) (hS_pos M hM)
    have hlb := hdiff_lb M x 1 hx (le_of_lt hx1)
    exact ⟨hgap, by linarith⟩
  · intro L hL M hM x y hx hxy hy1
    have hSm : 0 < vermaGeomSum qi M := hS_pos M hM
    have hPx_lt_Py : vermaEulerProd x qi M < vermaEulerProd y qi M := by
      have hlb := hdiff_lb M x y hx (le_of_lt hxy)
      have hpos : 0 < (y - x) * vermaGeomSum qi M := mul_pos (sub_pos.mpr hxy) hSm
      linarith
    have hPy_le_P1 : vermaEulerProd y qi M ≤ vermaEulerProd 1 qi M := by
      have hlb := hdiff_lb M y 1 (le_trans hx (le_of_lt hxy)) hy1
      have hnn : 0 ≤ (1 - y) * vermaGeomSum qi M :=
        mul_nonneg (sub_nonneg.mpr hy1) (le_of_lt hSm)
      linarith
    have hPx_lt_P1 : vermaEulerProd x qi M < vermaEulerProd 1 qi M :=
      lt_of_lt_of_le hPx_lt_Py hPy_le_P1
    have hL1 : L (vermaEulerProd x qi M) < L (vermaEulerProd 1 qi M) := hL _ _ hPx_lt_P1
    have hL2 : L (vermaEulerProd x qi M) < L (vermaEulerProd y qi M) := hL _ _ hPx_lt_Py
    refine ⟨by ring, ?_, ?_⟩
    · exact mul_pos hhpos (sub_pos.mpr hL1)
    · have hsub :
          L (vermaEulerProd 1 qi M) - L (vermaEulerProd y qi M) <
            L (vermaEulerProd 1 qi M) - L (vermaEulerProd x qi M) := by linarith
      exact mul_lt_mul_of_pos_left hsub hhpos

/-- **Theorem 3B (`N32` Exact Proton-Pin Bracket on the Chiral Electron Mass Ratio `q₀⁶`):**
Over every ordered commutative ring, ANY proton-pinned `q` in the certified bracket
`110997 / 100000 ≤ q ≤ 110998 / 100000` (cleared: `110997 ≤ 100000 * q` and `100000 * q ≤ 110998`)
satisfies **`187 < 100 * q^6 < 188`** (`1.87 < q₀⁶ < 1.88`) — proving constructively that
naïve CP readout at fixed `q₀` violates CPT mass equality by more than `87%`! -/
theorem n32_proton_pin_q6_bracket
    {q : R} (hlo : (110997 : R) ≤ 100000 * q) (hhi : 100000 * q ≤ (110998 : R)) :
    (187 : R) < 100 * q ^ 6 ∧ 100 * q ^ 6 < (188 : R) := by
  have h100k : (0 : R) < (100000 : R) := by norm_num
  have hqnn : 0 ≤ 100000 * q := le_trans (by norm_num) hlo
  have hlo2 : (110997 : R) ^ 2 ≤ (100000 * q) ^ 2 := by
    have h := mul_le_mul hlo hlo (by norm_num) hqnn
    have hl : (110997 : R) * 110997 = (110997 : R) ^ 2 := by ring
    have hr : (100000 * q) * (100000 * q) = (100000 * q) ^ 2 := by ring
    linarith
  have hlo3 : (110997 : R) ^ 3 ≤ (100000 * q) ^ 3 := by
    have h := mul_le_mul hlo2 hlo (by norm_num) (pow_nonneg hqnn 2)
    have hl : (110997 : R) ^ 2 * 110997 = (110997 : R) ^ 3 := by ring
    have hr : (100000 * q) ^ 2 * (100000 * q) = (100000 * q) ^ 3 := by ring
    linarith
  have hlo6 : (110997 : R) ^ 6 ≤ (100000 * q) ^ 6 := by
    have h := mul_le_mul hlo3 hlo3 (by norm_num) (pow_nonneg hqnn 3)
    have hl : (110997 : R) ^ 3 * (110997 : R) ^ 3 = (110997 : R) ^ 6 := by ring
    have hr : (100000 * q) ^ 3 * (100000 * q) ^ 3 = (100000 * q) ^ 6 := by ring
    linarith
  have hhi2 : (100000 * q) ^ 2 ≤ (110998 : R) ^ 2 := by
    have h := mul_le_mul hhi hhi hqnn (by norm_num)
    have hl : (100000 * q) * (100000 * q) = (100000 * q) ^ 2 := by ring
    have hr : (110998 : R) * 110998 = (110998 : R) ^ 2 := by ring
    linarith
  have hhi3 : (100000 * q) ^ 3 ≤ (110998 : R) ^ 3 := by
    have h := mul_le_mul hhi2 hhi hqnn (by norm_num)
    have hl : (100000 * q) ^ 2 * (100000 * q) = (100000 * q) ^ 3 := by ring
    have hr : (110998 : R) ^ 2 * 110998 = (110998 : R) ^ 3 := by ring
    linarith
  have hhi6 : (100000 * q) ^ 6 ≤ (110998 : R) ^ 6 := by
    have h := mul_le_mul hhi3 hhi3 (pow_nonneg hqnn 3) (by norm_num)
    have hl : (100000 * q) ^ 3 * (100000 * q) ^ 3 = (100000 * q) ^ 6 := by ring
    have hr : (110998 : R) ^ 3 * (110998 : R) ^ 3 = (110998 : R) ^ 6 := by ring
    linarith
  have hscale : (0 : R) < (100000 : R) ^ 6 := pow_pos_of_pos h100k 6
  have hlo_num : (187 : R) * (100000 : R) ^ 6 < 100 * (110997 : R) ^ 6 := by norm_num
  have hhi_num : 100 * (110998 : R) ^ 6 < (188 : R) * (100000 : R) ^ 6 := by norm_num
  constructor
  · have hmul : (100000 : R) ^ 6 * (187 : R) < (100000 : R) ^ 6 * (100 * q ^ 6) := by
      have h1 : 100 * (110997 : R) ^ 6 ≤ 100 * (100000 * q) ^ 6 := by linarith
      have h2 : (100000 : R) ^ 6 * (100 * q ^ 6) = 100 * (100000 * q) ^ 6 := by ring
      linarith
    have hdiff : 0 < (100000 : R) ^ 6 * (100 * q ^ 6 - 187) := by linarith
    have := pos_of_mul_pos_left hscale hdiff
    linarith
  · have hmul : (100000 : R) ^ 6 * (100 * q ^ 6) < (100000 : R) ^ 6 * (188 : R) := by
      have h1 : 100 * (100000 * q) ^ 6 ≤ 100 * (110998 : R) ^ 6 := by linarith
      have h2 : (100000 : R) ^ 6 * (100 * q ^ 6) = 100 * (100000 * q) ^ 6 := by ring
      linarith
    have hdiff : 0 < (100000 : R) ^ 6 * (188 - 100 * q ^ 6) := by linarith
    have := pos_of_mul_pos_left hscale hdiff
    linarith

/-! ## §5. Master Capstone Certificate (`N18` + `N32` Unified) -/

/-- **Master Capstone Certificate (`N18` & `N32`):**
Simultaneously certifies over every strictly ordered commutative ring (`q * qi = 1`, `1 < q`,
proton-pin bracket `110997 ≤ 100000 * q ≤ 110998`):
1. `N18` additive Verma shift formal series uniqueness (`c 1 = 1`, `k [k]_q c k = (-1)^(k-1)`)
   + multiplicative Euler-product uniqueness (`a n > 0`, `h a 1 = 1`)
   + strict elimination of non-Verma valuations & unique step exponent `s = 2`;
2. `N18 ↔ N32` convergence-side dichotomy (`h S_M(q) < 1` uniformly vs
   `h S_M(q⁻¹) ≥ 2 M (q - 1)` and `P_M(x; q⁻¹) ≥ 1 + M x q` unboundedly divergent, with exact
   square gap `(q^M - qi^M)² > 0`) + opposite-algebra double-involution CPT cancellation;
3. `N18 + N24` finite-level passivity (`P_M(x; q) < P_M(1; q)`) + proton-pin chiral electron
   CPT obstruction `187 < 100 q⁶ < 188`. -/
theorem n18_n32_verma_shift_uniqueness_and_convergence_master
    {q qi : R} (hinv : q * qi = 1) (hq1 : 1 < q)
    (hlo : (110997 : R) ≤ 100000 * q) (hhi : 100000 * q ≤ (110998 : R))
    (c c' a b : ℕ → R)
    (hc0 : c 0 = 0) (hc'0 : c' 0 = 0)
    (hshift : ∀ k : ℕ, 0 < k →
      (k : R) * (q ^ (2 * k) - 1) * c k = (-1 : R) ^ (k - 1) * q ^ k * (q - qi))
    (hshift' : ∀ k : ℕ, 0 < k →
      (k : R) * (q ^ (2 * k) - 1) * c' k = (-1 : R) ^ (k - 1) * q ^ k * (q - qi))
    (ha0 : a 0 = 1) (hb0 : b 0 = 1)
    (hrecA : ∀ n : ℕ, 0 < n → (q ^ (2 * n) - 1) * a n = q * a (n - 1))
    (hrecB : ∀ n : ℕ, 0 < n → (q ^ (2 * n) - 1) * b n = q * b (n - 1)) :
    (∀ k : ℕ, c k = c' k) ∧
    c 1 = 1 ∧
    (∀ n : ℕ, a n = b n) ∧
    (∀ n : ℕ, 0 < a n) ∧
    (∀ s : ℕ, 0 < s → (q * (q ^ s - 1) = q ^ s * (q - qi) ↔ s = 2)) ∧
    (∀ M : ℕ, (q - qi) * vermaGeomSum qi M < 1 ∧
      ((2 * M : ℕ) : R) * (q - 1) ≤ (q - qi) * vermaMirrorSum q M) ∧
    (∀ M : ℕ, 0 < M → ∀ x : R, 0 ≤ x → x < 1 → vermaEulerProd x qi M < vermaEulerProd 1 qi M) ∧
    (187 : R) < 100 * q ^ 6 ∧ 100 * q ^ 6 < (188 : R) ∧
    q ^ 6 * qi ^ 6 = 1 ∧
    deckSwap (deckSwap (q, qi)) = (q, qi) := by
  have h1a := n18_verma_shift_additive_uniqueness hinv hq1 c c' hc0 hc'0 hshift hshift'
  have h1b := n18_verma_euler_product_recurrence_unique hinv hq1 a b ha0 hb0 hrecA hrecB
  have h1c := n18_shift_invariance_eliminates_non_verma_alternatives hinv hq1
  have h3a := n18_n24_finite_level_passivity_and_monotonicity hinv hq1
  have h3b := n32_proton_pin_q6_bracket hlo hhi
  have hmul6 : q ^ 6 * qi ^ 6 = 1 := by rw [← mul_pow, hinv, one_pow]
  refine ⟨h1a.1, h1a.2.2.1, h1b.1, h1b.2.1, h1c.2.2.2.2, ?_, ?_, h3b.1, h3b.2, hmul6, rfl⟩
  · intro M
    exact ⟨(n18_positive_side_uniformly_bounded hinv hq1 M).2.1,
      (n32_mirror_side_unbounded_divergence hinv hq1 M).1⟩
  · intro M hM x hx hx1
    exact (h3a.2.2.1 M hM x hx hx1).2

end OrderedHelpers

end QOU.StandardModel.N18N32VermaShiftUniquenessAndConvergenceLock
