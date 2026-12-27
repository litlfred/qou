import QOU.Transcendental.HyperbolicVolume.Neumann.Link.AxisResidue
import QOU.Transcendental.HyperbolicVolume.Neumann.DivMulComp

/-!
# `continuous_axis`

Archimedean step: T1 continuous_axis
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Filter Topology Function
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

/-- **A chart at a point of a curve along which `W` has a pole.** -/
structure PoleChart (W : (Fin 3 → ℝ) → Fin 3 → ℂ) (Λ : Set (Fin 3 → ℝ)) (c : ℝ → Fin 3 → ℝ) (ρ : ℝ → ℂ) (x₀ : ℝ) where
  /-- The chart. -/
  Ψ : OpenPartialHomeomorph (Fin 3 → ℝ) (Fin 3 → ℝ)
  mem : ![x₀, 0, 0] ∈ Ψ.source
  smooth : ContDiffOn ℝ 2 Ψ Ψ.source
  det_pos : ∀ y ∈ Ψ.source, 0 < (fderiv ℝ Ψ y).det
  target : Ψ.target ⊆ upperHalfSpace
  axis : ∀ y ∈ Ψ.source, Ψ y ∈ Λ ↔ axisSq y = 0
  curve : ∀ x, ![x, 0, 0] ∈ Ψ.source → Ψ ![x, 0, 0] = c x
  /-- The field in the chart. -/
  V : (Fin 3 → ℝ) → Fin 3 → ℂ
  contDiffOn : ∀ i, ContDiffOn ℝ 1 (fun q => V q i) (Ψ.source ∩ {y | axisSq y ≠ 0})
  pull : ∀ y ∈ Ψ.source, axisSq y ≠ 0 → ∀ i, ((fderiv ℝ Ψ y).det : ℂ) * W (Ψ y) i = ∑ j, (fderiv ℝ Ψ y (Pi.single j 1) i : ℂ) * V y j
  differentiableAt : ∀ y ∈ Ψ.source, axisSq y ≠ 0 → ∀ i, DifferentiableAt ℝ (fun q => W q i) (Ψ y)
  div_pull : ∀ y ∈ Ψ.source, axisSq y ≠ 0 → ((fderiv ℝ Ψ y).det : ℂ) * div W (Ψ y) = div V y
  bound : ∀ K, IsCompact K → K ⊆ Ψ.source → ∃ C : ℝ, ∀ y ∈ K, axisSq y ≠ 0 →
    (∀ i, ‖V y i‖ ≤ C * (√(axisSq y))⁻¹) ∧ ‖div V y‖ ≤ C * (√(axisSq y))⁻¹
  /-- The limit of the radial component. -/
  a : ℝ → ℝ → ℂ
  a_cont : ContinuousOn (uncurry a) {z | ![z.1, 0, 0] ∈ Ψ.source}
  lim : ∀ x θ, ![x, 0, 0] ∈ Ψ.source → Tendsto (fun r : ℝ => (r : ℂ) * (V ![x, r * Real.cos θ, r * Real.sin θ] 1 * Real.cos θ +
      V ![x, r * Real.cos θ, r * Real.sin θ] 2 * Real.sin θ)) (𝓝[>] 0) (𝓝 (a x θ))
  int : ∀ x, ![x, 0, 0] ∈ Ψ.source → ∫ θ in Ioo (-Real.pi) Real.pi, a x θ = ρ x

theorem continuous_axis : Continuous fun x : ℝ => (![x, 0, 0] : Fin 3 → ℝ) :=
  continuous_pi fun i => by fin_cases i <;> simp <;> fun_prop

end QOU.HyperbolicVolume.Neumann
