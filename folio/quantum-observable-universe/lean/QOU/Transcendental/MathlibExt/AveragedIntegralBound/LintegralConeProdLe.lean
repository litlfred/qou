import QOU.Transcendental.MathlibExt.AveragedIntegralBound.EnormMeanLe

/-!
# The integrals over averaged simplices are continuous for local convergence in mean, step 6 of 8: `lintegral_coneProd_le`

The overview is in `QOU.Transcendental.MathlibExt.AveragedIntegralBound`.

Archimedean step: T3 `SmoothForms.AveragedCones.lintegral_coneProd_le`
-/

namespace MathlibExt.SmoothForms

open AveragingZigzag HomotopyDescent Set TopologicalSpace Poincare MeasureTheory Filter
open scoped ContDiff Topology ENNReal NNReal

variable {Γ E F P : Type} [Group Γ] [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] {U : Opens E} [MeasurableSpace E] [BorelSpace E]
  [NormedAddCommGroup P] [NormedSpace ℝ P] [MeasurableSpace P] [BorelSpace P]

namespace AveragedCones

variable {A : SmoothAction Γ U} {μ : Measure P} [IsFiniteMeasureOnCompacts μ]
  (B : AveragedCones A μ) {ν : Measure E} {C : Set E}

/-- The products of the means of the cone operators are bounded for the integral norm. -/
theorem lintegral_coneProd_le [FiniteDimensional ℝ E] [ν.IsAddHaarMeasure]
    (hC : IsCompact C) (hCc : Convex ℝ C) (hCU : C ⊆ U) (hc : ∀ γ, ∃ c : ℝ≥0, μ.map (B.v γ) ≤ c • ν)
    (k : ℕ) (γ : Fin k → Γ) (hKC : ∀ i, MapsTo (B.v (γ i)) B.K C) :
    ∃ M : ℝ≥0, ∀ (n : ℕ) (t : TotalForms F U),
      ∫⁻ x in C, ‖(B.coneProd (μ := μ) F k γ t n).1 x‖ₑ ∂ν ≤
        M * ∫⁻ x in C, ‖(t (n + k)).1 x‖ₑ ∂ν := by
  induction k with
  | zero => exact ⟨1, fun n t => by rw [ENNReal.coe_one, one_mul]; exact le_rfl⟩
  | succ k ih =>
    obtain ⟨M, hM⟩ := ih (Fin.tail γ) fun i => hKC i.succ
    obtain ⟨c, hc₀⟩ := hc (γ 0)
    obtain ⟨M', hM'⟩ := lintegral_avgCone_le (F := F) B.convex B.isCompact (B.mapsTo (γ 0)) hC hCc
      hCU (hKC 0) hc₀
    refine ⟨M * M', fun n t => (hM n (B.cone (μ := μ) F (γ 0) t)).trans ?_⟩
    rw [ENNReal.coe_mul, mul_assoc]
    exact mul_le_mul_left' (hM' (n + k) (t (n + k + 1))) _

end AveragedCones

end MathlibExt.SmoothForms
