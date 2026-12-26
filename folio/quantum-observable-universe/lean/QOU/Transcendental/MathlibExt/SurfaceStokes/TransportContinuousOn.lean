import QOU.Transcendental.MathlibExt.SurfaceStokes.ParameterDeriv

/-!
# Parallel transport is jointly continuous

It is continuous in the parameter, and Lipschitz along the path with a uniform constant.

Step of `QOU.Transcendental.MathlibExt.SurfaceStokes`; bean qou-6ers.

Archimedean step: T3 continuousOn_transport
-/

set_option autoImplicit false

namespace SurfaceStokes

open Set Filter Topology

variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A]

local notation "I" => Icc (0 : ℝ) 1

section
variable [CompleteSpace A] {a b a' b' : ℝ → ℝ → A} {H : ℝ → ℝ → A} {V₀ V₁ : ℝ → A}
  (ha : ContinuousOn (fun p : ℝ × ℝ => a p.1 p.2) (I ×ˢ I))
  (ha' : ContinuousOn (fun p : ℝ × ℝ => a' p.1 p.2) (I ×ˢ I))
  (hda : ∀ s ∈ I, ∀ t ∈ I, HasDerivWithinAt (a s) (a' s t) I t)
  (hH : ∀ t ∈ I, IsTransport (fun s => a s t) (fun s => H s t))
  (hu : ∀ t ∈ I, ∀ s ∈ I, IsUnit (H s t))

include ha ha' hda hH hu in
theorem continuousOn_transport : ContinuousOn (fun p : ℝ × ℝ => H p.1 p.2) (I ×ˢ I) := by
  obtain ⟨M, hM⟩ := (isCompact_Icc.prod isCompact_Icc).exists_bound_of_continuousOn ha
  obtain ⟨M', hM'⟩ := (isCompact_Icc.prod isCompact_Icc).exists_bound_of_continuousOn ha'
  have hM0 : 0 ≤ M := (norm_nonneg _).trans (hM (0, 0) ⟨by simp, by simp⟩)
  have hs : ∀ t ∈ I, ContinuousOn (fun s => a s t) I := fun t ht =>
    ha.comp (f := fun s => (s, t)) (by fun_prop) fun s hs => ⟨hs, ht⟩
  have hC : ∀ t ∈ I, ∀ s ∈ I, ‖H s t * a s t‖ ≤ ‖(1 : A)‖ * Real.exp M * M := fun t ht s hs =>
    (norm_mul_le _ _).trans (mul_le_mul
      ((hH t ht).norm_le (fun s hs => hM (s, t) ⟨hs, ht⟩) s hs) (hM (s, t) ⟨hs, ht⟩)
      (norm_nonneg _) (by positivity))
  have hK : 0 ≤ ‖(1 : A)‖ * Real.exp M * M := by positivity
  refine continuousOn_prod_of_continuousOn_lipschitzOnWith _
    ⟨‖(1 : A)‖ * Real.exp M * M, hK⟩ (fun s hs' => ?_) fun t ht => ?_
  · intro t ht
    exact (hasDerivWithinAt_transport hs hda (fun s hs t ht => hM (s, t) ⟨hs, ht⟩)
      (fun s hs t ht => hM' (s, t) ⟨hs, ht⟩) hH hu ht).1 s hs'
  · exact (convex_Icc 0 1).lipschitzOnWith_of_nnnorm_hasDerivWithin_le
      (fun s hs => (hH t ht).2 s hs) fun s hs => hC t ht s hs

end

end SurfaceStokes
