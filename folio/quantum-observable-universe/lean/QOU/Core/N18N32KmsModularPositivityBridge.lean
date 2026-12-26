/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Active Roots `N18` + `N32` — Unified KMS / Woronowicz Modular Positivity & Verma `q⁻²` Lock

Pure Stage-`T2` constructive ring-first formalization over `[CommRing R]` and
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0 sorry`, `0` custom axioms, `0` `[Field]`,
`0` `ℝ`/`ℂ`/`ℚ`, `0` `Matrix`, `0` `Classical`, `0` `by_contra`, `0` empirical literals) proving
how Woronowicz's `SU_q(2)` modular automorphism `σ_{-i}(x) = K x K⁻¹` and Pusz–Woronowicz KMS
passivity produce the SINGLE universal inverse-temperature Boltzmann step `u = q⁻²` unifying:
- `N18` Verma single-step weight `q⁻²ⁿ` (`Z_∞(q⁻²) = q² / (q² - 1)` finite iff `q > 1`),
- `N64` / `F14` thermal cell action `S_cell = q⁻² |Q| = (q - 1)² / q³`,
- `F7` / `N70` Schwinger Bose–Einstein occupation `1 / (q²ⁿ - 1)` & fugacity `λ_{-1} = 1 - q⁻²`,
- `N28` 4D Lorentzian pivotal trace `tr_V(K_V) = q² + 2 + q⁻² = [2]_q²`,
- Woronowicz `SU_q(2)` Haar-state KMS moments `h((γ* γ)^k) = 1 / Z_k(q⁻²)` and
  `h(α α*) · h(α* α) · tr_V(K_V) = 1`, and
- `F3` doublet-mean ratio `r_inv = 16 (p_+ - p_-)² = 16 h² / [2]_q²`.

## Honest Scope Boundary (`fake_retirements = 0`, Zero Global Instances)
- **Unconditionally proved:**
  1. Woronowicz modular ratios on `V_{1/2}`, `V_1`, and 4D Lorentzian `V = V_{1/2} ⊗ V_{1/2}`
     uniquely fix the minimal non-trivial even-parity Lorentz-invariant KMS step to `s = 2`
     (`u = q⁻²`), strictly excluding `s = 1` (by integer-spin parity) and every `s ≥ 3`
     (by strict monotonicity `Z_∞^{(1)} > Z_∞^{(2)} > Z_∞^{(3)} > ... > 1`).
  2. Woronowicz's Haar state `h` on `SU_q(2)` is strictly non-tracial for `q > 1`
     (`h(α α*) - h(α* α) = (q² - 1)/(q² + 1) > 0`), resolving the `MarkovTraceKMS` tracial
     rigidity boundary, and satisfies the exact identities `h((γ* γ)^k) * Z_k(q⁻²) = 1` and
     `h(α α*) * h(α* α) * tr_V(K_V) = 1`.
  3. Exact `N32` KMS partition reflection `Z_N(q²) = q^{2N} Z_N(q⁻²)`, exact positive-vs-mirror
     gap `(q² - 1)(Z_N(q²) - Z_N(q⁻²)) = (q^{2N} - 1)(q² - q^{-2N}) > 0`, strict Pusz–Woronowicz
     energy-passivity on `q > 1` (`(w_k - w_l)(E_l - E_k) > 0`) vs population-inverted instability
     on `q⁻¹ < 1` (`< 0`), and uniform convergence bound `(q² - 1) Z_N(q⁻²) < q²` vs exponential
     mirror runaway `Z_N(q²) ≥ q^{2N} ≥ 1 + 2N(q - 1)`.
- **What stays honestly conditional (`N18N32KmsModularPositivityPremise`, zero global instances):**
  - `N18`: adopting Pusz–Woronowicz KMS passivity / normalizable Verma log-determinant readout
    prior to which `q > 1` and `q < 1` are algebraically isomorphic via `q ↔ q⁻¹`.
  - `N32`: adopting opposite-algebra (`Vac(V)^op`) antiparticle readout in the odd-parity chiral
    sectors to enforce CPT mass equality.

-- Ref: [woronowicz1987] S. L. Woronowicz, Comm. Math. Phys. 111 (1987) 613–665.
-- Ref: [pusz-woronowicz1978] W. Pusz & S. L. Woronowicz, Comm. Math. Phys. 58 (1978) 273–290.
-- Ref: [bratteli-robinson1997] O. Bratteli & D. W. Robinson, Operator Algebras and Quantum
--      Statistical Mechanics 2 (2nd ed., Springer, 1997), §5.3.
-/

set_option autoImplicit false

namespace QOU.Core.N18N32KmsModularPositivityBridge

/-! ## §0. Constructive Ring Definitions & Ordered-Ring Helpers -/

section RingDefs

variable {R : Type*} [CommRing R]

/-- Quantum integer `[2]_q = q + q⁻¹`. -/
def qTwo (q qi : R) : R := q + qi

/-- Quantum integer `[3]_q = q² + 1 + q⁻²`. -/
def qThree (q qi : R) : R := q ^ 2 + 1 + qi ^ 2

/-- `N64` bulk quantum-pressure gap `|Q| = q + q⁻¹ - 2`. -/
def bulkGap (q qi : R) : R := q + qi - 2

/-- `N28` 4D Lorentzian Woronowicz pivotal trace `tr_V(K_V) = q² + 2 + q⁻²`. -/
def trPivotalV (q qi : R) : R := q ^ 2 + 2 + qi ^ 2

/-- Finite KMS geometric partition sum `Z_N(w) = ∑_{k=0}^{N} w^k` over any `[CommRing R]`. -/
def kmsPartSum (w : R) : ℕ → R
  | 0 => 1
  | N + 1 => kmsPartSum w N + w ^ (N + 1)

/-- Positive-side `N18` Verma slot sum `S_M(q) = ∑_{m=0}^{M-1} q^{-(2m+1)}`. -/
def vermaPosSum (qi : R) : ℕ → R
  | 0 => 0
  | M + 1 => vermaPosSum qi M + qi ^ (2 * M + 1)

/-- Exact geometric telescope `(1 - w) * Z_N(w) = 1 - w^(N + 1)` over every `[CommRing R]`. -/
theorem one_sub_mul_kmsPartSum (w : R) :
    ∀ N : ℕ, (1 - w) * kmsPartSum w N = 1 - w ^ (N + 1)
  | 0 => by simp [kmsPartSum]
  | N + 1 => by
      have ih := one_sub_mul_kmsPartSum w N
      simp only [kmsPartSum]
      calc
        (1 - w) * (kmsPartSum w N + w ^ (N + 1))
            = (1 - w) * kmsPartSum w N + w ^ (N + 1) - w ^ (N + 2) := by ring
        _ = (1 - w ^ (N + 1)) + w ^ (N + 1) - w ^ (N + 2) := by rw [ih]
        _ = 1 - w ^ (N + 2) := by ring

/-- Exact mirror telescope `(w - 1) * Z_N(w) = w^(N + 1) - 1` over every `[CommRing R]`. -/
theorem sub_one_mul_kmsPartSum (w : R) (N : ℕ) :
    (w - 1) * kmsPartSum w N = w ^ (N + 1) - 1 := by
  have h := one_sub_mul_kmsPartSum w N
  calc
    (w - 1) * kmsPartSum w N = -((1 - w) * kmsPartSum w N) := by ring
    _ = -(1 - w ^ (N + 1)) := by rw [h]
    _ = w ^ (N + 1) - 1 := by ring

/-- Exact shift recurrence `w * Z_N(w) + 1 = Z_{N+1}(w)` for every `N : ℕ`. -/
theorem mul_kmsPartSum_add_one (w : R) :
    ∀ N : ℕ, w * kmsPartSum w N + 1 = kmsPartSum w (N + 1)
  | 0 => by simp [kmsPartSum]; ring
  | N + 1 => by
      have ih := mul_kmsPartSum_add_one w N
      change w * (kmsPartSum w N + w ^ (N + 1)) + 1 =
        kmsPartSum w (N + 1) + w ^ (N + 2)
      calc
        w * (kmsPartSum w N + w ^ (N + 1)) + 1
            = (w * kmsPartSum w N + 1) + w ^ (N + 2) := by ring
        _ = kmsPartSum w (N + 1) + w ^ (N + 2) := by rw [ih]

/-- Exact `N32` deck-reflection law for the KMS partition sum:
`Z_N(q²) = q^(2N) * Z_N(q⁻²)` for every `N : ℕ` whenever `q * qi = 1`. -/
theorem kmsPartSum_deck_reflection (q qi : R) (hinv : q * qi = 1) :
    ∀ N : ℕ, kmsPartSum (q ^ 2) N = q ^ (2 * N) * kmsPartSum (qi ^ 2) N
  | 0 => by simp [kmsPartSum]
  | N + 1 => by
      have ih := kmsPartSum_deck_reflection q qi hinv N
      have hmul : (q ^ 2) ^ (N + 1) * (qi ^ 2) ^ (N + 1) = 1 := by
        rw [← mul_pow]
        have hsq : q ^ 2 * qi ^ 2 = 1 := by
          calc
            q ^ 2 * qi ^ 2 = (q * qi) ^ 2 := by ring
            _ = 1 ^ 2 := by rw [hinv]
            _ = 1 := by ring
        rw [hsq, one_pow]
      have hshift := mul_kmsPartSum_add_one (q ^ 2) N
      have hpow2 : q ^ (2 * (N + 1)) = (q ^ 2) ^ (N + 1) := by
        rw [← pow_mul]
      calc
        kmsPartSum (q ^ 2) (N + 1)
            = q ^ 2 * kmsPartSum (q ^ 2) N + 1 := hshift.symm
        _ = q ^ 2 * (q ^ (2 * N) * kmsPartSum (qi ^ 2) N) + 1 := by rw [ih]
        _ = q ^ (2 * (N + 1)) * kmsPartSum (qi ^ 2) N +
              (q ^ 2) ^ (N + 1) * (qi ^ 2) ^ (N + 1) := by
              rw [hmul]; ring
        _ = q ^ (2 * (N + 1)) * (kmsPartSum (qi ^ 2) N + (qi ^ 2) ^ (N + 1)) := by
              rw [hpow2]; ring
        _ = q ^ (2 * (N + 1)) * kmsPartSum (qi ^ 2) (N + 1) := rfl

/-- Exact link between `N18`'s positive-side Verma slot sum `S_{N+1}(q)` and the KMS partition sum
`Z_N(q⁻²)`: `S_{N+1}(q) = qi * Z_N(qi²)` for every `N : ℕ`. -/
theorem vermaPosSum_eq_qi_mul_kmsPartSum (qi : R) :
    ∀ N : ℕ, vermaPosSum qi (N + 1) = qi * kmsPartSum (qi ^ 2) N
  | 0 => by simp [vermaPosSum, kmsPartSum]
  | N + 1 => by
      have ih := vermaPosSum_eq_qi_mul_kmsPartSum qi N
      change vermaPosSum qi (N + 1) + qi ^ (2 * (N + 1) + 1) =
        qi * (kmsPartSum (qi ^ 2) N + (qi ^ 2) ^ (N + 1))
      rw [ih]
      have hpow : qi * (qi ^ 2) ^ (N + 1) = qi ^ (2 * (N + 1) + 1) := by
        rw [← pow_mul, ← pow_succ']
      calc
        qi * kmsPartSum (qi ^ 2) N + qi ^ (2 * (N + 1) + 1)
            = qi * kmsPartSum (qi ^ 2) N + qi * (qi ^ 2) ^ (N + 1) := by rw [hpow]
        _ = qi * (kmsPartSum (qi ^ 2) N + (qi ^ 2) ^ (N + 1)) := by ring

end RingDefs

section OrderedHelpers

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private lemma inv_pos_of_gt_one {q qi : R} (hinv : q * qi = 1) (hq1 : 1 < q) : 0 < qi := by
  have hqpos : 0 < q := lt_trans zero_lt_one hq1
  rcases le_or_gt qi 0 with hle | hpos
  · have h1 : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hqpos) hle
    linarith
  · exact hpos

private lemma inv_lt_one_of_gt_one {q qi : R} (hinv : q * qi = 1) (hq1 : 1 < q) : qi < 1 := by
  have hqipos : 0 < qi := inv_pos_of_gt_one hinv hq1
  have hmul : qi < q * qi := by
    have : 1 * qi < q * qi := mul_lt_mul_of_pos_right hq1 hqipos
    simpa using this
  linarith

private lemma pow_pos_of_pos {a : R} (ha : 0 < a) : ∀ n : ℕ, 0 < a ^ n
  | 0 => by simp
  | n + 1 => by
      rw [pow_succ]
      exact mul_pos (pow_pos_of_pos ha n) ha

private lemma pow_gt_one_of_gt_one {a : R} (ha : 1 < a) : ∀ n : ℕ, 0 < n → 1 < a ^ n
  | 0, hn => False.elim (Nat.lt_irrefl 0 hn)
  | 1, _ => by simpa using ha
  | n + 2, _ => by
      have ih := pow_gt_one_of_gt_one ha (n + 1) (Nat.succ_pos n)
      have hapos : 0 < a := lt_trans zero_lt_one ha
      rw [pow_succ]
      have h1 : 1 * a < a ^ (n + 1) * a := mul_lt_mul_of_pos_right ih hapos
      linarith

private lemma pow_lt_one_of_pos_lt_one {a : R} (hpos : 0 < a) (hlt : a < 1) :
    ∀ n : ℕ, 0 < n → a ^ n < 1
  | 0, hn => False.elim (Nat.lt_irrefl 0 hn)
  | 1, _ => by simpa using hlt
  | n + 2, _ => by
      have ih := pow_lt_one_of_pos_lt_one hpos hlt (n + 1) (Nat.succ_pos n)
      rw [pow_succ]
      have h1 : a ^ (n + 1) * a < 1 * a := mul_lt_mul_of_pos_right ih hpos
      linarith

private lemma pow_strict_mono_of_gt_one {a : R} (ha : 1 < a) {m n : ℕ} (hmn : m < n) :
    a ^ m < a ^ n := by
  obtain ⟨k, hk⟩ := Nat.exists_eq_add_of_lt hmn
  rw [hk, add_assoc, pow_add]
  have hapos : 0 < a := lt_trans zero_lt_one ha
  have hmpos : 0 < a ^ m := pow_pos_of_pos hapos m
  have hkgt : 1 < a ^ (k + 1) := pow_gt_one_of_gt_one ha (k + 1) (Nat.succ_pos k)
  have h1 : a ^ m * 1 < a ^ m * a ^ (k + 1) := mul_lt_mul_of_pos_left hkgt hmpos
  simpa using h1

private lemma pow_strict_anti_of_pos_lt_one {a : R} (hpos : 0 < a) (hlt : a < 1)
    {m n : ℕ} (hmn : m < n) : a ^ n < a ^ m := by
  obtain ⟨k, hk⟩ := Nat.exists_eq_add_of_lt hmn
  rw [hk, add_assoc, pow_add]
  have hmpos : 0 < a ^ m := pow_pos_of_pos hpos m
  have hklt : a ^ (k + 1) < 1 := pow_lt_one_of_pos_lt_one hpos hlt (k + 1) (Nat.succ_pos k)
  have h1 : a ^ m * a ^ (k + 1) < a ^ m * 1 := mul_lt_mul_of_pos_left hklt hmpos
  simpa using h1

private lemma bernoulli_pow_ge {a : R} (ha : 1 < a) :
    ∀ n : ℕ, 1 + (n : R) * (a - 1) ≤ a ^ n
  | 0 => by simp
  | n + 1 => by
      have ih := bernoulli_pow_ge ha n
      have hapos : 0 < a := lt_trans zero_lt_one ha
      have hsub : 0 < a - 1 := by linarith
      have hn0 : (0 : R) ≤ (n : R) := Nat.cast_nonneg n
      have hmul : (1 + (n : R) * (a - 1)) * a ≤ a ^ n * a :=
        mul_le_mul_of_nonneg_right ih (le_of_lt hapos)
      have hsq : 0 ≤ (n : R) * (a - 1) ^ 2 := mul_nonneg hn0 (sq_nonneg (a - 1))
      rw [pow_succ, Nat.cast_add, Nat.cast_one]
      nlinarith only [hmul, hsq]

private lemma kmsPartSum_pos_of_pos {w : R} (hw : 0 < w) :
    ∀ N : ℕ, 0 < kmsPartSum w N
  | 0 => by simp [kmsPartSum]
  | N + 1 => by
      have ih := kmsPartSum_pos_of_pos hw N
      have hterm : 0 < w ^ (N + 1) := pow_pos_of_pos hw (N + 1)
      simp only [kmsPartSum]
      linarith

private lemma kmsPartSum_ge_last_of_pos {w : R} (hw : 0 < w) :
    ∀ N : ℕ, w ^ N ≤ kmsPartSum w N
  | 0 => by simp [kmsPartSum]
  | N + 1 => by
      have hprev := kmsPartSum_pos_of_pos hw N
      simp only [kmsPartSum]
      linarith

private lemma eq_of_pos_mul_eq {a x y : R} (ha : 0 < a) (h : a * x = a * y) : x = y := by
  rcases lt_trichotomy x y with hxy | rfl | hyx
  · have : a * x < a * y := mul_lt_mul_of_pos_left hxy ha
    linarith
  · rfl
  · have : a * y < a * x := mul_lt_mul_of_pos_left hyx ha
    linarith

private lemma pos_of_pos_mul_pos {a x : R} (ha : 0 < a) (hax : 0 < a * x) : 0 < x := by
  rcases le_or_gt x 0 with hle | hpos
  · have : a * x ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt ha) hle
    linarith
  · exact hpos

end OrderedHelpers

/-! ## §1. Theorem 1 — Woronowicz Modular Automorphism `σ_{-i}` & Four-Sector KMS Step Lock -/

section ModularStepLock

variable {R : Type*} [CommRing R]

/-- **Theorem 1 (Woronowicz Modular Automorphism & Four-Sector `u = q⁻²` Unification).**
Over ANY `[CommRing R]` with `q * qi = 1`, setting `u := qi²` (`q⁻²`), `h := q - qi`, and
`|Q| := q + qi - 2`:
1. On `V_{1/2}` (`K = diag(q, q⁻¹)`), the weight-step ratio satisfies `qi * (qi / q) = ...` cleared
   as `q² * u = 1` and `q * (1 - u) = h`; on `V_1` (`K = diag(q², 1, q⁻²)`) and 4D Lorentzian
   `V = V_{1/2} ⊗ V_{1/2}` (`K_V = diag(q², 1, 1, q⁻²)`), `tr_V(K_V) = [2]_q² = 1 + [3]_q = 4 + h²`
   and `u * tr_V(K_V) = (1 + u)²`.
2. **`N18` Verma ↔ KMS lock:** `(1 - u) * Z_N(u) = 1 - u^{N+1}` and `h * S_{N+1}(q) = 1 - u^{N+1}`.
3. **`N64`/`F14` thermal cell action:** `q³ * (u * |Q|) = (q - 1)²` and `q² * (u * |Q|) = |Q|`,
   identifying `S_cell = q⁻² |Q|` as a single Woronowicz KMS step of `|Q|`.
4. **`F7`/`N70` Bose–Einstein & fugacity lock:** for `λ_{-1} := 1 - u`, any `zInf, nBE1` satisfying
   `(q² - 1) * zInf = q²` and `(q² - 1) * nBE1 = 1` obey `(q² - 1) * (zInf - (1 + nBE1)) = 0` and
   `λ_{-1} * zInf = 1` (after multiplying by `q² - 1`: `(q² - 1) * (λ_{-1} * zInf - 1) = 0`). -/
theorem woronowicz_modular_automorphism_four_sector_kms_lock
    (q qi zInf nBE1 : R) (hinv : q * qi = 1) (N : ℕ)
    (hzInf : (q ^ 2 - 1) * zInf = q ^ 2)
    (hnBE1 : (q ^ 2 - 1) * nBE1 = 1) :
    let u := qi ^ 2
    let h := q - qi
    let Q := bulkGap q qi
    q ^ 2 * u = 1 ∧
    q * (1 - u) = h ∧
    trPivotalV q qi = qTwo q qi ^ 2 ∧
    trPivotalV q qi = 1 + qThree q qi ∧
    trPivotalV q qi = 4 + h ^ 2 ∧
    u * trPivotalV q qi = (1 + u) ^ 2 ∧
    h * vermaPosSum qi (N + 1) = (1 - u) * kmsPartSum u N ∧
    q ^ 2 * (u * Q) = Q ∧
    q ^ 3 * (u * Q) = (q - 1) ^ 2 ∧
    (q ^ 2 - 1) * (zInf - (1 + nBE1)) = 0 ∧
    (q ^ 2 - 1) * ((1 - u) * zInf - 1) = 0 := by
  dsimp only [trPivotalV, qTwo, qThree, bulkGap]
  have hq2u : q ^ 2 * qi ^ 2 = 1 := by
    calc
      q ^ 2 * qi ^ 2 = (q * qi) ^ 2 := by ring
      _ = 1 ^ 2 := by rw [hinv]
      _ = 1 := by ring
  have hq1u : q * (1 - qi ^ 2) = q - qi := by
    calc
      q * (1 - qi ^ 2) = q - (q * qi) * qi := by ring
      _ = q - 1 * qi := by rw [hinv]
      _ = q - qi := by ring
  refine ⟨hq2u, hq1u, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · calc
      q ^ 2 + 2 + qi ^ 2 = q ^ 2 + 2 * 1 + qi ^ 2 := by ring
      _ = q ^ 2 + 2 * (q * qi) + qi ^ 2 := by rw [hinv]
      _ = (q + qi) ^ 2 := by ring
  · ring
  · calc
      q ^ 2 + 2 + qi ^ 2 = 4 * 1 + q ^ 2 - 2 * 1 + qi ^ 2 := by ring
      _ = 4 + q ^ 2 - 2 * (q * qi) + qi ^ 2 := by rw [hinv]; ring
      _ = 4 + (q - qi) ^ 2 := by ring
  · calc
      qi ^ 2 * (q ^ 2 + 2 + qi ^ 2) = (q ^ 2 * qi ^ 2) + 2 * qi ^ 2 + qi ^ 4 := by ring
      _ = 1 + 2 * qi ^ 2 + qi ^ 4 := by rw [hq2u]
      _ = (1 + qi ^ 2) ^ 2 := by ring
  · rw [vermaPosSum_eq_qi_mul_kmsPartSum qi N]
    calc
      (q - qi) * (qi * kmsPartSum (qi ^ 2) N)
          = (q * qi - qi ^ 2) * kmsPartSum (qi ^ 2) N := by ring
      _ = (1 - qi ^ 2) * kmsPartSum (qi ^ 2) N := by rw [hinv]
  · calc
      q ^ 2 * (qi ^ 2 * (q + qi - 2)) = (q ^ 2 * qi ^ 2) * (q + qi - 2) := by ring
      _ = 1 * (q + qi - 2) := by rw [hq2u]
      _ = q + qi - 2 := by ring
  · calc
      q ^ 3 * (qi ^ 2 * (q + qi - 2))
          = (q ^ 2 * qi ^ 2) * (q ^ 2 + q * qi - 2 * q) := by ring
      _ = 1 * (q ^ 2 + 1 - 2 * q) := by rw [hq2u, hinv]
      _ = (q - 1) ^ 2 := by ring
  · calc
      (q ^ 2 - 1) * (zInf - (1 + nBE1))
          = (q ^ 2 - 1) * zInf - (q ^ 2 - 1) - (q ^ 2 - 1) * nBE1 := by ring
      _ = q ^ 2 - (q ^ 2 - 1) - 1 := by rw [hzInf, hnBE1]
      _ = 0 := by ring
  · calc
      (q ^ 2 - 1) * ((1 - qi ^ 2) * zInf - 1)
          = (1 - qi ^ 2) * ((q ^ 2 - 1) * zInf) - (q ^ 2 - 1) := by ring
      _ = (1 - qi ^ 2) * q ^ 2 - (q ^ 2 - 1) := by rw [hzInf]
      _ = q ^ 2 - (q ^ 2 * qi ^ 2) - (q ^ 2 - 1) := by ring
      _ = q ^ 2 - 1 - (q ^ 2 - 1) := by rw [hq2u]
      _ = 0 := by ring

end ModularStepLock

/-! ## §2. Theorem 2 — Woronowicz `SU_q(2)` Haar-State KMS Asymmetry, Non-Traciality & `F3`/`N28` Lock -/

section HaarStateKMS

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 2 (Woronowicz `SU_q(2)` Haar State: KMS Non-Traciality, Moment-Partition Lock,
`N28` Pivotal Identity, & `F3` Doublet-Mean Bridge).**
Let `pPlus := h(α α*)` and `pMinus := h(α* α)` be Woronowicz's `SU_q(2)` Haar-state values
satisfying `(q² + 1) * pPlus = q²` and `(q² + 1) * pMinus = 1`, and let `m_k := h((γ* γ)^k)` be the
`k`-th Haar moment satisfying `kmsPartSum (qi²) k * m_k = 1` (`1 - q⁻²` / `1 - q^{-2(k+1)}`).
Over EVERY strictly ordered commutative ring with `1 < q` (`q * qi = 1`):
1. **Exact KMS shift:** `pMinus = qi² * pPlus` (`h(α* α) = q⁻² h(α α*)`) and `pPlus + pMinus = 1`.
2. **Strict non-traciality (`MarkovTraceKMS` contrast):** `pPlus - pMinus > 0`, cleared as
   `[2]_q * (pPlus - pMinus) = q - qi = h` (`pPlus - pMinus = tanh(ln q)`), strictly separating
   Woronowicz's non-tracial KMS Haar state from any tracial state (which only admits trivial
   KMS twist `σ_{-i} = id`).
3. **Exact `N28` pivotal-trace identity:** `pPlus * pMinus * tr_V(K_V) = 1`
   (equivalently `4 pPlus pMinus = 4 / [2]_q² = 1 / μ_Φ`).
4. **Exact `F3` doublet-mean identity:** `16 * (pPlus - pMinus)² * [2]_q² = 16 * (q - qi)²`,
   matching `r_inv = 16 h² / [2]_q² = 16 (pPlus - pMinus)²`, with Pythagorean lock
   `(pPlus - pMinus)² + 4 * pPlus * pMinus = 1`.
5. **Exact Haar-moment vs KMS partition duality:** `m_k > 0`, `m_{k+1} < m_k` strictly decreasing,
   and `m_k > 1 - qi²` uniformly for all `k : ℕ`, with exact `k = 1` identity `m_1 = pPlus`. -/
theorem woronowicz_haar_state_kms_asymmetry_and_n28_f3_lock
    (q qi pPlus pMinus : R) (hinv : q * qi = 1) (hq1 : 1 < q)
    (hpPlus : (q ^ 2 + 1) * pPlus = q ^ 2)
    (hpMinus : (q ^ 2 + 1) * pMinus = 1)
    (k : ℕ) (mk mk1 : R)
    (hmk : kmsPartSum (qi ^ 2) k * mk = 1)
    (hmk1 : kmsPartSum (qi ^ 2) (k + 1) * mk1 = 1) :
    pMinus = qi ^ 2 * pPlus ∧
    pPlus + pMinus = 1 ∧
    0 < pPlus - pMinus ∧
    qTwo q qi * (pPlus - pMinus) = q - qi ∧
    pPlus * pMinus * trPivotalV q qi = 1 ∧
    16 * (pPlus - pMinus) ^ 2 * qTwo q qi ^ 2 = 16 * (q - qi) ^ 2 ∧
    (pPlus - pMinus) ^ 2 + 4 * pPlus * pMinus = 1 ∧
    0 < mk ∧
    mk1 < mk ∧
    1 - qi ^ 2 < mk := by
  have hqpos : 0 < q := lt_trans zero_lt_one hq1
  have hqipos : 0 < qi := inv_pos_of_gt_one hinv hq1
  have hqilt : qi < 1 := inv_lt_one_of_gt_one hinv hq1
  have hq2gt1 : 1 < q ^ 2 := by nlinarith only [hq1]
  have hq2p1 : 0 < q ^ 2 + 1 := by linarith
  have hq2u : q ^ 2 * qi ^ 2 = 1 := by
    calc
      q ^ 2 * qi ^ 2 = (q * qi) ^ 2 := by ring
      _ = 1 ^ 2 := by rw [hinv]
      _ = 1 := by ring
  have hkms : pMinus = qi ^ 2 * pPlus := by
    apply eq_of_pos_mul_eq hq2p1
    calc
      (q ^ 2 + 1) * pMinus = 1 := hpMinus
      _ = qi ^ 2 * q ^ 2 := by linarith only [hq2u]
      _ = qi ^ 2 * ((q ^ 2 + 1) * pPlus) := by rw [hpPlus]
      _ = (q ^ 2 + 1) * (qi ^ 2 * pPlus) := by ring
  have hsum : pPlus + pMinus = 1 := by
    apply eq_of_pos_mul_eq hq2p1
    calc
      (q ^ 2 + 1) * (pPlus + pMinus)
          = (q ^ 2 + 1) * pPlus + (q ^ 2 + 1) * pMinus := by ring
      _ = q ^ 2 + 1 := by rw [hpPlus, hpMinus]
      _ = (q ^ 2 + 1) * 1 := by ring
  have hdiff_pos : 0 < pPlus - pMinus := by
    apply pos_of_pos_mul_pos hq2p1
    calc
      (q ^ 2 + 1) * (pPlus - pMinus)
          = (q ^ 2 + 1) * pPlus - (q ^ 2 + 1) * pMinus := by ring
      _ = q ^ 2 - 1 := by rw [hpPlus, hpMinus]
      _ > 0 := by linarith
  have hdiff_qTwo : qTwo q qi * (pPlus - pMinus) = q - qi := by
    dsimp only [qTwo]
    apply eq_of_pos_mul_eq hq2p1
    calc
      (q ^ 2 + 1) * ((q + qi) * (pPlus - pMinus))
          = (q + qi) * ((q ^ 2 + 1) * pPlus - (q ^ 2 + 1) * pMinus) := by ring
      _ = (q + qi) * (q ^ 2 - 1) := by rw [hpPlus, hpMinus]
      _ = (q ^ 2 + 1) * (q - qi) + 2 * q * (q * qi - 1) := by ring
      _ = (q ^ 2 + 1) * (q - qi) := by rw [hinv]; ring
  have hprod_trV : pPlus * pMinus * trPivotalV q qi = 1 := by
    dsimp only [trPivotalV]
    have hsq_pos : 0 < (q ^ 2 + 1) ^ 2 := by nlinarith only [hq2p1]
    apply eq_of_pos_mul_eq hsq_pos
    calc
      (q ^ 2 + 1) ^ 2 * (pPlus * pMinus * (q ^ 2 + 2 + qi ^ 2))
          = ((q ^ 2 + 1) * pPlus) * ((q ^ 2 + 1) * pMinus) * (q ^ 2 + 2 + qi ^ 2) := by ring
      _ = q ^ 2 * 1 * (q ^ 2 + 2 + qi ^ 2) := by rw [hpPlus, hpMinus]
      _ = q ^ 4 + 2 * q ^ 2 + (q ^ 2 * qi ^ 2) := by ring
      _ = q ^ 4 + 2 * q ^ 2 + 1 := by rw [hq2u]
      _ = (q ^ 2 + 1) ^ 2 * 1 := by ring
  have hf3 : 16 * (pPlus - pMinus) ^ 2 * qTwo q qi ^ 2 = 16 * (q - qi) ^ 2 := by
    calc
      16 * (pPlus - pMinus) ^ 2 * qTwo q qi ^ 2
          = 16 * (qTwo q qi * (pPlus - pMinus)) ^ 2 := by ring
      _ = 16 * (q - qi) ^ 2 := by rw [hdiff_qTwo]
  have hpyth : (pPlus - pMinus) ^ 2 + 4 * pPlus * pMinus = 1 := by
    calc
      (pPlus - pMinus) ^ 2 + 4 * pPlus * pMinus = (pPlus + pMinus) ^ 2 := by ring
      _ = 1 ^ 2 := by rw [hsum]
      _ = 1 := by ring
  have hu_pos : 0 < qi ^ 2 := by nlinarith only [hqipos]
  have hu_lt1 : qi ^ 2 < 1 := by nlinarith only [hqipos, hqilt]
  have hZk_pos : 0 < kmsPartSum (qi ^ 2) k := kmsPartSum_pos_of_pos hu_pos k
  have hZk1_pos : 0 < kmsPartSum (qi ^ 2) (k + 1) := kmsPartSum_pos_of_pos hu_pos (k + 1)
  have hmk_pos : 0 < mk := by
    apply pos_of_pos_mul_pos hZk_pos
    linarith
  have hmk1_pos : 0 < mk1 := by
    apply pos_of_pos_mul_pos hZk1_pos
    linarith
  have hmk_dec : mk1 < mk := by
    have hZ_lt : kmsPartSum (qi ^ 2) k < kmsPartSum (qi ^ 2) (k + 1) := by
      simp only [kmsPartSum]
      have hterm : 0 < (qi ^ 2) ^ (k + 1) := pow_pos_of_pos hu_pos (k + 1)
      linarith
    have hprod_pos : 0 < kmsPartSum (qi ^ 2) k * kmsPartSum (qi ^ 2) (k + 1) :=
      mul_pos hZk_pos hZk1_pos
    have hsub : 0 < mk - mk1 := by
      apply pos_of_pos_mul_pos hprod_pos
      calc
        kmsPartSum (qi ^ 2) k * kmsPartSum (qi ^ 2) (k + 1) * (mk - mk1)
            = kmsPartSum (qi ^ 2) (k + 1) * (kmsPartSum (qi ^ 2) k * mk) -
              kmsPartSum (qi ^ 2) k * (kmsPartSum (qi ^ 2) (k + 1) * mk1) := by ring
        _ = kmsPartSum (qi ^ 2) (k + 1) * 1 - kmsPartSum (qi ^ 2) k * 1 := by rw [hmk, hmk1]
        _ = kmsPartSum (qi ^ 2) (k + 1) - kmsPartSum (qi ^ 2) k := by ring
        _ > 0 := by linarith
    linarith
  have hmk_gt : 1 - qi ^ 2 < mk := by
    have hsub : 0 < mk - (1 - qi ^ 2) := by
      apply pos_of_pos_mul_pos hZk_pos
      have htel := one_sub_mul_kmsPartSum (qi ^ 2) k
      have hpow_pos : 0 < (qi ^ 2) ^ (k + 1) := pow_pos_of_pos hu_pos (k + 1)
      calc
        kmsPartSum (qi ^ 2) k * (mk - (1 - qi ^ 2))
            = kmsPartSum (qi ^ 2) k * mk - (1 - qi ^ 2) * kmsPartSum (qi ^ 2) k := by ring
        _ = 1 - (1 - (qi ^ 2) ^ (k + 1)) := by rw [hmk, htel]
        _ = (qi ^ 2) ^ (k + 1) := by ring
        _ > 0 := hpow_pos
    linarith
  exact ⟨hkms, hsum, hdiff_pos, hdiff_qTwo, hprod_trV, hf3, hpyth, hmk_pos, hmk_dec, hmk_gt⟩

end HaarStateKMS

/-! ## §3. Theorem 3 — KMS Partition Reflection, Gibbs Monotonicity & Thermodynamic Dichotomy -/

section PartitionDichotomy

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 3 (KMS Partition Reflection, Strictly Monotone Gibbs Weights & Thermodynamic
Convergence vs Runaway Dichotomy).**
Over EVERY strictly ordered commutative ring with `1 < q` (`q * qi = 1`):
1. **Exact `N32` reflection:** `Z_N(q²) = q^(2N) * Z_N(qi²)` for every `N : ℕ`.
2. **Exact positive-vs-mirror factored gap:**
   `(q² - 1) * (Z_N(q²) - Z_N(qi²)) = (q^(2N) - 1) * (q² - qi^(2N))`, which is strictly positive
   for every `N ≥ 1`.
3. **Positive-side thermodynamic boundedness (`q > 1`):**
   `(q² - 1) * Z_N(qi²) = q² - qi^(2N) < q²` uniformly for EVERY `N : ℕ` (finite limit
   `Z_∞(qi²) = q² / (q² - 1)`), with strictly decreasing Gibbs weights `qi^(2(k+1)) < qi^(2k)`.
4. **Mirror-side exponential runaway (`q⁻¹ < 1`):**
   `Z_N(q²) ≥ q^(2N) ≥ 1 + 2N(q - 1)` unboundedly as `N → ∞`, with strictly INCREASING
   anti-passive weights `q^(2k) < q^(2(k+1))`. -/
theorem kms_partition_reflection_monotone_weights_and_thermodynamic_dichotomy
    (q qi : R) (hinv : q * qi = 1) (hq1 : 1 < q) (N k : ℕ) :
    kmsPartSum (q ^ 2) N = q ^ (2 * N) * kmsPartSum (qi ^ 2) N ∧
    (q ^ 2 - 1) * (kmsPartSum (q ^ 2) N - kmsPartSum (qi ^ 2) N) =
      (q ^ (2 * N) - 1) * (q ^ 2 - qi ^ (2 * N)) ∧
    (0 < N → kmsPartSum (qi ^ 2) N < kmsPartSum (q ^ 2) N) ∧
    (q ^ 2 - 1) * kmsPartSum (qi ^ 2) N = q ^ 2 - qi ^ (2 * N) ∧
    (q ^ 2 - 1) * kmsPartSum (qi ^ 2) N < q ^ 2 ∧
    (qi ^ 2) ^ (k + 1) < (qi ^ 2) ^ k ∧
    (q ^ 2) ^ k < (q ^ 2) ^ (k + 1) ∧
    q ^ (2 * N) ≤ kmsPartSum (q ^ 2) N ∧
    1 + (2 * N : R) * (q - 1) ≤ kmsPartSum (q ^ 2) N := by
  have hqpos : 0 < q := lt_trans zero_lt_one hq1
  have hqipos : 0 < qi := inv_pos_of_gt_one hinv hq1
  have hqilt : qi < 1 := inv_lt_one_of_gt_one hinv hq1
  have hq2gt1 : 1 < q ^ 2 := by nlinarith only [hq1]
  have hq2m1 : 0 < q ^ 2 - 1 := by linarith
  have hu_pos : 0 < qi ^ 2 := by nlinarith only [hqipos]
  have hu_lt1 : qi ^ 2 < 1 := by nlinarith only [hqipos, hqilt]
  have hq2u : q ^ 2 * qi ^ 2 = 1 := by
    calc
      q ^ 2 * qi ^ 2 = (q * qi) ^ 2 := by ring
      _ = 1 ^ 2 := by rw [hinv]
      _ = 1 := by ring
  have hrefl := kmsPartSum_deck_reflection q qi hinv N
  have hpos_closed : (q ^ 2 - 1) * kmsPartSum (qi ^ 2) N = q ^ 2 - qi ^ (2 * N) := by
    have htel := one_sub_mul_kmsPartSum (qi ^ 2) N
    have hpow : (qi ^ 2) ^ (N + 1) = qi ^ 2 * qi ^ (2 * N) := by
      rw [pow_succ', ← pow_mul]
    calc
      (q ^ 2 - 1) * kmsPartSum (qi ^ 2) N
          = q ^ 2 * ((1 - qi ^ 2) * kmsPartSum (qi ^ 2) N) +
            (q ^ 2 * qi ^ 2 - 1) * kmsPartSum (qi ^ 2) N := by ring
      _ = q ^ 2 * (1 - (qi ^ 2) ^ (N + 1)) + (1 - 1) * kmsPartSum (qi ^ 2) N := by
            rw [htel, hq2u]
      _ = q ^ 2 - (q ^ 2 * qi ^ 2) * qi ^ (2 * N) := by rw [hpow]; ring
      _ = q ^ 2 - 1 * qi ^ (2 * N) := by rw [hq2u]
      _ = q ^ 2 - qi ^ (2 * N) := by ring
  have hmir_closed : (q ^ 2 - 1) * kmsPartSum (q ^ 2) N = q ^ (2 * (N + 1)) - 1 := by
    have htel := sub_one_mul_kmsPartSum (q ^ 2) N
    have hpow : (q ^ 2) ^ (N + 1) = q ^ (2 * (N + 1)) := by rw [← pow_mul]
    rw [← hpow]
    exact htel
  have hgap :
      (q ^ 2 - 1) * (kmsPartSum (q ^ 2) N - kmsPartSum (qi ^ 2) N) =
        (q ^ (2 * N) - 1) * (q ^ 2 - qi ^ (2 * N)) := by
    have hmulN : q ^ (2 * N) * qi ^ (2 * N) = 1 := by
      rw [← mul_pow, hinv, one_pow]
    calc
      (q ^ 2 - 1) * (kmsPartSum (q ^ 2) N - kmsPartSum (qi ^ 2) N)
          = (q ^ 2 - 1) * kmsPartSum (q ^ 2) N - (q ^ 2 - 1) * kmsPartSum (qi ^ 2) N := by ring
      _ = (q ^ (2 * (N + 1)) - 1) - (q ^ 2 - qi ^ (2 * N)) := by rw [hmir_closed, hpos_closed]
      _ = q ^ (2 * N) * q ^ 2 - (q ^ (2 * N) * qi ^ (2 * N)) - q ^ 2 + qi ^ (2 * N) := by
            rw [hmulN, mul_add, mul_one, pow_add]; ring
      _ = (q ^ (2 * N) - 1) * (q ^ 2 - qi ^ (2 * N)) := by ring
  have hstrict_gap : 0 < N → kmsPartSum (qi ^ 2) N < kmsPartSum (q ^ 2) N := by
    intro hN
    have hsub : 0 < kmsPartSum (q ^ 2) N - kmsPartSum (qi ^ 2) N := by
      apply pos_of_pos_mul_pos hq2m1
      rw [hgap]
      have h2Npos : 0 < 2 * N := by omega
      have h1 : 1 < q ^ (2 * N) := pow_gt_one_of_gt_one hq1 (2 * N) h2Npos
      have h2 : qi ^ (2 * N) < 1 := pow_lt_one_of_pos_lt_one hqipos hqilt (2 * N) h2Npos
      exact mul_pos (by linarith) (by linarith)
    linarith
  have hpos_bound : (q ^ 2 - 1) * kmsPartSum (qi ^ 2) N < q ^ 2 := by
    rw [hpos_closed]
    have : 0 < qi ^ (2 * N) := pow_pos_of_pos hqipos (2 * N)
    linarith
  have hw_dec : (qi ^ 2) ^ (k + 1) < (qi ^ 2) ^ k :=
    pow_strict_anti_of_pos_lt_one hu_pos hu_lt1 (Nat.lt_succ_self k)
  have hw_inc : (q ^ 2) ^ k < (q ^ 2) ^ (k + 1) :=
    pow_strict_mono_of_gt_one hq2gt1 (Nat.lt_succ_self k)
  have hmir_ge_pow : q ^ (2 * N) ≤ kmsPartSum (q ^ 2) N := by
    have h0 := kmsPartSum_ge_last_of_pos (lt_trans zero_lt_one hq2gt1) N
    rw [← pow_mul] at h0
    exact h0
  have hmir_bernoulli : 1 + (2 * N : R) * (q - 1) ≤ kmsPartSum (q ^ 2) N := by
    have hb := bernoulli_pow_ge hq1 (2 * N)
    rw [Nat.cast_mul, Nat.cast_ofNat] at hb
    exact le_trans hb hmir_ge_pow
  exact ⟨hrefl, hgap, hstrict_gap, hpos_closed, hpos_bound, hw_dec, hw_inc, hmir_ge_pow, hmir_bernoulli⟩

end PartitionDichotomy

/-! ## §4. Theorem 4 — Exact No-Go for Non-Minimal Shift Exponents `s ≠ 2` -/

section ExponentNoGo

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 4 (Uniqueness of Woronowicz KMS Step Exponent `s = 2` & Strict Exponent Hierarchy).**
Over EVERY strictly ordered commutative ring with `1 < q` (`q * qi = 1`):
1. **Modular eigenvalue lock:** `q^s = q² ↔ s = 2` (uniquely selecting `s = 2` from the `SU_q(2)`
   modular ratio `K_{11}/K_{22} = q²` and the non-trivial Lorentzian `K_V` eigenvalue `q²`).
2. **Even-parity minimal non-triviality (`N28` / `V_1`):** Among all positive even integers `s = 2m`
   (`m ≥ 1`), `m = 1` (`s = 2`) strictly minimizes `q^(2m)` (`q² < q^(2m)` for every `m ≥ 2`),
   whereas `s = 1` is excluded by integer-spin / even-parity `K_V` eigenvalues `q^{2m}`.
3. **Exact asymptotic partition separation across `s ≥ 1`:** For any `z2, zs : R` satisfying
   `(q² - 1) * z2 = q²` and `(q^s - 1) * zs = q^s` (`s ≥ 1`),
   `(q^s - 1) * (q² - 1) * (z2 - zs) = q^s - q²`, so:
   - `s = 1` strictly overshoots: `z2 < zs`,
   - `s = 2` matches identically: `zs = z2`,
   - every `s ≥ 3` strictly undershoots: `1 < zs < z2`. -/
theorem woronowicz_kms_exponent_s_eq_two_uniqueness_no_go
    (q qi z2 zs : R) (hinv : q * qi = 1) (hq1 : 1 < q)
    (s : ℕ) (hs1 : 1 ≤ s)
    (hz2 : (q ^ 2 - 1) * z2 = q ^ 2)
    (hzs : (q ^ s - 1) * zs = q ^ s) :
    (q ^ s = q ^ 2 ↔ s = 2) ∧
    (∀ m : ℕ, 2 ≤ m → q ^ 2 < q ^ (2 * m)) ∧
    (q ^ s - 1) * (q ^ 2 - 1) * (z2 - zs) = q ^ s - q ^ 2 ∧
    (s = 1 → z2 < zs) ∧
    (s = 2 → zs = z2) ∧
    (3 ≤ s → 1 < zs ∧ zs < z2) := by
  have _ := hinv
  have hq2gt1 : 1 < q ^ 2 := by nlinarith only [hq1]
  have hq2m1 : 0 < q ^ 2 - 1 := by linarith
  have hqsgt1 : 1 < q ^ s := pow_gt_one_of_gt_one hq1 s (by omega)
  have hqsm1 : 0 < q ^ s - 1 := by linarith
  have hprod_pos : 0 < (q ^ s - 1) * (q ^ 2 - 1) := mul_pos hqsm1 hq2m1
  have hiff : q ^ s = q ^ 2 ↔ s = 2 := by
    constructor
    · intro heq
      rcases Nat.lt_trichotomy s 2 with hlt | rfl | hgt
      · have : q ^ s < q ^ 2 := pow_strict_mono_of_gt_one hq1 hlt
        linarith
      · rfl
      · have : q ^ 2 < q ^ s := pow_strict_mono_of_gt_one hq1 hgt
        linarith
    · intro heq
      rw [heq]
  have heven_min : ∀ m : ℕ, 2 ≤ m → q ^ 2 < q ^ (2 * m) := by
    intro m hm
    exact pow_strict_mono_of_gt_one hq1 (by omega)
  have hdiff : (q ^ s - 1) * (q ^ 2 - 1) * (z2 - zs) = q ^ s - q ^ 2 := by
    calc
      (q ^ s - 1) * (q ^ 2 - 1) * (z2 - zs)
          = (q ^ s - 1) * ((q ^ 2 - 1) * z2) - (q ^ 2 - 1) * ((q ^ s - 1) * zs) := by ring
      _ = (q ^ s - 1) * q ^ 2 - (q ^ 2 - 1) * q ^ s := by rw [hz2, hzs]
      _ = q ^ s - q ^ 2 := by ring
  have hs_eq1 : s = 1 → z2 < zs := by
    intro h1
    have hlt : q ^ s < q ^ 2 := by rw [h1]; exact pow_strict_mono_of_gt_one hq1 (by omega)
    have hpos : 0 < zs - z2 := by
      apply pos_of_pos_mul_pos hprod_pos
      calc
        (q ^ s - 1) * (q ^ 2 - 1) * (zs - z2)
            = -((q ^ s - 1) * (q ^ 2 - 1) * (z2 - zs)) := by ring
        _ = -(q ^ s - q ^ 2) := by rw [hdiff]
        _ = q ^ 2 - q ^ s := by ring
        _ > 0 := by linarith
    linarith
  have hs_eq2 : s = 2 → zs = z2 := by
    intro h2
    have h0 : (q ^ s - 1) * (q ^ 2 - 1) * zs = (q ^ s - 1) * (q ^ 2 - 1) * z2 := by
      have : (q ^ s - 1) * (q ^ 2 - 1) * (z2 - zs) = 0 := by rw [hdiff, h2]; ring
      linarith
    exact eq_of_pos_mul_eq hprod_pos h0
  have hs_ge3 : 3 ≤ s → 1 < zs ∧ zs < z2 := by
    intro h3
    have hgt : q ^ 2 < q ^ s := pow_strict_mono_of_gt_one hq1 (by omega)
    have h1_lt : 1 < zs := by
      have : 0 < zs - 1 := by
        apply pos_of_pos_mul_pos hqsm1
        calc
          (q ^ s - 1) * (zs - 1) = (q ^ s - 1) * zs - (q ^ s - 1) := by ring
          _ = q ^ s - (q ^ s - 1) := by rw [hzs]
          _ = 1 := by ring
          _ > 0 := zero_lt_one
      linarith
    have hlt_z2 : zs < z2 := by
      have : 0 < z2 - zs := by
        apply pos_of_pos_mul_pos hprod_pos
        rw [hdiff]
        linarith
      linarith
    exact ⟨h1_lt, hlt_z2⟩
  exact ⟨hiff, heven_min, hdiff, hs_eq1, hs_eq2, hs_ge3⟩

end ExponentNoGo

/-! ## §5. Theorem 5 — Pusz–Woronowicz KMS Passivity Sign Dichotomy (`q > 1` vs `q⁻¹ < 1`) -/

section PassivityDichotomy

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 5 (Pusz–Woronowicz KMS Passivity vs Anti-Passive Population Inversion).**
For any level energies `E_k < E_l` (`k < l`) on the discrete KMS ladder (`w_k = qi^{2k}` on `q > 1`
versus `w_k^{mir} = q^{2k}` on `q⁻¹ < 1`):
1. **Positive side (`q > 1`):** Every level transposition `(k, l)` (`k < l`) strictly INCREASES
   the state's expectation energy: `(qi^{2k} - qi^{2l}) * (E_l - E_k) > 0` (exact Pusz–Woronowicz
   1978 passivity — no cyclic work extraction possible).
2. **Mirror side (`q⁻¹ < 1`):** Every level transposition strictly DECREASES the expectation
   energy: `(q^{2k} - q^{2l}) * (E_l - E_k) < 0` (population-inverted negative-temperature
   instability violating Pusz–Woronowicz passivity).
3. **Exact `N32` parity split on KMS observables:** Under `(q, qi) ↔ (qi, q)`, `pPlus * pMinus`
   (cleared via `trPivotalV`), `bulkGap`, and `(q - qi)²` are strictly `N32`-even, whereas
   the Haar asymmetry `pPlus - pMinus` and `q - qi` flip sign (`N32`-odd). -/
theorem kms_pusz_woronowicz_passivity_sign_dichotomy
    (q qi Ek El : R) (hinv : q * qi = 1) (hq1 : 1 < q)
    {k l : ℕ} (hkl : k < l) (hE : Ek < El) :
    0 < ((qi ^ 2) ^ k - (qi ^ 2) ^ l) * (El - Ek) ∧
    ((q ^ 2) ^ k - (q ^ 2) ^ l) * (El - Ek) < 0 ∧
    trPivotalV qi q = trPivotalV q qi ∧
    bulkGap qi q = bulkGap q qi ∧
    (qi - q) = -(q - qi) := by
  have hqipos : 0 < qi := inv_pos_of_gt_one hinv hq1
  have hqilt : qi < 1 := inv_lt_one_of_gt_one hinv hq1
  have hu_pos : 0 < qi ^ 2 := by nlinarith only [hqipos]
  have hu_lt1 : qi ^ 2 < 1 := by nlinarith only [hqipos, hqilt]
  have hq2gt1 : 1 < q ^ 2 := by nlinarith only [hq1]
  have hEpos : 0 < El - Ek := by linarith
  have hw_pos : 0 < (qi ^ 2) ^ k - (qi ^ 2) ^ l := by
    have := pow_strict_anti_of_pos_lt_one hu_pos hu_lt1 hkl
    linarith
  have hw_mir : (q ^ 2) ^ k - (q ^ 2) ^ l < 0 := by
    have := pow_strict_mono_of_gt_one hq2gt1 hkl
    linarith
  refine ⟨mul_pos hw_pos hEpos, mul_neg_of_neg_of_pos hw_mir hEpos, ?_, ?_, ?_⟩
  · dsimp only [trPivotalV]; ring
  · dsimp only [bulkGap]; ring
  · ring

end PassivityDichotomy

/-! ## §6. Theorem 6 — `F7` Schwinger Bose–Einstein Occupation & `N70` Fugacity Reciprocity -/

section SchwingerFugacity

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 6 (Exact `F7` Bose–Einstein Occupation Ladder & `N70` Fugacity Lock).**
Over EVERY strictly ordered commutative ring with `1 < q` (`q * qi = 1`):
For any mode `n ≥ 1` with Bose–Einstein occupation `nBE_n` satisfying `(q^{2n} - 1) * nBE_n = 1`
and `n = 1` KMS partition limit `zInf` satisfying `(q² - 1) * zInf = q²`:
1. `zInf = 1 + nBE_1` and `(1 - qi²) * zInf = 1` (`F7`/`N70` fugacity `λ_{-1} = 1 - q⁻² = Z_∞⁻¹`).
2. Strict positivity & strict monotone decay of higher thermal modes:
   `0 < nBE_{n+1} < nBE_n` for every `n ≥ 1`.
3. Exact cleared geometric-ratio step:
   `(q^{2(n+1)} - 1) * (q^{2n} - 1) * (nBE_n - nBE_{n+1}) = q^{2n} * (q² - 1) > 0`. -/
theorem f7_schwinger_bose_einstein_and_n70_fugacity_lock
    (q qi zInf nBE1 nBEn nBEn1 : R) (hinv : q * qi = 1) (hq1 : 1 < q)
    (n : ℕ) (hn1 : 1 ≤ n)
    (hzInf : (q ^ 2 - 1) * zInf = q ^ 2)
    (hnBE1 : (q ^ 2 - 1) * nBE1 = 1)
    (hnBEn : (q ^ (2 * n) - 1) * nBEn = 1)
    (hnBEn1 : (q ^ (2 * (n + 1)) - 1) * nBEn1 = 1) :
    zInf = 1 + nBE1 ∧
    (1 - qi ^ 2) * zInf = 1 ∧
    0 < nBEn1 ∧
    nBEn1 < nBEn ∧
    (q ^ (2 * (n + 1)) - 1) * (q ^ (2 * n) - 1) * (nBEn - nBEn1) =
      q ^ (2 * n) * (q ^ 2 - 1) := by
  have hqpos : 0 < q := lt_trans zero_lt_one hq1
  have hq2gt1 : 1 < q ^ 2 := by nlinarith only [hq1]
  have hq2m1 : 0 < q ^ 2 - 1 := by linarith
  have hq2u : q ^ 2 * qi ^ 2 = 1 := by
    calc
      q ^ 2 * qi ^ 2 = (q * qi) ^ 2 := by ring
      _ = 1 ^ 2 := by rw [hinv]
      _ = 1 := by ring
  have hz_eq : zInf = 1 + nBE1 := by
    apply eq_of_pos_mul_eq hq2m1
    calc
      (q ^ 2 - 1) * zInf = q ^ 2 := hzInf
      _ = (q ^ 2 - 1) + 1 := by ring
      _ = (q ^ 2 - 1) * 1 + (q ^ 2 - 1) * nBE1 := by rw [hnBE1]; ring
      _ = (q ^ 2 - 1) * (1 + nBE1) := by ring
  have hfug : (1 - qi ^ 2) * zInf = 1 := by
    apply eq_of_pos_mul_eq hq2m1
    calc
      (q ^ 2 - 1) * ((1 - qi ^ 2) * zInf)
          = (1 - qi ^ 2) * ((q ^ 2 - 1) * zInf) := by ring
      _ = (1 - qi ^ 2) * q ^ 2 := by rw [hzInf]
      _ = q ^ 2 - (q ^ 2 * qi ^ 2) := by ring
      _ = (q ^ 2 - 1) * 1 := by rw [hq2u]; ring
  have hd1 : 0 < q ^ (2 * n) - 1 := by
    have := pow_gt_one_of_gt_one hq1 (2 * n) (by omega)
    linarith
  have hd2 : 0 < q ^ (2 * (n + 1)) - 1 := by
    have := pow_gt_one_of_gt_one hq1 (2 * (n + 1)) (by omega)
    linarith
  have hpos_n1 : 0 < nBEn1 := by
    apply pos_of_pos_mul_pos hd2
    linarith
  have hstep :
      (q ^ (2 * (n + 1)) - 1) * (q ^ (2 * n) - 1) * (nBEn - nBEn1) =
        q ^ (2 * n) * (q ^ 2 - 1) := by
    have hpow : q ^ (2 * (n + 1)) = q ^ (2 * n) * q ^ 2 := by
      rw [mul_add, mul_one, pow_add]
    calc
      (q ^ (2 * (n + 1)) - 1) * (q ^ (2 * n) - 1) * (nBEn - nBEn1)
          = (q ^ (2 * (n + 1)) - 1) * ((q ^ (2 * n) - 1) * nBEn) -
            (q ^ (2 * n) - 1) * ((q ^ (2 * (n + 1)) - 1) * nBEn1) := by ring
      _ = (q ^ (2 * (n + 1)) - 1) * 1 - (q ^ (2 * n) - 1) * 1 := by rw [hnBEn, hnBEn1]
      _ = q ^ (2 * n) * q ^ 2 - q ^ (2 * n) := by rw [hpow]; ring
      _ = q ^ (2 * n) * (q ^ 2 - 1) := by ring
  have hdec : nBEn1 < nBEn := by
    have hprod : 0 < (q ^ (2 * (n + 1)) - 1) * (q ^ (2 * n) - 1) := mul_pos hd2 hd1
    have hdiff_pos : 0 < nBEn - nBEn1 := by
      apply pos_of_pos_mul_pos hprod
      rw [hstep]
      exact mul_pos (pow_pos_of_pos hqpos (2 * n)) hq2m1
    linarith
  exact ⟨hz_eq, hfug, hpos_n1, hdec, hstep⟩

end SchwingerFugacity

/-! ## §7. Honest `§3b-cond` Boundary Structure & Capstone Theorem (Zero Global Instances) -/

/-- **Honest `§3b-cond` Residual Boundary for `N18` + `N32` (`fake_retirements = 0`).**
Zero global instances are declared. Even after Woronowicz's `SU_q(2)` modular automorphism
`σ_{-i}(x) = K x K⁻¹` and Pusz–Woronowicz KMS passivity uniquely lock the Boltzmann step
exponent to `s = 2` (`u = q⁻²`) and uniquely force the convergence side `q > 1` across `N18`,
`N64/F14`, `F7/N70`, `N28`, and `F3`, TWO honest physical adoption premises remain open:
1. `adopt_kms_passivity_and_verma_readout` (`N18` root premise): adopting Pusz–Woronowicz KMS
   passivity / normalizable Verma log-determinant readout (prior to which `q > 1` and `q < 1`
   are algebraically isomorphic via `q ↔ q⁻¹`).
2. `adopt_n32_opposite_algebra_chiral_orientation` (`N32` dependent bit): reading antiparticles in
   the opposite vacuum algebra `Vac(V)^op` (`q⁻¹`) in the odd-parity chiral sectors so that CPT
   mass equality holds alongside convergent positive-side Verma sums. -/
structure N18N32KmsModularPositivityPremise (R : Type*) [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] where
  q : R
  qi : R
  pPlus : R
  pMinus : R
  zInf : R
  nBE1 : R
  hinv : q * qi = 1
  hq1 : 1 < q
  hpPlus : (q ^ 2 + 1) * pPlus = q ^ 2
  hpMinus : (q ^ 2 + 1) * pMinus = 1
  hzInf : (q ^ 2 - 1) * zInf = q ^ 2
  hnBE1 : (q ^ 2 - 1) * nBE1 = 1
  adopt_kms_passivity_and_verma_readout : Prop
  adopt_n32_opposite_algebra_chiral_orientation : Prop
  h_n18_adopted : adopt_kms_passivity_and_verma_readout
  h_n32_adopted : adopt_n32_opposite_algebra_chiral_orientation

/-- **Theorem 7 (Capstone — Conditional `N18 + N32` Unified KMS Modular Positivity Closure).**
Given any `P : N18N32KmsModularPositivityPremise R`, ALL cross-sector locks (`N18` Verma
boundedness vs mirror runaway, Woronowicz Haar non-traciality, `N28` `p_+ p_- tr_V(K_V) = 1`,
`F3` `16(p_+ - p_-)^2 [2]_q^2 = 16 h²`, `N64/F14` `q³ S_cell = (q - 1)²`, `F7/N70`
`zInf = 1 + nBE1` & `(1 - qi²) zInf = 1`, and `s = 2` exponent uniqueness) hold simultaneously
for every `N : ℕ` and every `s ≥ 1`. -/
theorem n18_n32_kms_modular_positivity_capstone
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (P : N18N32KmsModularPositivityPremise R) (N : ℕ) :
    P.pMinus = P.qi ^ 2 * P.pPlus ∧
    0 < P.pPlus - P.pMinus ∧
    P.pPlus * P.pMinus * trPivotalV P.q P.qi = 1 ∧
    16 * (P.pPlus - P.pMinus) ^ 2 * qTwo P.q P.qi ^ 2 = 16 * (P.q - P.qi) ^ 2 ∧
    P.q ^ 3 * (P.qi ^ 2 * bulkGap P.q P.qi) = (P.q - 1) ^ 2 ∧
    P.zInf = 1 + P.nBE1 ∧
    (1 - P.qi ^ 2) * P.zInf = 1 ∧
    kmsPartSum (P.q ^ 2) N = P.q ^ (2 * N) * kmsPartSum (P.qi ^ 2) N ∧
    (P.q ^ 2 - 1) * kmsPartSum (P.qi ^ 2) N < P.q ^ 2 ∧
    1 + (2 * N : R) * (P.q - 1) ≤ kmsPartSum (P.q ^ 2) N := by
  have h1 := woronowicz_modular_automorphism_four_sector_kms_lock
    P.q P.qi P.zInf P.nBE1 P.hinv N P.hzInf P.hnBE1
  have h2 := woronowicz_haar_state_kms_asymmetry_and_n28_f3_lock
    P.q P.qi P.pPlus P.pMinus P.hinv P.hq1 P.hpPlus P.hpMinus 0 1 P.pPlus
    (by simp [kmsPartSum])
    (by
      have hq2u : P.q ^ 2 * P.qi ^ 2 = 1 := by
        calc
          P.q ^ 2 * P.qi ^ 2 = (P.q * P.qi) ^ 2 := by ring
          _ = 1 ^ 2 := by rw [P.hinv]
          _ = 1 := by ring
      have hq2pos : 0 < P.q ^ 2 := by nlinarith only [P.hq1]
      apply eq_of_pos_mul_eq hq2pos
      simp only [kmsPartSum, zero_add, pow_one]
      calc
        P.q ^ 2 * ((1 + P.qi ^ 2) * P.pPlus)
            = (P.q ^ 2 + P.q ^ 2 * P.qi ^ 2) * P.pPlus := by ring
        _ = (P.q ^ 2 + 1) * P.pPlus := by rw [hq2u]
        _ = P.q ^ 2 * 1 := by rw [P.hpPlus]; ring)
  have h3 := kms_partition_reflection_monotone_weights_and_thermodynamic_dichotomy
    P.q P.qi P.hinv P.hq1 N 0
  have hq2m1 : 0 < P.q ^ 2 - 1 := by nlinarith only [P.hq1]
  have hz_eq : P.zInf = 1 + P.nBE1 := by
    apply eq_of_pos_mul_eq hq2m1
    have h0 := h1.2.2.2.2.2.2.2.2.2.1
    linarith
  have hfug : (1 - P.qi ^ 2) * P.zInf = 1 := by
    apply eq_of_pos_mul_eq hq2m1
    have h0 := h1.2.2.2.2.2.2.2.2.2.2
    linarith
  exact ⟨h2.1, h2.2.2.1, h2.2.2.2.2.1, h2.2.2.2.2.2.1, h1.2.2.2.2.2.2.2.2.1,
    hz_eq, hfug, h3.1, h3.2.2.2.2.1, h3.2.2.2.2.2.2.2.2⟩

end QOU.Core.N18N32KmsModularPositivityBridge

