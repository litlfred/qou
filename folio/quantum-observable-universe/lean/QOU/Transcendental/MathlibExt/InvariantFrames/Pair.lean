import MathlibExt.ThreeSymmetricJet
import QOU.Transcendental.MathlibExt.InvariantFrames.BracketFst
import QOU.Transcendental.MathlibExt.InvariantFrames.EndoKill
import QOU.Transcendental.MathlibExt.ThreeSymmetricAction.ExistsPairOfAction

/-!
# The algebra of a frame is a nearly Kähler pair

The overview is in `QOU.Transcendental.MathlibExt.InvariantFrames`. Let `j` be an injective map from
a Lie algebra `𝔤` to the algebra of a frame `u₀` that respects the brackets, and let its first
component be onto. If the geometry is nearly Kähler at the point of `u₀`, but not Kähler, then `𝔤`
is a nearly Kähler pair.

Archimedean step: T3 `MathlibExt.InvariantFrames.Geometry.exists_pair`
-/

namespace MathlibExt.InvariantFrames

open Filter Topology Module LocalAction ThreeSymmetric
open scoped ContDiff

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {T : Set E} {g : E → E →L[ℝ] E →L[ℝ] ℝ} {J : E → E →L[ℝ] E} {Γ : E → E →L[ℝ] E →L[ℝ] E}
  {𝔤 : Type*} [LieRing 𝔤] [LieAlgebra ℝ 𝔤] [FiniteDimensional ℝ 𝔤]

/-- **The algebra of a frame is a nearly Kähler pair.** -/
theorem Geometry.exists_pair [FiniteDimensional ℝ E] (G : Geometry T g J Γ) {u₀ : E × (E →L[ℝ] E)}
    (h₀ : u₀ ∈ frames T) (hsq : ∀ v, J u₀.1 (J u₀.1 v) = -v)
    (hskew : ∀ v w, g u₀.1 (J u₀.1 v) w = -g u₀.1 v (J u₀.1 w)) {nJ : E →ₗ[ℝ] End ℝ E}
    (hnJ : ∀ u v w, g u₀.1 (nJ u v) w = g u₀.1 (fderiv ℝ J u₀.1 u v) w +
      christoffel (formMap ∘ₗ (fderiv ℝ g u₀.1).toLinearMap) u (J u₀.1 v) w +
      christoffel (formMap ∘ₗ (fderiv ℝ g u₀.1).toLinearMap) u v (J u₀.1 w))
    (nearly : ∀ u, nJ u u = 0) (strict : nJ ≠ 0) (j : 𝔤 →ₗ[ℝ] E × (E →L[ℝ] E))
    (hj : ∀ a, j a ∈ stab (frameField Γ) (invariants T g J) u₀)
    (hbr : ∀ a b, j ⁅a, b⁆ = structureFn (frameField Γ) u₀ (j a) (j b))
    (inj : Function.Injective j) (sur : Function.Surjective fun a => (j a).1) :
    ∃ (ι : E →ₗ[ℝ] 𝔤) (Λ : E →ₗ[ℝ] End ℝ E),
      IsNearlyKahlerPair (formMap (g u₀.1)) (endoMap (J u₀.1)) Λ ι
        (u₀.2.toLinearMap ∘ₗ LinearMap.fst ℝ E (E →L[ℝ] E) ∘ₗ j) ∧
        ∀ x y, covDerivJ (endoMap (J u₀.1)) Λ x y = nJ x y := by
  haveI := FiniteDimensional.complete ℝ E
  obtain ⟨op, sm, inv⟩ := G.frameField_smooth
  have hn := G.isOpen.mem_nhds h₀.1
  have dg := ((G.metric.contDiffAt hn).differentiableAt (by simp)).hasFDerivAt
  obtain ⟨e₀, he₀⟩ := h₀.2
  have he (v) : u₀.2 (e₀.symm v) = v := by rw [← he₀]; exact e₀.apply_symm_apply v
  have he' (v) : e₀.symm (u₀.2 v) = v := by rw [← he₀]; exact e₀.symm_apply_apply v
  -- the derivative of the frame along a field, in the tangent space
  let S : E × (E →L[ℝ] E) →ₗ[ℝ] (E →L[ℝ] E) := LinearMap.snd ℝ E (E →L[ℝ] E) ∘ₗ
    (frameField Γ u₀).toLinearMap
  let D₀ : (E →L[ℝ] E) →ₗ[ℝ] End ℝ E := ContinuousLinearMap.coeLM ℝ ∘ₗ
    ((ContinuousLinearMap.compL ℝ E E E).flip (e₀.symm : E →L[ℝ] E)).toLinearMap
  let D : 𝔤 →ₗ[ℝ] End ℝ E := D₀ ∘ₗ S ∘ₗ j
  have hD (a : 𝔤) (v : E) : D a v = (frameField Γ u₀ (j a)).2 (e₀.symm v) := rfl
  have hX (a : 𝔤) : (frameField Γ u₀ (j a)).1 = u₀.2 (j a).1 := rfl
  have hkill (a : 𝔤) (v w : E) : fderiv ℝ g u₀.1 (u₀.2 (j a).1) v w + g u₀.1 (D a v) w +
      g u₀.1 v (D a w) = 0 := by
    have h := G.metric_kill h₀ (hj a) (e₀.symm v) (e₀.symm w)
    rwa [he, he] at h
  have hhol (a : 𝔤) (v : E) : fderiv ℝ J u₀.1 (u₀.2 (j a).1) v =
      D a (J u₀.1 v) - J u₀.1 (D a v) := by
    have h := G.endo_kill h₀ (hj a) (v := e₀.symm v) (v' := e₀.symm (J u₀.1 v)) (by rw [he, he])
    rwa [he] at h
  have hbr' (a b : 𝔤) : u₀.2 (j ⁅a, b⁆).1 = D a (u₀.2 (j b).1) - D b (u₀.2 (j a).1) := by
    rw [hbr, G.bracket_fst h₀, hD, hD, he', he']
  refine exists_pair_of_jet (g := formMap (g u₀.1)) (J := endoMap (J u₀.1))
    (dg := formMap ∘ₗ (fderiv ℝ g u₀.1).toLinearMap)
    (dJ := endoMap ∘ₗ (fderiv ℝ J u₀.1).toLinearMap)
    (D := D) (G.symm _ h₀.1) (G.pos _ h₀.1) hsq hskew ?_ hnJ nearly strict ?_ hbr' hkill hhol ?_
  · intro u v w
    have h1 (v w : E) := (dg.clm_apply (hasFDerivAt_const v u₀.1)).clm_apply
      (hasFDerivAt_const w u₀.1)
    have h2 := DFunLike.congr_fun ((h1 v w).unique ((h1 w v).congr_of_eventuallyEq
      (eventually_of_mem hn fun u hu => G.symm u hu v w))) u
    have h3 : fderiv ℝ g u₀.1 u v w = fderiv ℝ g u₀.1 u w v := by simpa using h2
    exact h3
  · intro v
    obtain ⟨a, ha⟩ := sur (e₀.symm v)
    exact ⟨a, (congrArg u₀.2 ha).trans (he v)⟩
  · intro a h1 h2
    have h3 : (frameField Γ u₀ (j a)) = 0 := by
      refine Prod.ext h1 (ContinuousLinearMap.ext fun v => ?_)
      have h4 := LinearMap.congr_fun h2 (u₀.2 v)
      rw [hD, he'] at h4
      exact h4
    obtain ⟨e, h4⟩ := inv u₀ h₀
    rw [← h4] at h3
    exact inj ((e.injective (h3.trans (map_zero e).symm)).trans (map_zero j).symm)

end MathlibExt.InvariantFrames
