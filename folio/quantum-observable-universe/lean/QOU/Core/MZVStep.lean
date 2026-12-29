/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.MultipleZeta
import QOU.Core.ArchimedeanStep
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.RingTheory.Ideal.Span
import Mathlib.Data.Nat.Log
import QOU.Core.AlternatingSeriesStep
import Mathlib.Algebra.Order.BigOperators.Ring.Finset

/-!
# QOU.Core.MZVStep — multiple zeta values as located cuts

Bean `qou-tnz2` (conjectures on cuts; owner's tap 2026-12-04 21:01Z, "Adopt all families as
drafted"). Family: Periods.

For an admissible word `s :: l` (all letters `≥ 1`, first letter `≥ 2`), the multiple zeta value
`ζ(s, l) = Σ_{n₁ > n₂ > ⋯ ≥ 1} n₁^{-s} n₂^{-l₁} ⋯` is the real point of the partial sums
`ζ_N(s :: l)` (`MZV.zetaTruncField` over `ℚ`). This file gives them an explicit rational tail
rate, so the cut of the partial sums is located with no analysis (`mzvStep`, `mzvCut`).

**The bound, in three steps.**
1. *A product bounds the inner sums* (`pow_mul_zetaTrunc_le`). With
   `P_N(x) = ∏_{n<N} (1 + x/(n+1))`, every word `l` of length `k` with letters `≥ 1` has
   `x^k ζ_N(l) ≤ P_N(x)` for `0 ≤ x`: the inner sums telescope against
   `P_{n+1} − P_n = P_n · x/(n+1)`.
2. *At `x = ½` the product grows like `√N`* (`halfProd_sq`, `wProd_le`). Since
   `(1 + 1/(2m))² = (1 + 1/m)(1 + 1/(4m(m+1)))`, `P_N(½)² = (N+1) ∏_{m ≤ N} (1 + 1/(4m(m+1)))`,
   and the last product is at most `4/3` (Weierstrass: `∏ (1 + aₙ) (1 − Σ aₙ) ≤ 1`, with
   `Σ aₙ < 1/4`). So `ζ_N(l)² ≤ 4^{k+1} (N + 1)` (`zetaTrunc_sq_le`).
3. *Blocks of the tail* (`block_le`, `tail_le`). Over `n ∈ [4ᵇ, 4ᵇ⁺¹)` the terms
   `ζ_n(l)/(n+1)²` sum to at most `3 · 2^{k+3} / 2ᵇ`, and these telescope. So the tail of
   `ζ(s :: l)` beyond `N` is at most `3 · 2^{k+5} / 2^{⌊log₄ N⌋}`.

No `sorry`, no axiom, no `[Coev]`, no empirical input.
-/

namespace QOU.Core.MZVStep

open QOU.Core.LawvereCut QOU.Core.ArchimedeanStep QOU.Core.AlternatingSeriesStep
open MZV Finset Polynomial

/-- `ζ_N(l)` over `ℚ`. -/
abbrev zq (l : List ℕ) (N : ℕ) : ℚ := zetaTruncField (K := ℚ) l N

/-- The product `P_N(x) = ∏_{n<N} (1 + x/(n+1))`. -/
def halfProd (x : ℚ) (N : ℕ) : ℚ := ∏ n ∈ range N, (1 + x / ((n : ℚ) + 1))

theorem halfProd_succ (x : ℚ) (N : ℕ) :
    halfProd x (N + 1) = halfProd x N + halfProd x N * (x / ((N : ℚ) + 1)) := by
  rw [halfProd, prod_range_succ, ← halfProd]; ring

theorem one_le_halfProd {x : ℚ} (hx : 0 ≤ x) (N : ℕ) : 1 ≤ halfProd x N := by
  induction N with
  | zero => simp [halfProd]
  | succ N ih =>
    rw [halfProd_succ]
    have : 0 ≤ halfProd x N * (x / ((N : ℚ) + 1)) := mul_nonneg (by linarith) (by positivity)
    linarith

theorem halfProd_telescope (x : ℚ) (N : ℕ) :
    ∑ n ∈ range N, x / ((n : ℚ) + 1) * halfProd x n = halfProd x N - 1 := by
  induction N with
  | zero => simp [halfProd]
  | succ N ih => rw [sum_range_succ, ih, halfProd_succ]; ring

/-- **Step 1.** `x^k ζ_N(l) ≤ P_N(x)` for a word of length `k` with letters `≥ 1`. -/
theorem pow_mul_zetaTrunc_le {x : ℚ} (hx : 0 ≤ x) :
    ∀ l : List ℕ, (∀ s ∈ l, 1 ≤ s) → ∀ N, x ^ l.length * zq l N ≤ halfProd x N
  | [], _, N => by simpa [zq] using one_le_halfProd hx N
  | s :: l, hl, N => by
    have hs : 1 ≤ s := hl s (by simp)
    have ih := pow_mul_zetaTrunc_le hx l (fun t ht => hl t (by simp [ht]))
    have key : x ^ (s :: l).length * zq (s :: l) N =
        ∑ n ∈ range N, x * (1 / ((n : ℚ) + 1) ^ s) * (x ^ l.length * zq l n) := by
      simp only [zq, zetaTruncField_cons, List.length_cons, mul_sum]
      refine sum_congr rfl fun n _ => ?_
      ring
    rw [key]
    calc ∑ n ∈ range N, x * (1 / ((n : ℚ) + 1) ^ s) * (x ^ l.length * zq l n)
        ≤ ∑ n ∈ range N, x / ((n : ℚ) + 1) * halfProd x n := by
          refine sum_le_sum fun n _ => ?_
          have h1 : 1 / ((n : ℚ) + 1) ^ s ≤ 1 / ((n : ℚ) + 1) := by
            have hn : (1 : ℚ) ≤ (n : ℚ) + 1 := by have := n.cast_nonneg (α := ℚ); linarith
            have : (n : ℚ) + 1 ≤ ((n : ℚ) + 1) ^ s := le_self_pow₀ hn (by omega)
            exact one_div_le_one_div_of_le (by positivity) this
          have h2 : 0 ≤ x ^ l.length * zq l n :=
            mul_nonneg (pow_nonneg hx _) (zetaTruncField_nonneg _ _)
          calc x * (1 / ((n : ℚ) + 1) ^ s) * (x ^ l.length * zq l n)
              ≤ x * (1 / ((n : ℚ) + 1)) * (x ^ l.length * zq l n) := by gcongr
            _ ≤ x * (1 / ((n : ℚ) + 1)) * halfProd x n := by
                gcongr
                exact ih n
            _ = x / ((n : ℚ) + 1) * halfProd x n := by ring
      _ = halfProd x N - 1 := halfProd_telescope x N
      _ ≤ halfProd x N := by linarith

/-- The Weierstrass factor `Q_N = ∏_{n<N} (1 + 1/(4(n+1)(n+2)))`. -/
def wProd (N : ℕ) : ℚ := ∏ n ∈ range N, (1 + 1 / (4 * ((n : ℚ) + 1) * ((n : ℚ) + 2)))

theorem halfProd_sq (N : ℕ) : halfProd (1 / 2) N ^ 2 = ((N : ℚ) + 1) * wProd N := by
  induction N with
  | zero => simp [halfProd, wProd]
  | succ N ih =>
    rw [halfProd, prod_range_succ, ← halfProd, wProd, prod_range_succ, ← wProd, mul_pow, ih]
    push_cast
    have ha : ((N : ℚ) + 1) * ((N : ℚ) + 1)⁻¹ = 1 := mul_inv_cancel₀ (by positivity)
    have hb : ((N : ℚ) + 2) * ((N : ℚ) + 2)⁻¹ = 1 := mul_inv_cancel₀ (by positivity)
    simp only [div_eq_mul_inv, mul_inv]
    linear_combination wProd N * (1 + ((N : ℚ) + 1)⁻¹ / 4) * ha -
      wProd N * (((N : ℚ) + 1)⁻¹ / 4) * hb

theorem wProd_mul_le (N : ℕ) : wProd N * (1 - (N : ℚ) / (4 * ((N : ℚ) + 1))) ≤ 1 := by
  induction N with
  | zero => simp [wProd]
  | succ N ih =>
    have hw : 0 ≤ wProd N := Finset.prod_nonneg fun n _ => by positivity
    set a : ℚ := 1 / (4 * ((N : ℚ) + 1) * ((N : ℚ) + 2)) with ha
    set S : ℚ := (N : ℚ) / (4 * ((N : ℚ) + 1)) with hS
    have ha0 : 0 ≤ a := by positivity
    have hS0 : 0 ≤ S := by positivity
    have hsum : ((N + 1 : ℕ) : ℚ) / (4 * (((N + 1 : ℕ) : ℚ) + 1)) = S + a := by
      rw [hS, ha]; push_cast
      have ha' : ((N : ℚ) + 1) * ((N : ℚ) + 1)⁻¹ = 1 := mul_inv_cancel₀ (by positivity)
      have hb' : ((N : ℚ) + 2) * ((N : ℚ) + 2)⁻¹ = 1 := mul_inv_cancel₀ (by positivity)
      simp only [div_eq_mul_inv, mul_inv]
      linear_combination ((1 - ((N : ℚ) + 1)⁻¹) * hb' + (((N : ℚ) + 2)⁻¹ - 1) * ha') / 4
    rw [wProd, prod_range_succ, ← wProd, hsum, ← ha]
    have h1 : (1 + a) * (1 - (S + a)) ≤ 1 - S := by nlinarith
    calc wProd N * (1 + a) * (1 - (S + a)) = wProd N * ((1 + a) * (1 - (S + a))) := by ring
      _ ≤ wProd N * (1 - S) := mul_le_mul_of_nonneg_left h1 hw
      _ ≤ 1 := ih

theorem wProd_le (N : ℕ) : wProd N ≤ 4 / 3 := by
  have h := wProd_mul_le N
  have hw : 0 ≤ wProd N := Finset.prod_nonneg fun n _ => by positivity
  have hS : (N : ℚ) / (4 * ((N : ℚ) + 1)) ≤ 1 / 4 := by
    rw [div_le_iff₀ (by positivity)]; linarith
  nlinarith

/-- **Step 2.** `ζ_N(l)² ≤ 4^{k+1} (N + 1)`. -/
theorem zetaTrunc_sq_le (l : List ℕ) (hl : ∀ s ∈ l, 1 ≤ s) (N : ℕ) :
    zq l N ^ 2 ≤ 4 ^ (l.length + 1) * ((N : ℚ) + 1) := by
  have h1 := pow_mul_zetaTrunc_le (x := 1 / 2) (by norm_num) l hl N
  have h0 : 0 ≤ zq l N := zetaTruncField_nonneg _ _
  have hp : 0 ≤ (1 / 2 : ℚ) ^ l.length * zq l N := by positivity
  have h2 : ((1 / 2 : ℚ) ^ l.length * zq l N) ^ 2 ≤ halfProd (1 / 2) N ^ 2 :=
    pow_le_pow_left₀ hp h1 2
  rw [halfProd_sq, mul_pow, ← pow_mul] at h2
  have h3 := wProd_le N
  have hN : (0 : ℚ) ≤ (N : ℚ) + 1 := by positivity
  have h4 : ((N : ℚ) + 1) * wProd N ≤ 4 * ((N : ℚ) + 1) := by nlinarith
  have h5 : ((1 / 2 : ℚ) ^ (l.length * 2)) * 4 ^ l.length = 1 := by
    rw [mul_comm l.length 2, pow_mul, ← mul_pow]; norm_num
  have h6 : zq l N ^ 2 = 4 ^ l.length * (((1 / 2 : ℚ) ^ (l.length * 2)) * zq l N ^ 2) := by
    rw [← mul_assoc, mul_comm (4 ^ l.length : ℚ), h5, one_mul]
  have h7 : (0 : ℚ) ≤ 4 ^ l.length := by positivity
  calc zq l N ^ 2 = 4 ^ l.length * ((1 / 2) ^ (l.length * 2) * zq l N ^ 2) := h6
    _ ≤ 4 ^ l.length * (4 * ((N : ℚ) + 1)) := mul_le_mul_of_nonneg_left (h2.trans h4) h7
    _ = 4 ^ (l.length + 1) * ((N : ℚ) + 1) := by ring


/-! ## Step 3: the tail, block by block -/

section Tail

variable (s : ℕ) (l : List ℕ)

/-- The `n`-th term of `ζ(s :: l)`: `(n+1)^{-s} ζ_n(l)`. -/
def mzvTerm (n : ℕ) : ℚ := 1 / ((n : ℚ) + 1) ^ s * zq l n

theorem mzvTerm_nonneg (n : ℕ) : 0 ≤ mzvTerm s l n :=
  mul_nonneg (by positivity) (zetaTruncField_nonneg _ _)

theorem zq_cons_eq_sum (N : ℕ) : zq (s :: l) N = ∑ n ∈ range N, mzvTerm s l n := rfl

variable {s l}

/-- Inside the block `[4ᵇ, 4ᵇ⁺¹)`, with `t = 2ᵇ`, each term is at most `2^{k+3}/t³`. -/
theorem mzvTerm_le (hs : 2 ≤ s) (hl : ∀ t ∈ l, 1 ≤ t) {b n : ℕ} (h1 : 4 ^ b ≤ n)
    (h2 : n < 4 ^ (b + 1)) :
    mzvTerm s l n ≤ 2 ^ (l.length + 3) / ((2 : ℚ) ^ b) ^ 3 := by
  set t : ℚ := (2 : ℚ) ^ b with ht
  have ht0 : 0 < t := by positivity
  have h4 : ((4 ^ b : ℕ) : ℚ) = t ^ 2 := by rw [ht, ← pow_mul, mul_comm, pow_mul]; norm_num
  have hn1 : t ^ 2 ≤ (n : ℚ) + 1 := by
    rw [← h4]; have : ((4 ^ b : ℕ) : ℚ) ≤ n := by exact_mod_cast h1
    linarith
  -- the power factor
  have hp : 1 / ((n : ℚ) + 1) ^ s ≤ 1 / (t ^ 2) ^ 2 := by
    have hn : (1 : ℚ) ≤ (n : ℚ) + 1 := by have := n.cast_nonneg (α := ℚ); linarith
    have : ((n : ℚ) + 1) ^ 2 ≤ ((n : ℚ) + 1) ^ s := pow_le_pow_right₀ hn hs
    have h' : (t ^ 2) ^ 2 ≤ ((n : ℚ) + 1) ^ 2 := pow_le_pow_left₀ (by positivity) hn1 2
    exact one_div_le_one_div_of_le (by positivity) (h'.trans this)
  -- the inner sum
  set M : ℕ := 4 ^ (b + 1)
  have hM : zq l n ≤ zq l M := zetaTruncField_monotone l h2.le
  have hsq := zetaTrunc_sq_le l hl M
  have hM1 : ((M : ℕ) : ℚ) + 1 ≤ 4 * t ^ 2 * 4 := by
    have : ((M : ℕ) : ℚ) = 4 * t ^ 2 := by
      simp only [M, pow_succ, Nat.cast_mul, h4]; push_cast; ring
    have ht1 : (1 : ℚ) ≤ t := one_le_pow₀ (by norm_num)
    rw [this]; nlinarith
  have hz : zq l M ≤ 2 ^ (l.length + 1) * (4 * t) := by
    have h0 : 0 ≤ zq l M := zetaTruncField_nonneg _ _
    refine (pow_le_pow_iff_left₀ h0 (by positivity) (two_ne_zero)).1 ?_
    calc zq l M ^ 2 ≤ 4 ^ (l.length + 1) * (((M : ℕ) : ℚ) + 1) := hsq
      _ ≤ 4 ^ (l.length + 1) * (4 * t ^ 2 * 4) := by gcongr
      _ = (2 ^ (l.length + 1) * (4 * t)) ^ 2 := by
          rw [mul_pow, show (4 : ℚ) ^ (l.length + 1) = (2 ^ (l.length + 1)) ^ 2 by
            rw [← pow_mul, mul_comm, pow_mul]; norm_num]
          ring
  have hzn : 0 ≤ zq l n := zetaTruncField_nonneg _ _
  calc mzvTerm s l n = 1 / ((n : ℚ) + 1) ^ s * zq l n := rfl
    _ ≤ 1 / (t ^ 2) ^ 2 * (2 ^ (l.length + 1) * (4 * t)) := by
        gcongr
        exact hM.trans hz
    _ = 2 ^ (l.length + 3) / t ^ 3 := by
        have htinv : t * t⁻¹ = 1 := mul_inv_cancel₀ ht0.ne'
        linear_combination (2 ^ (l.length + 3) * t⁻¹ ^ 3) * htinv

/-- **One block.** `Σ_{4ᵇ ≤ n < 4ᵇ⁺¹} (n+1)^{-s} ζ_n(l) ≤ 3 · 2^{k+3} / 2ᵇ`. -/
theorem block_le (hs : 2 ≤ s) (hl : ∀ t ∈ l, 1 ≤ t) (b : ℕ) :
    ∑ n ∈ Ico (4 ^ b) (4 ^ (b + 1)), mzvTerm s l n ≤ 3 * 2 ^ (l.length + 3) / (2 : ℚ) ^ b := by
  have hle : 4 ^ b ≤ 4 ^ (b + 1) := Nat.pow_le_pow_right (by norm_num) (by omega)
  calc ∑ n ∈ Ico (4 ^ b) (4 ^ (b + 1)), mzvTerm s l n
      ≤ ∑ n ∈ Ico (4 ^ b) (4 ^ (b + 1)), 2 ^ (l.length + 3) / ((2 : ℚ) ^ b) ^ 3 :=
        sum_le_sum fun n hn => by
          rw [mem_Ico] at hn
          exact mzvTerm_le hs hl hn.1 hn.2
    _ = ((4 ^ (b + 1) - 4 ^ b : ℕ) : ℚ) * (2 ^ (l.length + 3) / ((2 : ℚ) ^ b) ^ 3) := by
        rw [sum_const, Nat.card_Ico, nsmul_eq_mul]
    _ = 3 * 2 ^ (l.length + 3) / (2 : ℚ) ^ b := by
        rw [Nat.cast_sub hle]
        have h4 : ∀ c : ℕ, ((4 ^ c : ℕ) : ℚ) = ((2 : ℚ) ^ c) ^ 2 := fun c => by
          rw [← pow_mul, mul_comm, pow_mul]; norm_num
        rw [h4, h4, pow_succ (2 : ℚ) b]
        have ht : (2 : ℚ) ^ b * ((2 : ℚ) ^ b)⁻¹ = 1 := mul_inv_cancel₀ (by positivity)
        generalize (2 : ℚ) ^ b = t at ht ⊢
        linear_combination (3 * 2 ^ (l.length + 3) * t⁻¹ * (t * t⁻¹ + 1)) * ht

/-- **The blocks telescope.** -/
theorem blocks_le (hs : 2 ≤ s) (hl : ∀ t ∈ l, 1 ≤ t) (B : ℕ) : ∀ j : ℕ,
    ∑ n ∈ Ico (4 ^ B) (4 ^ (B + j)), mzvTerm s l n ≤
      3 * 2 ^ (l.length + 4) * (1 / (2 : ℚ) ^ B - 1 / (2 : ℚ) ^ (B + j))
  | 0 => by simp
  | j + 1 => by
    have hle1 : 4 ^ B ≤ 4 ^ (B + j) := Nat.pow_le_pow_right (by norm_num) (by omega)
    have hle2 : 4 ^ (B + j) ≤ 4 ^ (B + j + 1) := Nat.pow_le_pow_right (by norm_num) (by omega)
    rw [show B + (j + 1) = B + j + 1 by omega, ← sum_Ico_consecutive _ hle1 hle2]
    have h1 := blocks_le hs hl B j
    have h2 := block_le hs hl (B + j)
    have e : 3 * 2 ^ (l.length + 4) * (1 / (2 : ℚ) ^ B - 1 / (2 : ℚ) ^ (B + j + 1)) =
        3 * 2 ^ (l.length + 4) * (1 / (2 : ℚ) ^ B - 1 / (2 : ℚ) ^ (B + j)) +
          3 * 2 ^ (l.length + 3) / (2 : ℚ) ^ (B + j) := by
      rw [pow_succ (2 : ℚ) (B + j), pow_succ (2 : ℚ) (l.length + 3)]
      ring
    rw [e]
    linarith

/-- The rate `3 · 2^{k+5} / 2^{⌊log₄ N⌋}`. -/
def mzvRate (k N : ℕ) : ℚ := 3 * 2 ^ (k + 5) / (2 : ℚ) ^ Nat.log 4 N

/-- **The tail of `ζ(s :: l)`.** -/
theorem tail_le (hs : 2 ≤ s) (hl : ∀ t ∈ l, 1 ≤ t) {N M : ℕ} (h : N ≤ M) :
    |zq (s :: l) M - zq (s :: l) N| ≤ mzvRate l.length N := by
  rw [zq_cons_eq_sum, zq_cons_eq_sum, ← sum_Ico_eq_sub _ h]
  rw [abs_of_nonneg (sum_nonneg fun n _ => mzvTerm_nonneg s l n)]
  have hnn : ∀ n ∈ Ico (4 ^ Nat.log 4 N) (4 ^ (Nat.log 4 N + M)), 0 ≤ mzvTerm s l n :=
    fun n _ => mzvTerm_nonneg s l n
  have hM : M ≤ 4 ^ (Nat.log 4 N + M) :=
    (Nat.lt_pow_self (by norm_num : 1 < 4)).le.trans
      (Nat.pow_le_pow_right (by norm_num) (by omega))
  have hb := blocks_le hs hl (Nat.log 4 N) M
  have hpos : (0 : ℚ) ≤ 1 / (2 : ℚ) ^ (Nat.log 4 N + M) := by positivity
  have hB : ∑ n ∈ Ico (4 ^ Nat.log 4 N) (4 ^ (Nat.log 4 N + M)), mzvTerm s l n ≤
      3 * 2 ^ (l.length + 4) / (2 : ℚ) ^ Nat.log 4 N := by
    have := hb; rw [mul_sub] at this
    have e : 3 * 2 ^ (l.length + 4) * (1 / (2 : ℚ) ^ Nat.log 4 N) =
      3 * 2 ^ (l.length + 4) / (2 : ℚ) ^ Nat.log 4 N := by ring
    have : 0 ≤ 3 * 2 ^ (l.length + 4) * (1 / (2 : ℚ) ^ (Nat.log 4 N + M)) := by positivity
    linarith
  have hrate : 3 * 2 ^ (l.length + 4) / (2 : ℚ) ^ Nat.log 4 N + 1 ≤ mzvRate l.length N ∨
      0 < N := by
    rcases Nat.eq_zero_or_pos N with h0 | h0
    · left; subst h0; simp [mzvRate]; norm_num [pow_succ]
      have : (1 : ℚ) ≤ 2 ^ l.length := one_le_pow₀ (by norm_num)
      nlinarith
    · right; exact h0
  have hhalf : 3 * 2 ^ (l.length + 4) / (2 : ℚ) ^ Nat.log 4 N ≤ mzvRate l.length N := by
    unfold mzvRate
    have : (0 : ℚ) < 2 ^ Nat.log 4 N := by positivity
    rw [div_le_div_iff_of_pos_right this]
    have : (0 : ℚ) ≤ 2 ^ (l.length + 4) := by positivity
    rw [pow_succ (2 : ℚ) (l.length + 4)]; nlinarith
  rcases Nat.eq_zero_or_pos N with h0 | h0
  · subst h0
    -- the first term, then the blocks from `1 = 4⁰`
    rcases Nat.eq_zero_or_pos M with hM0 | hM0
    · subst hM0; simp [mzvRate]
    rw [← sum_Ico_consecutive _ (Nat.zero_le 1) hM0, Nat.Ico_succ_singleton, sum_singleton]
    have ht0 : mzvTerm s l 0 ≤ 1 := by
      unfold mzvTerm
      cases l with
      | nil => simp [zq]
      | cons a l' => simp [zq]
    have hsub : Ico 1 M ⊆ Ico (4 ^ Nat.log 4 0) (4 ^ (Nat.log 4 0 + M)) := by
      intro n hn; rw [mem_Ico] at hn ⊢; simp at hM ⊢; omega
    have := sum_le_sum_of_subset_of_nonneg hsub fun n _ _ => mzvTerm_nonneg s l n
    rcases hrate with hr | hr
    · linarith
    · omega
  · have hsub : Ico N M ⊆ Ico (4 ^ Nat.log 4 N) (4 ^ (Nat.log 4 N + M)) := by
      intro n hn; rw [mem_Ico] at hn ⊢
      exact ⟨(Nat.pow_log_le_self 4 h0.ne').trans hn.1, hn.2.trans_le hM⟩
    have := sum_le_sum_of_subset_of_nonneg hsub fun n _ _ => mzvTerm_nonneg s l n
    linarith

theorem mzvRate_small (k : ℕ) (ε : ℚ) (hε : 0 < ε) : ∃ N, mzvRate k N < ε := by
  obtain ⟨j, hj⟩ := pow_unbounded_of_one_lt (3 * 2 ^ (k + 5) / ε) (by norm_num : (1 : ℚ) < 2)
  refine ⟨4 ^ j, ?_⟩
  rw [mzvRate, Nat.log_pow (by norm_num) j]
  have h2 : (0 : ℚ) < 2 ^ j := by positivity
  rw [div_lt_iff₀ h2]
  rw [div_lt_iff₀ hε] at hj
  linarith

end Tail

/-! ## The adelic step -/

/-- Stage `N` of the `X`-adic tower of `ζ(s :: l)`: `Σ_{n<N} (n+1)^{-s} ζ_n(l) Xⁿ`. -/
noncomputable def mzvPoly (s : ℕ) (l : List ℕ) (N : ℕ) : ℚ[X] :=
  ∑ n ∈ range N, C (mzvTerm s l n) * X ^ n

/-- **Finite places.** -/
noncomputable def mzvTower (s : ℕ) (l : List ℕ) : AdicCut ℚ[X] where
  ideal := xIdeal
  ideal_anti := xIdeal_anti
  stage := mzvPoly s l
  compat n := by
    rw [mzvPoly, mzvPoly, sum_range_succ, add_sub_cancel_left]
    exact Ideal.mul_mem_left _ _ (Ideal.subset_span rfl)

theorem eval_mzvPoly (s : ℕ) (l : List ℕ) (N : ℕ) : (mzvPoly s l N).eval 1 = zq (s :: l) N := by
  simp [mzvPoly, eval_finset_sum, zq_cons_eq_sum]

/-- **The adelic step of `ζ(s :: l)`**, for `s ≥ 2` and letters of `l` at least `1`:
evaluation at `X = 1`, tail rate `3 · 2^{k+5} / 2^{⌊log₄ N⌋}`. -/
noncomputable def mzvStep (s : ℕ) (l : List ℕ) (hs : 2 ≤ s) (hl : ∀ t ∈ l, 1 ≤ t) :
    AdelicStep ℚ[X] ℚ where
  tower := mzvTower s l
  real := evalRingHom 1
  rate := mzvRate l.length
  tail n m hnm := by
    show |(mzvPoly s l m).eval 1 - (mzvPoly s l n).eval 1| ≤ _
    rw [eval_mzvPoly, eval_mzvPoly]
    exact tail_le hs hl hnm
  rate_small := mzvRate_small l.length

theorem mzvStep_realStage (s : ℕ) (l : List ℕ) (hs : 2 ≤ s) (hl : ∀ t ∈ l, 1 ≤ t) (N : ℕ) :
    (mzvStep s l hs hl).realStage N = zq (s :: l) N :=
  eval_mzvPoly s l N

/-- The located cut of `ζ(s :: l)`. -/
noncomputable def mzvCut (s : ℕ) (l : List ℕ) (hs : 2 ≤ s) (hl : ∀ t ∈ l, 1 ≤ t) : Cut ℚ :=
  (mzvStep s l hs hl).realCut

theorem mzvCut_located (s : ℕ) (l : List ℕ) (hs : 2 ≤ s) (hl : ∀ t ∈ l, 1 ≤ t) :
    (mzvCut s l hs hl).Located :=
  (mzvStep s l hs hl).located

end QOU.Core.MZVStep
