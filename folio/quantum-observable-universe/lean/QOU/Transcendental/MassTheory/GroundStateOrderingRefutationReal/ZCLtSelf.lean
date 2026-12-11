import QOU.Transcendental.MassTheory.GroundStateOrderingRefutationReal.ZCSqEq

/-!
# `GroundStateOrderingRefutationReal`, step 2 of 7: `zC_lt_self`

Split from `QOU.Transcendental.MassTheory.GroundStateOrderingRefutationReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GroundStateOrderingRefutationReal.lean`.

Archimedean step: T3 zC_lt_self
-/

namespace QOU.MassTheory.GroundStateOrderingRefutation

/-- `z_C < q` for `q > 1`: convention C also lies below `λ₊ = q`. -/
theorem zC_lt_self {q : ℝ} (hq : 1 < q) : zC q < q := by
  have hq0 : (0:ℝ) < q := lt_trans zero_lt_one hq
  have hs : Real.sqrt q ≤ q := by
    have h2 : q ≤ q ^ 2 := by nlinarith
    have := Real.sqrt_le_sqrt h2
    rwa [Real.sqrt_sq (le_of_lt hq0)] at this
  unfold zC
  rw [div_lt_iff₀ (by linarith)]
  nlinarith [hs]

end QOU.MassTheory.GroundStateOrderingRefutation
