import QOU.Transcendental.MathlibExt.KhesinClosed.LocalFlow.PresOfWeight

/-!
# Liouville's theorem near a point: `exists_cutoff`

One step towards `exists_local_flow`; see `LocalFlow.lean`.

Archimedean step: T2 exists_cutoff
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped ContDiff NNReal ENNReal
open MathlibExt.ArnoldSphere MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

local notation "V3" => EuclideanSpace ℝ (Fin 3)

/-- A smooth cut-off function. -/
lemma exists_cutoff (u₀ : V3) {r R : ℝ} (hr : 0 < r) (hR : r < R) :
    ∃ χ : V3 → ℝ, ContDiff ℝ ∞ χ ∧ HasCompactSupport χ ∧ tsupport χ ⊆ Metric.ball u₀ R ∧
      (∀ x, 0 ≤ χ x) ∧ (∀ x, χ x ≤ 1) ∧ ∀ x ∈ Metric.ball u₀ r, χ x = 1 := by
  let χ : ContDiffBump u₀ := ⟨r, (r + R) / 2, hr, by linarith⟩
  refine ⟨χ, χ.contDiff, χ.hasCompactSupport, ?_, fun x => χ.nonneg, fun x => χ.le_one,
    fun x hx => χ.one_of_mem_closedBall (Metric.ball_subset_closedBall hx)⟩
  rw [χ.tsupport_eq]
  exact Metric.closedBall_subset_ball (show (r + R) / 2 < R by linarith)

end MathlibExt.KhesinClosed
