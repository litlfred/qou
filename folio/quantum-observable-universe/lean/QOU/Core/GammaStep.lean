import QOU.Core.CutAtlas
import Mathlib.Algebra.Order.Ring.Pow
import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Data.Rat.Floor
import Mathlib.Tactic.LinearCombination

/-!
# QOU.Core.GammaStep — Γ at a positive rational as one adelic step over `ℚ`

Owner, 2026-12-04 (Carl, card "Build the tiny-Transcendental layout: one ℝ
realisation, named bridges, everything else on cuts", swarm sibling tnz1): the
**Gamma family** (`QOU/Transcendental/Bridges/Gamma/`). Its governing conjecture is
Rohrlich–Lang (every multiplicative relation among values `Γ(a/N)` comes from the
distribution and reflection relations and `Γ(x+1) = xΓ(x)`). It is **not** used or
assumed anywhere here. This file is the algebraic side; nothing in it mentions `ℝ`.

**Why the Gauss product along `n = m^q`.** Euler–Gauss gives
`Γ(x) = lim nˣ n!/(x(x+1)⋯(x+n))`, but `nˣ` is irrational at a rational non-integer
`x = p/q` in general. Along the subsequence `n = m^q` it is `mᵖ`, rational, so every
stage is a rational number (`gaussStage x p q m = gaussQ x (m^q) · mᵖ`, where
`gaussQ x n` is `n!/(x(x+1)⋯(x+n))`, written by its recursion: no factorial appears).
No `exp`, no `log`, no Euler–Mascheroni constant and no `ζ(k)` is needed, so the
log-Γ "tower of towers" route was not taken.

**The rate, by AM–GM only** (`amgm`: two values, integer weights, proved over `ℚ`
from Bernoulli's inequality). For `0 < x = p/q ≤ 1`, in `q`-th powers:
* the stages increase (`gaussPow_le_succ`, AM–GM with `p` copies of `n` and `q`
  copies of `n + 1 + x`);
* the upper companions `sₘ·(1 + x/m^q)` decrease (`gaussUpper_succ_le`, AM–GM with
  `p` copies of `n + 1` and `q − p` copies of `n`), starting from `1/x` at `m = 1`.
Hence `0 ≤ s_M − s_m ≤ 1/m^q ≤ 1/m` for `1 ≤ m ≤ M` (`gaussStage_tail`).

**Every positive rational.** The stages satisfy the functional equation exactly up to
an explicit defect, `s_m(x+1) = x·s_m(x)·n/(x+n+1)` with `n = m^q`
(`gaussStage_add_one`), so a rate at `x` gives a rate at `x + 1`
(`gaussBounded_add_one`), and by induction on `⌈x⌉` every rational `x > 0` has one
(`gaussBounded_exists`).

Human statements:
* `gammaStep x p q`: *for rational `x = p/q > 0`, the Gauss products
  `nˣ n!/(x(x+1)⋯(x+n))` at `n = (i+1)^q` are rationals forming a Cauchy sequence
  with rate `C/(i+1)`*, and `C = 1` when `x ≤ 1` (`gammaStep_tail_unit`);
* `gammaStep_add_one_agree`: *the stages of `Γ(x+1)` agree, as a cut, with `x` times
  the stages of `Γ(x)`* (the functional equation on cuts);
* `gammaStepQ x`: the same at `x = num/den`.

The finite places are trivial here (`unitTower`, unit ideals): Γ at a non-integer
rational has no `X`-adic tower in this file, and all of its content is the real-place
rate. The naming bridge `Real.Gamma x = value (gammaStep x p q …)` lives in
`QOU/Transcendental/Bridges/Gamma/GammaRat.lean`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.GammaStep

open QOU.Core.LawvereCut QOU.Core.ArchimedeanStep

/-- One Bernoulli step of the arithmetic–geometric mean inequality over `ℚ`:
`Aⁿ · b ≤ ((n A + b)/(n+1))ⁿ⁺¹` for `A > 0`, `b ≥ 0`. -/
theorem pow_mul_le_mean_pow (n : ℕ) {A b : ℚ} (hA : 0 < A) (hb : 0 ≤ b) :
    A ^ n * b ≤ ((n * A + b) / (n + 1)) ^ (n + 1) := by
  have hn1 : (0 : ℚ) < (n : ℚ) + 1 := by positivity
  have hk : (0 : ℚ) < ((n : ℚ) + 1) * A := mul_pos hn1 hA
  set t := (b - A) / (((n : ℚ) + 1) * A) with ht_def
  have ht : ((n : ℚ) + 1) * A * t = b - A := mul_div_cancel₀ _ hk.ne'
  have hmean : ((n : ℚ) * A + b) / (n + 1) = A * (1 + t) := by
    rw [div_eq_iff hn1.ne']
    linear_combination (-1 : ℚ) * ht
  have ht1 : -1 ≤ ((n : ℚ) + 1) * t := by nlinarith
  have ht2 : (-2 : ℚ) ≤ t := by
    rcases le_or_gt 0 t with h | h
    · linarith
    · have : ((n : ℚ) + 1) * t ≤ t := by nlinarith [(Nat.cast_nonneg n : (0 : ℚ) ≤ n)]
      linarith
  have hb' := one_add_mul_le_pow ht2 (n + 1)
  push_cast at hb'
  rw [hmean, mul_pow]
  have hAn : 0 < A ^ (n + 1) := pow_pos hA _
  calc A ^ n * b = A ^ (n + 1) * (1 + ((n : ℚ) + 1) * t) := by
        rw [pow_succ]; linear_combination (-(A ^ n)) * ht
    _ ≤ A ^ (n + 1) * (1 + t) ^ (n + 1) := mul_le_mul_of_nonneg_left hb' hAn.le

/-- **AM–GM with two values and integer weights**, over `ℚ`: if `(i+j)·M = i·a + j·b`
with `i > 0`, `a > 0`, `b ≥ 0`, then `aⁱ bʲ ≤ M^{i+j}`. -/
theorem amgm (i : ℕ) (hi : 0 < i) {a b : ℚ} (ha : 0 < a) (hb : 0 ≤ b) :
    ∀ (j : ℕ) (M : ℚ), ((i : ℚ) + j) * M = i * a + j * b → a ^ i * b ^ j ≤ M ^ (i + j) := by
  intro j
  induction j with
  | zero =>
    intro M hM
    have hi' : (0 : ℚ) < i := by exact_mod_cast hi
    simp only [Nat.cast_zero, add_zero, zero_mul, pow_zero, mul_one] at hM ⊢
    have : M = a := by
      have := mul_left_cancel₀ hi'.ne' hM
      exact this
    rw [this]
  | succ j ih =>
    intro M' hM'
    have hij : (0 : ℚ) < (i : ℚ) + j := by
      have : (0 : ℚ) < i := by exact_mod_cast hi
      positivity
    set M := ((i : ℚ) * a + j * b) / ((i : ℚ) + j) with hM_def
    have hM : ((i : ℚ) + j) * M = i * a + j * b := mul_div_cancel₀ _ hij.ne'
    have hMpos : 0 < M := by
      have : (0 : ℚ) < i * a := mul_pos (by exact_mod_cast hi) ha
      have : (0 : ℚ) ≤ j * b := mul_nonneg (Nat.cast_nonneg j) hb
      exact div_pos (by linarith) hij
    have h1 := ih M hM
    have h2 := pow_mul_le_mean_pow (i + j) hMpos hb
    have hM'' : ((((i + j : ℕ) : ℚ)) * M + b) / (((i + j : ℕ) : ℚ) + 1) = M' := by
      rw [div_eq_iff (by positivity)]
      push_cast at hM' ⊢
      linear_combination hM - hM'
    rw [hM''] at h2
    calc a ^ i * b ^ (j + 1) = (a ^ i * b ^ j) * b := by ring
      _ ≤ M ^ (i + j) * b := mul_le_mul_of_nonneg_right h1 hb
      _ ≤ M' ^ (i + j + 1) := h2
      _ = M' ^ (i + (j + 1)) := by rw [add_assoc]


/-! ## The Gauss product with the power `nˣ` removed -/

/-- `gaussQ x n = n! / (x(x+1)⋯(x+n))`, written by its recursion (no factorial). -/
def gaussQ (x : ℚ) : ℕ → ℚ
  | 0 => 1 / x
  | n + 1 => gaussQ x n * ((n + 1) / (x + (n + 1)))

theorem gaussQ_pos {x : ℚ} (hx : 0 < x) : ∀ n, 0 < gaussQ x n
  | 0 => one_div_pos.mpr hx
  | n + 1 => mul_pos (gaussQ_pos hx n) (div_pos (by positivity) (by positivity))

/-- The `q`-th power of the Gauss term at `x = p/q`: `gaussQ x n ^ q · nᵖ`
(classically `(nˣ n!/(x(x+1)⋯(x+n)))^q`, a rational number for every `n`). -/
def gaussPow (x : ℚ) (p q n : ℕ) : ℚ := gaussQ x n ^ q * (n : ℚ) ^ p

/-- **The Gauss terms increase** (for `0 < x = p/q ≤ 1`, in `q`-th powers): by AM–GM
with `p` copies of `n` and `q` copies of `n + 1 + x`. -/
theorem gaussPow_le_succ {x : ℚ} {p q : ℕ} (hx : 0 < x) (hp : 0 < p)
    (hqx : (q : ℚ) * x = p) (n : ℕ) :
    gaussPow x p q n ≤ gaussPow x p q (n + 1) := by
  have hb : (0 : ℚ) < x + (n + 1) := by positivity
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · unfold gaussPow
    simp only [Nat.cast_zero, zero_pow hp.ne']
    simp only [mul_zero]
    exact mul_nonneg (pow_nonneg (gaussQ_pos hx _).le _) (pow_nonneg (by positivity) _)
  have hn' : (0 : ℚ) < n := by exact_mod_cast hn
  have key : (n : ℚ) ^ p * (x + (n + 1)) ^ q ≤ ((n : ℚ) + 1) ^ (p + q) :=
    amgm p hp hn' hb.le q ((n : ℚ) + 1) (by linear_combination (-1 : ℚ) * hqx)
  have hd : 0 < (x + (n + 1)) ^ q := pow_pos hb q
  have key2 : (n : ℚ) ^ p ≤ (((n : ℚ) + 1) / (x + (n + 1))) ^ q * ((n : ℚ) + 1) ^ p := by
    rw [div_pow, div_mul_eq_mul_div, le_div_iff₀ hd, ← pow_add, add_comm q p]
    exact key
  unfold gaussPow
  rw [gaussQ, mul_pow]
  push_cast
  calc gaussQ x n ^ q * (n : ℚ) ^ p
      ≤ gaussQ x n ^ q * ((((n : ℚ) + 1) / (x + (n + 1))) ^ q * ((n : ℚ) + 1) ^ p) :=
        mul_le_mul_of_nonneg_left key2 (pow_nonneg (gaussQ_pos hx n).le q)
    _ = _ := by ring

/-- The upper companion `gaussPow · ((n + x)/n)^q`. -/
def gaussUpper (x : ℚ) (p q n : ℕ) : ℚ := gaussPow x p q n * (((n : ℚ) + x) / n) ^ q

/-- **The upper companions decrease** (for `0 < x = p/q ≤ 1`, `n ≥ 1`): by AM–GM with
`p` copies of `n + 1` and `q − p` copies of `n`. -/
theorem gaussUpper_succ_le {x : ℚ} {p q : ℕ} (hx : 0 < x) (hp : 0 < p) (hpq : p ≤ q)
    (hqx : (q : ℚ) * x = p) {n : ℕ} (hn : 1 ≤ n) :
    gaussUpper x p q (n + 1) ≤ gaussUpper x p q n := by
  have hn' : (0 : ℚ) < n := by exact_mod_cast hn
  have hb : (0 : ℚ) < x + (n + 1) := by positivity
  have key : ((n : ℚ) + 1) ^ p * (n : ℚ) ^ (q - p) ≤ ((n : ℚ) + x) ^ (p + (q - p)) :=
    amgm p hp (by positivity) hn'.le (q - p) ((n : ℚ) + x) (by
      rw [Nat.cast_sub hpq]; linear_combination hqx)
  rw [Nat.add_sub_cancel' hpq] at key
  have key2 : ((n : ℚ) + 1) ^ p ≤ (n : ℚ) ^ p * (((n : ℚ) + x) / n) ^ q := by
    rw [div_pow, mul_div_assoc', le_div_iff₀ (pow_pos hn' q)]
    have hq : (n : ℚ) ^ q = (n : ℚ) ^ p * (n : ℚ) ^ (q - p) := by
      rw [← pow_add, Nat.add_sub_cancel' hpq]
    rw [hq]
    calc ((n : ℚ) + 1) ^ p * ((n : ℚ) ^ p * (n : ℚ) ^ (q - p))
        = (n : ℚ) ^ p * (((n : ℚ) + 1) ^ p * (n : ℚ) ^ (q - p)) := by ring
      _ ≤ (n : ℚ) ^ p * ((n : ℚ) + x) ^ q :=
        mul_le_mul_of_nonneg_left key (pow_nonneg hn'.le p)
  have hone : ((n : ℚ) + 1) / (x + (n + 1)) * (((n : ℚ) + 1 + x) / ((n : ℚ) + 1)) = 1 := by
    rw [div_mul_div_comm, div_eq_one_iff_eq (by positivity)]
    ring
  unfold gaussUpper gaussPow
  rw [gaussQ]
  push_cast
  calc (gaussQ x n * (((n : ℚ) + 1) / (x + (n + 1)))) ^ q * ((n : ℚ) + 1) ^ p
        * (((n : ℚ) + 1 + x) / ((n : ℚ) + 1)) ^ q
      = gaussQ x n ^ q * ((n : ℚ) + 1) ^ p
        * (((n : ℚ) + 1) / (x + (n + 1)) * (((n : ℚ) + 1 + x) / ((n : ℚ) + 1))) ^ q := by
        generalize ((n : ℚ) + 1) / (x + (n + 1)) = A
        generalize ((n : ℚ) + 1 + x) / ((n : ℚ) + 1) = B
        rw [mul_pow, mul_pow]
        ring
    _ = gaussQ x n ^ q * ((n : ℚ) + 1) ^ p := by rw [hone, one_pow, mul_one]
    _ ≤ gaussQ x n ^ q * ((n : ℚ) ^ p * (((n : ℚ) + x) / n) ^ q) :=
        mul_le_mul_of_nonneg_left key2 (pow_nonneg (gaussQ_pos hx n).le q)
    _ = _ := by ring

theorem gaussUpper_one {x : ℚ} (hx : 0 < x) (p q : ℕ) : gaussUpper x p q 1 = (1 / x) ^ q := by
  have h1 : (0 : ℚ) < x + 1 := by linarith
  unfold gaussUpper gaussPow
  simp only [gaussQ, Nat.cast_zero, Nat.cast_one, zero_add, one_pow, mul_one, div_one]
  rw [← mul_pow]
  congr 1
  rw [add_comm 1 x, mul_assoc, one_div_mul_cancel h1.ne', mul_one]


theorem gaussPow_mono {x : ℚ} {p q : ℕ} (hx : 0 < x) (hp : 0 < p) (hqx : (q : ℚ) * x = p)
    {n N : ℕ} (h : n ≤ N) : gaussPow x p q n ≤ gaussPow x p q N := by
  induction N, h using Nat.le_induction with
  | base => exact le_rfl
  | succ N _ ih => exact ih.trans (gaussPow_le_succ hx hp hqx N)

theorem gaussUpper_anti {x : ℚ} {p q : ℕ} (hx : 0 < x) (hp : 0 < p) (hpq : p ≤ q)
    (hqx : (q : ℚ) * x = p) {n N : ℕ} (hn : 1 ≤ n) (h : n ≤ N) :
    gaussUpper x p q N ≤ gaussUpper x p q n := by
  induction N, h using Nat.le_induction with
  | base => exact le_rfl
  | succ N hnN ih => exact (gaussUpper_succ_le hx hp hpq hqx (hn.trans hnN)).trans ih

/-! ## The stages: the Gauss product along `n = mᵍ`, where `nˣ = mᵖ` is rational -/

/-- **Stage `m` of Γ at `x = p/q`**: `gaussQ x (m^q) · mᵖ`. Classically this is the Gauss
(Euler) product `nˣ n!/(x(x+1)⋯(x+n))` at `n = m^q`, where `nˣ = mᵖ` is rational. -/
def gaussStage (x : ℚ) (p q m : ℕ) : ℚ := gaussQ x (m ^ q) * (m : ℚ) ^ p

theorem gaussStage_nonneg {x : ℚ} (hx : 0 < x) (p q m : ℕ) : 0 ≤ gaussStage x p q m :=
  mul_nonneg (gaussQ_pos hx _).le (pow_nonneg (Nat.cast_nonneg m) p)

theorem gaussStage_pow (x : ℚ) (p q m : ℕ) :
    gaussStage x p q m ^ q = gaussPow x p q (m ^ q) := by
  unfold gaussStage gaussPow
  push_cast
  rw [mul_pow, ← pow_mul, ← pow_mul, mul_comm p q]

/-- The upper factor `(n + x)/n` at `n = m^q`. -/
def upperFactor (x : ℚ) (q m : ℕ) : ℚ := ((m : ℚ) ^ q + x) / (m : ℚ) ^ q

theorem gaussStage_upper_pow (x : ℚ) (p q m : ℕ) :
    (gaussStage x p q m * upperFactor x q m) ^ q = gaussUpper x p q (m ^ q) := by
  rw [mul_pow, gaussStage_pow, gaussUpper, upperFactor]
  push_cast
  rfl

theorem upperFactor_sub_one {x : ℚ} (q : ℕ) {m : ℕ} (hm : 1 ≤ m) :
    upperFactor x q m - 1 = x / (m : ℚ) ^ q := by
  have : (0 : ℚ) < (m : ℚ) ^ q := pow_pos (by exact_mod_cast hm) q
  rw [upperFactor, add_div, div_self this.ne', add_sub_cancel_left]

theorem one_le_upperFactor {x : ℚ} (hx : 0 < x) (q : ℕ) {m : ℕ} (hm : 1 ≤ m) :
    1 ≤ upperFactor x q m := by
  have h := upperFactor_sub_one (x := x) q hm
  have : 0 ≤ x / (m : ℚ) ^ q := div_nonneg hx.le (pow_nonneg (Nat.cast_nonneg m) q)
  linarith

section UnitInterval

variable {x : ℚ} {p q : ℕ} (hx : 0 < x) (hp : 0 < p) (hpq : p ≤ q) (hqx : (q : ℚ) * x = p)
include hx hp hpq hqx

/-- The stages increase: `s_m ≤ s_M` for `1 ≤ m ≤ M` (`0 < x = p/q ≤ 1`). -/
theorem gaussStage_mono {m M : ℕ} (h : m ≤ M) : gaussStage x p q m ≤ gaussStage x p q M := by
  have hq : q ≠ 0 := (hp.trans_le hpq).ne'
  rw [← pow_le_pow_iff_left₀ (gaussStage_nonneg hx p q m) (gaussStage_nonneg hx p q M) hq,
    gaussStage_pow, gaussStage_pow]
  exact gaussPow_mono hx hp hqx (Nat.pow_le_pow_left h q)

/-- The upper companions decrease: `s_M (1 + x/M^q) ≤ s_m (1 + x/m^q)` for `1 ≤ m ≤ M`. -/
theorem gaussStage_upper_anti {m M : ℕ} (hm : 1 ≤ m) (h : m ≤ M) :
    gaussStage x p q M * upperFactor x q M ≤ gaussStage x p q m * upperFactor x q m := by
  have hq : q ≠ 0 := (hp.trans_le hpq).ne'
  have h0 : ∀ k, 1 ≤ k → 0 ≤ gaussStage x p q k * upperFactor x q k := fun k hk =>
    mul_nonneg (gaussStage_nonneg hx p q k) (zero_le_one.trans (one_le_upperFactor hx q hk))
  rw [← pow_le_pow_iff_left₀ (h0 M (hm.trans h)) (h0 m hm) hq,
    gaussStage_upper_pow, gaussStage_upper_pow]
  exact gaussUpper_anti hx hp hpq hqx (Nat.one_le_pow _ _ hm) (Nat.pow_le_pow_left h q)

/-- The upper companions are at most `1/x`. -/
theorem gaussStage_upper_le {m : ℕ} (hm : 1 ≤ m) :
    gaussStage x p q m * upperFactor x q m ≤ 1 / x := by
  have hq : q ≠ 0 := (hp.trans_le hpq).ne'
  have h0 : 0 ≤ gaussStage x p q m * upperFactor x q m :=
    mul_nonneg (gaussStage_nonneg hx p q m) (zero_le_one.trans (one_le_upperFactor hx q hm))
  rw [← pow_le_pow_iff_left₀ h0 (one_div_pos.mpr hx).le hq, gaussStage_upper_pow,
    ← gaussUpper_one hx p q]
  exact gaussUpper_anti hx hp hpq hqx le_rfl (Nat.one_le_pow _ _ hm)

/-- The stages are at most `1/x`. -/
theorem gaussStage_le {m : ℕ} (hm : 1 ≤ m) : gaussStage x p q m ≤ 1 / x := by
  have := gaussStage_upper_le hx hp hpq hqx hm
  have h1 := one_le_upperFactor hx q hm
  have h0 := gaussStage_nonneg hx p q m
  nlinarith

/-- **Tail bound on `(0, 1]`.** For `0 < x = p/q ≤ 1` and `1 ≤ m ≤ M`,
`0 ≤ s_M − s_m ≤ 1/m^q ≤ 1/m`. -/
theorem gaussStage_tail {m M : ℕ} (hm : 1 ≤ m) (h : m ≤ M) :
    |gaussStage x p q M - gaussStage x p q m| ≤ 1 / m := by
  have hq : 1 ≤ q := hp.trans_le hpq
  have hmono := gaussStage_mono hx hp hpq hqx h
  have hanti := gaussStage_upper_anti hx hp hpq hqx hm h
  have hup := gaussStage_upper_le hx hp hpq hqx hm
  have hM1 := one_le_upperFactor hx q (hm.trans h)
  have hM0 := gaussStage_nonneg hx p q M
  have hsub := upperFactor_sub_one (x := x) q hm
  have hm' : (0 : ℚ) < m := by exact_mod_cast hm
  have hmq : (m : ℚ) ≤ (m : ℚ) ^ q := by
    calc (m : ℚ) = (m : ℚ) ^ 1 := (pow_one _).symm
      _ ≤ (m : ℚ) ^ q := pow_le_pow_right₀ (by exact_mod_cast hm) hq
  have hmq0 : (0 : ℚ) < (m : ℚ) ^ q := hm'.trans_le hmq
  rw [abs_of_nonneg (sub_nonneg.mpr hmono)]
  -- s_M ≤ s_M·u_M ≤ s_m·u_m = s_m + s_m·x/m^q ≤ s_m + 1/m^q
  have h1 : gaussStage x p q M ≤ gaussStage x p q m * upperFactor x q m := by nlinarith
  have h2 : gaussStage x p q m * upperFactor x q m - gaussStage x p q m
      = gaussStage x p q m * upperFactor x q m * (x / ((m : ℚ) ^ q + x)) := by
    have e : upperFactor x q m * (x / ((m : ℚ) ^ q + x)) = x / (m : ℚ) ^ q := by
      rw [upperFactor, div_mul_div_comm, div_eq_div_iff (by positivity) hmq0.ne']
      ring
    rw [mul_assoc, e, ← hsub]
    ring
  have h3 : gaussStage x p q m * upperFactor x q m * (x / ((m : ℚ) ^ q + x)) ≤ 1 / m := by
    calc gaussStage x p q m * upperFactor x q m * (x / ((m : ℚ) ^ q + x))
        ≤ 1 / x * (x / ((m : ℚ) ^ q + x)) :=
          mul_le_mul_of_nonneg_right hup (div_nonneg hx.le (by positivity))
      _ = 1 / ((m : ℚ) ^ q + x) := by
          rw [one_div_mul_eq_div, div_div_cancel_left' hx.ne', one_div]
      _ ≤ 1 / m := one_div_le_one_div_of_le hm' (by linarith)
  linarith

end UnitInterval

/-! ## The shift `x ↦ x + 1` on stages -/

/-- `gaussQ (x+1) n = gaussQ x n · x/(x + n + 1)`. -/
theorem gaussQ_add_one {x : ℚ} (hx : 0 < x) :
    ∀ n : ℕ, gaussQ (x + 1) n = gaussQ x n * (x / (x + (n + 1)))
  | 0 => by
    simp only [gaussQ, Nat.cast_zero, zero_add]
    rw [div_mul_div_comm, one_mul, div_eq_div_iff (by positivity) (by positivity)]
    ring
  | n + 1 => by
    rw [gaussQ, gaussQ, gaussQ_add_one hx n]
    push_cast
    have h1 : x + 1 + ((n : ℚ) + 1) = x + ((n : ℚ) + 1 + 1) := by ring
    rw [h1]
    ring

/-- **The functional equation on one stage.** With `n = m^q`,
`s_m(x + 1) = x · s_m(x) · n/(x + n + 1)` (for `x = p/q`, `x + 1 = (p+q)/q`). -/
theorem gaussStage_add_one {x : ℚ} (hx : 0 < x) (p q m : ℕ) :
    gaussStage (x + 1) (p + q) q m
      = x * gaussStage x p q m * ((m : ℚ) ^ q / (x + ((m : ℚ) ^ q + 1))) := by
  unfold gaussStage
  rw [gaussQ_add_one hx]
  push_cast
  rw [pow_add]
  generalize gaussQ x (m ^ q) = g
  rw [div_eq_mul_inv, div_eq_mul_inv]
  ring

/-- The defect of the stage functional equation:
`s_m(x+1) − x·s_m(x) = −x·s_m(x)·(x+1)/(x + m^q + 1)`. -/
theorem gaussStage_add_one_sub {x : ℚ} (hx : 0 < x) (p q m : ℕ) :
    gaussStage (x + 1) (p + q) q m - x * gaussStage x p q m
      = -(x * gaussStage x p q m * ((x + 1) / (x + ((m : ℚ) ^ q + 1)))) := by
  rw [gaussStage_add_one hx]
  have hd : (0 : ℚ) < x + ((m : ℚ) ^ q + 1) := by positivity
  have : (m : ℚ) ^ q / (x + ((m : ℚ) ^ q + 1)) = 1 - (x + 1) / (x + ((m : ℚ) ^ q + 1)) := by
    rw [eq_sub_iff_add_eq, ← add_div, div_eq_one_iff_eq hd.ne']
    ring
  rw [this]
  ring

/-- A two-sided rate for the stages of Γ at `x = p/q`: `|s_m| ≤ B` and
`|s_M − s_m| ≤ C/m` for `1 ≤ m ≤ M`. -/
def GaussBounded (x : ℚ) (p q : ℕ) (B C : ℚ) : Prop :=
  (∀ m, 1 ≤ m → |gaussStage x p q m| ≤ B) ∧
    ∀ m M, 1 ≤ m → m ≤ M → |gaussStage x p q M - gaussStage x p q m| ≤ C / m

/-- **On `(0, 1]`**: `|s_m| ≤ 1/x` and `|s_M − s_m| ≤ 1/m`. -/
theorem gaussBounded_unit {x : ℚ} {p q : ℕ} (hx : 0 < x) (hp : 0 < p) (hpq : p ≤ q)
    (hqx : (q : ℚ) * x = p) : GaussBounded x p q (1 / x) 1 :=
  ⟨fun m hm => by
    rw [abs_of_nonneg (gaussStage_nonneg hx p q m)]
    exact gaussStage_le hx hp hpq hqx hm,
   fun m M hm h => gaussStage_tail hx hp hpq hqx hm h⟩

theorem abs_gaussStage_add_one_sub_le {x : ℚ} {p q : ℕ} {B : ℚ} (hx : 0 < x) (hq : 0 < q)
    (hB : ∀ m, 1 ≤ m → |gaussStage x p q m| ≤ B) {m : ℕ} (hm : 1 ≤ m) :
    |gaussStage (x + 1) (p + q) q m - x * gaussStage x p q m| ≤ x * B * (x + 1) / m := by
  have hm' : (0 : ℚ) < m := by exact_mod_cast hm
  have hmq : (m : ℚ) ≤ (m : ℚ) ^ q + 1 := by
    have : (m : ℚ) ≤ (m : ℚ) ^ q := by
      calc (m : ℚ) = (m : ℚ) ^ 1 := (pow_one _).symm
        _ ≤ (m : ℚ) ^ q := pow_le_pow_right₀ (by exact_mod_cast hm) hq
    linarith
  have hd : (0 : ℚ) < x + ((m : ℚ) ^ q + 1) := by positivity
  rw [gaussStage_add_one_sub hx, abs_neg, abs_mul, abs_mul, abs_of_pos hx,
    abs_of_pos (div_pos (by linarith) hd)]
  have hfrac : (x + 1) / (x + ((m : ℚ) ^ q + 1)) ≤ (x + 1) / m :=
    div_le_div_of_nonneg_left (by linarith) hm' (by linarith)
  have hB0 : 0 ≤ B := (abs_nonneg _).trans (hB m hm)
  calc x * |gaussStage x p q m| * ((x + 1) / (x + ((m : ℚ) ^ q + 1)))
      ≤ x * B * ((x + 1) / m) :=
        mul_le_mul (mul_le_mul_of_nonneg_left (hB m hm) hx.le) hfrac
          (div_nonneg (by linarith) hd.le) (mul_nonneg hx.le hB0)
    _ = x * B * (x + 1) / m := by rw [mul_div_assoc]

/-- **The shift preserves rates.** If the stages at `x = p/q` satisfy `GaussBounded B C`,
those at `x + 1 = (p+q)/q` satisfy `GaussBounded (xB) (2xB(x+1) + xC)`. -/
theorem gaussBounded_add_one {x : ℚ} {p q : ℕ} {B C : ℚ} (hx : 0 < x) (hq : 0 < q)
    (h : GaussBounded x p q B C) :
    GaussBounded (x + 1) (p + q) q (x * B) (2 * (x * B * (x + 1)) + x * C) := by
  obtain ⟨hB, hC⟩ := h
  refine ⟨fun m hm => ?_, fun m M hm hmM => ?_⟩
  · have hd : (0 : ℚ) < x + ((m : ℚ) ^ q + 1) := by positivity
    have hf0 : 0 ≤ (m : ℚ) ^ q / (x + ((m : ℚ) ^ q + 1)) := by positivity
    have hf1 : (m : ℚ) ^ q / (x + ((m : ℚ) ^ q + 1)) ≤ 1 := by
      rw [div_le_one hd]; linarith
    rw [gaussStage_add_one hx, abs_mul, abs_mul, abs_of_pos hx, abs_of_nonneg hf0]
    have := hB m hm
    have h0 : 0 ≤ |gaussStage x p q m| := abs_nonneg _
    calc x * |gaussStage x p q m| * ((m : ℚ) ^ q / (x + ((m : ℚ) ^ q + 1)))
        ≤ x * |gaussStage x p q m| * 1 :=
          mul_le_mul_of_nonneg_left hf1 (mul_nonneg hx.le h0)
      _ ≤ x * B := by rw [mul_one]; exact mul_le_mul_of_nonneg_left this hx.le
  · have hm' : (0 : ℚ) < m := by exact_mod_cast hm
    have hMm : (m : ℚ) ≤ M := by exact_mod_cast hmM
    have hB0 : 0 ≤ B := (abs_nonneg _).trans (hB m hm)
    have dM := abs_gaussStage_add_one_sub_le hx hq hB (hm.trans hmM)
    have dm := abs_gaussStage_add_one_sub_le hx hq hB hm
    have dC := hC m M hm hmM
    have hMle : x * B * (x + 1) / M ≤ x * B * (x + 1) / m :=
      div_le_div_of_nonneg_left (by positivity) hm' hMm
    set a := gaussStage (x + 1) (p + q) q M
    set b := gaussStage (x + 1) (p + q) q m
    set u := gaussStage x p q M
    set v := gaussStage x p q m
    have hsplit : a - b = (a - x * u) + x * (u - v) - (b - x * v) := by ring
    calc |a - b| ≤ |a - x * u| + |x * (u - v)| + |b - x * v| := by
          rw [hsplit]
          exact (abs_sub _ _).trans (add_le_add_right (abs_add_le _ _) _)
      _ ≤ x * B * (x + 1) / m + x * (C / m) + x * B * (x + 1) / m := by
          rw [abs_mul, abs_of_pos hx]
          gcongr
          exact dM.trans hMle
      _ = (2 * (x * B * (x + 1)) + x * C) / m := by ring

/-- **Every positive rational has rated stages.** For `0 < x = p/q` there are `B, C`
with `|s_m| ≤ B` and `|s_M − s_m| ≤ C/m` (induction on `⌈x⌉`, by the shift from `(0,1]`). -/
theorem gaussBounded_exists (k : ℕ) :
    ∀ (x : ℚ) (p q : ℕ), 0 < x → x ≤ k + 1 → 0 < q → (q : ℚ) * x = p →
      ∃ C B, GaussBounded x p q B C := by
  induction k with
  | zero =>
    intro x p q hx hxk hq hqx
    have hq' : (0 : ℚ) < q := by exact_mod_cast hq
    have hp : 0 < p := by
      have : (0 : ℚ) < p := by rw [← hqx]; positivity
      exact_mod_cast this
    have hpq : p ≤ q := by
      have : (p : ℚ) ≤ q := by rw [← hqx]; push_cast at hxk; nlinarith
      exact_mod_cast this
    exact ⟨1, 1 / x, gaussBounded_unit hx hp hpq hqx⟩
  | succ k ih =>
    intro x p q hx hxk hq hqx
    rcases le_or_gt x (k + 1) with hle | hgt
    · exact ih x p q hx hle hq hqx
    have hq' : (0 : ℚ) < q := by exact_mod_cast hq
    have h1 : (1 : ℚ) < x := by
      have : (0 : ℚ) ≤ k := Nat.cast_nonneg k
      linarith
    have hqp : q ≤ p := by
      have : (q : ℚ) ≤ p := by rw [← hqx]; nlinarith
      exact_mod_cast this
    have hqx' : (q : ℚ) * (x - 1) = ((p - q : ℕ) : ℚ) := by
      rw [Nat.cast_sub hqp, ← hqx]; ring
    obtain ⟨C, B, hb⟩ := ih (x - 1) (p - q) q (by linarith) (by push_cast at hxk; linarith)
      hq hqx'
    have := gaussBounded_add_one (by linarith) hq hb
    rw [sub_add_cancel, Nat.sub_add_cancel hqp] at this
    exact ⟨_, _, this⟩

/-! ## Γ at a positive rational, in adelic form -/

/-- The trivial tower over `ℚ`: unit ideals, so the finite places carry no constraint.
Γ at a non-integer rational has no `X`-adic tower here: all of its content is the real
place (the rate). -/
def unitTower (s : ℕ → ℚ) : AdicCut ℚ where
  ideal _ := ⊤
  ideal_anti _ _ _ := le_rfl
  stage := s
  compat _ := Submodule.mem_top

theorem gaussBounded_of_pos {x : ℚ} {p q : ℕ} (hx : 0 < x) (hq : 0 < q)
    (hqx : (q : ℚ) * x = p) : ∃ C B, GaussBounded x p q B C :=
  gaussBounded_exists ⌈x⌉₊ x p q hx (by linarith [Nat.le_ceil x]) hq hqx

/-- The rate constant `C` of Γ at `x = p/q` (chosen). -/
noncomputable def gammaRateConst {x : ℚ} {p q : ℕ} (hx : 0 < x) (hq : 0 < q)
    (hqx : (q : ℚ) * x = p) : ℚ :=
  (gaussBounded_of_pos hx hq hqx).choose

theorem gammaRateConst_spec {x : ℚ} {p q : ℕ} (hx : 0 < x) (hq : 0 < q)
    (hqx : (q : ℚ) * x = p) : ∃ B, GaussBounded x p q B (gammaRateConst hx hq hqx) :=
  (gaussBounded_of_pos hx hq hqx).choose_spec

/-- A rate `C/(i+1)` gets below every positive rational. -/
theorem div_succ_small (C ε : ℚ) (hε : 0 < ε) : ∃ n : ℕ, C / ((n : ℚ) + 1) < ε := by
  obtain ⟨n, hn⟩ := exists_nat_gt (C / ε)
  refine ⟨n, ?_⟩
  rw [div_lt_iff₀ (by positivity)]
  rw [div_lt_iff₀ hε] at hn
  nlinarith

/-- **Γ at a positive rational `x = p/q`, in adelic form.** Stage `i` is the Gauss product
at `n = (i+1)^q`, `gaussQ x n · (i+1)ᵖ` (classically `nˣ n!/(x(x+1)⋯(x+n))`, rational
since `nˣ = (i+1)ᵖ`); the tail rate is `C/(i+1)` (`C = 1` on `(0,1]`). -/
noncomputable def gammaStep (x : ℚ) (p q : ℕ) (hx : 0 < x) (hq : 0 < q)
    (hqx : (q : ℚ) * x = p) : AdelicStep ℚ ℚ where
  tower := unitTower fun i => gaussStage x p q (i + 1)
  real := RingHom.id ℚ
  rate i := gammaRateConst hx hq hqx / ((i : ℚ) + 1)
  tail n m hnm := by
    obtain ⟨B, -, hC⟩ := gammaRateConst_spec hx hq hqx
    have := hC (n + 1) (m + 1) (Nat.succ_le_succ (Nat.zero_le n)) (Nat.succ_le_succ hnm)
    push_cast at this
    exact this
  rate_small ε hε := div_succ_small _ ε hε

theorem gammaStep_realStage (x : ℚ) (p q : ℕ) (hx : 0 < x) (hq : 0 < q)
    (hqx : (q : ℚ) * x = p) (i : ℕ) :
    (gammaStep x p q hx hq hqx).realStage i = gaussStage x p q (i + 1) := rfl

/-- **Rate `1/(i+1)` on `(0, 1]`.** For `0 < x = p/q ≤ 1`, stage `i` of Γ(x) is within
`1/(i+1)` of every later stage. -/
theorem gammaStep_tail_unit {x : ℚ} {p q : ℕ} (hx : 0 < x) (hx1 : x ≤ 1) (hq : 0 < q)
    (hqx : (q : ℚ) * x = p) {i j : ℕ} (hij : i ≤ j) :
    |(gammaStep x p q hx hq hqx).realStage j - (gammaStep x p q hx hq hqx).realStage i|
      ≤ 1 / ((i : ℚ) + 1) := by
  have hq' : (0 : ℚ) < q := by exact_mod_cast hq
  have hp : 0 < p := by
    have : (0 : ℚ) < p := by rw [← hqx]; positivity
    exact_mod_cast this
  have hpq : p ≤ q := by
    have : (p : ℚ) ≤ q := by rw [← hqx]; nlinarith
    exact_mod_cast this
  have := gaussStage_tail hx hp hpq hqx (Nat.succ_le_succ (Nat.zero_le i))
    (Nat.succ_le_succ hij)
  push_cast at this
  exact this

/-! ## The functional equation `Γ(x+1) = x Γ(x)` on cuts -/

open QOU.Core.Atlas in
/-- **Functional equation on cuts.** For rational `x = p/q > 0`, the stages of `Γ(x+1)`
(at `(p+q)/q`) agree with `x` times the stages of `Γ(x)`: their difference is at most
`x B (x+1)/(i+1)`. -/
theorem gammaStep_add_one_agree {x : ℚ} {p q : ℕ} (hx : 0 < x) (hq : 0 < q)
    (hqx : (q : ℚ) * x = p) (hqx' : (q : ℚ) * (x + 1) = ((p + q : ℕ) : ℚ)) :
    Agree (gammaStep (x + 1) (p + q) q (by linarith) hq hqx').realStage
      (fun i => x * (gammaStep x p q hx hq hqx).realStage i) := by
  obtain ⟨B, hB, -⟩ := gammaRateConst_spec hx hq hqx
  intro ε hε
  obtain ⟨N, hN⟩ := div_succ_small (x * B * (x + 1)) ε hε
  refine ⟨N, fun n hn => ?_⟩
  have hB0 : 0 ≤ B := (abs_nonneg _).trans (hB 1 le_rfl)
  have h := abs_gaussStage_add_one_sub_le hx hq hB (Nat.succ_le_succ (Nat.zero_le n))
  push_cast at h
  have hmono : x * B * (x + 1) / ((n : ℚ) + 1) ≤ x * B * (x + 1) / ((N : ℚ) + 1) :=
    div_le_div_of_nonneg_left (by positivity) (by positivity)
      (by have : (N : ℚ) ≤ n := by exact_mod_cast hn
          linarith)
  show |gaussStage (x + 1) (p + q) q (n + 1) - x * gaussStage x p q (n + 1)| ≤ ε
  linarith

/-! ## The canonical representation `x = num/den` -/

theorem den_mul_eq_natAbs_num {x : ℚ} (hx : 0 < x) : (x.den : ℚ) * x = (x.num.natAbs : ℚ) := by
  have h := Rat.mul_den_eq_num x
  have hn : (x.num.natAbs : ℤ) = x.num := Int.natAbs_of_nonneg (Rat.num_pos.mpr hx).le
  rw [mul_comm, h]
  calc (x.num : ℚ) = ((x.num.natAbs : ℤ) : ℚ) := by rw [hn]
    _ = (x.num.natAbs : ℚ) := Int.cast_natCast _

/-- **Γ at a positive rational `x`**, with `x = num/den` in lowest terms. -/
noncomputable def gammaStepQ (x : ℚ) (hx : 0 < x) : AdelicStep ℚ ℚ :=
  gammaStep x x.num.natAbs x.den hx x.den_pos (den_mul_eq_natAbs_num hx)

end QOU.Core.GammaStep
