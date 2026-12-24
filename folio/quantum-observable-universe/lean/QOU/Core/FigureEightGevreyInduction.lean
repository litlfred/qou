/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Core.FigureEightGevreyExponential
import Mathlib.Data.Nat.Factorial.Basic

/-!
# Gevrey majorants for the `4₁` saddle series, step 4b: the exponential induction

Owner, 2026-12-07: "Do both lean and paper at the same time". This is §2 of
`docs/audits/2026-12-07-41-gevrey-one-majorant-proof.md`: with `h(x) = ⌊x/2⌋!` and `C = 52`,

    ν(e_{n,d}) · h(d) ≤ 52^n · h(n)   if `d ≤ 3n` and `d ≡ n (mod 2)`, and `e_{n,d} = 0` otherwise.

The statement is multiplicative: no factorial is divided.

* `asc_pair`: the pairing fact `x ≤ q·y ⇒ Π_{i<k}(x+i) ≤ q^k Π_{i<k}(y+i)`.
* `fact_v1`, `fact_v2`, `fact_v3`: the three factorial ratios of the step, in `ℕ`.
* `transport`: moves the invariant from `(n − m, d − t)` to `(n, d)` along a factorial ratio.
* `term_v1`, `term_v2`, `term_v3`: the three vertex families, in `ℚ`.
* `order_bound`: the order-`m` terms together are at most `(61/8)·(6/52)^m` times the target.
* `eAt_bound`: the invariant, by strong induction on `n`.

Every bound is rational and no measured value enters.
-/

set_option autoImplicit false

namespace QOU.Core.FigureEightGevreyInduction

open QOU.Core.FigureEightFormalSaddleSeries QOU.Core.FigureEightFormalSaddleChecks
open QOU.Core.FigureEightGevreyMajorants QOU.Core.FigureEightGevreyVertices
open QOU.Core.FigureEightGevreyExponential Q3
open Finset

/-! ## Ascending products and factorials in `ℕ` -/

/-- `(x + k)! = x! · (x+1)(x+2)⋯(x+k)`. -/
theorem fact_add_eq (x k : ℕ) : (x + k).factorial = x.factorial * ∏ i ∈ range k, (x + 1 + i) := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [prod_range_succ, ← mul_assoc, ← ih, show x + (k + 1) = (x + k) + 1 by omega,
      Nat.factorial_succ, show x + 1 + k = x + k + 1 by omega]
    ring

/-- **Pairing.** `x ≤ q·y`, `1 ≤ q` give `Π_{i<k}(x+i) ≤ q^k Π_{i<k}(y+i)`. -/
theorem asc_pair (q x y k : ℕ) (hq : 1 ≤ q) (h : x ≤ q * y) :
    ∏ i ∈ range k, (x + i) ≤ q ^ k * ∏ i ∈ range k, (y + i) := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [prod_range_succ, prod_range_succ, pow_succ]
    have h2 : x + k ≤ q * (y + k) := by nlinarith
    calc (∏ i ∈ range k, (x + i)) * (x + k) ≤ (q ^ k * ∏ i ∈ range k, (y + i)) * (q * (y + k)) :=
          Nat.mul_le_mul ih h2
      _ = q ^ k * q * ((∏ i ∈ range k, (y + i)) * (y + k)) := by ring

/-- `(D'+a)!·N'! ≤ 3^a·D'!·(N'+a)!` when `D' + 1 ≤ 3(N' + 1)`. -/
theorem fact_shift (D' N' a : ℕ) (h : D' + 1 ≤ 3 * (N' + 1)) :
    (D' + a).factorial * N'.factorial ≤ 3 ^ a * D'.factorial * (N' + a).factorial := by
  rw [fact_add_eq D' a, fact_add_eq N' a]
  have hp := asc_pair 3 (D' + 1) (N' + 1) a (by norm_num) h
  calc D'.factorial * (∏ i ∈ range a, (D' + 1 + i)) * N'.factorial
      ≤ D'.factorial * (3 ^ a * ∏ i ∈ range a, (N' + 1 + i)) * N'.factorial := by gcongr
    _ = _ := by ring

/-- V2: `D = D' + c`, `N = N' + c`. -/
theorem fact_v2 (D' N' c : ℕ) (h : D' + 1 ≤ 3 * (N' + 1)) :
    (D' + c).factorial * N'.factorial ≤ 3 ^ c * D'.factorial * (N' + c).factorial :=
  fact_shift D' N' c h

/-- V1: `D = D' + c + 1`, `N = N' + c`. -/
theorem fact_v1 (D' N' c : ℕ) (h : D' + 1 ≤ 3 * (N' + 1)) :
    (D' + c + 1).factorial * N'.factorial ≤
      (D' + c + 1) * 3 ^ c * D'.factorial * (N' + c).factorial := by
  rw [Nat.factorial_succ]
  have := fact_shift D' N' c h
  calc (D' + c + 1) * (D' + c).factorial * N'.factorial
      = (D' + c + 1) * ((D' + c).factorial * N'.factorial) := by ring
    _ ≤ (D' + c + 1) * (3 ^ c * D'.factorial * (N' + c).factorial) := Nat.mul_le_mul_left _ this
    _ = _ := by ring

/-- V3: `D = D' + a`, `N = N' + a + 1 + s` (`s = 2r − 2`), and `j + 1 ≤ 2(N' + a + 2)`. -/
theorem fact_v3 (D' N' a s j : ℕ) (h : D' + 1 ≤ 3 * (N' + 1)) (hj : j + 1 ≤ 2 * (N' + a + 2)) :
    (∏ i ∈ range s, (j + i + 1)) * ((D' + a).factorial * N'.factorial) ≤
      2 ^ s * 3 ^ a * D'.factorial * (N' + a + 1 + s).factorial := by
  have h1 := fact_shift D' N' a h
  have h2 : (N' + a).factorial ≤ (N' + a + 1).factorial := Nat.factorial_le (by omega)
  have h3 := fact_add_eq (N' + a + 1) s
  have hp := asc_pair 2 (j + 1) (N' + a + 2) s (by norm_num) hj
  have e1 : ∏ i ∈ range s, (j + i + 1) = ∏ i ∈ range s, (j + 1 + i) :=
    prod_congr rfl fun i _ => by ring
  have e2 : ∏ i ∈ range s, (N' + a + 1 + 1 + i) = ∏ i ∈ range s, (N' + a + 2 + i) :=
    prod_congr rfl fun i _ => by ring
  rw [h3, e2, e1]
  calc (∏ i ∈ range s, (j + 1 + i)) * ((D' + a).factorial * N'.factorial)
      ≤ (2 ^ s * ∏ i ∈ range s, (N' + a + 2 + i)) * (3 ^ a * D'.factorial * (N' + a + 1).factorial) :=
        Nat.mul_le_mul hp (h1.trans (Nat.mul_le_mul_left _ h2))
    _ = _ := by ring

/-- `2·3^c ≤ 3·2^m` when `2c ≤ m + 1`. -/
theorem three_pow_le (m : ℕ) : ∀ c, 2 * c ≤ m + 1 → 2 * 3 ^ c ≤ 3 * 2 ^ m := by
  induction m using Nat.strong_induction_on with
  | _ m ih =>
    intro c hc
    rcases c with _ | c
    · have : 1 ≤ 2 ^ m := Nat.one_le_two_pow
      omega
    · rcases m with _ | _ | m
      · omega
      · obtain rfl : c = 0 := by omega
        norm_num
      · have := ih m (by omega) c (by omega)
        have e1 : 3 ^ (c + 1) = 3 ^ c * 3 := pow_succ _ _
        have e2 : 2 ^ (m + 1 + 1) = 2 ^ m * 4 := by ring
        rw [e1, e2]
        generalize 3 ^ c = X at *
        generalize 2 ^ m = Y at *
        omega

/-! ## The bound function -/

/-- `h(x) = ⌊x/2⌋!` in `ℚ`. -/
def hf (x : ℕ) : ℚ := ((x / 2).factorial : ℚ)

theorem hf_pos (x : ℕ) : 0 < hf x := by unfold hf; exact_mod_cast Nat.factorial_pos _

/-- The support `d ≤ 3n`, `d ≡ n (mod 2)`. -/
def supp (n d : ℕ) : Prop := d ≤ 3 * n ∧ (d + n) % 2 = 0

instance (n d : ℕ) : Decidable (supp n d) := by unfold supp; infer_instance

/-- The invariant's right side: `52^n h(n)` on the support, `0` off it. The invariant is
`ν(e_{n,d})·h(d) ≤ bnd n d`, with no division. -/
def bnd (n d : ℕ) : ℚ := if supp n d then 52 ^ n * hf n else 0

theorem bnd_nonneg (n d : ℕ) : 0 ≤ bnd n d := by
  unfold bnd; split_ifs
  · have := hf_pos n; positivity
  · rfl

/-- Off the support the invariant forces `X = 0`. -/
theorem zero_of_not_supp {X : ℚ} {n d : ℕ} (hX0 : 0 ≤ X) (hs : ¬supp n d)
    (hX : X * hf d ≤ bnd n d) : X = 0 := by
  unfold bnd at hX; rw [if_neg hs] at hX
  have := hf_pos d
  exact le_antisymm (nonpos_of_mul_nonpos_left hX this) hX0

/-- **Transport.** From `X·h(d') ≤ 52^{n'}h(n')` and the factorial ratio
`h(d)·h(n') ≤ R·h(d')·h(n)`, get `X·h(d) ≤ R·52^{n'}·h(n)`. -/
theorem transport {X R : ℚ} {n' d' n d : ℕ} (hX0 : 0 ≤ X) (hR : 0 ≤ R)
    (hX : X * hf d' ≤ 52 ^ n' * hf n') (hq : hf d * hf n' ≤ R * (hf d' * hf n)) :
    X * hf d ≤ R * 52 ^ n' * hf n := by
  have hA := hf_pos n'
  have hA1 := hf_pos n
  refine le_of_mul_le_mul_right ?_ hA
  calc X * hf d * hf n' = X * (hf d * hf n') := by ring
    _ ≤ X * (R * (hf d' * hf n)) := mul_le_mul_of_nonneg_left hq hX0
    _ = R * hf n * (X * hf d') := by ring
    _ ≤ R * hf n * (52 ^ n' * hf n') := mul_le_mul_of_nonneg_left hX (by positivity)
    _ = R * 52 ^ n' * hf n * hf n' := by ring

/-- A sum with at most one nonzero term. -/
theorem sum_le_single (N t₀ : ℕ) (f : ℕ → ℚ) (M : ℚ) (hM : 0 ≤ M)
    (hz : ∀ t, t ≠ t₀ → f t = 0) (h : t₀ < N → f t₀ ≤ M) : ∑ t ∈ range N, f t ≤ M := by
  by_cases ht : t₀ < N
  · rw [sum_eq_single_of_mem t₀ (mem_range.mpr ht) fun t _ h' => hz t h']
    exact h ht
  · rw [sum_eq_zero fun t ht' => hz t fun h' => ht (h' ▸ mem_range.mp ht')]
    exact hM

/-- Passing from `52^{n−m}·h(n)` to `(6/52)^m · bnd n d`. -/
theorem lift {L k : ℚ} {n m d d' : ℕ} (hk : 0 ≤ k) (hmn : m ≤ n)
    (hsupp : supp (n - m) d' → supp n d) (hzero : ¬supp (n - m) d' → L ≤ 0)
    (h : supp (n - m) d' → L ≤ k * 6 ^ m * (52 ^ (n - m) * hf n)) :
    L ≤ k * (6 / 52) ^ m * bnd n d := by
  have hb := bnd_nonneg n d
  by_cases hs : supp (n - m) d'
  · unfold bnd; rw [if_pos (hsupp hs)]
    have e : (52 : ℚ) ^ n = 52 ^ (n - m) * 52 ^ m := by rw [← pow_add]; congr 1; omega
    have h52 : (0 : ℚ) < 52 ^ m := by positivity
    calc L ≤ k * 6 ^ m * (52 ^ (n - m) * hf n) := h hs
      _ = k * 6 ^ m * (52 ^ (n - m) * hf n) * (52 ^ m / 52 ^ m) := by
          rw [div_self h52.ne', mul_one]
      _ = k * (6 ^ m / 52 ^ m) * (52 ^ (n - m) * 52 ^ m * hf n) := by ring
      _ = _ := by rw [div_pow, e]
  · exact (hzero hs).trans (by positivity)

/-! ## The three vertex families in `ℚ`

Each term lemma takes `X = ν(e_{n−m, d−t}) ≥ 0` with the invariant at `(n − m, d − t)` and
bounds `(m/n)·w·X·h(d)`. -/

section terms

variable (n m d : ℕ)

/-- **V1.** `(m/n)·w₁·X·h(d) ≤ (15/8)·6^m·52^{n−m}·h(n)`, `t = m + 2`. -/
theorem term_v1 (hm : 1 ≤ m) (hmn : m ≤ n) (hd : m + 2 ≤ d) {X : ℚ} (hX0 : 0 ≤ X)
    (hs : supp (n - m) (d - (m + 2))) (hX : X * hf (d - (m + 2)) ≤ 52 ^ (n - m) * hf (n - m)) :
    ((m : ℚ) / n) * (5 * 3 ^ m / (((m + 1 : ℕ) : ℚ) * ((m + 2 : ℕ) : ℚ))) * (X * hf d) ≤
      (15 / 8) * 6 ^ m * (52 ^ (n - m) * hf n) := by
  obtain ⟨hs1, hs2⟩ := hs
  set n' := n - m with hn'
  set d' := d - (m + 2) with hd'
  set c := n / 2 - n' / 2 with hcdef
  have hnat := fact_v1 (d' / 2) (n' / 2) c (by omega)
  rw [show d' / 2 + c + 1 = d / 2 by omega, show n' / 2 + c = n / 2 by omega] at hnat
  have hnat' : (d / 2).factorial * (n' / 2).factorial ≤
      ((d / 2) * 3 ^ c) * ((d' / 2).factorial * (n / 2).factorial) :=
    hnat.trans (le_of_eq (by ring))
  have hq : hf d * hf n' ≤ (((d / 2 : ℕ) : ℚ) * 3 ^ c) * (hf d' * hf n) := by
    unfold hf; exact_mod_cast hnat'
  have hT := transport hX0 (by positivity) hX hq
  have hc := three_pow_le m c (by omega)
  have hcq : (2 : ℚ) * 3 ^ c ≤ 3 * 2 ^ m := by exact_mod_cast hc
  have hDq : (2 : ℚ) * ((d / 2 : ℕ) : ℚ) ≤ 3 * n := by exact_mod_cast (by omega : 2 * (d / 2) ≤ 3 * n)
  have hnpos : (0 : ℚ) < n := by exact_mod_cast (by omega : 0 < n)
  have hfr : (m : ℚ) / (((m + 1 : ℕ) : ℚ) * ((m + 2 : ℕ) : ℚ)) ≤ 1 / 6 := by
    have h6 : 6 * m ≤ (m + 1) * (m + 2) := by
      rcases m with _ | _ | m
      · omega
      · norm_num
      · nlinarith
    rw [div_le_div_iff₀ (by positivity) (by norm_num), one_mul]
    have : ((6 * m : ℕ) : ℚ) ≤ (((m + 1) * (m + 2) : ℕ) : ℚ) := by exact_mod_cast h6
    push_cast at this ⊢; linarith
  have hfr0 : (0 : ℚ) ≤ (m : ℚ) / (((m + 1 : ℕ) : ℚ) * ((m + 2 : ℕ) : ℚ)) := by positivity
  have h1 : ((d / 2 : ℕ) : ℚ) / n ≤ 3 / 2 := by rw [div_le_iff₀ hnpos]; linarith
  have h2 : (3 : ℚ) ^ c ≤ (3 / 2) * 2 ^ m := by linarith
  have hscal : (m : ℚ) / n * (5 * 3 ^ m / (((m + 1 : ℕ) : ℚ) * ((m + 2 : ℕ) : ℚ))) *
      (((d / 2 : ℕ) : ℚ) * 3 ^ c) ≤ (15 / 8) * 6 ^ m := by
    calc (m : ℚ) / n * (5 * 3 ^ m / (((m + 1 : ℕ) : ℚ) * ((m + 2 : ℕ) : ℚ))) *
          (((d / 2 : ℕ) : ℚ) * 3 ^ c)
        = 5 * 3 ^ m * ((m : ℚ) / (((m + 1 : ℕ) : ℚ) * ((m + 2 : ℕ) : ℚ))) *
          (((d / 2 : ℕ) : ℚ) / n) * 3 ^ c := by ring
      _ ≤ 5 * 3 ^ m * (1 / 6) * (3 / 2) * ((3 / 2) * 2 ^ m) := by gcongr
      _ = (15 / 8) * 6 ^ m := by
          rw [show (6 : ℚ) ^ m = 3 ^ m * 2 ^ m by rw [← mul_pow]; norm_num]; ring
  have hw0 : (0 : ℚ) ≤ (m : ℚ) / n * (5 * 3 ^ m / (((m + 1 : ℕ) : ℚ) * ((m + 2 : ℕ) : ℚ))) := by
    positivity
  calc (m : ℚ) / n * (5 * 3 ^ m / (((m + 1 : ℕ) : ℚ) * ((m + 2 : ℕ) : ℚ))) * (X * hf d)
      ≤ (m : ℚ) / n * (5 * 3 ^ m / (((m + 1 : ℕ) : ℚ) * ((m + 2 : ℕ) : ℚ))) *
        ((((d / 2 : ℕ) : ℚ) * 3 ^ c) * 52 ^ n' * hf n) := mul_le_mul_of_nonneg_left hT hw0
    _ = ((m : ℚ) / n * (5 * 3 ^ m / (((m + 1 : ℕ) : ℚ) * ((m + 2 : ℕ) : ℚ))) *
        (((d / 2 : ℕ) : ℚ) * 3 ^ c)) * (52 ^ n' * hf n) := by ring
    _ ≤ (15 / 8) * 6 ^ m * (52 ^ n' * hf n) := by
        have := hf_pos n; gcongr

/-- **V2.** `(m/n)·w₂·X·h(d) ≤ (5/4)·6^m·52^{n−m}·h(n)`, `t = m`. -/
theorem term_v2 (hm : 1 ≤ m) (hmn : m ≤ n) (hd : m ≤ d) {X : ℚ} (hX0 : 0 ≤ X)
    (hs : supp (n - m) (d - m)) (hX : X * hf (d - m) ≤ 52 ^ (n - m) * hf (n - m)) :
    ((m : ℚ) / n) * (5 * 3 ^ (m - 1) / (2 * (m : ℚ))) * (X * hf d) ≤
      (5 / 4) * 6 ^ m * (52 ^ (n - m) * hf n) := by
  obtain ⟨hs1, hs2⟩ := hs
  set n' := n - m with hn'
  set d' := d - m with hd'
  set c := n / 2 - n' / 2 with hcdef
  have hnat := fact_v2 (d' / 2) (n' / 2) c (by omega)
  rw [show d' / 2 + c = d / 2 by omega, show n' / 2 + c = n / 2 by omega] at hnat
  have hnat' : (d / 2).factorial * (n' / 2).factorial ≤
      3 ^ c * ((d' / 2).factorial * (n / 2).factorial) := hnat.trans (le_of_eq (by ring))
  have hq : hf d * hf n' ≤ 3 ^ c * (hf d' * hf n) := by unfold hf; exact_mod_cast hnat'
  have hT := transport hX0 (by positivity) hX hq
  have hc := three_pow_le m c (by omega)
  have hcq : (2 : ℚ) * 3 ^ c ≤ 3 * 2 ^ m := by exact_mod_cast hc
  have hm0 : (m : ℚ) ≠ 0 := by exact_mod_cast (by omega : m ≠ 0)
  have h3 : (3 : ℚ) ^ m = 3 * 3 ^ (m - 1) := by
    rw [← pow_succ']; congr 1; omega
  have hw : (m : ℚ) / n * (5 * 3 ^ (m - 1) / (2 * (m : ℚ))) ≤ (5 / 6) * 3 ^ m := by
    rw [div_mul_div_comm, show (m : ℚ) * (5 * 3 ^ (m - 1)) = (5 * 3 ^ (m - 1)) * m by ring,
      show (n : ℚ) * (2 * m) = (2 * n) * m by ring, mul_div_mul_right _ _ hm0, h3]
    have hn1 : (1 : ℚ) ≤ n := by exact_mod_cast (by omega : 1 ≤ n)
    have hX : (0 : ℚ) ≤ 3 ^ (m - 1) := by positivity
    rw [div_le_iff₀ (by positivity)]
    nlinarith
  have hw0 : (0 : ℚ) ≤ (m : ℚ) / n * (5 * 3 ^ (m - 1) / (2 * (m : ℚ))) := by positivity
  have h2 : (3 : ℚ) ^ c ≤ (3 / 2) * 2 ^ m := by linarith
  calc (m : ℚ) / n * (5 * 3 ^ (m - 1) / (2 * (m : ℚ))) * (X * hf d)
      ≤ (m : ℚ) / n * (5 * 3 ^ (m - 1) / (2 * (m : ℚ))) * (3 ^ c * 52 ^ n' * hf n) :=
        mul_le_mul_of_nonneg_left hT hw0
    _ = ((m : ℚ) / n * (5 * 3 ^ (m - 1) / (2 * (m : ℚ)))) * 3 ^ c * (52 ^ n' * hf n) := by ring
    _ ≤ ((5 / 6) * 3 ^ m) * ((3 / 2) * 2 ^ m) * (52 ^ n' * hf n) := by
        have := hf_pos n; gcongr
    _ = (5 / 4) * 6 ^ m * (52 ^ n' * hf n) := by
        rw [show (6 : ℚ) ^ m = 3 ^ m * 2 ^ m by rw [← mul_pow]; norm_num]; ring

/-- **V3**, one `r`. `(m/n)·w₃(r)·X·h(d) ≤ (45/8)·6^m·(4/9)^r·52^{n−m}·h(n)`,
`t = m + 2 − 4r`. -/
theorem term_v3 (r : ℕ) (hr : 1 ≤ r) (hr4 : 4 * r ≤ m + 2) (hmn : m ≤ n) (hd : m + 2 - 4 * r ≤ d)
    {X : ℚ} (hX0 : 0 ≤ X) (hs : supp (n - m) (d - (m + 2 - 4 * r)))
    (hX : X * hf (d - (m + 2 - 4 * r)) ≤ 52 ^ (n - m) * hf (n - m)) :
    ((m : ℚ) / n) * v3Weight (m + 2 - 4 * r) r * (X * hf d) ≤
      (45 / 8) * 6 ^ m * (4 / 9) ^ r * (52 ^ (n - m) * hf n) := by
  obtain ⟨hs1, hs2⟩ := hs
  set t := m + 2 - 4 * r with htdef
  set n' := n - m with hn'
  set d' := d - t with hd'
  set c := n / 2 - n' / 2 with hcdef
  set a := d / 2 - d' / 2 with hadef
  have hnat := fact_v3 (d' / 2) (n' / 2) a (2 * r - 2) t (by omega) (by omega)
  rw [show d' / 2 + a = d / 2 by omega, show n' / 2 + a + 1 + (2 * r - 2) = n / 2 by omega] at hnat
  have hc := three_pow_le m c (by omega)
  have hac : a + 2 * r = c + 1 := by omega
  set P : ℚ := ((∏ i ∈ range (2 * r - 2), (t + i + 1) : ℕ) : ℚ) with hPdef
  have hP : 0 < P := by
    rw [hPdef]; exact_mod_cast prod_pos fun i _ => by omega
  have hnat' : (∏ i ∈ range (2 * r - 2), (t + i + 1)) * ((d / 2).factorial * (n' / 2).factorial) ≤
      2 ^ (2 * r - 2) * 3 ^ a * ((d' / 2).factorial * (n / 2).factorial) :=
    hnat.trans (le_of_eq (by ring))
  have hq0 : P * (hf d * hf n') ≤ 2 ^ (2 * r - 2) * 3 ^ a * (hf d' * hf n) := by
    rw [hPdef]; unfold hf; exact_mod_cast hnat'
  -- multiply the transport through by `P`
  have hq : (P * hf d) * hf n' ≤ (2 ^ (2 * r - 2) * 3 ^ a) * (hf d' * hf n) := by
    rw [mul_assoc]; exact hq0
  have hT : X * (P * hf d) ≤ (2 ^ (2 * r - 2) * 3 ^ a) * 52 ^ n' * hf n := by
    have hA := hf_pos n'
    have hA1 := hf_pos n
    refine le_of_mul_le_mul_right ?_ hA
    calc X * (P * hf d) * hf n' = X * ((P * hf d) * hf n') := by ring
      _ ≤ X * ((2 ^ (2 * r - 2) * 3 ^ a) * (hf d' * hf n)) := mul_le_mul_of_nonneg_left hq hX0
      _ = (2 ^ (2 * r - 2) * 3 ^ a) * hf n * (X * hf d') := by ring
      _ ≤ (2 ^ (2 * r - 2) * 3 ^ a) * hf n * (52 ^ n' * hf n') :=
          mul_le_mul_of_nonneg_left hX (by positivity)
      _ = _ := by ring
  have hcq : (2 : ℚ) * 3 ^ c ≤ 3 * 2 ^ m := by exact_mod_cast hc
  have hmn1 : (m : ℚ) / n ≤ 1 := by
    rcases Nat.eq_zero_or_pos n with h0 | h0
    · rw [h0]; simp
    · rw [div_le_one (by exact_mod_cast h0)]; exact_mod_cast hmn
  have hprod : P = ∏ i ∈ range (2 * r - 2), ((t + i + 1 : ℕ) : ℚ) := by rw [hPdef]; push_cast; rfl
  have e1 : (9 : ℚ) ^ r * 3 ^ (t + 2 * r - 2) * 3 ^ a = 3 ^ m * 3 ^ (c + 1) / 9 ^ r := by
    have h1 : (9 : ℚ) ^ r = 3 ^ (2 * r) := by rw [pow_mul]; norm_num
    have h2 : (3 : ℚ) ^ (t + 2 * r - 2) * 3 ^ (2 * r) = 3 ^ m := by
      rw [← pow_add]; congr 1; omega
    have h3 : (3 : ℚ) ^ a * 3 ^ (2 * r) = 3 ^ (c + 1) := by rw [← pow_add, hac]
    have h9 : (0 : ℚ) < 3 ^ (2 * r) := by positivity
    rw [h1, eq_div_iff h9.ne', ← h2, ← h3]; ring
  have e2 : (2 : ℚ) ^ (2 * r - 2) * 4 = 4 ^ r := by
    rw [show (4 : ℚ) ^ r = 2 ^ (2 * r) by rw [pow_mul]; norm_num,
      show (4 : ℚ) = 2 ^ 2 by norm_num, ← pow_add]
    congr 1; omega
  have hA1 := hf_pos n
  have key : v3Weight t r * (X * hf d) ≤ (45 / 8) * 6 ^ m * (4 / 9) ^ r * (52 ^ n' * hf n) := by
    unfold v3Weight
    rw [← hprod]
    calc 9 ^ r * (5 * 3 ^ (t + 2 * r - 2) * P) * (X * hf d)
        = 5 * (9 ^ r * 3 ^ (t + 2 * r - 2)) * (X * (P * hf d)) := by ring
      _ ≤ 5 * (9 ^ r * 3 ^ (t + 2 * r - 2)) * ((2 ^ (2 * r - 2) * 3 ^ a) * 52 ^ n' * hf n) := by
          gcongr
      _ = 5 * (9 ^ r * 3 ^ (t + 2 * r - 2) * 3 ^ a) * (2 ^ (2 * r - 2)) * (52 ^ n' * hf n) := by
          ring
      _ = 5 * (3 ^ m * (3 * 3 ^ c) / 9 ^ r) * (4 ^ r / 4) * (52 ^ n' * hf n) := by
          rw [e1, ← e2, pow_succ]; ring
      _ ≤ 5 * (3 ^ m * (3 * ((3 / 2) * 2 ^ m)) / 9 ^ r) * (4 ^ r / 4) * (52 ^ n' * hf n) := by
          gcongr; linarith
      _ = (45 / 8) * 6 ^ m * (4 / 9) ^ r * (52 ^ n' * hf n) := by
          rw [show (6 : ℚ) ^ m = 3 ^ m * 2 ^ m by rw [← mul_pow]; norm_num, div_pow]; ring
  have hw0 := v3Weight_nonneg t r
  have hk0 : (0 : ℚ) ≤ v3Weight t r * (X * hf d) := by have := hf_pos d; positivity
  calc (m : ℚ) / n * v3Weight t r * (X * hf d) = (m : ℚ) / n * (v3Weight t r * (X * hf d)) := by
        ring
    _ ≤ 1 * (v3Weight t r * (X * hf d)) := mul_le_mul_of_nonneg_right hmn1 hk0
    _ ≤ _ := by rw [one_mul]; exact key

end terms

/-! ## Summing over one order `m` -/

theorem vertexBound_nonneg (K m j : ℕ) : 0 ≤ vertexBound K m j := by
  unfold vertexBound
  have h3 : 0 ≤ ∑ r ∈ range (K + 1), if 1 ≤ r ∧ j + 4 * r = m + 2 then v3Weight j r else 0 :=
    sum_nonneg fun r _ => by split_ifs; exacts [v3Weight_nonneg j r, le_refl 0]
  have h1 : (0 : ℚ) ≤ if j = m + 2 then 5 * 3 ^ m / (((m + 1 : ℕ) : ℚ) * ((m + 2 : ℕ) : ℚ)) else 0 := by
    split_ifs <;> positivity
  have h2 : (0 : ℚ) ≤ if j = m then 5 * 3 ^ (m - 1) / (2 * (m : ℚ)) else 0 := by
    split_ifs <;> positivity
  linarith

/-- `Σ_{1 ≤ r < R+1} (4/9)^r = 4/5 − (9/5)(4/9)^{R+1}`. -/
theorem geom_four_ninths (R : ℕ) :
    ∑ r ∈ range (R + 1), (if 1 ≤ r then (4 / 9 : ℚ) ^ r else 0) = 4 / 5 - 9 / 5 * (4 / 9) ^ (R + 1) := by
  induction R with
  | zero => norm_num
  | succ R ih => rw [sum_range_succ, ih, if_pos (by omega)]; ring

/-- The invariant at `(n', d')`, unpacked: on the support `X·h(d') ≤ 52^{n'}h(n')`. -/
theorem inv_of_bnd {X : ℚ} {n' d' : ℕ} (hs : supp n' d') (h : X * hf d' ≤ bnd n' d') :
    X * hf d' ≤ 52 ^ n' * hf n' := by
  unfold bnd at h; rwa [if_pos hs] at h

/-- **One order.** For `E t ≥ 0` with `E t·h(d−t) ≤ bnd (n−m) (d−t)`, the order-`m` terms are at
most `(61/8)·(6/52)^m·bnd n d`. -/
theorem order_bound (K n m d : ℕ) (hm : 1 ≤ m) (hmn : m ≤ n) (E : ℕ → ℚ) (hE0 : ∀ t, 0 ≤ E t)
    (hE : ∀ t, E t * hf (d - t) ≤ bnd (n - m) (d - t)) :
    ((m : ℚ) / n) * ∑ t ∈ range (d + 1), vertexBound K m t * (E t * hf d) ≤
      (61 / 8) * (6 / 52) ^ m * bnd n d := by
  have hb := bnd_nonneg n d
  have hmn0 : (0 : ℚ) ≤ (m : ℚ) / n := by positivity
  have hfd := hf_pos d
  have hzero : ∀ t, ¬supp (n - m) (d - t) → E t = 0 := fun t hs =>
    zero_of_not_supp (hE0 t) hs (hE t)
  unfold vertexBound
  simp only [add_mul, sum_add_distrib, mul_add]
  -- V1
  have h1 : (m : ℚ) / n * ∑ t ∈ range (d + 1),
      (if t = m + 2 then 5 * 3 ^ m / (((m + 1 : ℕ) : ℚ) * ((m + 2 : ℕ) : ℚ)) else 0) *
        (E t * hf d) ≤ (15 / 8) * (6 / 52) ^ m * bnd n d := by
    rw [mul_sum]
    refine sum_le_single _ (m + 2) _ _ (by positivity) (fun t ht => by rw [if_neg ht]; ring)
      fun ht => ?_
    rw [if_pos rfl, ← mul_assoc]
    refine lift (d' := d - (m + 2)) (by norm_num) hmn (fun hs => by unfold supp at *; omega)
      (fun hs => by rw [hzero _ hs]; simp) fun hs =>
        term_v1 n m d hm hmn (by omega) (hE0 _) hs (inv_of_bnd hs (hE _))
  -- V2
  have h2 : (m : ℚ) / n * ∑ t ∈ range (d + 1),
      (if t = m then 5 * 3 ^ (m - 1) / (2 * (m : ℚ)) else 0) * (E t * hf d) ≤
        (5 / 4) * (6 / 52) ^ m * bnd n d := by
    rw [mul_sum]
    refine sum_le_single _ m _ _ (by positivity) (fun t ht => by rw [if_neg ht]; ring)
      fun ht => ?_
    rw [if_pos rfl, ← mul_assoc]
    refine lift (d' := d - m) (by norm_num) hmn (fun hs => by unfold supp at *; omega)
      (fun hs => by rw [hzero _ hs]; simp) fun hs =>
        term_v2 n m d hm hmn (by omega) (hE0 _) hs (inv_of_bnd hs (hE _))
  -- V3
  have h3 : (m : ℚ) / n * ∑ t ∈ range (d + 1),
      (∑ r ∈ range (K + 1), if 1 ≤ r ∧ t + 4 * r = m + 2 then v3Weight t r else 0) *
        (E t * hf d) ≤ (9 / 2) * (6 / 52) ^ m * bnd n d := by
    simp only [sum_mul, mul_sum]
    rw [sum_comm]
    have hr : ∀ r ∈ range (K + 1), ∑ t ∈ range (d + 1), (m : ℚ) / n *
        ((if 1 ≤ r ∧ t + 4 * r = m + 2 then v3Weight t r else 0) * (E t * hf d)) ≤
        (if 1 ≤ r then (4 / 9 : ℚ) ^ r else 0) * ((45 / 8) * (6 / 52) ^ m * bnd n d) := by
      intro r _
      by_cases hg : 1 ≤ r ∧ 4 * r ≤ m + 2
      · rw [if_pos hg.1]
        refine sum_le_single _ (m + 2 - 4 * r) _ _ (by positivity)
          (fun t ht => by rw [if_neg (fun h' => ht (by omega))]; ring) fun ht => ?_
        rw [if_pos ⟨hg.1, by omega⟩, ← mul_assoc]
        have := lift (L := (m : ℚ) / n * v3Weight (m + 2 - 4 * r) r *
            (E (m + 2 - 4 * r) * hf d)) (k := (45 / 8) * (4 / 9) ^ r)
          (n := n) (m := m) (d := d)
          (d' := d - (m + 2 - 4 * r)) (by positivity) hmn (fun hs => by unfold supp at *; omega)
          (fun hs => by rw [hzero _ hs]; simp)
          (fun hs => (term_v3 n m d r hg.1 hg.2 hmn (by omega) (hE0 _) hs
            (inv_of_bnd hs (hE _))).trans_eq (by ring))
        linarith
      · refine (sum_eq_zero fun t _ => ?_).le.trans (by split_ifs <;> positivity)
        rw [if_neg (fun h' => hg ⟨h'.1, by omega⟩)]; ring
    refine (sum_le_sum hr).trans ?_
    rw [← sum_mul, geom_four_ninths K]
    have hx : (0 : ℚ) ≤ 9 / 5 * (4 / 9) ^ (K + 1) := by positivity
    have hy : (0 : ℚ) ≤ (45 / 8) * (6 / 52) ^ m * bnd n d := by positivity
    nlinarith
  linarith

/-! ## The invariant -/

/-- `Σ_{i<n} (61/8)(6/52)^{i+1} ≤ 1`. -/
theorem geom_order (n : ℕ) : ∑ i ∈ range n, (61 / 8 : ℚ) * (6 / 52) ^ (i + 1) ≤ 1 := by
  have e : ∀ n, ∑ i ∈ range n, (61 / 8 : ℚ) * (6 / 52) ^ (i + 1) =
      (61 / 8) * (3 / 23) * (1 - (6 / 52) ^ n) := by
    intro n
    induction n with
    | zero => simp
    | succ n ih => rw [sum_range_succ, ih, pow_succ]; ring
  rw [e]
  have : (0 : ℚ) ≤ (6 / 52) ^ n := by positivity
  nlinarith

/-- **The exponential invariant.** `ν(e_{n,d})·⌊d/2⌋! ≤ bnd n d`, which is `52^n·⌊n/2⌋!` on the
support `d ≤ 3n`, `d ≡ n (mod 2)`, and `0` off it. -/
theorem eAt_bound (K : ℕ) : ∀ n d, nu (at' (eAt K n) d) * hf d ≤ bnd n d := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    intro d
    rcases n with _ | n
    · rw [eAt_zero]
      rcases d with _ | d
      · unfold bnd; rw [if_pos (by unfold supp; omega)]; unfold hf; decide +kernel
      · rw [at'_ge (by simp), nu_zero, zero_mul]; exact bnd_nonneg _ _
    · have hfd := hf_pos d
      refine (mul_le_mul_of_nonneg_right (nu_eAt_succ_le K n d) hfd.le).trans ?_
      rw [sum_mul]
      have hstep : ∀ i ∈ range (n + 1), (((i + 1 : ℕ) : ℚ) / ((n + 1 : ℕ) : ℚ)) *
          (∑ t ∈ range (d + 1), nu (at' (pTerm K (i + 1)) t) * nu (at' (eAt K (n - i)) (d - t))) *
            hf d ≤ (61 / 8) * (6 / 52) ^ (i + 1) * bnd (n + 1) d := by
        intro i hi
        have hi' := mem_range.mp hi
        have hob := order_bound K (n + 1) (i + 1) d (by omega) (by omega)
          (fun t => nu (at' (eAt K (n - i)) (d - t))) (fun t => nu_nonneg _)
          (fun t => by rw [show n + 1 - (i + 1) = n - i by omega]; exact ih (n - i) (by omega) _)
        refine le_trans ?_ hob
        rw [mul_assoc, sum_mul]
        refine mul_le_mul_of_nonneg_left (sum_le_sum fun t _ => ?_) (by positivity)
        rw [mul_assoc]
        exact mul_le_mul_of_nonneg_right (pTerm_bound K (i + 1) t (by omega))
          (by have := nu_nonneg (at' (eAt K (n - i)) (d - t)); positivity)
      refine (sum_le_sum hstep).trans ?_
      rw [← sum_mul]
      have := geom_order (n + 1)
      have := bnd_nonneg (n + 1) d
      nlinarith

end QOU.Core.FigureEightGevreyInduction
