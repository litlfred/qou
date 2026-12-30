/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.BringsSurface.SurfaceFunctionField.MdiffCoord

set_option autoImplicit false

/-!
# The meromorphic functions on a projective curve: `isEmbedding_of_isCurve`

Archimedean step: T3 `isEmbedding_of_isCurve`
-/

open Filter Topology RiemannRoch MvPolynomial

open scoped Manifold ContDiff

namespace RiemannSurfaceField

section curve

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

variable (X : CompactRiemannSurface)

/-- The Riemann surface of a projective curve is embedded in the projective space. -/
theorem isEmbedding_of_isCurve {n : ℕ} {I : Set (MvPolynomial (Fin (n + 1)) ℂ)} (h : IsCurve X I) :
    ∃ F : X.X → X.X → Fin (n + 1) → ℂ, IsEmbedding F ∧
      ∀ v : Fin (n + 1) → ℂ, v ≠ 0 → ((∀ p ∈ I, eval v p = 0) ↔ ∃ x, ∃ c : ℂ, c ≠ 0 ∧ v = c • F x x) := by
  obtain ⟨F, h1, h2, h3, h4⟩ := h
  refine ⟨F, ⟨fun p i => ?_, fun p => (h1 p).mono fun x hx => hx.2, fun p => ?_, fun p q c e => h3 p q ⟨c, e⟩⟩, h4⟩
  · exact mdiff_coord X ((h1 p).mono fun x hx => (((ContinuousLinearMap.proj i :
      (Fin (n + 1) → ℂ) →L[ℂ] ℂ).mdifferentiableAt).comp x hx.1))
  · have hd := (h1 p).self_of_nhds.1
    set G : ℂ → Fin (n + 1) → ℂ := fun z => F p ((chartAt ℂ p).symm z)
    have h5 : mfderiv 𝓘(ℂ) 𝓘(ℂ, Fin (n + 1) → ℂ) (F p) p = fderiv ℂ G (chartAt ℂ p p) := by
      rw [hd.mfderiv]
      simp only [mfld_simps, fderivWithin_univ]
      rfl
    have h6 : DifferentiableAt ℂ G (chartAt ℂ p p) := by
      have := ((mdifferentiableAt_iff _ _).1 hd).2
      simp only [mfld_simps, differentiableWithinAt_univ] at this
      exact this
    have h7 : ∀ i, deriv (coordFun p fun x => F p x i) (chartAt ℂ p p) = fderiv ℂ G (chartAt ℂ p p) 1 i := fun i =>
      (hasDerivAt_pi.1 h6.hasFDerivAt.hasDerivAt i).deriv
    have h8 := LinearIndependent.pair_iff.1 (h2 p)
    rw [h5] at h8
    obtain ⟨j, hj⟩ : ∃ j, F p p j ≠ 0 := by
      by_contra hne
      push_neg at hne
      exact one_ne_zero (h8 1 0 (by rw [show F p p = 0 from funext hne, smul_zero, zero_add]; exact zero_smul ℂ _)).1
    by_contra hne
    push_neg at hne
    refine hj (h8 (-(fderiv ℂ G (chartAt ℂ p p) 1 j)) (F p p j) (funext fun i => ?_)).2
    have := hne i j hj
    rw [h7, h7] at this
    change _ * _ + _ * _ = (0 : ℂ)
    linear_combination this

end curve

end RiemannSurfaceField
