import QOU.Transcendental.ToricConicOpt.EDMultiplierReal.PeakMultiplierZero

/-!
# `EDMultiplierReal`, step 14 of 18: `edMultiplier_selects_ilp`

Split from `QOU.Transcendental.ToricConicOpt.EDMultiplierReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `EDMultiplierReal.lean`.

Archimedean step: T3 edMultiplier_selects_ilp
-/

set_option autoImplicit false
set_option linter.dupNamespace false
namespace QOU.Optimization.EDMultiplier
open Real Filter Topology Matrix
open EDCoherentLocality QOU.Optimization.LagrangianCollisionFlow
variable {ι : Type*} [Fintype ι] [Nonempty ι] {m : ℕ}

/-- **Near coincidence the ILP word is selected** (kernel normalisation):
if `i` is active at `μ★` with dominant reading, `1 ≤ n` and `(n+1) γ² < 4`,
then `i` is the unique active word at `edMultiplier μ★ n γ`, and stays active
on a neighbourhood of it. -/
theorem edMultiplier_selects_ilp {c : ι → ℝ} {x : ι → Fin m → ℝ} {i : ι}
    {μs : Fin m → ℝ} (hact : Active c x μs i)
    (hdom : ∀ j, j ≠ i → μs ⬝ᵥ x j < μs ⬝ᵥ x i)
    {n : ℕ} (hn : 1 ≤ n) {γ : ℝ} (hnear : ((n : ℝ) + 1) * γ ^ 2 < 4) :
    edMultiplier μs n γ ∈ cell c x i ∧
      ∀ᶠ ν in 𝓝 (edMultiplier μs n γ), Active c x ν i := by
  have h := ray_mem_cell_above (active_le hact) hdom (kernel_gt_one_of_near hn hnear)
  exact ⟨h, selected_locally_constant h⟩

end QOU.Optimization.EDMultiplier
