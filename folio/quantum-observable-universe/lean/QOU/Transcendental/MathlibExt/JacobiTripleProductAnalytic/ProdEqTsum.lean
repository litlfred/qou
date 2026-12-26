import QOU.Transcendental.MathlibExt.JacobiTripleProductAnalytic.TendstoCentral

set_option backward.isDefEq.respectTransparency false

/-!
# `JacobiTripleProductAnalytic`, step 5 of 6: `prod_eq_tsum`

One archimedean step per module; the overview is in `JacobiTripleProductAnalytic.lean`.

Archimedean step: T2 prod_eq_tsum
-/

set_option autoImplicit false

namespace MathlibExt.JacobiTripleProductAnalytic

open Filter Topology Finset MathlibExt.QEulerSeries MathlibExt.JacobiTripleProduct
open MathlibExt.QPochhammerTheta (qPochInf jacobiTheta jacobiThetaTerm jacobiThetaTerm_summable tri)
open QOU.Core.QGammaTower (cPoch)

variable {q : ℂ}

/-- The finite bilateral Rothe identity, as a sum over `ℤ`. -/
theorem prod_eq_tsum {t : ℂ} (ht : t ≠ 0) (N : ℕ) :
    cPoch q (q * t) N * cPoch q t⁻¹ N = ∑' k : ℤ, jacobiThetaTerm t q k * central q N k := by
  have h := bilateral_rothe_gw_units q (Units.mk0 t ht) N
  simp only [Units.val_mk0, Units.val_inv_eq_inv_val, Units.val_zpow_eq_zpow_val] at h
  have hl : cPoch q (q * t) N * cPoch q t⁻¹ N =
      ∏ m ∈ range N, ((1 - q ^ (m + 1) * t) * (1 - q ^ m * t⁻¹)) := by
    rw [cPoch, cPoch, ← prod_mul_distrib]
    exact prod_congr rfl fun i _ => by ring
  rw [hl, h, tsum_eq_sum (s := (range (2 * N + 1)).map
    ⟨fun r : ℕ => (r : ℤ) - N, fun a b hab => by simpa using hab⟩), sum_map]
  · refine sum_congr rfl fun r hr => ?_
    have hr' : r ≤ 2 * N := by have := mem_range.mp hr; omega
    have e1 : ((r : ℤ) - N + N).toNat = r := by omega
    have e2 : (-1 : ℂ) ^ (r + N) = (-1) ^ ((r : ℤ) - N) := by
      rw [zpow_sub₀ (by norm_num), zpow_natCast, zpow_natCast, pow_add,
        eq_div_iff (pow_ne_zero _ (by norm_num)), mul_assoc, ← pow_add, ← two_mul, pow_mul]
      simp
    have e3 : q ^ triNat r N = q ^ tri ((r : ℤ) - N) := by
      rw [← zpow_natCast, triNat_cast_eq]; rfl
    simp only [Function.Embedding.coeFn_mk]
    rw [central, if_pos (by omega), e1, e2, e3, jacobiThetaTerm]; ring
  · intro k hk
    rw [central, if_neg, mul_zero]
    intro hle
    exact hk (mem_map.mpr ⟨(k + N).toNat, mem_range.mpr (by omega), by simp; omega⟩)

end MathlibExt.JacobiTripleProductAnalytic
