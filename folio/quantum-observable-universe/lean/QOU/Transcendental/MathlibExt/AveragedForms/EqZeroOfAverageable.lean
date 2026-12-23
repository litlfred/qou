import QOU.Transcendental.MathlibExt.AveragedForms.TransportIntegralForm

/-!
# An invariant form with an integrable family of primitives is zero, step 4 of 5: `eq_zero_of_averageable`

The overview is in `QOU.Transcendental.MathlibExt.AveragedForms`.

Archimedean step: T3 `SmoothForms.SmoothAction.eq_zero_of_averageable`
-/

namespace MathlibExt.SmoothForms

open MeasureTheory Set TopologicalSpace ManifoldForms
open scoped Topology ContDiff

namespace SmoothAction

variable {G E Y : Type} [Group G] [NormedAddCommGroup E] [NormedSpace ℝ E] {U : Opens E}
  (A : SmoothAction G U) {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F]
  (σ : G →* (F →L[ℝ] F)) {n : ℕ} {p : E} [MeasurableSpace Y] {μ : Measure Y}

variable [CompleteSpace F]

/-- An invariant form that is the derivative of each member of an integrable equivariant family of
forms is zero. -/
theorem eq_zero_of_averageable [IsProbabilityMeasure μ] {σ : G →* (F →L[ℝ] F)} (hp : p ∈ U)
    (ht : ∀ x ∈ U, ∃ g, A.act g p = x) (S : A.LocalSection σ p)
    (hcl : ∀ ζ ∈ (A.formsρ σ n).invariants, d ζ = 0) {Ξ : Y → smoothForms F U n}
    (h : Averageable μ U fun y => (Ξ y).1) (r : G → Y → Y) (hr : ∀ g, MeasurePreserving (r g) μ μ)
    (hr' : ∀ g, MeasurableEmbedding (r g)) (hΞ : ∀ g y, A.formsρ σ n g (Ξ y) = Ξ (r g y))
    {η : smoothForms F U (n + 1)} (hη : ∀ y, d (Ξ y) = η) : η = 0 := by
  have hT := fun g x (hx : x ∈ U) => A.transport_integralForm σ h r hr hr' hΞ g hx
  have hα : integralForm μ Ξ p ∈ A.isotropyInvariants σ n p := fun k hk => by
    have h₁ := hT k p hp
    rwa [hk] at h₁
  have hζ := A.extend_mem_invariants hp ht S hα
  refine ext fun x hx => ?_
  have h₂ : (ofFun (A.extend σ p (integralForm μ Ξ p)) (contDiffOn_extend hp ht S hα)).1
      =ᶠ[𝓝 x] integralForm μ Ξ := by
    refine Filter.eventuallyEq_of_mem (U.isOpen.mem_nhds hx) fun z hz => ?_
    obtain ⟨g, rfl⟩ := ht z hz
    rw [ofFun_apply _ hz, extend_act hp hα, hT g p hp]
  rw [← extDeriv_integralForm h hη hx, ← h₂.extDeriv_eq, ← d_apply _ hx, hcl _ hζ]

end SmoothAction

end MathlibExt.SmoothForms
