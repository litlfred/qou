/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.ProjectiveZeros.ExistsChart
import QOU.Transcendental.BringsSurface.ReyesCaroccaCorrected
import Mathlib.Geometry.Manifold.IsManifold.Basic
import Mathlib.Geometry.Manifold.MFDeriv.Basic
import Mathlib.Geometry.Manifold.MFDeriv.Atlas
import Mathlib.Geometry.Manifold.MFDeriv.FDeriv
import Mathlib.Analysis.Calculus.Deriv.Prod

set_option autoImplicit false

/-!
# Smooth projective curves are compact Riemann surfaces

`exists_surface`: let `m` homogeneous polynomials in `m + 2` variables have, at each common zero, a tangent space of dimension at most 2.
If the common zeros form a connected set in `ℙᵐ⁺¹`, they form a compact Riemann surface with a holomorphic embedding.

*Proof.* The set is compact, as a closed subset of a sphere has a compact image. By the inverse function theorem one coordinate is a
holomorphic parameter near each point (`exists_param`, `exists_chart`). The change from one chart to another is a quotient of two
holomorphic functions. ∎

Archimedean step: T3 `exists_surface`
-/

open MvPolynomial Topology ContDiff

open scoped Manifold

namespace ProjectiveZeros

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

/-- **A smooth connected projective curve is a compact Riemann surface.** -/
theorem exists_surface {m : ℕ} {P : Fin m → MvPolynomial (Fin (m + 2)) ℂ} (hP : ∀ j, ∃ d, (P j).IsHomogeneous d)
    (hs : ∀ v : Fin (m + 2) → ℂ, v ≠ 0 → (∀ j, eval v (P j) = 0) → Module.finrank ℂ (tangent P v) ≤ 2)
    (hc : IsConnected (zeros (Set.range P))) : ∃ X : CompactRiemannSurface, IsCurve X (n := m + 1) (Set.range P) := by
  have hI : ∀ p ∈ Set.range P, ∃ d, p.IsHomogeneous d := Set.forall_mem_range.2 hP
  haveI : CompactSpace (zeros (Set.range P)) := isCompact_iff_compactSpace.1 (isCompact_zeros hI)
  haveI : ConnectedSpace (zeros (Set.range P)) := isConnected_iff_connectedSpace.1 hc
  choose l i e g hx he hg hgz using exists_chart hP hs
  letI : ChartedSpace ℂ (zeros (Set.range P)) :=
    { atlas := Set.range e
      chartAt := e
      mem_chart_source := hx
      chart_mem_atlas := fun x => ⟨x, rfl⟩ }
  haveI : IsManifold 𝓘(ℂ) ∞ (zeros (Set.range P)) := by
    refine isManifold_of_contDiffOn 𝓘(ℂ) ∞ _ ?_
    rintro _ _ ⟨x, rfl⟩ ⟨y, rfl⟩
    have key : ∀ z ∈ ((e x).symm ≫ₕ e y).source, g x z (l y) ≠ 0 ∧ e y ((e x).symm z) = g x z (i y) / g x z (l y) := by
      intro z hz
      have h2 := (e x).map_target hz.1
      have h3 := (he x _ h2).2.2
      rw [(e x).right_inv hz.1] at h3
      have h4 := he y _ hz.2
      have h5 := aff_of_proj h4.1 (aff_ne_zero (he x _ h2).1) (aff_spec hI (he x _ h2).1).2
      rw [← h3] at h5
      refine ⟨h5.1, h4.2.1.trans (eq_div_of_mul_eq h5.1 ?_)⟩
      rw [mul_comm]
      exact (congrFun h5.2 (i y)).symm
    have h1 : ContDiffOn ℂ ∞ (g x) ((e x).symm ≫ₕ e y).source := fun z hz => (hg x z hz.1).contDiffAt.contDiffWithinAt
    have h2 := ((contDiffOn_pi.1 h1 (i y)).div (contDiffOn_pi.1 h1 (l y)) fun z hz => (key z hz).1).congr fun z hz => (key z hz).2
    first | exact h2 | (simp only [mfld_simps] at h2 ⊢; exact h2)
  have h1 : (1 : WithTop ℕ∞) ≤ ∞ := by simp
  haveI : IsManifold 𝓘(ℂ) 1 (zeros (Set.range P)) := IsManifold.of_le (n := ∞) h1
  have hgd : ∀ x, ∀ z ∈ (e x).target, DifferentiableAt ℂ (g x) z := fun x z hz =>
    (hg x z hz).differentiableAt
  have hF : ∀ x₀, ∀ x ∈ (e x₀).source, MDifferentiableAt 𝓘(ℂ) 𝓘(ℂ, Fin (m + 2) → ℂ) (aff (l x₀)) x := fun x₀ x hs => by
    have h2 : MDifferentiableAt 𝓘(ℂ) 𝓘(ℂ) (e x₀) x := mdifferentiableAt_atlas (I := 𝓘(ℂ)) (chart_mem_atlas ℂ x₀) hs
    refine ((hgd x₀ _ ((e x₀).map_source hs)).mdifferentiableAt.comp x h2).congr_of_eventuallyEq ?_
    exact ((e x₀).open_source.eventually_mem hs).mono fun y hy => ((he x₀ y hy).2.2).symm
  refine ⟨⟨zeros (Set.range P)⟩, fun x₀ x => aff (l x₀) x, fun x₀ => ?_, fun x => ?_, fun x y h => ?_, fun v hv => ?_⟩
  · refine ((e x₀).open_source.eventually_mem (hx x₀)).mono fun x hs => ⟨hF x₀ x hs, ?_⟩
    have h2 := aff_of_proj (he x x (hx x)).1 (aff_ne_zero (he x₀ x hs).1) (aff_spec hI (he x₀ x hs).1).2
    exact ⟨_, h2.1, h2.2⟩
  · have hz := (e x).map_source (hx x)
    have h2 : mfderiv 𝓘(ℂ) 𝓘(ℂ, Fin (m + 2) → ℂ) (aff (l x)) x (1 : ℂ) = deriv (g x) (e x x) := by
      have h3 : fderiv ℂ (fun z => aff (l x) ((e x).symm z)) (e x x) = fderiv ℂ (g x) (e x x) := by
        refine Filter.EventuallyEq.fderiv_eq (((e x).open_target.eventually_mem hz).mono fun z h0 => ?_)
        have h3 := (he x _ ((e x).map_target h0)).2.2
        rw [(e x).right_inv h0] at h3
        exact h3.symm
      rw [mfderiv, if_pos (hF x x (hx x)), ← fderiv_apply_one_eq_deriv, ← h3]
      simp only [mfld_simps, fderivWithin_univ]
      rfl
    have h3 := hasDerivAt_pi.1 (hgd x _ hz).hasDerivAt
    have h4 : deriv (g x) (e x x) (l x) = 0 := (h3 (l x)).unique
      ((hasDerivAt_const _ (1 : ℂ)).congr_of_eventuallyEq (((e x).open_target.eventually_mem hz).mono fun z h0 => (hgz x z h0).1))
    have h5 : deriv (g x) (e x x) (i x) = 1 := (h3 (i x)).unique
      ((hasDerivAt_id _).congr_of_eventuallyEq (((e x).open_target.eventually_mem hz).mono fun z h0 => (hgz x z h0).2))
    refine LinearIndependent.pair_iff.2 fun s t hst => ?_
    replace hst : s • aff (l x) x + t • deriv (g x) (e x x) = 0 := by rw [← h2]; exact hst
    have h6 := congrFun hst (l x)
    rw [Pi.add_apply, Pi.smul_apply, Pi.smul_apply, h4, aff_self (he x x (hx x)).1, smul_zero, add_zero, smul_eq_mul, mul_one] at h6
    replace h6 : s = 0 := h6
    have h7 := congrFun hst (i x)
    rw [h6, zero_smul, zero_add, Pi.smul_apply, h5, smul_eq_mul, mul_one] at h7
    exact ⟨h6, h7⟩
  · obtain ⟨c, hc⟩ := h
    have hx1 := (he x x (hx x)).1
    have hc0 : c ≠ 0 := fun h0 => aff_ne_zero hx1 (by rw [show aff (l x) x = c • aff (l y) y from hc, h0, zero_smul])
    refine Subtype.ext ((aff_spec hI hx1).2.trans ?_)
    rw [show aff (l x) x = c • aff (l y) y from hc, proj_smul hc0]
    exact (aff_spec hI (he y y (hx y)).1).2.symm
  · constructor
    · intro h0
      obtain ⟨x, h2⟩ := exists_point hv h0
      exact ⟨x, _, aff_of_proj (he x x (hx x)).1 hv h2⟩
    · rintro ⟨x, c, -, rfl⟩
      exact isZero_smul hI (aff_spec hI (he x x (hx x)).1).1 c

end ProjectiveZeros
