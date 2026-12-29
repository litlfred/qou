import QOU.Transcendental.MathlibExt.DilogReflection

/-! Chain step of `QOU.Transcendental.MathlibExt.DilogReflection`:
`hasDerivAt_LiTwo_term`. Statement and proof unchanged. -/

namespace DilogReflection
open scoped Topology
open _root_.QPochhammer
open Filter Set

/-- Term derivative: `d/dz [ zᵏ⁺¹/(k+1)² ] = zᵏ/(k+1)`. -/
theorem hasDerivAt_LiTwo_term (k : ℕ) (z : ℝ) :
    HasDerivAt (fun z : ℝ => z ^ (k + 1) / ((k : ℝ) + 1) ^ 2)
      (z ^ k / ((k : ℝ) + 1)) z := by
  have hp : HasDerivAt (fun z : ℝ => z ^ (k + 1)) (((k : ℝ) + 1) * z ^ k) z := by
    simpa [Nat.cast_succ] using hasDerivAt_pow (k + 1) z
  have hd := hp.div_const (((k : ℝ) + 1) ^ 2)
  have hk1 : ((k : ℝ) + 1) ≠ 0 := by positivity
  have heq : ((k : ℝ) + 1) * z ^ k / ((k : ℝ) + 1) ^ 2 = z ^ k / ((k : ℝ) + 1) := by
    rw [pow_two]; exact mul_div_mul_left _ _ hk1
  rw [← heq]; exact hd

end DilogReflection
