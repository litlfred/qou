import QOU.Transcendental.MathlibExt.SurfaceStokes.BoundaryTransport
import QOU.Transcendental.MathlibExt.SurfaceStokes.TransportIsUnit

/-!
# Non-abelian Stokes on the unit square

For a connection `a ds + b dt` on `[0, 1]²` with values in a real Banach algebra: `a`, `b`, `∂ₜ a` and
`∂ₛ b` continuous on the closed square, derivatives within it.

Step of `QOU.Transcendental.MathlibExt.SurfaceStokes`; bean qou-6ers.

Archimedean step: T3 stokes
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

/-- **Non-abelian Stokes, differential form.** -/
theorem stokes : ContinuousOn (rowCurv H V₀ (curv a b a' b')) I ∧
    IsTransport (rowCurv H V₀ (curv a b a' b')) (boundary H V₀ V₁) := by
  have zero : (0 : ℝ) ∈ I := ⟨le_rfl, zero_le_one⟩
  have hu : ∀ t ∈ I, ∀ s ∈ I, IsUnit (H s t) := fun t ht => (hH t ht).isUnit
    (ha.comp (f := fun s => (s, t)) (by fun_prop) fun s hs => ⟨hs, ht⟩)
  have hu₀ := hV₀.isUnit (hb.comp (f := fun t => ((0 : ℝ), t)) (by fun_prop) fun s hs => ⟨zero, hs⟩)
  exact ⟨continuousOn_rowCurv ha hb ha' hb' hda hH hV₀ hu hu₀,
    isTransport_boundary ha hb ha' hb' hda hdb hH hV₀ hV₁ hu hu₀⟩

end

end SurfaceStokes
