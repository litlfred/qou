import QOU.Transcendental.ToricConicOpt.EDMultiplierReal.EdMultiplierSelectsFree

/-!
# `EDMultiplierReal`, step 16 of 18: `edMultiplier_selects_free_of_kernel_lt`

Split from `QOU.Transcendental.ToricConicOpt.EDMultiplierReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `EDMultiplierReal.lean`.

Archimedean step: T3 edMultiplier_selects_free_of_kernel_lt
-/

set_option autoImplicit false
set_option linter.dupNamespace false
namespace QOU.Optimization.EDMultiplier
open Real Filter Topology Matrix
open EDCoherentLocality QOU.Optimization.LagrangianCollisionFlow
variable {ι : Type*} [Fintype ι] [Nonempty ι] {m : ℕ}

/-- The same, for any `γ` with `K_n(γ) < 1` (the exact switch condition). -/
theorem edMultiplier_selects_free_of_kernel_lt {c : ι → ℝ} {x : ι → Fin m → ℝ} {a : ι}
    {μs : Fin m → ℝ} (hcheap : ∀ j, j ≠ a → c a < c j) (hact : Active c x μs a)
    {n : ℕ} {γ : ℝ} (hk : kernel n γ < 1) : edMultiplier μs n γ ∈ cell c x a :=
  ray_mem_cell_below hcheap (active_le hact) (kernel_nonneg n γ) hk

end QOU.Optimization.EDMultiplier
