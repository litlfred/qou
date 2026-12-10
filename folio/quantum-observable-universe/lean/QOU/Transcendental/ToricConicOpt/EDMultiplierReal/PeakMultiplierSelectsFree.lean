import QOU.Transcendental.ToricConicOpt.EDMultiplierReal.EdMultiplierSelectsFreeOfKernelLt

/-!
# `EDMultiplierReal`, step 17 of 18: `peakMultiplier_selects_free`

Split from `QOU.Transcendental.ToricConicOpt.EDMultiplierReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `EDMultiplierReal.lean`.

Archimedean step: T3 peakMultiplier_selects_free
-/

set_option autoImplicit false
set_option linter.dupNamespace false
namespace QOU.Optimization.EDMultiplier
open Real Filter Topology Matrix
open EDCoherentLocality QOU.Optimization.LagrangianCollisionFlow
variable {ι : Type*} [Fintype ι] [Nonempty ι] {m : ℕ}

/-- **Negative result for the peak normalisation**: if the free word `a` is
active at `μ★` (as it is when `μ★` sits on the wall between `a` and the ILP
word), then for every `0 < γ ≤ π` and `n ≥ 1` the selected word at
`peakMultiplier μ★ n γ` is `a`, never the ILP word. -/
theorem peakMultiplier_selects_free {c : ι → ℝ} {x : ι → Fin m → ℝ} {a : ι}
    {μs : Fin m → ℝ} (hcheap : ∀ j, j ≠ a → c a < c j) (hact : Active c x μs a)
    {n : ℕ} (hn : 1 ≤ n) {γ : ℝ} (h0 : 0 < γ) (hπ : γ ≤ π) :
    peakMultiplier μs n γ ∈ cell c x a :=
  ray_mem_cell_below hcheap (active_le hact) (overlap_nonneg n γ) (overlap_lt_one hn h0 hπ)

end QOU.Optimization.EDMultiplier
