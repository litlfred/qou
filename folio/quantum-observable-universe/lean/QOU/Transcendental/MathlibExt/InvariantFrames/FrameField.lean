import Mathlib.Topology.Algebra.Module.FiniteDimension
import QOU.Transcendental.MathlibExt.InvariantFrames.Basic
import QOU.Transcendental.MathlibExt.InvariantFrames.ConnectionNatural

/-!
# The parallelism of the space of linear frames

The overview is in `QOU.Transcendental.MathlibExt.InvariantFrames`. A frame at `y` is an invertible
linear map `e`. The field of `(v, A)` at `(y, e)` is the sum of the horizontal lift of `e v` and of
the vertical vector `e A`.

Archimedean step: T3 `MathlibExt.InvariantFrames.Geometry.frameField_smooth`
-/

namespace MathlibExt.InvariantFrames

open Filter Topology
open scoped ContDiff

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- The parallelism of the space of linear frames. -/
noncomputable def frameField (Γ : E → E →L[ℝ] E →L[ℝ] E) (u : E × (E →L[ℝ] E)) :
    E × (E →L[ℝ] E) →L[ℝ] E × (E →L[ℝ] E) :=
  (u.2.comp (ContinuousLinearMap.fst ℝ E (E →L[ℝ] E))).prod
    ((ContinuousLinearMap.compL ℝ E E E u.2).comp (ContinuousLinearMap.snd ℝ E (E →L[ℝ] E)) -
      (((ContinuousLinearMap.compL ℝ E E E).flip u.2).comp ((Γ u.1).comp u.2)).comp
        (ContinuousLinearMap.fst ℝ E (E →L[ℝ] E)))

/-- The linear frames over `T`. -/
def frames (T : Set E) : Set (E × (E →L[ℝ] E)) := {u | u.1 ∈ T ∧ u.2.IsInvertible}

theorem frameField_apply (Γ : E → E →L[ℝ] E →L[ℝ] E) (u : E × (E →L[ℝ] E)) (v : E) (A : E →L[ℝ] E) :
    frameField Γ u (v, A) = (u.2 v, u.2.comp A - (Γ u.1 (u.2 v)).comp u.2) := rfl

variable {T : Set E} {g : E → E →L[ℝ] E →L[ℝ] ℝ} {J : E → E →L[ℝ] E} {Γ : E → E →L[ℝ] E →L[ℝ] E}

/-- **The frames are an open set on which the parallelism is smooth and invertible.** -/
theorem Geometry.frameField_smooth [FiniteDimensional ℝ E] (G : Geometry T g J Γ) :
    IsOpen (frames T) ∧ ContDiffOn ℝ ∞ (frameField Γ) (frames T) ∧
      ∀ u ∈ frames T, (frameField Γ u).IsInvertible := by
  haveI := FiniteDimensional.complete ℝ E
  refine ⟨?_, fun u hu => ContDiffAt.contDiffWithinAt ?_, fun u hu => ?_⟩
  · have h1 : IsOpen {e : E →L[ℝ] E | e.IsInvertible} :=
      isOpen_iff_mem_nhds.mpr fun e ⟨e', he'⟩ => he' ▸ e'.nhds
    exact (G.isOpen.preimage continuous_fst).inter (h1.preimage continuous_snd)
  · have h1 : ContDiffAt ℝ ∞ (fun u : E × (E →L[ℝ] E) => Γ u.1) u :=
      ContDiffAt.comp u (G.conn.contDiffAt (G.isOpen.mem_nhds hu.1)) contDiffAt_fst
    have h2 : ContDiffAt ℝ ∞ (fun u : E × (E →L[ℝ] E) => u.2) u := contDiffAt_snd
    have h3 : ContDiffAt ℝ ∞ (fun u : E × (E →L[ℝ] E) =>
        (ContinuousLinearMap.inl ℝ E (E →L[ℝ] E)).comp
          (u.2.comp (ContinuousLinearMap.fst ℝ E (E →L[ℝ] E))) +
        (ContinuousLinearMap.inr ℝ E (E →L[ℝ] E)).comp
          ((ContinuousLinearMap.compL ℝ E E E u.2).comp (ContinuousLinearMap.snd ℝ E (E →L[ℝ] E)) -
      (((ContinuousLinearMap.compL ℝ E E E).flip u.2).comp ((Γ u.1).comp u.2)).comp
        (ContinuousLinearMap.fst ℝ E (E →L[ℝ] E)))) u := by
      refine (contDiffAt_const.clm_comp (h2.clm_comp contDiffAt_const)).add
        (contDiffAt_const.clm_comp (ContDiffAt.sub ?_ ?_))
      · exact ((ContinuousLinearMap.contDiff _).contDiffAt.comp u h2).clm_comp contDiffAt_const
      · exact (((ContinuousLinearMap.contDiff _).contDiffAt.comp u h2).clm_comp
          (h1.clm_comp h2)).clm_comp contDiffAt_const
    refine h3.congr_of_eventuallyEq (Eventually.of_forall fun u => ?_)
    refine ContinuousLinearMap.ext fun ⟨v, A⟩ => ?_
    refine (frameField_apply Γ u v A).trans (Prod.ext (add_zero _).symm (zero_add _).symm)
  · obtain ⟨e, he⟩ := hu.2
    have inj : Function.Injective (frameField Γ u).toLinearMap := by
      refine (injective_iff_map_eq_zero _).mpr fun ⟨v, A⟩ hv => ?_
      have h1 : frameField Γ u (v, A) = 0 := hv
      rw [frameField_apply, ← he] at h1
      have h2 : v = 0 := e.injective ((congrArg Prod.fst h1).trans (map_zero e).symm)
      have h3 := congrArg Prod.snd h1
      subst h2
      refine Prod.ext rfl (ContinuousLinearMap.ext fun x => e.injective ?_)
      have h4 := DFunLike.congr_fun h3 x
      simpa using h4
    refine ⟨(LinearEquiv.ofInjectiveEndo _ inj).toContinuousLinearEquiv, ?_⟩
    exact ContinuousLinearMap.ext fun v => rfl

end MathlibExt.InvariantFrames
