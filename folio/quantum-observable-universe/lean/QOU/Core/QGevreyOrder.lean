/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Tactic

/-!
# q-Gevrey order: the ring-level part

**Algebraic part, moved out of `QOU.Transcendental.MathlibExt.QGevreyOrder`** (per-theorem
strangler, `skills/local/qou-lean-rules.md` §7c, §7e). Every declaration keeps its old name and
namespace; the transcendental module imports this one and keeps the orders, the logarithms and
the limits.

* `cauchyMul`: the Cauchy (convolution) product, over any semiring (was: a normed field).
* `cauchyMul_pos`, `term_le_cauchyMul`: positivity of the Cauchy product and domination of each
  term, over any strictly ordered semiring (was: `ℝ`).
* `c1InfMult`, `c1InfCoeff`: the C1 `∞`-side multiplier `1 + (q−1)qᵐ + (q−1)q²ᵐ` and its
  coefficients, over any commutative ring; `c1InfMult_lower`, `c1InfMult_upper`,
  `c1InfCoeff_pos`, `c1InfCoeff_lower`, `c1InfCoeff_upper`: the two-sided bounds
  `(q−1)ⁿ q^{n²} ≤ cₙ qⁿ ≤ (2q−1)ⁿ q^{n²}` on `q > 1`, over any linearly ordered commutative
  ring (was: `ℝ`).
* `slopeKCoeff`, `slopeKCoeff_sq_mul` (any commutative ring), `slopeKCoeff_pos` (any strictly
  ordered commutative ring, was: `ℝ`).

No `sorry`, no axiom, no empirical input.
-/

namespace QGevreyOrder

section Cauchy

variable {K : Type*} [Semiring K]

/-- The Cauchy (convolution) product of two coefficient sequences. -/
def cauchyMul (a b : ℕ → K) : ℕ → K :=
  fun n => ∑ k ∈ Finset.range (n + 1), a k * b (n - k)

end Cauchy

section CauchyPos

variable {K : Type*} [Semiring K] [PartialOrder K] [IsStrictOrderedRing K]

/-- The Cauchy product of positive sequences is positive. -/
theorem cauchyMul_pos {a b : ℕ → K} (ha0 : ∀ n, 0 < a n) (hb0 : ∀ n, 0 < b n) (n : ℕ) :
    0 < cauchyMul a b n :=
  Finset.sum_pos (fun i _ => mul_pos (ha0 i) (hb0 _))
    ⟨0, Finset.mem_range.mpr n.succ_pos⟩

/-- **The sum dominates each of its terms** — the one place positivity is used,
and the whole content of `noCancellation_of_pos`. -/
theorem term_le_cauchyMul {a b : ℕ → K} (ha0 : ∀ n, 0 < a n) (hb0 : ∀ n, 0 < b n)
    {k n : ℕ} (hk : k ≤ n) : a k * b (n - k) ≤ cauchyMul a b n :=
  Finset.single_le_sum (f := fun i => a i * b (n - i))
    (fun i _ => (mul_pos (ha0 i) (hb0 _)).le) (Finset.mem_range.mpr (Nat.lt_succ_of_le hk))

end CauchyPos

section C1InfOrder

variable {R : Type*} [CommRing R]

/-- The C1 `∞`-side per-step multiplier. -/
noncomputable def c1InfMult (q : R) (m : ℕ) : R :=
  1 + (q - 1) * q ^ m + (q - 1) * q ^ (2 * m)

/-- The C1 `∞`-side coefficients themselves. -/
noncomputable def c1InfCoeff (q : R) : ℕ → R
  | 0 => 1
  | (m + 1) => c1InfCoeff q m * c1InfMult q m

/-- Solution coefficients of the slope-`k` model `z^k σ f = f`, on the indices
`m = jk` where they are nonzero: `d_j := c_{jk}`, from `c_m = q^{m-k}c_{m-k}`. -/
noncomputable def slopeKCoeff (q : R) (k : ℕ) : ℕ → R
  | 0 => 1
  | (j + 1) => q ^ (k * j) * slopeKCoeff q k j

theorem slopeKCoeff_sq_mul (q : R) (k j : ℕ) :
    slopeKCoeff q k j * slopeKCoeff q k j * q ^ (k * j) = q ^ (k * (j * j)) := by
  induction j with
  | zero => simp [slopeKCoeff]
  | succ i ih =>
    have hexp : q ^ (k * ((i + 1) * (i + 1))) = q ^ (2 * (k * i)) * q ^ (k * (i * i)) * q ^ k := by
      rw [← pow_add, ← pow_add]; congr 1; ring
    calc slopeKCoeff q k (i + 1) * slopeKCoeff q k (i + 1) * q ^ (k * (i + 1))
        = q ^ (2 * (k * i)) * (slopeKCoeff q k i * slopeKCoeff q k i * q ^ (k * i)) * q ^ k := by
          rw [show slopeKCoeff q k (i + 1) = q ^ (k * i) * slopeKCoeff q k i from rfl,
              show k * (i + 1) = k * i + k by ring, pow_add, two_mul, pow_add]
          ring
      _ = q ^ (2 * (k * i)) * q ^ (k * (i * i)) * q ^ k := by rw [ih]
      _ = q ^ (k * ((i + 1) * (i + 1))) := hexp.symm

section Ordered

variable [LinearOrder R] [IsStrictOrderedRing R]

variable {q : R}

private lemma c1q_pos (hq : 1 < q) : 0 < q := lt_trans zero_lt_one hq

private lemma c1_one_le_qpow (hq : 1 < q) (m : ℕ) : (1:R) ≤ q ^ m := one_le_pow₀ hq.le

lemma c1InfMult_lower (hq : 1 < q) (m : ℕ) : (q - 1) * q ^ (2 * m) ≤ c1InfMult q m := by
  have h1 : (0:R) ≤ (q - 1) * q ^ m := by
    have := (c1_one_le_qpow hq m); nlinarith [c1q_pos hq]
  rw [c1InfMult]; linarith

lemma c1InfMult_upper (hq : 1 < q) (m : ℕ) : c1InfMult q m ≤ (2 * q - 1) * q ^ (2 * m) := by
  have hm : q ^ m ≤ q ^ (2 * m) := pow_le_pow_right₀ hq.le (by omega)
  have h1 : (1:R) ≤ q ^ (2 * m) := c1_one_le_qpow hq _
  have hq1 : (0:R) ≤ q - 1 := by linarith
  rw [c1InfMult]
  nlinarith [mul_le_mul_of_nonneg_left hm hq1]

lemma c1InfCoeff_pos (hq : 1 < q) (n : ℕ) : 0 < c1InfCoeff q n := by
  induction n with
  | zero => rw [c1InfCoeff]; norm_num
  | succ k ih =>
    have h := c1InfMult_lower hq k
    have h2 : (0:R) < (q - 1) * q ^ (2 * k) := by
      have := c1_one_le_qpow hq (2 * k); nlinarith
    rw [c1InfCoeff]
    exact mul_pos ih (lt_of_lt_of_le h2 h)

omit [IsStrictOrderedRing R] in
private lemma pow_sq_succ (hq : 1 < q) (k : ℕ) :
    q ^ ((k + 1) * (k + 1)) = q ^ (k * k) * q ^ (2 * k) * q := by
  rw [← pow_add, ← pow_succ]
  congr 1
  ring

/-- `(q−1)ⁿ q^{n²} ≤ cₙ qⁿ`. -/
lemma c1InfCoeff_lower (hq : 1 < q) (n : ℕ) :
    (q - 1) ^ n * q ^ (n * n) ≤ c1InfCoeff q n * q ^ n := by
  have hqp : (0:R) < q := c1q_pos hq
  have hA : (0:R) < q - 1 := by linarith
  induction n with
  | zero => rw [c1InfCoeff]; norm_num
  | succ k ih =>
    have hmul : (q - 1) * q ^ (2 * k) ≤ c1InfMult q k := c1InfMult_lower hq k
    have hnn1 : (0:R) ≤ (q - 1) * q ^ (2 * k) * q :=
      mul_nonneg (mul_nonneg hA.le (pow_nonneg hqp.le _)) hqp.le
    have hnn2 : (0:R) ≤ c1InfCoeff q k * q ^ k :=
      mul_nonneg (c1InfCoeff_pos hq k).le (pow_nonneg hqp.le _)
    calc (q - 1) ^ (k + 1) * q ^ ((k + 1) * (k + 1))
        = ((q - 1) ^ k * q ^ (k * k)) * ((q - 1) * q ^ (2 * k) * q) := by
          rw [pow_sq_succ hq k]; ring
      _ ≤ (c1InfCoeff q k * q ^ k) * ((q - 1) * q ^ (2 * k) * q) :=
          mul_le_mul_of_nonneg_right ih hnn1
      _ ≤ (c1InfCoeff q k * q ^ k) * (c1InfMult q k * q) :=
          mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right hmul hqp.le) hnn2
      _ = c1InfCoeff q (k + 1) * q ^ (k + 1) := by
          rw [show c1InfCoeff q (k + 1) = c1InfCoeff q k * c1InfMult q k from rfl,
              pow_succ]
          ring

/-- `cₙ qⁿ ≤ (2q−1)ⁿ q^{n²}`. -/
lemma c1InfCoeff_upper (hq : 1 < q) (n : ℕ) :
    c1InfCoeff q n * q ^ n ≤ (2 * q - 1) ^ n * q ^ (n * n) := by
  have hqp : (0:R) < q := c1q_pos hq
  have hB : (0:R) < 2 * q - 1 := by linarith
  induction n with
  | zero => rw [c1InfCoeff]; norm_num
  | succ k ih =>
    have hmul : c1InfMult q k ≤ (2 * q - 1) * q ^ (2 * k) := c1InfMult_upper hq k
    have hnn1 : (0:R) ≤ (2 * q - 1) * q ^ (2 * k) * q :=
      mul_nonneg (mul_nonneg hB.le (pow_nonneg hqp.le _)) hqp.le
    have hnn2 : (0:R) ≤ c1InfCoeff q k * q ^ k :=
      mul_nonneg (c1InfCoeff_pos hq k).le (pow_nonneg hqp.le _)
    calc c1InfCoeff q (k + 1) * q ^ (k + 1)
        = (c1InfCoeff q k * q ^ k) * (c1InfMult q k * q) := by
          rw [show c1InfCoeff q (k + 1) = c1InfCoeff q k * c1InfMult q k from rfl,
              pow_succ]
          ring
      _ ≤ (c1InfCoeff q k * q ^ k) * ((2 * q - 1) * q ^ (2 * k) * q) :=
          mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right hmul hqp.le) hnn2
      _ ≤ ((2 * q - 1) ^ k * q ^ (k * k)) * ((2 * q - 1) * q ^ (2 * k) * q) :=
          mul_le_mul_of_nonneg_right ih hnn1
      _ = (2 * q - 1) ^ (k + 1) * q ^ ((k + 1) * (k + 1)) := by
          rw [pow_sq_succ hq k]; ring

theorem slopeKCoeff_pos (q : R) (hq : 0 < q) (k j : ℕ) : 0 < slopeKCoeff q k j := by
  induction j with
  | zero => rw [slopeKCoeff]; norm_num
  | succ i ih =>
    rw [show slopeKCoeff q k (i + 1) = q ^ (k * i) * slopeKCoeff q k i from rfl]
    exact mul_pos (pow_pos hq _) ih

end Ordered

end C1InfOrder

end QGevreyOrder
