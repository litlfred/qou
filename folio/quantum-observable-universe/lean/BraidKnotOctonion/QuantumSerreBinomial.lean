import BraidKnotOctonion.QuantumSerreTensor
import MathlibExt.QuantumWeightModule

/-!
# The q-Serre element as a sum of q-binomial coefficients

`qSerre_eq_serre`: the product `∏_{t < m} (L_x - u^{m-1-2t} R_x) y` is
`Σ_r (-1)^r [m, r]_u x^{m-r} y x^r`, the usual form of the q-Serre relation, for every `m`.

**Proof.** By induction on `m`, `∏_{t < m} (L_x - c u^{-2t} R_x) y` is
`Σ_r (-c)^r u^{-r(m-1)} [m, r]_u x^{m-r} y x^r`; the step is the q-Pascal rule.

## Base ring (§7c)

Any commutative ring and any unit `u`.
-/

set_option autoImplicit false

namespace QOU.QuantumSerre

open QuantumWeight Finset

variable {K A : Type*} [CommRing K] [Ring A] [Algebra K A]

lemma qBinom_eq_zero (u : Kˣ) : ∀ n r : ℕ, n < r → qBinom u n r = 0
  | 0, r + 1, _ => rfl
  | n + 1, r + 1, h => by
    rw [qBinom, qBinom_eq_zero u n (r + 1) (by omega), qBinom_eq_zero u n r (by omega), mul_zero,
      mul_zero, add_zero]

/-- The coefficient of `x^{m-r} y x^r`. -/
private def cf (u : Kˣ) (c : K) (m r : ℕ) : K :=
  (-c) ^ r * ((u ^ (-(r : ℤ) * ((m : ℤ) - 1)) : Kˣ) : K) * qBinom u m r

private lemma cf_zero (u : Kˣ) (c : K) (m : ℕ) : cf u c m 0 = 1 := by
  cases m <;> simp [cf, qBinom]

private lemma cf_succ (u : Kˣ) (c : K) {m r : ℕ} (h : r ≤ m) :
    cf u c (m + 1) (r + 1) =
      cf u c m (r + 1) - c * ((u ^ (-2 * (m : ℤ)) : Kˣ) : K) * cf u c m r := by
  have hz (a b : ℤ) : ((u ^ a : Kˣ) : K) * (u ^ b : Kˣ) = (u ^ (a + b) : Kˣ) := by
    rw [zpow_add, Units.val_mul]
  have e1 : (u : K) ^ (r + 1) = ((u ^ ((r : ℤ) + 1) : Kˣ) : K) := by norm_cast
  have e2 : ((u⁻¹ : Kˣ) : K) ^ (m - r) = ((u ^ ((r : ℤ) - m) : Kˣ) : K) := by
    rw [← Units.val_pow_eq_pow_val, ← zpow_natCast, inv_zpow, ← zpow_neg, Nat.cast_sub h, neg_sub]
  have e3 : ((u ^ (-((r + 1 : ℕ) : ℤ) * (((m + 1 : ℕ) : ℤ) - 1)) : Kˣ) : K) *
      (u ^ ((r : ℤ) + 1) : Kˣ) = (u ^ (-((r + 1 : ℕ) : ℤ) * ((m : ℤ) - 1)) : Kˣ) := by
    rw [hz]; congr 2; push_cast; ring
  have e4 : ((u ^ (-((r + 1 : ℕ) : ℤ) * (((m + 1 : ℕ) : ℤ) - 1)) : Kˣ) : K) *
      (u ^ ((r : ℤ) - m) : Kˣ) =
      (u ^ (-2 * (m : ℤ)) : Kˣ) * (u ^ (-(r : ℤ) * ((m : ℤ) - 1)) : Kˣ) := by
    rw [hz, hz]; congr 2; push_cast; ring
  rw [cf, cf, cf, qBinom, e1, e2, pow_succ]
  linear_combination (-c) ^ r * (-c) * qBinom u m (r + 1) * e3 + (-c) ^ r * (-c) * qBinom u m r * e4

private lemma qProd_eq_sum (u : Kˣ) (c : K) (x y : A) : ∀ m : ℕ,
    qProd x (fun t => c * ((u ^ (-2 * (t : ℤ)) : Kˣ) : K)) m y =
      ∑ r ∈ range (m + 1), cf u c m r • (x ^ (m - r) * y * x ^ r)
  | 0 => by simp [qProd, cf_zero]
  | m + 1 => by
    have h0 : ∑ r ∈ range (m + 1), cf u c (m + 1) (r + 1) •
        (x ^ (m + 1 - (r + 1)) * y * x ^ (r + 1)) =
        ∑ r ∈ range m, cf u c m (r + 1) • (x ^ (m + 1 - (r + 1)) * y * x ^ (r + 1)) -
        ∑ r ∈ range (m + 1), (c * ((u ^ (-2 * (m : ℤ)) : Kˣ) : K) * cf u c m r) •
          (x ^ (m + 1 - (r + 1)) * y * x ^ (r + 1)) := by
      have h3 : cf u c m (m + 1) = 0 := by
        rw [cf, qBinom_eq_zero u m (m + 1) (by omega), mul_zero]
      rw [sum_congr rfl fun r hr => by
        rw [cf_succ u c (by rw [mem_range] at hr; omega), sub_smul], sum_sub_distrib,
        sum_range_succ _ m, h3, zero_smul, add_zero]
    have h1 : ∑ r ∈ range m, x * (cf u c m (r + 1) • (x ^ (m - (r + 1)) * y * x ^ (r + 1))) =
        ∑ r ∈ range m, cf u c m (r + 1) • (x ^ (m + 1 - (r + 1)) * y * x ^ (r + 1)) :=
      sum_congr rfl fun r hr => by
        rw [mem_range] at hr
        rw [mul_smul_comm, ← mul_assoc, ← mul_assoc, ← pow_succ',
          show m - (r + 1) + 1 = m + 1 - (r + 1) by omega]
    have h2 : ∑ r ∈ range (m + 1),
        (c * ((u ^ (-2 * (m : ℤ)) : Kˣ) : K)) • (cf u c m r • (x ^ (m - r) * y * x ^ r) * x) =
        ∑ r ∈ range (m + 1), (c * ((u ^ (-2 * (m : ℤ)) : Kˣ) : K) * cf u c m r) •
          (x ^ (m + 1 - (r + 1)) * y * x ^ (r + 1)) :=
      sum_congr rfl fun r _ => by
        rw [smul_mul_assoc, smul_smul, mul_assoc (x ^ _ * y), ← pow_succ, Nat.add_sub_add_right]
    rw [sum_range_succ' _ (m + 1), h0, cf_zero, qProd, qProd_eq_sum u c x y m, qComm, sum_mul,
      smul_sum, h2, sum_range_succ' _ m, mul_add, mul_sum, h1, cf_zero]
    simp only [Nat.sub_zero, one_smul, pow_zero, mul_one]
    rw [← mul_assoc, ← pow_succ']
    abel

/-- **The q-Serre element is `Σ_r (-1)^r [m, r]_u x^{m-r} y x^r`.** -/
theorem qSerre_eq_serre (u : Kˣ) (m : ℕ) (x y : A) : qSerre u m x y = serre u m x y := by
  have h := qProd_eq_sum u ((u ^ ((m : ℤ) - 1) : Kˣ) : K) x y m
  rw [qSerre, serre, ← sum_congr rfl fun r _ => ?_, ← h]
  · refine qProd_congr x y m fun t _ => ?_
    rw [← Units.val_mul, ← zpow_add]; congr 2
  · rw [cf, neg_pow, ← Units.val_pow_eq_pow_val, ← zpow_natCast, ← zpow_mul, mul_assoc ((-1) ^ r),
      ← Units.val_mul, ← zpow_add,
      show ((m : ℤ) - 1) * r + -(r : ℤ) * ((m : ℤ) - 1) = 0 by ring, zpow_zero, Units.val_one,
      mul_one]

end QOU.QuantumSerre
