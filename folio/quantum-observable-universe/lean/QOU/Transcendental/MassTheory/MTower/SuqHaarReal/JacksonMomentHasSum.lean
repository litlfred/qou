import QOU.Transcendental.MassTheory.MTower.SuqHaarReal.RpowInjOfOneLt

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `SuqHaarReal`, step 2 of 7: `jackson_moment_hasSum`

Split from `QOU.Transcendental.MassTheory.MTower.SuqHaarReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `SuqHaarReal.lean`.

Archimedean step: T2 jackson_moment_hasSum
-/

set_option autoImplicit false
namespace QOU.MTowerF10

theorem jackson_moment_hasSum {p : ℝ} (hp0 : 0 ≤ p) (hp1 : p < 1) (n : ℕ) :
    HasSum (fun k : ℕ => (1 - p) * p ^ k * (p ^ k) ^ n) ((1 - p) / (1 - p ^ (n + 1))) := by
  have hpn0 : 0 ≤ p ^ (n + 1) := pow_nonneg hp0 _
  have hpn1 : p ^ (n + 1) < 1 := pow_lt_one₀ hp0 hp1 (Nat.succ_ne_zero n)
  have hg := (hasSum_geometric_of_lt_one hpn0 hpn1).mul_left (1 - p)
  convert hg using 1
  · funext k
    ring
  · rw [div_eq_mul_inv]

end QOU.MTowerF10
