import QOU.Transcendental.FluidDynamics.FiniteRankFlow.SolvesContinuousOn
import QOU.Transcendental.FluidDynamics.FiniteRankFlow.SolvesCongrField
import QOU.Transcendental.FluidDynamics.FiniteRankFlow.SolvesRight
import QOU.Transcendental.FluidDynamics.FiniteRankFlow.ExistsCutoff
import QOU.Transcendental.FluidDynamics.FiniteRankFlow.ExistsSolvesOfBounded
import Mathlib.Analysis.ODE.Gronwall

/-!
# A bounded solution on `[0, T)` extends past `T`
-/

open Set Metric Filter Topology

namespace QOU.FluidDynamics.FiniteRankFlow

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]

/-- **Continuation.** A solution on `[0, T)` that stays bounded extends past `T`. -/
theorem extends_of_bounded {F : E → E} (hF : ContDiff ℝ 1 F) {v : ℝ → E} {T : ℝ} (hT : 0 < T)
    (hv : Solves F v (Ico 0 T)) {R : ℝ} (hR : ∀ t ∈ Ico 0 T, ‖v t‖ ≤ R) :
    ∃ T' > T, ∃ w : ℝ → E, Solves F w (Icc 0 T') ∧ EqOn v w (Ico 0 T) := by
  have hR0 : 0 ≤ R := (norm_nonneg _).trans (hR 0 ⟨le_rfl, hT⟩)
  obtain ⟨G, ⟨K, hK⟩, ⟨L, hL⟩, hG, -⟩ := exists_cutoff hF (show 0 < R + 1 by linarith)
  obtain ⟨w, hw0, hw⟩ := exists_solves_of_bounded hK hL (v 0) (show 0 ≤ T + 1 by linarith)
  have heq : EqOn v w (Ico 0 T) := by
    intro t ht
    have hsub : Icc 0 t ⊆ Ico 0 T := fun s hs => ⟨hs.1, hs.2.trans_lt ht.2⟩
    have gv : Solves G v (Icc 0 t) := (hv.mono hsub).congr_field fun s hs =>
      (hG _ ((hR s (hsub hs)).trans (by linarith))).symm
    have gw : Solves G w (Icc 0 t) := hw.mono (Icc_subset_Icc_right (by linarith [ht.2]))
    exact ODE_solution_unique (v := fun _ => G) (fun _ => hK) gv.continuousOn gv.right
      gw.continuousOn gw.right hw0.symm ⟨ht.1, le_rfl⟩
  have hTmem : T ∈ Icc 0 (T + 1) := ⟨hT.le, by linarith⟩
  have hwT : ‖w T‖ ≤ R := by
    have hcl : T ∈ closure (Ico 0 T) := by
      rw [closure_Ico hT.ne]; exact ⟨hT.le, le_rfl⟩
    have hc : ContinuousWithinAt (fun t => ‖w t‖) (Ico 0 T) T :=
      ((hw.continuousOn T hTmem).mono fun s hs => ⟨hs.1, by linarith [hs.2]⟩).norm
    exact hc.closure_le hcl continuousWithinAt_const fun s hs => by
      rw [← heq hs]; exact hR s hs
  have hnear : ∀ᶠ s in 𝓝[Icc 0 (T + 1)] T, ‖w s‖ < R + 1 :=
    (hw.continuousOn T hTmem).norm.eventually_lt continuousWithinAt_const (by linarith)
  obtain ⟨δ, hδ, hball⟩ := Metric.mem_nhdsWithin_iff.mp hnear
  refine ⟨T + min (δ / 2) 1, by have := lt_min (half_pos hδ) one_pos; linarith, w, ?_, heq⟩
  have hsub : Icc 0 (T + min (δ / 2) 1) ⊆ Icc 0 (T + 1) :=
    Icc_subset_Icc_right (by linarith [min_le_right (δ / 2) 1])
  refine (hw.mono hsub).congr_field fun s hs => hG _ ?_
  rcases lt_or_ge s T with h | h
  · rw [← heq ⟨hs.1, h⟩]; linarith [hR s ⟨hs.1, h⟩]
  · refine (hball ⟨?_, hsub hs⟩).le
    rw [Metric.mem_ball, Real.dist_eq, abs_of_nonneg (by linarith)]
    linarith [hs.2, min_le_left (δ / 2) 1]

end QOU.FluidDynamics.FiniteRankFlow
