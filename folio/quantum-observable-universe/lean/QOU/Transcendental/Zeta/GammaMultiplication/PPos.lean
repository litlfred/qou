import QOU.Transcendental.Zeta.GammaMultiplication.OneSubExpTwoMul

/-!
# `GammaMultiplication`: `P_n(x) = ∏_{k<n} Γ((x+k)/n) > 0` for `x > 0`

Split from `QOU.Transcendental.Zeta.GammaMultiplication` so that each module carries one
archimedean step (issue #12834, bean `qou-tnz0`).

Archimedean step: T1 P_pos
-/

namespace QOU.Transcendental.Zeta.GammaMultiplication
open Complex Finset RootsOfUnityProduct
open scoped Real Topology
noncomputable section
namespace GaussReal
open Real Set

/-- The product `P_n(x) = ∏_{k<n} Γ((x+k)/n)`. -/
noncomputable def gammaProd (n : ℕ) (x : ℝ) : ℝ := ∏ k ∈ range n, Real.Gamma ((x + k) / n)

scoped[QOU.Transcendental.Zeta.GammaMultiplication.GaussReal] notation "P" => gammaProd

/-- `P_n(x) > 0` for `x > 0`. -/
theorem P_pos (n : ℕ) {x : ℝ} (hx : 0 < x) : 0 < gammaProd n x := by
  rcases n.eq_zero_or_pos with rfl | hn
  · simp [gammaProd]
  refine prod_pos fun k _ => Gamma_pos_of_pos ?_
  have : (0 : ℝ) < n := by exact_mod_cast hn
  positivity

end GaussReal
end
end QOU.Transcendental.Zeta.GammaMultiplication
