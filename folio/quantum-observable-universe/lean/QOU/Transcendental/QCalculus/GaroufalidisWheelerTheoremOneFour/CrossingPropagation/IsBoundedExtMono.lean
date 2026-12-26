/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.TaylorPropagation.IsBoundedExtPropagate

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `IsBoundedExt.mono`

On a connected set of parameters, an extension across the real axis near one point gives one near every point.

Archimedean step: T3 `IsBoundedExt.mono`
-/

open Complex Metric Set Filter Topology

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] {G : E → ℂ → ℂ} {τ₀ : ℂ}

theorem IsBoundedExt.mono {g : E → ℂ → ℂ} {d d' M : ℝ} (hd' : 0 < d') (h : d' ≤ d) {x : E} (hx : IsBoundedExt G g τ₀ d M x) :
    IsBoundedExt G g τ₀ d' M x := by
  have h1 := closedBall_subset_closedBall (x := τ₀) h
  have h2 := ball_subset_ball (x := τ₀) h
  exact ⟨⟨hx.1.1.mono h2, hx.1.2.mono (closure_mono h2)⟩, fun τ hτ => hx.2.1 τ (h1 hτ), fun τ hτ => hx.2.2 τ (h1 hτ)⟩

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
