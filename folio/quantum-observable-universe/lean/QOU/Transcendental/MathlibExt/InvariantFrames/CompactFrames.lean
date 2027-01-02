import QOU.Transcendental.MathlibExt.InvariantFrames.FrameBound
import QOU.Transcendental.MathlibExt.InvariantFrames.Invariants
import QOU.Transcendental.MathlibExt.InvariantFrames.LimitFrame

/-!
# The frames at a point with given invariants form a compact set

The overview is in `QOU.Transcendental.MathlibExt.InvariantFrames`.

Archimedean step: T3 `MathlibExt.InvariantFrames.Geometry.isCompact_frames`
-/

namespace MathlibExt.InvariantFrames

open Filter Topology
open scoped ContDiff

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {T : Set E} {g : E → E →L[ℝ] E →L[ℝ] ℝ} {J : E → E →L[ℝ] E} {Γ : E → E →L[ℝ] E →L[ℝ] E}

/-- **The frames at a point with given invariants form a compact set**, as an invariant function
measures the length of a vector of the frame. -/
theorem Geometry.isCompact_frames [FiniteDimensional ℝ E] (G : Geometry T g J Γ)
    {u₀ : E × (E →L[ℝ] E)} (h₀ : u₀ ∈ frames T) :
    IsCompact {e : E →L[ℝ] E | e.IsInvertible ∧ ∀ φ ∈ invariants T g J, φ (u₀.1, e) = φ u₀} := by
  haveI := FiniteDimensional.complete ℝ E
  haveI := FiniteDimensional.proper ℝ (E →L[ℝ] E)
  -- the metric in the frame is invariant
  have met (v w : E) : (fun u : E × (E →L[ℝ] E) => g u.1 (u.2 v) (u.2 w)) ∈ invariants T g J := by
    refine ⟨fun u hu => ?_, fun σ u hσ _ => hσ.self_of_nhds.2.2.2.1 _ _⟩
    have h1 : ContDiffAt ℝ ∞ (fun u : E × (E →L[ℝ] E) => g u.1) u :=
      (G.metric.contDiffAt (G.isOpen.mem_nhds hu.1)).comp u contDiffAt_fst
    exact ((h1.clm_apply (contDiffAt_snd.clm_apply contDiffAt_const)).clm_apply
      (contDiffAt_snd.clm_apply contDiffAt_const)).contDiffWithinAt
  obtain ⟨C, hC⟩ := G.exists_frame_bound h₀.1 u₀.2
  refine Metric.isCompact_of_isClosed_isBounded (IsSeqClosed.isClosed ?_)
    ((Metric.isBounded_closedBall (x := (0 : E →L[ℝ] E)) (r := C)).subset fun e he => ?_)
  · intro e e' he h1
    obtain ⟨-, h2⟩ := G.limit_frame (y := fun _ : ℕ => u₀.1) h₀.1 tendsto_const_nhds h₀.2 h1
      (Eventually.of_forall fun i v w => (he i).2 _ (met v w))
    refine ⟨h2, fun φ hφ => ?_⟩
    have h4 : ((u₀.1, e') : E × (E →L[ℝ] E)) ∈ frames T := ⟨h₀.1, h2⟩
    have h3 : ContinuousAt φ (u₀.1, e') :=
      (hφ.1.contDiffAt (G.frameField_smooth.1.mem_nhds h4)).continuousAt
    have h4 := h3.tendsto.comp ((tendsto_const_nhds (x := u₀.1)).prodMk_nhds h1)
    exact tendsto_nhds_unique h4 (tendsto_const_nhds.congr fun i => ((he i).2 φ hφ).symm)
  · rw [mem_closedBall_zero_iff]
    exact hC.self_of_nhds e fun v w => he.2 _ (met v w)

end MathlibExt.InvariantFrames
