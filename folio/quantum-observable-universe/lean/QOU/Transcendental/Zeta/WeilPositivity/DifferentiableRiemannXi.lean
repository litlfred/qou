import Mathlib.NumberTheory.LSeries.RiemannZeta
import Mathlib.Analysis.SpecialFunctions.Gamma.Deligne
import Mathlib.Analysis.MellinTransform
import Mathlib.Analysis.Analytic.Order
import Mathlib.Analysis.Complex.CauchyIntegral
import QOU.Core.RiemannXiAlgebra

/-!
# `WeilPositivity`, step 1 of 2: `differentiable_riemannXi`

Split from `QOU.Transcendental.Zeta.WeilPositivity` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WeilPositivity.lean`.

Archimedean step: T1 differentiable_riemannXi
-/

namespace QOU.Transcendental.Zeta.Weil
open Complex ComplexConjugate
open scoped ComplexOrder

theorem differentiable_riemannXi : Differentiable ℂ riemannXi := by
  unfold riemannXi
  exact (((differentiable_id.mul (differentiable_id.sub_const 1)).mul
    differentiable_completedZeta₀).add_const 1).div_const 2

end QOU.Transcendental.Zeta.Weil
