import QOU.Transcendental.MathlibExt.AveragedIntegralBound.LintegralConeProdLe

/-!
# The integrals over averaged simplices are continuous for local convergence in mean, step 7 of 8: `enorm_cochain_le`

The overview is in `QOU.Transcendental.MathlibExt.AveragedIntegralBound`.

Archimedean step: T3 `SmoothForms.AveragedCones.enorm_cochain_le`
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

/-- **The means of the integrals over straight simplices are bounded by the integral of the norm
over a compact set.** -/
theorem enorm_cochain_le [FiniteDimensional ℝ E] [ν.IsAddHaarMeasure]
    (hc : ∀ γ, ∃ c : ℝ≥0, μ.map (B.v γ) ≤ c • ν) (k : ℕ) (γ : Fin (k + 1) → Γ) :
    ∃ C : Set E, IsCompact C ∧ C ⊆ U ∧ ∃ M : ℝ≥0, ∀ t : TotalForms F U,
      ‖B.cochain (μ := μ) k t γ‖ₑ ≤ M * ∫⁻ x in C, ‖(t k).1 x‖ₑ ∂ν := by
  let C₀ : Set E := ⋃ i, B.v (γ i) '' B.K
  have hC₀ : IsCompact C₀ := isCompact_iUnion fun i => B.isCompact.image (B.v (γ i)).continuous
  have : ProperSpace E := FiniteDimensional.proper_real E
  obtain ⟨C, hC, hCc, hC₁, hCU⟩ := exists_compact_convex_between hC₀ B.convex U.isOpen
    (iUnion_subset fun i => (B.mapsTo (γ i)).image_subset)
  have hKC (i) : MapsTo (B.v (γ i)) B.K C := fun p hp =>
    hC₁ (mem_iUnion.2 ⟨i, mem_image_of_mem _ hp⟩)
  obtain ⟨M, hM⟩ := B.lintegral_coneProd_le (F := F) hC hCc hCU hc k
    (Fin.init γ) fun i => hKC i.castSucc
  obtain ⟨c, hc₀⟩ := hc (γ (Fin.last k))
  refine ⟨_, hC, hCU, c * M, fun t => ?_⟩
  refine (B.enorm_mean_le _ hC hCU (hKC _) hc₀ _).trans ?_
  rw [ENNReal.coe_mul, mul_assoc]
  refine mul_le_mul_left' ((hM 0 t).trans_eq ?_) _
  rw [Nat.zero_add]

end AveragedCones

end MathlibExt.SmoothForms
