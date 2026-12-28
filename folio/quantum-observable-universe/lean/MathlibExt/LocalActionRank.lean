import Mathlib.LinearAlgebra.FiniteDimensional.Basic
import MathlibExt.LocalActionJet

/-!
# The orbit map of a local group action has constant rank

Let `A : V × E → E` be an action near `(0, o)` of a local group with product `m : V × V → V`. The
derivative of the orbit map `a ↦ A (a, o)` has the same rank at each point `a` near `0`
(`finrank_range_orbit`).

Fix `a` and differentiate `A (a, A (b, o)) = A (m (a, b), o)` in `b` at `b = 0`. The derivative of
the orbit map at `a`, after the derivative of `b ↦ m (a, b)`, is the derivative of the orbit map at
`0`, followed by the derivative of `u ↦ A (a, u)`. For `a = 0` the two factors are the identity, so
they are invertible for `a` near `0`.
-/

namespace MathlibExt.LocalAction

open Filter Topology Module

variable {V E : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [NormedAddCommGroup E]
  [NormedSpace ℝ E] {A : V × E → E} {m : V × V → V} {o : E}

/-- If `T ∘ w = u ∘ S` with `u`, `w` invertible, then `T` and `S` have the same rank. -/
theorem finrank_range_eq_of_comp {T S : V →L[ℝ] E} (u : E ≃L[ℝ] E) (w : V ≃L[ℝ] V)
    (h : T.comp (w : V →L[ℝ] V) = (u : E →L[ℝ] E).comp S) :
    finrank ℝ (LinearMap.range T.toLinearMap) = finrank ℝ (LinearMap.range S.toLinearMap) := by
  have h1 : LinearMap.range T.toLinearMap =
      (LinearMap.range S.toLinearMap).map u.toLinearEquiv.toLinearMap := by
    ext y
    constructor
    · rintro ⟨x, rfl⟩
      refine ⟨S (w.symm x), ⟨_, rfl⟩, ?_⟩
      have := DFunLike.congr_fun h (w.symm x)
      change T (w (w.symm x)) = u (S (w.symm x)) at this
      rw [w.apply_symm_apply] at this
      exact this.symm
    · rintro ⟨_, ⟨x, rfl⟩, rfl⟩
      exact ⟨w x, DFunLike.congr_fun h x⟩
  rw [h1]
  exact LinearEquiv.finrank_map_eq u.toLinearEquiv _

omit [NormedSpace ℝ V] in
theorem continuousAt_comp_right {F G : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    [NormedAddCommGroup G] [NormedSpace ℝ G] {B : V → F →L[ℝ] G} {a : V} (hB : ContinuousAt B a)
    (i : E →L[ℝ] F) : ContinuousAt (fun a => (B a).comp i) a :=
  ((ContinuousLinearMap.compL ℝ E F G).flip i).continuous.continuousAt.comp hB

omit [NormedSpace ℝ V] in
theorem eventually_equiv [CompleteSpace E] {B : V → E →L[ℝ] E} (hB : ContinuousAt B 0)
    (h0 : B 0 = ContinuousLinearMap.id ℝ E) :
    ∀ᶠ a in 𝓝 0, ∃ u : E ≃L[ℝ] E, (u : E →L[ℝ] E) = B a :=
  hB.eventually (by rw [h0]; exact ContinuousLinearEquiv.nhds (ContinuousLinearEquiv.refl ℝ E))

/-- **The orbit map has constant rank near the unit.** -/
theorem finrank_range_orbit [CompleteSpace V] [CompleteSpace E] (hA : ContDiffAt ℝ 2 A (0, o))
    (h0 : ∀ᶠ u in 𝓝 o, A (0, u) = u) (hm : ContDiffAt ℝ 2 m (0, 0))
    (hm0 : ∀ᶠ h in 𝓝 (0 : V), m (0, h) = h) (hm1 : ∀ᶠ h in 𝓝 (0 : V), m (h, 0) = h)
    (hact : ∀ᶠ p in 𝓝 ((0, 0) : V × V), A (p.1, A (p.2, o)) = A (m p, o)) :
    ∀ᶠ a in 𝓝 (0 : V), finrank ℝ (LinearMap.range (fderiv ℝ (fun b => A (b, o)) a).toLinearMap) =
      finrank ℝ (LinearMap.range (fderiv ℝ (fun b => A (b, o)) 0).toLinearMap) := by
  have ho : A (0, o) = o := h0.self_of_nhds
  have tA : Tendsto (fun a : V => ((a, o) : V × E)) (𝓝 0) (𝓝 (0, o)) :=
    (continuous_id.prodMk continuous_const).tendsto _
  have tm : Tendsto (fun a : V => ((a, 0) : V × V)) (𝓝 0) (𝓝 (0, 0)) :=
    (continuous_id.prodMk continuous_const).tendsto _
  have dA := tA.eventually ((hA.eventually (by simp)).mono fun p hp =>
    hp.differentiableAt one_le_two)
  have dm := tm.eventually ((hm.eventually (by simp)).mono fun p hp =>
    hp.differentiableAt one_le_two)
  have cA := continuousAt_comp_right (ContinuousAt.comp (f := fun a : V => ((a, o) : V × E))
    (x := 0) (differentiableAt_fderiv hA).continuousAt tA) (ContinuousLinearMap.inr ℝ V E)
  have cm := continuousAt_comp_right (ContinuousAt.comp (f := fun a : V => ((a, 0) : V × V))
    (x := 0) (differentiableAt_fderiv hm).continuousAt tm) (ContinuousLinearMap.inr ℝ V V)
  have uA := eventually_equiv cA (ContinuousLinearMap.ext fun v => fderiv_unit hA h0 v)
  have um := eventually_equiv cm (ContinuousLinearMap.ext fun v => fderiv_unit hm hm0 v)
  filter_upwards [dA, dm, uA, um, tm.eventually hact.eventually_nhds, hm1]
    with a k1 k2 ⟨u, hu⟩ ⟨w, hw⟩ k5 k6
  have i0 : HasFDerivAt (fun b : V => ((b, o) : V × E)) (ContinuousLinearMap.inl ℝ V E) a :=
    (hasFDerivAt_id a).prodMk (hasFDerivAt_const o a)
  have e1 : HasFDerivAt (fun b => A (b, o)) ((fderiv ℝ A (a, o)).comp
    (ContinuousLinearMap.inl ℝ V E)) a := HasFDerivAt.comp a k1.hasFDerivAt i0
  have e0 := hasFDerivAt_orbit hA
  refine finrank_range_eq_of_comp u w ?_
  rw [hu, hw, e1.fderiv, e0.fderiv]
  -- the two derivatives in `b` at `b = 0`
  have j1 : HasFDerivAt (fun b : V => ((a, b) : V × V)) (ContinuousLinearMap.inr ℝ V V) 0 :=
    (hasFDerivAt_const a 0).prodMk (hasFDerivAt_id 0)
  have j2 : HasFDerivAt (fun b : V => m (a, b))
      ((fderiv ℝ m (a, 0)).comp (ContinuousLinearMap.inr ℝ V V)) 0 :=
    HasFDerivAt.comp (0 : V) k2.hasFDerivAt j1
  have e1' : HasFDerivAt (fun b => A (b, o)) ((fderiv ℝ A (a, o)).comp
    (ContinuousLinearMap.inl ℝ V E)) (m (a, 0)) := by rw [k6]; exact e1
  have j3 := HasFDerivAt.comp (0 : V) e1' j2
  have j4 : HasFDerivAt (fun u : E => ((a, u) : V × E)) (ContinuousLinearMap.inr ℝ V E)
      (A (0, o)) := (hasFDerivAt_const a _).prodMk (hasFDerivAt_id _)
  have k1' : HasFDerivAt A (fderiv ℝ A (a, o)) (a, A (0, o)) := by rw [ho]; exact k1.hasFDerivAt
  have j5 : HasFDerivAt (fun u : E => A (a, u))
      ((fderiv ℝ A (a, o)).comp (ContinuousLinearMap.inr ℝ V E)) (A (0, o)) :=
    HasFDerivAt.comp (A (0, o)) k1' j4
  have j6 := HasFDerivAt.comp (0 : V) j5 e0
  have t : ∀ᶠ b in 𝓝 (0 : V), A (a, A (b, o)) = A (m (a, b), o) :=
    ((continuous_const.prodMk continuous_id).tendsto (0 : V)).eventually k5
  exact (j6.unique (j3.congr_of_eventuallyEq t)).symm

end MathlibExt.LocalAction
