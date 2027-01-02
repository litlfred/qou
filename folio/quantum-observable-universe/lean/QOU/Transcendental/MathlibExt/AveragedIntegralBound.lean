import QOU.Transcendental.MathlibExt.AveragedIntegralBound.EnormCochainLe

/-!
# The integrals over averaged simplices are continuous for local convergence in mean

Let a group `Γ` act by linear maps on a convex open subset `U` of a real normed space of finite
dimension.  The means over compact sets of vertices of the integrals of a form over straight
simplices are bounded by the integral of the norm of the form over a compact subset of `U`.  So the
theorem that a limit of exact invariant forms is exact holds for the convergence in mean on the
compact subsets of `U`, without any convergence of derivatives.

* `SmoothForms.AveragedCones.enorm_cochain_le`: the bound.
* `SmoothForms.AveragedCones.exists_primitive_of_tendsto_lintegral`: a closed invariant form that is
  locally a limit in mean of derivatives of invariant forms is the derivative of an invariant form.

Archimedean step: T3 `SmoothForms.AveragedCones.exists_primitive_of_tendsto_lintegral`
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

/-- **A closed invariant form that is a limit in mean on compact sets of derivatives of invariant
forms is the derivative of an invariant form.** -/
theorem exists_primitive_of_tendsto_lintegral [CompleteSpace F] [FiniteDimensional ℝ E]
    [ν.IsAddHaarMeasure] (hc : ∀ γ, ∃ c : ℝ≥0, μ.map (B.v γ) ≤ c • ν)
    (c : Cutoff A) (q : ℕ) (η : smoothForms F U (q + 1))
    (hη : d η = 0) (hηΓ : η ∈ (A.formsρ (1 : Γ →* (F →L[ℝ] F)) (q + 1)).invariants) {ι : Type*}
    {l : Filter ι} [l.NeBot] (φ : ι → smoothForms F U q)
    (hφ : ∀ i, φ i ∈ (A.formsρ (1 : Γ →* (F →L[ℝ] F)) q).invariants)
    (hlim : ∀ C : Set E, IsCompact C → C ⊆ U →
      Tendsto (fun i => ∫⁻ x in C, ‖(d (φ i) - η).1 x‖ₑ ∂ν) l (𝓝 0)) :
    ∃ ξ ∈ (A.formsρ (1 : Γ →* (F →L[ℝ] F)) q).invariants, η = d ξ := by
  refine B.exists_primitive_of_tendsto (l := l) c q η hη hηΓ φ hφ fun γ => ?_
  obtain ⟨C, hC, hCU, M, hM⟩ := B.enorm_cochain_le (F := F) hc (q + 1) γ
  have h₀ : Tendsto (fun i => (M : ℝ≥0∞) * ∫⁻ x in C, ‖(d (φ i) - η).1 x‖ₑ ∂ν) l (𝓝 0) := by
    have h := ENNReal.Tendsto.const_mul (hlim C hC hCU) (Or.inr (ENNReal.coe_ne_top (r := M)))
    rwa [mul_zero] at h
  refine tendsto_iff_edist_tendsto_0.2 (tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds h₀ (fun _ => zero_le)
    fun i => ?_)
  have h₁ : B.cochain (μ := μ) (q + 1) (homog U (q + 1) (d (φ i))) γ -
      B.cochain (μ := μ) (q + 1) (homog U (q + 1) η) γ =
        B.cochain (μ := μ) (q + 1) (homog U (q + 1) (d (φ i) - η)) γ := by
    unfold cochain
    rw [map_sub (homog (F := F) U (q + 1)), map_sub (B.coneProd (μ := μ) F (q + 1) (Fin.init γ)),
      Pi.sub_apply, map_sub]
  change edist _ _ ≤ _
  rw [edist_eq_enorm_sub, h₁]
  refine (hM _).trans_eq ?_
  rw [show homog U (q + 1) (d (φ i) - η) (q + 1) = d (φ i) - η from
    Pi.single_eq_same (M := fun n => smoothForms F U n) (q + 1) _]

end AveragedCones

end MathlibExt.SmoothForms
