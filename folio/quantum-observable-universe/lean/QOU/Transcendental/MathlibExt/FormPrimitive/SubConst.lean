import Mathlib.Geometry.Manifold.MFDeriv.Atlas
import Mathlib.Geometry.Manifold.MFDeriv.SpecificFunctions
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Complex.Basic

/-!
# Local primitives of a form on a Riemann surface

`IsPrim ω W p`: near `p` the function `W` has the derivative `ω`. Two primitives differ by a
constant near `p`.

Archimedean step: T2 `IsPrim.eventually_sub_eq`
-/

set_option autoImplicit false
open Filter Topology
open scoped Manifold

namespace MathlibExt.FormPrimitive

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]

/-- **`W` is a primitive of the form `ω` near `p`.** -/
def IsPrim (ω : ∀ x : X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ) (W : X → ℂ) (p : X) : Prop :=
  ∀ᶠ x in 𝓝 p, HasMFDerivAt 𝓘(ℂ) 𝓘(ℂ) W x (ω x)

variable [IsManifold 𝓘(ℂ) 1 X] {ω : ∀ x : X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ} {W W' : X → ℂ} {p : X}

/-- Two primitives differ by a constant near the point. -/
theorem IsPrim.eventually_sub_eq (h : IsPrim ω W p) (h' : IsPrim ω W' p) :
    ∀ᶠ x in 𝓝 p, W x - W' x = W p - W' p := by
  set c := chartAt ℂ p with hc
  have hp : p ∈ c.source := mem_chart_source ℂ p
  have hs : Tendsto c.symm (𝓝 (c p)) (𝓝 p) := by
    have := (c.continuousAt_symm (c.map_source hp)).tendsto
    rwa [c.left_inv hp] at this
  have h1 := hs.eventually (h.and h')
  obtain ⟨r, hr, hb⟩ := Metric.eventually_nhds_iff_ball.1
    (h1.and (c.open_target.mem_nhds (c.map_source hp)))
  have hd : ∀ z ∈ Metric.ball (c p) r,
      HasFDerivAt (fun z => W (c.symm z) - W' (c.symm z)) (0 : ℂ →L[ℂ] ℂ) z := fun z hz => by
    obtain ⟨⟨h2, h3⟩, h4⟩ := hb z hz
    have h5 := ((mdifferentiable_chart (I := 𝓘(ℂ)) p).mdifferentiableAt_symm h4).hasMFDerivAt
    have h6 := (h2.comp z h5).hasFDerivAt.sub (h3.comp z h5).hasFDerivAt
    exact h6.congr_fderiv (sub_self _)
  filter_upwards [c.open_source.mem_nhds hp,
    (c.continuousAt hp).eventually (Metric.ball_mem_nhds (c p) hr)] with x hx hx1
  have h7 := (convex_ball (c p) r).is_const_of_fderivWithin_eq_zero (𝕜 := ℂ)
    (f := fun z => W (c.symm z) - W' (c.symm z))
    (fun z hz => (hd z hz).differentiableAt.differentiableWithinAt)
    (fun z hz => by rw [fderivWithin_of_isOpen Metric.isOpen_ball hz, (hd z hz).fderiv])
    hx1 (Metric.mem_ball_self hr)
  simpa [c.left_inv hx, c.left_inv hp] using h7

end MathlibExt.FormPrimitive
