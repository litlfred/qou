import MathlibExt.QStep

/-!
# The two-variable quantum integer

Basic facts about `QStep.qIntSym q p n = Σ_{i<n} q^i p^(n-1-i)`, over any commutative ring. No
relation between `q` and `p` is assumed except where a statement names it; `p = q⁻¹` gives the
symmetric quantum integer `[n]_q = q^{n-1} + q^{n-3} + ⋯ + q^{1-n}`.

* `qIntSym_add_two`: the three-term recursion;
* `pow_mul_qIntSym`: `q^{n-1} [n]_q = 1 + q² + ⋯ + q^{2(n-1)}`;
* `qIntSym_eq_sum_zpow`: the sum of powers `q^{n-1-2k}` for a unit `q`;
* `map_qIntSym`: ring homomorphisms commute with `[n]`.

Refs: [kassel1995] §VI.1.
-/

set_option autoImplicit false

namespace QStep

variable {R : Type*} [CommRing R]

@[simp] theorem qIntSym_zero (q qinv : R) : qIntSym q qinv 0 = 0 := rfl

@[simp] theorem qIntSym_one (q qinv : R) : qIntSym q qinv 1 = 1 := by simp [qIntSym]

/-- `[n + 2]_q + q q⁻¹ [n]_q = (q + q⁻¹) [n + 1]_q`, for any two elements `q`, `q⁻¹`. -/
theorem qIntSym_add_two (q qinv : R) (n : ℕ) :
    qIntSym q qinv (n + 2) + q * qinv * qIntSym q qinv n = (q + qinv) * qIntSym q qinv (n + 1) := by
  rw [qIntSym_succ q qinv (n + 1), qIntSym_succ q qinv n]; ring

/-- `q^{n-1} [n]_q = 1 + q² + ⋯ + q^{2(n-1)}` when `q q⁻¹ = 1`. -/
theorem pow_mul_qIntSym {q qinv : R} (h : q * qinv = 1) (n : ℕ) :
    q ^ (n - 1) * qIntSym q qinv n = ∑ i ∈ Finset.range n, (q ^ 2) ^ i := by
  rw [qIntSym, Finset.mul_sum]
  refine Finset.sum_congr rfl fun i hi => ?_
  have hi' := Finset.mem_range.1 hi
  have e : q ^ (n - 1) = q ^ i * q ^ (n - 1 - i) := by rw [← pow_add]; congr 1; omega
  have e' : q ^ (n - 1 - i) * qinv ^ (n - 1 - i) = 1 := by rw [← mul_pow, h, one_pow]
  rw [e, ← pow_mul, two_mul, pow_add]
  linear_combination q ^ i * q ^ i * e'

/-- `[n]_q = q^{n-1} + q^{n-3} + ⋯ + q^{1-n}`, for a unit `q`. -/
theorem qIntSym_eq_sum_zpow (q : Rˣ) (n : ℕ) :
    qIntSym (q : R) (↑q⁻¹ : R) n
      = ∑ k ∈ Finset.range n, ((q ^ ((n : ℤ) - 1 - 2 * (k : ℤ)) : Rˣ) : R) := by
  rw [← qIntSym_swap, qIntSym]
  refine Finset.sum_congr rfl fun k hk => ?_
  have hk' := Finset.mem_range.1 hk
  rw [show (n : ℤ) - 1 - 2 * k = -(k : ℤ) + ((n - 1 - k : ℕ) : ℤ) by omega, zpow_add, zpow_neg,
    ← inv_zpow, zpow_natCast, zpow_natCast]
  push_cast
  rfl

/-- Ring homomorphisms commute with `[n]`. -/
theorem map_qIntSym {S : Type*} [CommRing S] (f : R →+* S) (q qinv : R) (n : ℕ) :
    f (qIntSym q qinv n) = qIntSym (f q) (f qinv) n := by
  simp [qIntSym]

end QStep
