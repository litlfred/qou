import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleChart
import QOU.Transcendental.HyperbolicVolume.Neumann.FrameField
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.AxisAngle

/-!
# A section that turns once around a curve

Archimedean step: T3 TurnChart.restr
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

attribute [local instance] mobiusAction

/-- **A chart in which the section `s` is a smooth frame `b`, turned by the angle around the first axis.** The curve is `E x • origin`. -/
structure TurnChart (s : (Fin 3 → ℝ) → SL2C) (Λ : Set (Fin 3 → ℝ)) (E : ℝ → SL2C) (x₀ : ℝ) where
  /-- The chart. -/
  Ψ : OpenPartialHomeomorph (Fin 3 → ℝ) (Fin 3 → ℝ)
  mem : ![x₀, 0, 0] ∈ Ψ.source
  smooth : ContDiffOn ℝ 2 Ψ Ψ.source
  det_pos : ∀ y ∈ Ψ.source, 0 < (fderiv ℝ Ψ y).det
  target : Ψ.target ⊆ upperHalfSpace
  axis : ∀ y ∈ Ψ.source, Ψ y ∈ Λ ↔ axisSq y = 0
  /-- The smooth frame. -/
  b : (Fin 3 → ℝ) → SL2C
  b_smooth : ∀ i j, ContDiffOn ℝ 2 (fun y => b y i j) Ψ.source
  base : ∀ y ∈ Ψ.source, b y • origin = Ψ y
  curve : ∀ x, ![x, 0, 0] ∈ Ψ.source → SameFrame (b ![x, 0, 0]) (E x)
  turn : ∀ y ∈ Ψ.source, axisSq y ≠ 0 → ∃ u : Circle, (u : ℂ) ^ 2 * ‖axisCoord y‖ = axisCoord y ∧ SameFrame (s (Ψ y)) (b y * rotation u)

/-- The restriction of the chart to a smaller open set, in which `Λ` may change to a set that is the same there. -/
theorem TurnChart.restr {s : (Fin 3 → ℝ) → SL2C} {Λ Λ' : Set (Fin 3 → ℝ)} {E : ℝ → SL2C} {x₀ : ℝ} (C : TurnChart s Λ E x₀) {O : Set (Fin 3 → ℝ)}
    (hO : IsOpen O) (h : C.Ψ ![x₀, 0, 0] ∈ O) (hΛ : ∀ p ∈ O, p ∈ Λ' ↔ p ∈ Λ) : ∃ C' : TurnChart s Λ' E x₀, ∀ y ∈ C'.Ψ.source, C'.Ψ y ∈ O := by
  have h1 : IsOpen (C.Ψ.source ∩ C.Ψ ⁻¹' O) := C.Ψ.isOpen_inter_preimage hO
  have h2 : (C.Ψ.restrOpen _ h1).source ⊆ C.Ψ.source := fun y hy => hy.1
  exact ⟨{ Ψ := C.Ψ.restrOpen _ h1
           mem := ⟨C.mem, C.mem, h⟩
           smooth := C.smooth.mono h2
           det_pos := fun y hy => C.det_pos y (h2 hy)
           target := fun p hp => C.target hp.1
           axis := fun y hy => (hΛ _ hy.2.2).trans (C.axis y (h2 hy))
           b := C.b
           b_smooth := fun i j => (C.b_smooth i j).mono h2
           base := fun y hy => C.base y (h2 hy)
           curve := fun x hx => C.curve x (h2 hx)
           turn := fun y hy => C.turn y (h2 hy) }, fun y hy => hy.2.2⟩

end QOU.HyperbolicVolume.Neumann
