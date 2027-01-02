import QOU.Transcendental.MathlibExt.InvariantFrames.Lift
import QOU.Transcendental.MathlibExt.InvariantFrames.Related
import QOU.Transcendental.MathlibExt.InvariantFrames.StructureSmooth

/-!
# The invariant functions on the frames

The overview is in `QOU.Transcendental.MathlibExt.InvariantFrames`.

Archimedean step: T3 `MathlibExt.InvariantFrames.Geometry.invariants_closed`
-/

namespace MathlibExt.InvariantFrames

open Filter Topology
open scoped ContDiff

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- The smooth functions on the frames that are invariant under all local automorphisms. -/
def invariants (T : Set E) (g : E → E →L[ℝ] E →L[ℝ] ℝ) (J : E → E →L[ℝ] E) :
    Set (E × (E →L[ℝ] E) → ℝ) :=
  {φ | ContDiffOn ℝ ∞ φ (frames T) ∧ ∀ σ u, IsLocalAut T g J σ u.1 → u.2.IsInvertible →
    φ (lift σ u) = φ u}

variable {T : Set E} {g : E → E →L[ℝ] E →L[ℝ] ℝ} {J : E → E →L[ℝ] E} {Γ : E → E →L[ℝ] E →L[ℝ] E}

/-- **The invariant functions are closed under the derivatives along the parallelism and contain the
structure functions.** -/
theorem Geometry.invariants_closed [FiniteDimensional ℝ E] (G : Geometry T g J Γ) :
    (∀ φ ∈ invariants T g J, ∀ ξ, (fun u => fderiv ℝ φ u (frameField Γ u ξ)) ∈ invariants T g J) ∧
      ∀ (l : E × (E →L[ℝ] E) →L[ℝ] ℝ) (ξ η : E × (E →L[ℝ] E)),
        (fun u => l (structureFn (frameField Γ) u ξ η)) ∈ invariants T g J := by
  haveI := FiniteDimensional.complete ℝ E
  obtain ⟨op, sm, inv⟩ := G.frameField_smooth
  have ev {σ : E → E} {u : E × (E →L[ℝ] E)} (hσ : IsLocalAut T g J σ u.1)
      (hu : u.2.IsInvertible) : ∀ᶠ w in 𝓝 u, IsLocalAut T g J σ w.1 ∧ w.2.IsInvertible := by
    have h1 : ∀ᶠ w in 𝓝 u, IsLocalAut T g J σ w.1 :=
      continuous_fst.continuousAt.eventually hσ.eventually_nhds
    filter_upwards [h1, op.mem_nhds (⟨hσ.self_of_nhds.1, hu⟩ : u ∈ frames T)] with w k1 k2
    exact ⟨k1, k2.2⟩
  constructor
  · rintro φ ⟨h1, h2⟩ ξ
    refine ⟨fun u hu => ContDiffAt.contDiffWithinAt ?_, fun σ u hσ hu => ?_⟩
    · have hn := op.mem_nhds hu
      exact ((h1.contDiffAt hn).fderiv_right (m := ∞) (by simp)).clm_apply
        ((sm.contDiffAt hn).clm_apply contDiffAt_const)
    · obtain ⟨k1, k2, k3⟩ := hσ.lift G hu
      have h3 := ((h1.contDiffAt (op.mem_nhds k1)).differentiableAt (by simp)).hasFDerivAt.comp u
        (k2.differentiableAt (by simp)).hasFDerivAt
      have h4 : fderiv ℝ φ u = (fderiv ℝ φ (lift σ u)).comp (fderiv ℝ (lift σ) u) := by
        refine HasFDerivAt.fderiv (h3.congr_of_eventuallyEq ?_)
        filter_upwards [ev hσ hu] with w hw using (h2 σ w hw.1 hw.2).symm
      change fderiv ℝ φ (lift σ u) (frameField Γ (lift σ u) ξ) = fderiv ℝ φ u _
      rw [h4, k3]; rfl
  · intro l ξ η
    refine ⟨fun u hu => ContDiffAt.contDiffWithinAt ?_, fun σ u hσ hu => ?_⟩
    · exact l.contDiff.contDiffAt.comp u
        (contDiffAt_structureFn (sm.contDiffAt (op.mem_nhds hu)) (inv u hu) ξ η)
    · obtain ⟨k1, k2, -⟩ := hσ.lift G hu
      have hu' : u ∈ frames T := ⟨hσ.self_of_nhds.1, hu⟩
      refine congrArg l (structureFn_related k2
        ((sm.contDiffAt (op.mem_nhds hu')).differentiableAt (by simp))
        ((sm.contDiffAt (op.mem_nhds k1)).differentiableAt (by simp)) (inv u hu') (inv _ k1) ?_ ξ η)
      filter_upwards [ev hσ hu] with w hw using (hw.1.lift G hw.2).2.2

end MathlibExt.InvariantFrames
