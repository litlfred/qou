import QOU.Transcendental.MathlibExt.SurfaceStokes.Square
import QOU.Transcendental.MathlibExt.SurfaceStokes.TransportUnique

/-!
# Zero curvature gives trivial holonomy

Step of `QOU.Transcendental.MathlibExt.SurfaceStokes`; bean qou-6ers.

Archimedean step: T3 boundary_eq_one
-/

set_option autoImplicit false

namespace SurfaceStokes

open Set Filter Topology

variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A]

local notation "I" => Icc (0 : ℝ) 1

variable [CompleteSpace A] {a b a' b' : ℝ → ℝ → A} {H : ℝ → ℝ → A} {V₀ V₁ : ℝ → A}

/-- Zero curvature: trivial holonomy. -/
theorem boundary_eq_one
    (ha : ContinuousOn (fun p : ℝ × ℝ => a p.1 p.2) (I ×ˢ I))
    (hb : ContinuousOn (fun p : ℝ × ℝ => b p.1 p.2) (I ×ˢ I))
    (ha' : ContinuousOn (fun p : ℝ × ℝ => a' p.1 p.2) (I ×ˢ I))
    (hb' : ContinuousOn (fun p : ℝ × ℝ => b' p.1 p.2) (I ×ˢ I))
    (hda : ∀ s ∈ I, ∀ t ∈ I, HasDerivWithinAt (a s) (a' s t) I t)
    (hdb : ∀ s ∈ I, ∀ t ∈ I, HasDerivWithinAt (fun s => b s t) (b' s t) I s)
    (hH : ∀ t ∈ I, IsTransport (fun s => a s t) (fun s => H s t))
    (hV₀ : IsTransport (b 0) V₀)
    (hV₁ : IsTransport (b 1) V₁)
    (hF : ∀ s ∈ I, ∀ t ∈ I, curv a b a' b' s t = 0) :
    ∀ t ∈ I, boundary H V₀ V₁ t = 1 := fun t ht => by
  obtain ⟨hc, h⟩ := stokes ha hb ha' hb' hda hdb hH hV₀ hV₁
  refine h.eqOn (V := fun _ => 1) hc ⟨rfl, fun t ht => ?_⟩ ht
  have : rowCurv H V₀ (curv a b a' b') t = 0 := by
    rw [rowCurv, intervalIntegral.integral_congr (g := fun _ => 0), intervalIntegral.integral_zero]
    intro s hs
    rw [uIcc_of_le zero_le_one] at hs
    simp [hF s hs t ht]
  simpa [this] using hasDerivWithinAt_const t I (1 : A)

end SurfaceStokes
