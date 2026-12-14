import QOU.Transcendental.ToricConicOpt.EDMultiplierReal.EdMultiplierSelectsIlp

/-!
# `EDMultiplierReal`, step 15 of 18: `edMultiplier_selects_free`

Split from `QOU.Transcendental.ToricConicOpt.EDMultiplierReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `EDMultiplierReal.lean`.

Archimedean step: T3 edMultiplier_selects_free
-/

set_option autoImplicit false
set_option linter.dupNamespace false
namespace QOU.Optimization.EDMultiplier
open Real Filter Topology Matrix
open EDCoherentLocality QOU.Optimization.LagrangianCollisionFlow
variable {ι : Type*} [Fintype ι] [Nonempty ι] {m : ℕ}

/-- **Far from coincidence the free word is selected** (kernel normalisation). -/
theorem edMultiplier_selects_free {c : ι → ℝ} {x : ι → Fin m → ℝ} {a : ι}
    {μs : Fin m → ℝ} (hcheap : ∀ j, j ≠ a → c a < c j) (hact : Active c x μs a)
    {n : ℕ} {γ : ℝ} (hγ : |γ| ≤ π) (hfar : 32 < ((n : ℝ) - 1) * γ ^ 4) :
    edMultiplier μs n γ ∈ cell c x a :=
  ray_mem_cell_below hcheap (active_le hact) (kernel_nonneg n γ) (kernel_lt_one_of_far hγ hfar)

end QOU.Optimization.EDMultiplier
