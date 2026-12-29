import Mathlib.Analysis.Calculus.ContDiff.Operations
import Mathlib.Analysis.Calculus.ContDiff.RCLike
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.FDeriv
import Mathlib.Topology.Algebra.Module.FiniteDimension

/-!
# A submersion between vector spaces has a smooth local section

The overview is in `QOU.Transcendental.MathlibExt.InvariantFrames`.

Archimedean step: T3 `MathlibExt.InvariantFrames.exists_local_section`
-/

namespace MathlibExt.InvariantFrames

open Filter Topology
open scoped ContDiff

/-- **A submersion between vector spaces has a smooth local section.** -/
theorem exists_local_section {W E : Type*} [NormedAddCommGroup W] [NormedSpace ℝ W]
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E] {p : W → E} {y₀ : E}
    (h0 : p 0 = y₀) (hp : ∀ᶠ a in 𝓝 0, ContDiffAt ℝ ∞ p a)
    (hs : Function.Surjective (fderiv ℝ p 0)) :
    ∃ s : E → W, s y₀ = 0 ∧ ∀ᶠ y in 𝓝 y₀, ContDiffAt ℝ ∞ s y ∧ p (s y) = y := by
  haveI := FiniteDimensional.complete ℝ E
  obtain ⟨r', hr'⟩ := (fderiv ℝ p 0).toLinearMap.exists_rightInverse_of_surjective
    (LinearMap.range_eq_top.mpr hs)
  let r : E →L[ℝ] W := LinearMap.toContinuousLinearMap r'
  have hr (v : E) : fderiv ℝ p 0 (r v) = v := LinearMap.congr_fun hr' v
  have r0 : Tendsto r (𝓝 0) (𝓝 0) := by simpa using r.continuous.tendsto 0
  let P : E → E := p ∘ r
  have hP : ∀ᶠ u in 𝓝 (0 : E), ContDiffAt ℝ ∞ P u :=
    (r0.eventually hp).mono fun u hu => hu.comp u r.contDiff.contDiffAt
  have P0 : P 0 = y₀ := by simp only [P, Function.comp_apply, map_zero, h0]
  have hD : HasFDerivAt P ((ContinuousLinearEquiv.refl ℝ E : E ≃L[ℝ] E) : E →L[ℝ] E) 0 := by
    have h1 : HasFDerivAt p (fderiv ℝ p 0) (r 0) := by
      rw [map_zero]; exact (hp.self_of_nhds.differentiableAt (by simp)).hasFDerivAt
    exact (h1.comp (0 : E) r.hasFDerivAt).congr_fderiv (ContinuousLinearMap.ext hr)
  have hL := hP.self_of_nhds.hasStrictFDerivAt' hD (by simp)
  let φ := hL.toOpenPartialHomeomorph P
  have h0s : (0 : E) ∈ φ.source := hL.mem_toOpenPartialHomeomorph_source
  have hyt : y₀ ∈ φ.target := by rw [← P0]; exact φ.map_source h0s
  have hy0 : φ.symm y₀ = 0 := by rw [← P0]; exact φ.left_inv h0s
  have cs : Tendsto φ.symm (𝓝 y₀) (𝓝 0) := by
    simpa only [hy0] using (φ.symm.continuousAt hyt).tendsto
  have hinv : ∀ᶠ u in 𝓝 (0 : E), (fderiv ℝ P u).IsInvertible :=
    (hP.self_of_nhds.fderiv_right (m := ∞) (by simp)).continuousAt.eventually_mem
      (by rw [hD.fderiv]; exact ContinuousLinearEquiv.nhds _)
  refine ⟨r ∘ φ.symm, by simp only [Function.comp_apply, hy0, map_zero], ?_⟩
  filter_upwards [φ.open_target.mem_nhds hyt, cs.eventually hP, cs.eventually hinv]
    with y h1 h2 h3
  obtain ⟨e, he⟩ := h3
  exact ⟨r.contDiff.contDiffAt.comp y (φ.contDiffAt_symm h1 (f₀' := e)
    (by rw [he]; exact (h2.differentiableAt (by simp)).hasFDerivAt) h2), φ.right_inv h1⟩

end MathlibExt.InvariantFrames
