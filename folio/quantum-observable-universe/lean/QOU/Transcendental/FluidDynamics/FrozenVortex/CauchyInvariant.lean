/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.FluidDynamics.FrozenVortex.MixedDerivative
import Mathlib.Analysis.Calculus.MeanValue

/-!
# The vorticity form is carried by the flow of an ideal fluid

Let `E` be a real normed space with a symmetric continuous bilinear form `B`, in place of the
Euclidean inner product. A velocity `V (t, x)` solves the Euler equation of a barotropic fluid with
potential `h` if `B (∂ₜV + (V·∇)V, c) = - (∂_c h)` for all `c`. The vorticity form of `V` is the
exterior derivative of the one-form `B (V, ·)` in the space variable. The theorem is Cauchy's: the
flow of `V` carries the vorticity form at one time to the vorticity form at any other time.

Archimedean step: T3 vform_flow
-/

namespace QOU.FluidDynamics.FrozenVortex

open Set

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- The vorticity form `B (∂ₐV, b) - B (∂_bV, a)`. -/
noncomputable def vform (B : E →L[ℝ] E →L[ℝ] ℝ) (V : ℝ × E → E) (z : ℝ × E) (a b : E) : ℝ :=
  B (fderiv ℝ V z (0, a)) b - B (fderiv ℝ V z (0, b)) a

/-- **Cauchy's theorem.** Along the flow `φ` of a solution of the Euler equation the vorticity form
does not change. -/
theorem vform_flow {B : E →L[ℝ] E →L[ℝ] ℝ} (hB : ∀ a b, B a b = B b a) {I : Set ℝ} (hI : IsOpen I)
    (hc : IsPreconnected I) {φ V : ℝ × E → E} {h : ℝ × E → ℝ}
    (hφ : ∀ t ∈ I, ∀ y, ContDiffAt ℝ 2 φ (t, y)) (hV : ∀ t ∈ I, ∀ y, ContDiffAt ℝ 2 V (t, y))
    (hh : ∀ t ∈ I, ∀ y, ContDiffAt ℝ 2 h (t, y))
    (flow : ∀ t ∈ I, ∀ y, fderiv ℝ φ (t, y) (1, 0) = V (t, φ (t, y)))
    (euler : ∀ t ∈ I, ∀ y c, B (fderiv ℝ V (t, y) (1, V (t, y))) c = -fderiv ℝ h (t, y) (0, c))
    {s t : ℝ} (hs : s ∈ I) (ht : t ∈ I) (x a b : E) :
    vform B V (t, φ (t, x)) (fderiv ℝ φ (t, x) (0, a)) (fderiv ℝ φ (t, x) (0, b))
      = vform B V (s, φ (s, x)) (fderiv ℝ φ (s, x) (0, a)) (fderiv ℝ φ (s, x) (0, b)) := by
  -- the velocity in Lagrangian coordinates
  let q : ℝ × E → ℝ × E := fun z => (z.1, φ z)
  let U : ℝ × E → E := fun z => V (q z)
  have near : ∀ r ∈ I, ∀ y : E, ∀ᶠ z : ℝ × E in nhds (r, y), z.1 ∈ I := fun r hr y =>
    continuous_fst.continuousAt.eventually (hI.mem_nhds hr)
  have hq : ∀ r ∈ I, ∀ y, ContDiffAt ℝ 2 q (r, y) := fun r hr y => contDiffAt_fst.prodMk (hφ r hr y)
  have hU : ∀ r ∈ I, ∀ y, ContDiffAt ℝ 2 U (r, y) := fun r hr y =>
    (hV r hr (φ (r, y))).comp (r, y) (hq r hr y)
  have dq : ∀ r ∈ I, ∀ y p, fderiv ℝ q (r, y) p = (p.1, fderiv ℝ φ (r, y) p) := fun r hr y p => by
    have := (hasFDerivAt_fst (𝕜 := ℝ) (p := (r, y))).prodMk
      ((hφ r hr y).differentiableAt two_ne_zero).hasFDerivAt
    rw [this.fderiv]; rfl
  have dU : ∀ r ∈ I, ∀ y p, fderiv ℝ U (r, y) p
      = fderiv ℝ V (r, φ (r, y)) (p.1, fderiv ℝ φ (r, y) p) := fun r hr y p => by
    have := ((hV r hr (φ (r, y))).differentiableAt two_ne_zero).hasFDerivAt.comp (r, y)
      ((hq r hr y).differentiableAt two_ne_zero).hasFDerivAt
    rw [show fderiv ℝ U (r, y) = _ from this.fderiv, ContinuousLinearMap.comp_apply, dq r hr y]
  have key : ∀ r ∈ I, HasDerivAt (fun r => vform B V (r, φ (r, x)) (fderiv ℝ φ (r, x) (0, a))
      (fderiv ℝ φ (r, x) (0, b))) 0 r := by
    intro r hr
    have d1 : ∀ c, HasDerivAt (fun s => fderiv ℝ φ (s, x) (0, c)) (fderiv ℝ U (r, x) (0, c)) r := by
      intro c
      have e := hasDerivAt_space (hφ r hr x) c
      have : (fun z => fderiv ℝ φ z (1, 0)) =ᶠ[nhds (r, x)] U :=
        (near r hr x).mono fun z hz => flow z.1 hz z.2
      rwa [this.fderiv_eq] at e
    have d2 : ∀ c, HasDerivAt (fun s => fderiv ℝ U (s, x) (0, c))
        (fderiv ℝ (fun z => fderiv ℝ U z (1, 0)) (r, x) (0, c)) r := fun c =>
      hasDerivAt_space (hU r hr x) c
    -- the force is a gradient
    have hh1 : DifferentiableAt ℝ (fderiv ℝ h) (q (r, x)) :=
      ((hh r hr (φ (r, x))).fderiv_right (m := 1) one_add_one_eq_two.le).differentiableAt (by simp)
    have hU1 : DifferentiableAt ℝ (fderiv ℝ U) (r, x) :=
      ((hU r hr x).fderiv_right (m := 1) one_add_one_eq_two.le).differentiableAt (by simp)
    have force : ∀ c d, B (fderiv ℝ (fun z => fderiv ℝ U z (1, 0)) (r, x) (0, c)) d
        = -fderiv ℝ (fderiv ℝ h) (q (r, x)) (0, fderiv ℝ φ (r, x) (0, c)) (0, d) := by
      intro c d
      have ev : (fun z => B (fderiv ℝ U z (1, 0)) d)
          =ᶠ[nhds (r, x)] fun z => -fderiv ℝ h (q z) (0, d) :=
        (near r hr x).mono fun z hz => by
          change B (fderiv ℝ U (z.1, z.2) (1, 0)) d = -fderiv ℝ h (z.1, φ z) (0, d)
          rw [dU z.1 hz z.2, flow z.1 hz z.2, euler z.1 hz]
      have l : HasFDerivAt (fun z => B (fderiv ℝ U z (1, 0)) d) _ (r, x) :=
        ((B.flip d).hasFDerivAt).comp (r, x)
          (hU1.clm_apply (differentiableAt_const _)).hasFDerivAt
      have m : HasFDerivAt (fun z => -fderiv ℝ h (q z) (0, d)) _ (r, x) :=
        ((hh1.hasFDerivAt.comp (r, x) ((hq r hr x).differentiableAt two_ne_zero).hasFDerivAt).clm_apply
          (hasFDerivAt_const (0, d) (r, x))).neg
      have e := congrArg (fun L => L (0, c)) ((l.congr_of_eventuallyEq ev.symm).unique m)
      simp only [ContinuousLinearMap.comp_apply, ContinuousLinearMap.flip_apply,
        ContinuousLinearMap.neg_apply, ContinuousLinearMap.add_apply,
        ContinuousLinearMap.zero_apply, map_zero, zero_add, dq r hr x] at e
      simpa using e
    have sym := (hh r hr (φ (r, x))).isSymmSndFDerivAt minSmoothness_of_isRCLikeNormedField.le
    have dd := ((B.hasFDerivAt.comp_hasDerivAt r (d2 a)).clm_apply (d1 b)).sub
      ((B.hasFDerivAt.comp_hasDerivAt r (d2 b)).clm_apply (d1 a))
    have ev : (fun r => vform B V (r, φ (r, x)) (fderiv ℝ φ (r, x) (0, a)) (fderiv ℝ φ (r, x) (0, b)))
        =ᶠ[nhds r] fun s => B (fderiv ℝ U (s, x) (0, a)) (fderiv ℝ φ (s, x) (0, b))
          - B (fderiv ℝ U (s, x) (0, b)) (fderiv ℝ φ (s, x) (0, a)) :=
      Filter.Eventually.mono (hI.mem_nhds hr) fun s hs => by simp only [vform, dU s hs x]
    refine (dd.congr_of_eventuallyEq ev).congr_deriv ?_
    rw [force, force, Function.comp_apply, Function.comp_apply,
      hB (fderiv ℝ U (r, x) (0, b)) (fderiv ℝ U (r, x) (0, a))]
    have := sym (0, fderiv ℝ φ (r, x) (0, a)) (0, fderiv ℝ φ (r, x) (0, b))
    change fderiv ℝ (fderiv ℝ h) (q (r, x)) _ _ = fderiv ℝ (fderiv ℝ h) (q (r, x)) _ _ at this
    rw [this]; ring
  exact hI.is_const_of_deriv_eq_zero hc (fun r hr => (key r hr).differentiableAt.differentiableWithinAt)
    (fun r hr => (key r hr).deriv) ht hs

end QOU.FluidDynamics.FrozenVortex
