import Mathlib.Analysis.Calculus.Deriv.Shift
import QOU.Transcendental.MathlibExt.SurfaceStokes.CurvaturePull
import QOU.Transcendental.MathlibExt.SurfaceStokes.PullContinuousOn
import QOU.Transcendental.MathlibExt.SurfaceStokes.PullDerivContinuousOn
import QOU.Transcendental.MathlibExt.SurfaceStokes.Square

/-!
# The non-abelian Stokes theorem for a surface

Bean qou-6ers. Let `α` be a `C¹` 1-form on an open set of a real normed space `E`, with values in a
real Banach algebra `A`, and `σ : [0, 1]² → E` a `C²` surface. The holonomy of `α` around
`σ([0, 1] × [0, t])` is the parallel transport, in `t`, of

`K(t) = ∫₀¹ W(s, t) F(∂ₛσ, ∂ₜσ) W(s, t)⁻¹ ds`,  `F = dα + ½[α ∧ α]`,

where `W(s, t)` is the transport from the corner `σ(0, 0)`, first up the left side and then along the
row (`stokes_surface`). So the holonomy around the whole boundary is the surface-ordered exponential
of the curvature. `E` may have any dimension, and `A` need not be commutative or finite-dimensional.

Other forms: `stokes` on the square with the least regularity, `tendsto_orderedProd_boundary` as a
limit of ordered products, `boundary_eq_one` for zero curvature. The exact lattice form, in any
group, is `GridStokes.boundary_eq_surface`.

The class `NonAbelianStokes` assumes this identity for every 1-form and every map `σ`, smooth or not;
this theorem proves it for the smooth ones. Not covered: surfaces that are only piecewise smooth, and
forms on manifolds.

Archimedean step: T3 stokes_surface

## References
- [yekutieli2015] the non-abelian Stokes theorem for multiplicative integrals
-/

set_option autoImplicit false

namespace SurfaceStokes

open Set Filter Topology

variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A]

local notation "I" => Icc (0 : ℝ) 1

open LieValuedForms

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {α : OneForm E A} {σ : ℝ × ℝ → E} {D : Set E} {O : Set (ℝ × ℝ)}

variable [CompleteSpace A]

/-- **The non-abelian Stokes theorem for a surface in a normed space.** -/
theorem stokes_surface (hD : IsOpen D) (hO : IsOpen O) (hS : I ×ˢ I ⊆ O) (hα : ContDiffOn ℝ 1 α D)
    (hσ : ContDiffOn ℝ 2 σ O) (hm : MapsTo σ (I ×ˢ I) D) {H : ℝ → ℝ → A} {V₀ V₁ : ℝ → A}
    (hH : ∀ t ∈ I, IsTransport (fun s => pull α σ (1, 0) s t) (fun s => H s t))
    (hV₀ : IsTransport (pull α σ (0, 1) 0) V₀) (hV₁ : IsTransport (pull α σ (0, 1) 1) V₁) :
    let K := rowCurv H V₀ fun s t => curvature (commutatorBracket A) α (σ (s, t))
          ![fderiv ℝ σ (s, t) (1, 0), fderiv ℝ σ (s, t) (0, 1)]
    ContinuousOn K I ∧ IsTransport K (boundary H V₀ V₁) := by
  intro K
  have hcomp : ∀ {s t : ℝ}, s ∈ I → t ∈ I → (s, t) ∈ O := fun hs ht => hS ⟨hs, ht⟩
  have h := stokes (continuousOn_pull hO hS hα hσ hm _) (continuousOn_pull hO hS hα hσ hm _)
    (continuousOn_pull' hD hO hS hα hσ hm (1, 0) (0, 1))
    (continuousOn_pull' hD hO hS hα hσ hm (0, 1) (1, 0))
    (fun s hs t ht => by
      have := hasDerivAt_pull hD hO hα hσ (hcomp hs ht) (hm ⟨hs, ht⟩) (1, 0) (0, 1)
      have h2 := (show HasDerivAt _ _ (t - t) from (sub_self t).symm ▸ this).comp_sub_const t t
      simpa using h2.hasDerivWithinAt)
    (fun s hs t ht => by
      have := hasDerivAt_pull hD hO hα hσ (hcomp hs ht) (hm ⟨hs, ht⟩) (0, 1) (1, 0)
      have h2 := (show HasDerivAt _ _ (s - s) from (sub_self s).symm ▸ this).comp_sub_const s s
      simpa using h2.hasDerivWithinAt) hH hV₀ hV₁
  have hK : EqOn K (rowCurv H V₀ (curv (pull α σ (1, 0)) (pull α σ (0, 1))
      (pull' α σ (1, 0) (0, 1)) (pull' α σ (0, 1) (1, 0)))) I := fun t ht => by
    refine intervalIntegral.integral_congr fun s hs => ?_
    rw [uIcc_of_le zero_le_one] at hs
    simp only [curv_pull hO hσ (hcomp hs ht)]
  exact ⟨h.1.congr hK, h.2.1, fun t ht => hK ht ▸ h.2.2 t ht⟩

end SurfaceStokes
