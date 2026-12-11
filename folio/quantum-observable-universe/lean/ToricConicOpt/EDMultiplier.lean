/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import ToricConicOpt.LagrangianCollisionFlow
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Algebra.Order.Field.Power
import Mathlib.Algebra.Order.Ring.Pow
import Mathlib.Order.Monotone.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-!
# Algebraic Exceptional-Divisor Ray Selection & Polynomial Kernel Bounds

Ordered-field core of `QOU.Optimization.EDMultiplier`:

* `quad_le_pow` — second-order binomial lower bound `1 + n s + n(n−1)/2 s² ≤ (1 + s)^n` for `0 ≤ s`.
* `kernel_upper_lt_one_of_far` and `kernel_lower_gt_one_of_near` — explicit polynomial outer/inner
  threshold bounds from rational envelopes.
* `ray_mem_cell_below`, `ray_mem_cell_above`, `active_le`, `dual_monotoneOn_ray` — exact cell
  membership and concavity monotonicity along the dual-optimum ray `t • μ★` over any strict
  ordered field `K`.
* `peakMultiplierOf` / `edMultiplierOf` — parameterized ray multipliers for any overlap/kernel
  weight family.

The trigonometric spin-coherent overlap specialization (`Real.cos`, `Real.sin`, `Real.pi`,
`Tendsto`) lives in `QOU.Transcendental.ToricConicOpt.EDMultiplierReal` (`epic qou-dk7p`).
-/

set_option autoImplicit false

namespace QOU.Optimization.EDMultiplier

open Matrix
open QOU.Optimization.LagrangianCollisionFlow

section OrderedFieldBounds

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- `(1+s)^n ≥ 1 + n s + n(n−1)/2 s²` for `s ≥ 0`. -/
theorem quad_le_pow {s : K} (hs : 0 ≤ s) (n : ℕ) :
    1 + (n : K) * s + (n : K) * ((n : K) - 1) / 2 * s ^ 2 ≤ (1 + s) ^ n := by
  induction n with
  | zero => simp
  | succ k ih =>
    have h1 : 0 ≤ 1 + s := by linarith
    have hkk : (0 : K) ≤ (k : K) * ((k : K) - 1) := by
      rcases Nat.eq_zero_or_pos k with h | h
      · simp [h]
      · have : (1 : K) ≤ k := by exact_mod_cast h
        nlinarith
    have hstep := mul_le_mul_of_nonneg_right ih h1
    have hs3 : 0 ≤ (k : K) * ((k : K) - 1) / 2 * s ^ 3 := by positivity
    have hp : (1 + s) ^ (k + 1) = (1 + s) ^ k * (1 + s) := pow_succ (1 + s) k
    push_cast
    have expand : (1 + (k : K) * s + (k : K) * ((k : K) - 1) / 2 * s ^ 2) * (1 + s)
        = 1 + ((k : K) + 1) * s + ((k : K) + 1) * ((k : K) + 1 - 1) / 2 * s ^ 2
          + (k : K) * ((k : K) - 1) / 2 * s ^ 3 := by ring
    linarith [hstep, hs3, expand, hp]

/-- Algebraic outer-radius bound: any kernel value `kval ≤ (n + 1)(1 + γ²/4)^{-n}` satisfies
`kval < 1` once `32 < (n − 1) γ⁴`. -/
theorem kernel_upper_lt_one_of_far {n : ℕ} {γ kval : K}
    (hle : kval ≤ ((n : K) + 1) * (1 / (1 + γ ^ 2 / 4)) ^ n)
    (hfar : 32 < ((n : K) - 1) * γ ^ 4) : kval < 1 := by
  set s := γ ^ 2 / 4 with hs_def
  have hs : 0 ≤ s := by positivity
  have hg4 : 0 ≤ γ ^ 4 := by positivity
  have hn1 : 0 < (n : K) - 1 := by
    by_contra h
    push_neg at h
    nlinarith
  have hq := quad_le_pow hs n
  have hs2 : 2 < ((n : K) - 1) * s ^ 2 := by
    have : s ^ 2 = γ ^ 4 / 16 := by rw [hs_def]; ring
    rw [this]; linarith
  have hbig : (n : K) + 1 < (1 + s) ^ n := by
    have hn0 : (0 : K) < n := by linarith
    nlinarith [mul_nonneg hn0.le hs]
  have hpos : 0 < (1 + s) ^ n := by positivity
  calc kval ≤ ((n : K) + 1) * (1 / (1 + γ ^ 2 / 4)) ^ n := hle
    _ = ((n : K) + 1) / (1 + s) ^ n := by rw [div_pow, one_pow, mul_one_div]
    _ < 1 := by rw [div_lt_one hpos]; exact hbig

/-- Algebraic inner-radius bound: if `1 - γ²/4 ≤ p1` and `p1 ^ n ≤ pval`, then `1 ≤ n` and
`(n + 1) γ² < 4` imply `1 < (n + 1) * pval`. -/
theorem kernel_lower_gt_one_of_near {n : ℕ} (hn : 1 ≤ n) {γ p1 pval : K}
    (hnear : ((n : K) + 1) * γ ^ 2 < 4)
    (hc2 : 1 - γ ^ 2 / 4 ≤ p1)
    (hp : p1 ^ n ≤ pval) : 1 < ((n : K) + 1) * pval := by
  have hn1 : (1 : K) ≤ n := by exact_mod_cast hn
  have hg2 : 0 ≤ γ ^ 2 := sq_nonneg γ
  have hg2' : γ ^ 2 < 2 := by nlinarith
  have hb : 1 + (n : K) * (-(γ ^ 2 / 4)) ≤ (1 + -(γ ^ 2 / 4)) ^ n :=
    one_add_mul_le_pow (by linarith) n
  have hpow : (1 - γ ^ 2 / 4) ^ n ≤ pval :=
    le_trans (pow_le_pow_left₀ (by linarith) hc2 n) hp
  have hov : 1 - (n : K) * (γ ^ 2 / 4) ≤ pval := by
    have e : (1 + -(γ ^ 2 / 4)) = 1 - γ ^ 2 / 4 := by ring
    rw [e] at hb; linarith
  have hpos : (0 : K) < n + 1 := by linarith
  calc (1 : K) < ((n : K) + 1) * (1 - (n : K) * (γ ^ 2 / 4)) := by nlinarith
    _ ≤ ((n : K) + 1) * pval := mul_le_mul_of_nonneg_left hov hpos.le

variable {ι : Type*} [Fintype ι] [Nonempty ι] {m : ℕ}

/-- Parameterized peak-normalised multiplier `p_n(γ) • μ★`. -/
def peakMultiplierOf (p : ℕ → K → K) (μs : Fin m → K) (n : ℕ) (γ : K) : Fin m → K :=
  p n γ • μs

/-- Parameterized kernel-normalised multiplier `K_n(γ) • μ★`. -/
def edMultiplierOf (k : ℕ → K → K) (μs : Fin m → K) (n : ℕ) (γ : K) : Fin m → K :=
  k n γ • μs

omit [Fintype ι] [Nonempty ι] in
/-- Below `μ★`: the strictly cheapest word `a`, if still active at `μ★`, is
the unique active word on the whole segment `[0, μ★)`. -/
theorem ray_mem_cell_below {c : ι → K} {x : ι → Fin m → K} {a : ι} {μs : Fin m → K}
    (hcheap : ∀ j, j ≠ a → c a < c j)
    (hact : ∀ j, c a - μs ⬝ᵥ x a ≤ c j - μs ⬝ᵥ x j)
    {t : K} (ht0 : 0 ≤ t) (ht1 : t < 1) : t • μs ∈ cell c x a := by
  intro j hj
  have h0 := hcheap j hj
  have h1 := hact j
  rw [smul_dotProduct, smul_dotProduct, smul_eq_mul, smul_eq_mul]
  have e : (c j - t * (μs ⬝ᵥ x j)) - (c a - t * (μs ⬝ᵥ x a))
      = (1 - t) * (c j - c a) + t * ((c j - μs ⬝ᵥ x j) - (c a - μs ⬝ᵥ x a)) := by ring
  have : 0 < (1 - t) * (c j - c a) := mul_pos (by linarith) (by linarith)
  have : 0 ≤ t * ((c j - μs ⬝ᵥ x j) - (c a - μs ⬝ᵥ x a)) := mul_nonneg ht0 (by linarith)
  linarith

omit [Fintype ι] [Nonempty ι] in
/-- Beyond `μ★`: a word `i` active at `μ★` whose reading `μ★ ⬝ x i` strictly
dominates every other word's is the unique active word for every `t > 1`. -/
theorem ray_mem_cell_above {c : ι → K} {x : ι → Fin m → K} {i : ι} {μs : Fin m → K}
    (hact : ∀ j, c i - μs ⬝ᵥ x i ≤ c j - μs ⬝ᵥ x j)
    (hdom : ∀ j, j ≠ i → μs ⬝ᵥ x j < μs ⬝ᵥ x i)
    {t : K} (ht : 1 < t) : t • μs ∈ cell c x i := by
  intro j hj
  have h1 := hact j
  have h2 := hdom j hj
  rw [smul_dotProduct, smul_dotProduct, smul_eq_mul, smul_eq_mul]
  have e : (c j - t * (μs ⬝ᵥ x j)) - (c i - t * (μs ⬝ᵥ x i))
      = ((c j - μs ⬝ᵥ x j) - (c i - μs ⬝ᵥ x i)) + (t - 1) * (μs ⬝ᵥ x i - μs ⬝ᵥ x j) := by ring
  have : 0 < (t - 1) * (μs ⬝ᵥ x i - μs ⬝ᵥ x j) := mul_pos (by linarith) (by linarith)
  linarith

/-- `i` active at `μ★`, in the `∀ j` form used above. -/
theorem active_le {c : ι → K} {x : ι → Fin m → K} {μs : Fin m → K} {i : ι}
    (h : Active c x μs i) (j : ι) : c i - μs ⬝ᵥ x i ≤ c j - μs ⬝ᵥ x j := by
  rw [← h]; exact dual_le c x μs j

/-- **The dual value increases along the segment to a maximiser.** -/
theorem dual_monotoneOn_ray {c : ι → K} {x : ι → Fin m → K} {μs : Fin m → K}
    (hmax : ∀ ν, dual c x ν ≤ dual c x μs) :
    MonotoneOn (fun t : K => dual c x (t • μs)) (Set.Icc 0 1) := by
  intro t₁ ht₁ t₂ ht₂ h12
  simp only
  rcases eq_or_lt_of_le ht₁.2 with h | h
  · have : t₂ = 1 := le_antisymm ht₂.2 (h ▸ h12)
    rw [h, this]
  · set a := (1 - t₂) / (1 - t₁)
    set b := (t₂ - t₁) / (1 - t₁)
    have hd : 0 < 1 - t₁ := by linarith
    have ha : 0 ≤ a := div_nonneg (by linarith [ht₂.2]) hd.le
    have hb : 0 ≤ b := div_nonneg (by linarith) hd.le
    have hab : a + b = 1 := by
      simp only [a, b]; field_simp; ring
    have hv : a • (t₁ • μs) + b • μs = t₂ • μs := by
      rw [smul_smul, ← add_smul]
      congr 1
      simp only [a, b]; field_simp; ring
    have hc := dual_concave c x (t₁ • μs) μs ha hb hab
    rw [hv] at hc
    have hm := mul_le_mul_of_nonneg_left (hmax (t₁ • μs)) hb
    have ha' : a = 1 - b := by linarith
    rw [ha'] at hc
    nlinarith

end OrderedFieldBounds

end QOU.Optimization.EDMultiplier
