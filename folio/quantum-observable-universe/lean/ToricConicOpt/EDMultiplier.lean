/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import ToricConicOpt.LagrangianCollisionFlow
import Mathlib.Algebra.Order.Ring.Pow
import Mathlib.Order.Monotone.Basic
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.LinearCombination

/-!
# Algebraic Exceptional-Divisor Ray Selection & Polynomial Kernel Bounds

Core, over a linearly ordered commutative ring, of `QOU.Optimization.EDMultiplier`:

* `quad_le_pow` — second-order binomial lower bound `2 (1 + n s) + n(n−1) s² ≤ 2 (1 + s)^n` for `0 ≤ s`.
* `kernel_upper_lt_one_of_far` and `kernel_lower_gt_one_of_near` — explicit polynomial outer/inner
  threshold bounds, with `s` in the role of `γ²/4` (`4 s = γ²`).
* `ray_mem_cell_below`, `ray_mem_cell_above`, `active_le`, `dual_monotoneOn_ray` — exact cell
  membership and concavity monotonicity along the dual-optimum ray `t • μ★` over any strict
  linearly ordered commutative ring `K`.
* `peakMultiplierOf` / `edMultiplierOf` — parameterized ray multipliers for any overlap/kernel
  weight family.

The trigonometric spin-coherent overlap specialization (`Real.cos`, `Real.sin`, `Real.pi`,
`Tendsto`) lives in `QOU.Transcendental.ToricConicOpt.EDMultiplierReal` (`epic qou-dk7p`).
-/

set_option autoImplicit false

namespace QOU.Optimization.EDMultiplier

open QOU.Optimization.LagrangianCollisionFlow

section OrderedRingBounds

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- `2 (1+s)^n ≥ 2 (1 + n s) + n(n−1) s²` for `s ≥ 0`. -/
theorem quad_le_pow {s : K} (hs : 0 ≤ s) (n : ℕ) :
    2 * (1 + (n : K) * s) + (n : K) * ((n : K) - 1) * s ^ 2 ≤ 2 * (1 + s) ^ n := by
  induction n with
  | zero => simp
  | succ k ih =>
    have hkk : (0 : K) ≤ (k : K) * ((k : K) - 1) := by
      rcases Nat.eq_zero_or_pos k with h | h
      · simp [h]
      · have : (1 : K) ≤ k := by exact_mod_cast h
        nlinarith
    have hstep := mul_le_mul_of_nonneg_right ih (by linarith : 0 ≤ 1 + s)
    have hs3 := mul_nonneg hkk (pow_nonneg hs 3)
    push_cast
    rw [pow_succ (1 + s) k]
    linarith

/-- Algebraic outer-radius bound: with `4 s = γ²`, any kernel value with
`kval (1 + s)^n ≤ n + 1` satisfies `kval < 1` once `32 < (n − 1) γ⁴`. -/
theorem kernel_upper_lt_one_of_far {n : ℕ} {γ s kval : K} (hsγ : 4 * s = γ ^ 2)
    (hle : kval * (1 + s) ^ n ≤ (n : K) + 1)
    (hfar : 32 < ((n : K) - 1) * γ ^ 4) : kval < 1 := by
  have hs : 0 ≤ s := by nlinarith [sq_nonneg γ]
  have hg4 : γ ^ 4 = 16 * s ^ 2 := by linear_combination (-(γ ^ 2) - 4 * s) * hsγ
  rw [hg4] at hfar
  have hs2 : 2 < ((n : K) - 1) * s ^ 2 := by linarith
  have hn1 : 0 < (n : K) - 1 := by
    by_contra h
    push_neg at h
    nlinarith [sq_nonneg s]
  have hn0 : (0 : K) < n := by linarith
  have hbig : (n : K) + 1 < (1 + s) ^ n := by
    nlinarith [quad_le_pow hs n, mul_nonneg hn0.le hs, mul_pos hn0 (sub_pos.mpr hs2)]
  have hpos : 0 < (1 + s) ^ n := by positivity
  by_contra h
  push_neg at h
  linarith [mul_le_mul_of_nonneg_right h hpos.le]

/-- Algebraic inner-radius bound: with `4 s = γ²`, if `1 - s ≤ p1` and `p1 ^ n ≤ pval`, then
`1 ≤ n` and `(n + 1) γ² < 4` imply `1 < (n + 1) * pval`. -/
theorem kernel_lower_gt_one_of_near {n : ℕ} (hn : 1 ≤ n) {γ s p1 pval : K}
    (hsγ : 4 * s = γ ^ 2) (hnear : ((n : K) + 1) * γ ^ 2 < 4)
    (hc2 : 1 - s ≤ p1) (hp : p1 ^ n ≤ pval) : 1 < ((n : K) + 1) * pval := by
  have hn1 : (1 : K) ≤ n := by exact_mod_cast hn
  have hs : 0 ≤ s := by nlinarith [sq_nonneg γ]
  have hns : ((n : K) + 1) * s < 1 := by rw [← hsγ] at hnear; linarith
  have hs1 : s < 1 := by nlinarith
  have hb : 1 + (n : K) * (-s) ≤ (1 + -s) ^ n := one_add_mul_le_pow (by linarith) n
  have hpow : (1 + -s) ^ n ≤ pval :=
    le_trans (pow_le_pow_left₀ (by linarith) (by linarith) n) hp
  calc (1 : K) < ((n : K) + 1) * (1 + (n : K) * (-s)) := by nlinarith
    _ ≤ ((n : K) + 1) * pval := mul_le_mul_of_nonneg_left (hb.trans hpow) (by linarith)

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
  intro t₁ _ t₂ ht₂ h12
  -- a word `j` active at `t₂ • μ★`; its reading `μ★ ⬝ x j` is either `≤ 0` or `≥ 0`
  obtain ⟨j, hj⟩ := exists_active c x (t₂ • μs)
  have h1 := dual_le c x (t₁ • μs) j
  have h2 := (hmax (t₁ • μs)).trans (dual_le c x μs j)
  simp only
  rw [hj]
  rw [smul_dotProduct, smul_eq_mul] at h1 ⊢
  rcases le_total (μs ⬝ᵥ x j) 0 with h | h
  · nlinarith [mul_nonneg_of_nonpos_of_nonpos (sub_nonpos.mpr h12) h]
  · nlinarith [mul_nonneg (sub_nonneg.mpr ht₂.2) h]

omit [Fintype ι] [Nonempty ι] in
/-- **The dual function along a ray**, every item of `prop:lagrangian-dual-ray-cells`. Items 1 to 3 are the polynomial
bounds, items 4 and 5 the cells below and beyond `μ★` for any index set, and item 6 the monotonicity on the segment. -/
theorem lagrangian_dual_ray_cells :
    (∀ s : K, 0 ≤ s → ∀ n : ℕ,
      2 * (1 + (n : K) * s) + (n : K) * ((n : K) - 1) * s ^ 2 ≤ 2 * (1 + s) ^ n) ∧
    (∀ (n : ℕ) (γ s κ : K), 4 * s = γ ^ 2 → κ * (1 + s) ^ n ≤ (n : K) + 1 →
      32 < ((n : K) - 1) * γ ^ 4 → κ < 1) ∧
    (∀ (n : ℕ), 1 ≤ n → ∀ γ s p₁ p : K, 4 * s = γ ^ 2 → ((n : K) + 1) * γ ^ 2 < 4 → 1 - s ≤ p₁ → p₁ ^ n ≤ p →
      1 < ((n : K) + 1) * p) ∧
    (∀ (c : ι → K) (x : ι → Fin m → K) (μs : Fin m → K),
      (∀ a, (∀ j, j ≠ a → c a < c j) → (∀ j, c a - μs ⬝ᵥ x a ≤ c j - μs ⬝ᵥ x j) →
        ∀ t : K, 0 ≤ t → t < 1 → t • μs ∈ cell c x a) ∧
      ∀ i, (∀ j, c i - μs ⬝ᵥ x i ≤ c j - μs ⬝ᵥ x j) → (∀ j, j ≠ i → μs ⬝ᵥ x j < μs ⬝ᵥ x i) →
        ∀ t : K, 1 < t → t • μs ∈ cell c x i) ∧
    ∀ [Fintype ι] [Nonempty ι] (c : ι → K) (x : ι → Fin m → K) (μs : Fin m → K),
      (∀ ν, dual c x ν ≤ dual c x μs) → MonotoneOn (fun t : K => dual c x (t • μs)) (Set.Icc 0 1) :=
  ⟨fun _ hs n => quad_le_pow hs n, fun _ _ _ _ h1 h2 h3 => kernel_upper_lt_one_of_far h1 h2 h3,
    fun _ hn _ _ _ _ h1 h2 h3 h4 => kernel_lower_gt_one_of_near hn h1 h2 h3 h4,
    fun _ _ _ => ⟨fun _ h1 h2 _ h3 h4 => ray_mem_cell_below h1 h2 h3 h4,
      fun _ h1 h2 _ h3 => ray_mem_cell_above h1 h2 h3⟩,
    fun _ _ _ h => dual_monotoneOn_ray h⟩

end OrderedRingBounds

end QOU.Optimization.EDMultiplier
