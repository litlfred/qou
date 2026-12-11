import QOU.Transcendental.MassTheory.BalancedKernelTightness.IsTightMeasureSetOfIntegralSqLe

/-!
# `BalancedKernelTightness`, step 4 of 7: `exists_forall_le_of_tendsto`

Split from `QOU.Transcendental.MassTheory.BalancedKernelTightness` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BalancedKernelTightness.lean`.

Archimedean step: T2 exists_forall_le_of_tendsto
-/

namespace QOU.Archimedean.BalancedKernelTightness

open MeasureTheory Filter Topology
open QOU.MathlibExt.FrechetShohat
open QOU.Archimedean.BalancedKernelConfluence

/-- A convergent real sequence is bounded above — the uniform-bound step
for a family whose second moments converge (Mathlib's
`Filter.Tendsto.bddAbove_range`, unpacked to an explicit bound). -/
theorem exists_forall_le_of_tendsto {f : ℕ → ℝ} {L : ℝ}
    (h : Tendsto f atTop (𝓝 L)) : ∃ C : ℝ, ∀ n, f n ≤ C := by
  obtain ⟨C, hC⟩ := h.bddAbove_range
  exact ⟨C, fun n => hC ⟨n, rfl⟩⟩

end QOU.Archimedean.BalancedKernelTightness
