import QOU.Transcendental.HyperbolicVolume.CentralIsometry.ExistsCentralDeck
import QOU.Transcendental.HyperbolicVolume.CentralIsometry.VolEqTopOfCentral

/-!
# Groups with a common commuting isometry: `not_hyperbolic_of_circle_flow`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.HyperbolicVolume.CentralIsometry`.

Archimedean step: T3 `not_hyperbolic_of_circle_flow`
-/

set_option autoImplicit false

open MeasureTheory Set
open QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-- **A space with a circle action that turns a circle-valued function has no complete hyperbolic structure of finite
volume.** It is enough that `Φ` is a motion of `X` with `Φ₀ = Φ₂π = id`, and that `u : X → S¹` satisfies
`u ∘ Φ_t = e^{i n t} u` with `n ≠ 0`. -/
theorem not_hyperbolic_of_circle_flow {X : Type*} [TopologicalSpace X] {Φ : ℝ → X → X}
    (hΦ : Continuous fun p : ℝ × X => Φ p.1 p.2) (h0 : ∀ x, Φ 0 x = x) (h1 : ∀ x, Φ (2 * Real.pi) x = x) {u : X → Circle}
    (hu : Continuous u) {n : ℝ} (hn : n ≠ 0) (hΦu : ∀ t x, u (Φ t x) = Circle.exp (n * t) * u x) :
    ¬ IsHyperbolicOfFiniteVolume X := by
  rintro ⟨q, hq, F, hF, hFX, hv⟩
  obtain ⟨T, hTq, hT1, hT⟩ := exists_central_deck hq hΦ h0 h1 hu hn hΦu
  exact hv.ne (hq.vol_eq_top_of_central T hTq hT1 hT hF hFX)

end QOU.HyperbolicVolume
