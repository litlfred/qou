import QOU.Transcendental.BringsSurface.CurveTriangulation.ContinuousAtFold
import QOU.BringsSurface.CurveTriangulation.QuinticScale

/-!
# Homogeneous functions on the curve

Archimedean step: T3 `IsModel.continuous_comp`
-/

set_option autoImplicit false

namespace QOU.Brings.CurveChambers

open Filter Topology Equiv Set ComplexConjugate
open QOU.Brings.QuinticRoots QOU.Brings.TriangleFold

variable {X : Type*} [TopologicalSpace X] {E : X → Fin 5 → ℂ}

/-- A space `X` with homogeneous coordinates `E`, one-to-one onto the points of Bring's curve in `ℙ⁴`.
Near each point `E` is a multiple of a continuous lift. -/
structure IsModel {X : Type*} [TopologicalSpace X] (E : X → Fin 5 → ℂ) : Prop where
  ne : ∀ x, E x ≠ 0
  isB : ∀ x, IsB (E x)
  inj : ∀ x y (c : ℂ), E x = c • E y → x = y
  surj : ∀ v : Fin 5 → ℂ, v ≠ 0 → IsB v → ∃ x, ∃ c : ℂ, c ≠ 0 ∧ v = c • E x
  loc : ∀ x₀, ∃ f : X → Fin 5 → ℂ, ContinuousAt f x₀ ∧ ∀ᶠ x in 𝓝 x₀, ∃ c : ℂ, c ≠ 0 ∧ f x = c • E x

/-- A homogeneous function of the coordinates is continuous on the curve. -/
theorem IsModel.continuous_comp (h : IsModel E) {Y : Type*} [TopologicalSpace Y]
    (G : (Fin 5 → ℂ) → Y) (hG : ∀ (c : ℂ) v, c ≠ 0 → G (c • v) = G v)
    (hc : ∀ v, v ≠ 0 → IsB v → ContinuousAt G v) : Continuous fun x => G (E x) := by
  refine continuous_iff_continuousAt.2 fun x₀ => ?_
  obtain ⟨f, hf, hev⟩ := h.loc x₀
  obtain ⟨c, hc0, hfc⟩ := hev.self_of_nhds
  have h0 : f x₀ ≠ 0 := by rw [hfc]; exact smul_ne_zero hc0 (h.ne x₀)
  have hB : IsB (f x₀) := by rw [hfc]; exact (h.isB x₀).smul c
  refine ((hc _ h0 hB).comp hf).congr ?_
  filter_upwards [hev] with x ⟨c, hc0, hx⟩
  rw [Function.comp_apply, hx, hG c _ hc0]

end QOU.Brings.CurveChambers
