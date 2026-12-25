import QOU.Transcendental.MathlibExt.CircleIntegralFinsetSum

/-! Chain step of `QOU.Transcendental.MathlibExt.CircleIntegralFinsetSum`: `divisor_support_finite_of_subset`. Statement and proof unchanged. -/

open scoped Real
open MeasureTheory Filter Set Topology MeromorphicOn
namespace CircleIntegralFinsetSum
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
section Divisor
variable {𝕜 : Type*} [NontriviallyNormedField 𝕜] {F : Type*} [NormedAddCommGroup F]
  [NormedSpace 𝕜 F] {U : Set 𝕜}

/-- If `f` is meromorphic on a compact `U` and `V ⊆ U`, the divisor of `f` on `V`
has finite support.

The support is discrete (isolated zeros) and closed in `U`; a discrete closed
subset of a compact set is finite. `divisor_restrict` transports that from `U`
to `V`. -/
theorem divisor_support_finite_of_subset {f : 𝕜 → F} {V : Set 𝕜}
    (hf : MeromorphicOn f U) (hU : IsCompact U) (hV : V ⊆ U) :
    (MeromorphicOn.divisor f V).support.Finite := by
  rw [← MeromorphicOn.divisor_restrict hf hV]
  refine ((MeromorphicOn.divisor f U).finiteSupport hU).subset ?_
  intro z hz
  rw [Function.mem_support] at hz ⊢
  by_cases hzV : z ∈ V
  · rwa [Function.locallyFinsuppWithin.restrict_apply, if_pos hzV] at hz
  · rw [Function.locallyFinsuppWithin.restrict_apply, if_neg hzV] at hz
    exact absurd rfl hz

end Divisor
end CircleIntegralFinsetSum
