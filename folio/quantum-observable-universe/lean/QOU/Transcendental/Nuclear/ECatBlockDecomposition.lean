import Mathlib.Algebra.Module.LinearMap.Basic
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.Data.List.Perm.Basic
import Mathlib.Tactic.NormNum
import QOU.Core.ECatBlockDecomposition

/-!
# ECatBlockDecomposition: the archimedean step

The algebraic part of this module lives in `QOU.Core.ECatBlockDecomposition` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters once: integration is linear over a finite block decomposition. The block decomposition itself is finite linear algebra and lives in Core.

Archimedean step: T3 integral_blockDecomposition
-/
namespace QOU.QBeta.ECatBlockDecomposition

open BigOperators

open MeasureTheory

/-- **The block decomposition at the Bochner integral.**

The integrand is a finite `y`-weighted sum of per-block integrands, each
integrable; the integral of the sum is the weighted sum of the integrals. With
`α := S¹ × S¹ ∖ diag` and `μ` the product measure this is exactly the
`E_cat` decomposition, with no hypothesis beyond integrability of each block's
integrand.

Integrability is a genuine hypothesis and is stated, not assumed away: the
O'Hara integrand is regularised precisely so that it is integrable across the
diagonal, and on the flat-torus geodesic realisation it is identically zero
there (`qbeta_bring_ohara_bridge_probe`, check [C2]). -/
theorem integral_blockDecomposition {ι α : Type*} [Fintype ι]
    [MeasurableSpace α] (μ : Measure α) (y : ι → ℝ) (f : ι → α → ℝ)
    (hf : ∀ i, Integrable (f i) μ) :
    ∫ x, (∑ i, y i * f i x) ∂μ = ∑ i, y i * ∫ x, f i x ∂μ := by
  rw [integral_finset_sum _ (fun i _ => (hf i).const_mul (y i))]
  simp_rw [integral_const_mul]

end QOU.QBeta.ECatBlockDecomposition
