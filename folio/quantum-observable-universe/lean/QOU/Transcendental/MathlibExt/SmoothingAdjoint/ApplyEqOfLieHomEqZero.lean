import QOU.Transcendental.MathlibExt.SmoothingAdjoint.ContDiffCompInverse

/-!
# The adjoint of a smoothing operator, and vectors that the Lie algebra annihilates, step 3 of 6: `apply_eq_of_lieHom_eq_zero`

The overview is in `QOU.Transcendental.MathlibExt.SmoothingAdjoint`.

Archimedean step: T3 `SmoothVectors.apply_eq_of_lieHom_eq_zero`
-/

namespace MathlibExt.SmoothVectors

open Set Function MeasureTheory UnitsMeasurable RingInverseSupport
open scoped ContDiff Topology InnerProductSpace

section

variable {A H : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [NormedAddCommGroup H]
  [NormedSpace ℝ H] {π : Aˣ →* (H →L[ℝ] H)} {f : A → ℝ} {K : Set A}

/-- **A smooth vector that is annihilated by the Lie algebra is fixed by the connected component.** -/
theorem apply_eq_of_lieHom_eq_zero {v : smoothVectors π}
    (hv : ∀ x, lieHom π x v = 0) {g : Aˣ} (hg : g ∈ connectedComponent (1 : Aˣ)) :
    π g v = v := by
  have h₁ (k : Aˣ) : fderiv ℝ (orbit π v.1) k = 0 := ContinuousLinearMap.ext fun x => by
    have h := fderiv_orbit_mul v.2 k (↑k⁻¹ * x)
    rw [Units.mul_inv_cancel_left] at h
    rw [h, ← coe_lieHom, hv]
    exact map_zero (π k)
  have h₂ : IsLocallyConstant fun k : Aˣ => π k v := by
    refine (IsLocallyConstant.iff_eventually_eq _).2 fun k => ?_
    obtain ⟨r, hr, hr'⟩ := Metric.isOpen_iff.1 (isOpen_isUnit A) k k.isUnit
    have h₃ : ∀ᶠ y : Aˣ in 𝓝 k, (y : A) ∈ Metric.ball (k : A) r :=
      Units.continuous_val.continuousAt.eventually (Metric.ball_mem_nhds (k : A) hr)
    filter_upwards [h₃] with y hy
    have h₄ := (convex_ball (k : A) r).is_const_of_fderivWithin_eq_zero (𝕜 := ℝ)
      (f := orbit π v.1) (fun x hx => ((contDiffAt_orbit v.2 (hr' hx).unit).differentiableAt
        (by simp)).differentiableWithinAt) (fun x hx => by
          rw [fderivWithin_of_isOpen Metric.isOpen_ball hx]
          exact h₁ (hr' hx).unit) hy (Metric.mem_ball_self hr)
    rwa [orbit_coe, orbit_coe] at h₄
  have h₅ := h₂.apply_eq_of_isPreconnected isPreconnected_connectedComponent hg
    (mem_connectedComponent (x := (1 : Aˣ)))
  refine h₅.trans ?_
  rw [map_one]
  rfl

end

end MathlibExt.SmoothVectors
