import QOU.Transcendental.MathlibExt.InvariantFrames.Invariants

/-!
# The algebra of a frame and a change of the frame

The overview is in `QOU.Transcendental.MathlibExt.InvariantFrames`.

Archimedean step: T3 `MathlibExt.InvariantFrames.Geometry.mem_stab_mul`
-/

namespace MathlibExt.InvariantFrames

open Filter Topology
open scoped ContDiff

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {T : Set E} {g : E → E →L[ℝ] E →L[ℝ] ℝ} {J : E → E →L[ℝ] E} {Γ : E → E →L[ℝ] E →L[ℝ] E}

/-- The change of the frame by `h`. -/
def translate (h : E →L[ℝ] E) (u : E × (E →L[ℝ] E)) : E × (E →L[ℝ] E) := (u.1, u.2.comp h)

/-- **A change of the frame**: the composition of an invariant function with it is invariant, and the
algebras of `u` and of `u h` correspond under `(v, A) ↦ (h v, h A h⁻¹)`. -/
theorem Geometry.mem_stab_mul [FiniteDimensional ℝ E] (G : Geometry T g J Γ) (h : E ≃L[ℝ] E) :
    (∀ φ ∈ invariants T g J, (fun u => φ (translate h u)) ∈ invariants T g J) ∧
      ∀ u ∈ frames T, ∀ (v : E) (A : E →L[ℝ] E),
        ((v, A) ∈ stab (frameField Γ) (invariants T g J) (translate h u) ↔
          (h v, (h : E →L[ℝ] E).comp (A.comp (h.symm : E →L[ℝ] E))) ∈
            stab (frameField Γ) (invariants T g J) u) := by
  obtain ⟨op, sm, inv⟩ := G.frameField_smooth
  have fr (h : E ≃L[ℝ] E) {u} (hu : u ∈ frames T) : translate h u ∈ frames T := by
    obtain ⟨h1, e, he⟩ := hu
    refine ⟨h1, h.trans e, ?_⟩
    change _ = u.2.comp (h : E →L[ℝ] E)
    rw [← he]; rfl
  have dR (h : E ≃L[ℝ] E) (u : E × (E →L[ℝ] E)) : HasFDerivAt (translate (h : E →L[ℝ] E))
      ((ContinuousLinearMap.fst ℝ E (E →L[ℝ] E)).prod
        (((ContinuousLinearMap.compL ℝ E E E).flip (h : E →L[ℝ] E)).comp
          (ContinuousLinearMap.snd ℝ E (E →L[ℝ] E)))) u :=
    ContinuousLinearMap.hasFDerivAt ((ContinuousLinearMap.fst ℝ E (E →L[ℝ] E)).prod
        (((ContinuousLinearMap.compL ℝ E E E).flip (h : E →L[ℝ] E)).comp
          (ContinuousLinearMap.snd ℝ E (E →L[ℝ] E))))
  have cl (h : E ≃L[ℝ] E) : ∀ φ ∈ invariants T g J,
      (fun u => φ (translate h u)) ∈ invariants T g J := by
    rintro φ ⟨h1, h2⟩
    refine ⟨fun u hu => ContDiffAt.contDiffWithinAt ?_, fun σ u hσ hu => ?_⟩
    · have h3 : ContDiffAt ℝ ∞ (translate (h : E →L[ℝ] E)) u :=
        contDiffAt_fst.prodMk (contDiffAt_snd.clm_comp contDiffAt_const)
      exact (h1.contDiffAt (op.mem_nhds (fr h hu))).comp u h3
    · exact h2 σ (translate h u) hσ (fr h (u := u) ⟨hσ.self_of_nhds.1, hu⟩).2
  have key (h : E ≃L[ℝ] E) (u) (hu : u ∈ frames T) (v : E) (A : E →L[ℝ] E)
      (H : (h v, (h : E →L[ℝ] E).comp (A.comp (h.symm : E →L[ℝ] E))) ∈
        stab (frameField Γ) (invariants T g J) u) :
      (v, A) ∈ stab (frameField Γ) (invariants T g J) (translate h u) := by
    intro φ hφ
    have h1 := H _ (cl h φ hφ)
    have h2 : HasFDerivAt (fun u => φ (translate h u)) _ u :=
      ((hφ.1.contDiffAt (op.mem_nhds (fr h hu))).differentiableAt (by simp)).hasFDerivAt.comp u
        (dR h u)
    rw [h2.fderiv] at h1
    refine Eq.trans (congrArg _ ?_) h1
    refine Prod.ext rfl (ContinuousLinearMap.ext fun x => ?_)
    simp [frameField_apply, translate]
  refine ⟨cl h, fun u hu v A => ⟨fun H => ?_, key h u hu v A⟩⟩
  have h1 := key h.symm (translate h u) (fr h hu) (h v)
    ((h : E →L[ℝ] E).comp (A.comp (h.symm : E →L[ℝ] E))) (by
      convert H using 2
      · exact h.symm_apply_apply v
      · refine ContinuousLinearMap.ext fun x => ?_
        change h.symm (h (A (h.symm (h x)))) = A x
        rw [h.symm_apply_apply, h.symm_apply_apply])
  have h2 : translate (h.symm : E →L[ℝ] E) (translate h u) = u :=
    Prod.ext rfl (ContinuousLinearMap.ext fun x => congrArg u.2 (h.apply_symm_apply x))
  rwa [h2] at h1

end MathlibExt.InvariantFrames
