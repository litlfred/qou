import QOU.Transcendental.MathlibExt.SurfaceStokes.Square
import QOU.Transcendental.MathlibExt.SurfaceStokes.OrderedProduct

/-!
# Non-abelian Stokes as a limit of ordered products

The boundary holonomy is the limit of the ordered products over thin strips, each factor being `1`
plus the integral over the strip of the curvature carried to the corner.

Step of `QOU.Transcendental.MathlibExt.SurfaceStokes`; bean qou-6ers.

Archimedean step: T3 tendsto_orderedProd_boundary
-/

set_option autoImplicit false

namespace SurfaceStokes

open Set Filter Topology

variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A]

local notation "I" => Icc (0 : ℝ) 1

section
variable [CompleteSpace A] {a b a' b' : ℝ → ℝ → A} {H : ℝ → ℝ → A} {V₀ V₁ : ℝ → A}
  (ha : ContinuousOn (fun p : ℝ × ℝ => a p.1 p.2) (I ×ˢ I))
  (hb : ContinuousOn (fun p : ℝ × ℝ => b p.1 p.2) (I ×ˢ I))
  (ha' : ContinuousOn (fun p : ℝ × ℝ => a' p.1 p.2) (I ×ˢ I))
  (hb' : ContinuousOn (fun p : ℝ × ℝ => b' p.1 p.2) (I ×ˢ I))
  (hda : ∀ s ∈ I, ∀ t ∈ I, HasDerivWithinAt (a s) (a' s t) I t)
  (hdb : ∀ s ∈ I, ∀ t ∈ I, HasDerivWithinAt (fun s => b s t) (b' s t) I s)
  (hH : ∀ t ∈ I, IsTransport (fun s => a s t) (fun s => H s t))
  (hV₀ : IsTransport (b 0) V₀)
  (hV₁ : IsTransport (b 1) V₁)


include ha hb ha' hb' hda hdb hH hV₀ hV₁

/-- **Non-abelian Stokes, product form.** -/
theorem tendsto_orderedProd_boundary [NormOneClass A] :
    Tendsto (orderedProd (rowCurv H V₀ (curv a b a' b'))) atTop (𝓝 (boundary H V₀ V₁ 1)) :=
  let h := stokes ha hb ha' hb' hda hdb hH hV₀ hV₁
  h.2.tendsto_orderedProd h.1

end

end SurfaceStokes
