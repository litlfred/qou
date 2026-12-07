import QCalculus.BraidKnot.QDilogCoeffHasSum
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Archimedean `HasSum` Specialization of `QDilogCoeffHasSum` (`ℝ`, `q > 1`)

Archimedean boundary half (§7c / `qou-dk7p`) of `QCalculus/BraidKnot/QDilogCoeffHasSum.lean`.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.QDilogCoeffHasSum

/-- The balanced q-integer `[n]_q = (qⁿ − q⁻ⁿ)/(q − q⁻¹)`. -/
noncomputable def qIntBal (q : ℝ) (n : ℕ) : ℝ := (q ^ n - q⁻¹ ^ n) / (q - q⁻¹)

/-- **Coefficient identity.** For `q > 1` and `n ≥ 1`,
`Σ_{m ≥ 0} ((q − q⁻¹)/n) · q^{−(1+2m)n} = 1 / (n · [n]_q)`. -/
theorem hasSum_coeff {q : ℝ} (hq : 1 < q) {n : ℕ} (hn : 1 ≤ n) :
    HasSum (fun m : ℕ => ((q - q⁻¹) / n) * q⁻¹ ^ ((1 + 2 * m) * n))
      (1 / (n * qIntBal q n)) := by
  have hq0 : 0 < q := by linarith
  have hqi0 : 0 ≤ q⁻¹ := inv_nonneg.mpr hq0.le
  have hqi1 : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have hn0 : n ≠ 0 := by omega
  set r : ℝ := q⁻¹ ^ (2 * n) with hr
  have hr0 : 0 ≤ r := pow_nonneg hqi0 _
  have hr1 : r < 1 := pow_lt_one₀ hqi0 hqi1 (by omega)
  have hgeo := (hasSum_geometric_of_lt_one hr0 hr1).mul_left ((q - q⁻¹) / n * q⁻¹ ^ n)
  have hfun : (fun m : ℕ => ((q - q⁻¹) / n) * q⁻¹ ^ ((1 + 2 * m) * n)) =
      (fun m : ℕ => ((q - q⁻¹) / n * q⁻¹ ^ n) * r ^ m) := by
    funext m
    rw [hr, ← pow_mul, mul_assoc, ← pow_add]
    congr 2
    ring
  rw [hfun]
  convert hgeo using 1
  have hh : 0 < q - q⁻¹ := by linarith
  have hqn : q ^ n * q⁻¹ ^ n = 1 := by
    rw [← mul_pow, mul_inv_cancel₀ hq0.ne', one_pow]
  have hpos : 0 < q ^ n - q⁻¹ ^ n := by
    have h1 : 1 < q ^ n := one_lt_pow₀ hq hn0
    have h2 : q⁻¹ ^ n < 1 := pow_lt_one₀ hqi0 hqi1 hn0
    linarith
  have hnr : (n : ℝ) ≠ 0 := by exact_mod_cast hn0
  have h1r : 1 - r ≠ 0 := by linarith
  have hrn : r = q⁻¹ ^ n * q⁻¹ ^ n := by rw [hr, ← pow_add]; ring_nf
  have key : q ^ n * (1 - r) = q ^ n - q⁻¹ ^ n := by
    rw [hrn, mul_sub, mul_one, ← mul_assoc, hqn, one_mul]
  have hq0n : q ^ n ≠ 0 := by positivity
  unfold qIntBal
  rw [← key, inv_pow]
  field_simp

end QOU.BraidKnot.QDilogCoeffHasSum
