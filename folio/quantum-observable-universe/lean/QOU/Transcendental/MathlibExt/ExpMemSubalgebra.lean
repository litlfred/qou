import Mathlib.Analysis.Normed.Algebra.Exponential
import Mathlib.Topology.Algebra.Module.FiniteDimension

/-!
# The exponential function on a subalgebra

A subalgebra of an algebra of finite dimension is closed, so it contains the sum of the exponential
series of each of its elements.

Archimedean step: T3 `MathlibExt.exp_mem_subalgebra`
-/

namespace MathlibExt

open NormedSpace

/-- **A subalgebra of an algebra of finite dimension contains `exp a` for each element `a`.** -/
theorem exp_mem_subalgebra {𝔸 : Type*} [NormedRing 𝔸] [NormedAlgebra ℝ 𝔸] [FiniteDimensional ℝ 𝔸]
    (S : Subalgebra ℝ 𝔸) {a : 𝔸} (ha : a ∈ S) : exp ℝ a ∈ S := by
  haveI := FiniteDimensional.complete ℝ 𝔸
  have hc : IsClosed (S : Set 𝔸) := (Subalgebra.toSubmodule S).closed_of_finiteDimensional
  refine hc.mem_of_tendsto (exp_series_hasSum_exp' (𝕂 := ℝ) a)
    (Filter.Eventually.of_forall fun s => ?_)
  exact S.sum_mem fun n _ => S.smul_mem (S.pow_mem ha n) _

end MathlibExt
