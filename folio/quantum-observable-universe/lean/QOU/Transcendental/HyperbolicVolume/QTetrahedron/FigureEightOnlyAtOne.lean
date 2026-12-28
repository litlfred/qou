import QOU.Transcendental.HyperbolicVolume.QTetrahedron.Shape

set_option autoImplicit false

/-!
# Two q-tetrahedra glue to the figure-eight complement only at `q = 1`: `eq_one_of_glues`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.QTetrahedron`.

Archimedean step: T3 `eq_one_of_glues`
-/

open Complex

namespace QOU.HyperbolicVolume.QTetrahedron
open QOU.Core.QTetrahedronShape

/-- Let `q > 0` and let `p₀`, `p₁` be edge parameters, of any index, of two q-tetrahedra, each
of either hand (parameter `q` or `q⁻¹`). If they satisfy the edge equation
`p₀ p₁ (1 - p₀)(1 - p₁) = 1` of the figure-eight knot, then `q = 1`. -/
theorem eq_one_of_glues {q q₀ q₁ : ℝ} (hq : 0 < q)
    (h₀ : q₀ = q ∨ q₀ = q⁻¹) (h₁ : q₁ = q ∨ q₁ = q⁻¹) {j k : Fin 3} {p₀ p₁ : ℂ}
    (hp₀ : EdgeParam (qShape q₀) j p₀) (hp₁ : EdgeParam (qShape q₁) k p₁)
    (e : p₀ * p₁ * (1 - p₀) * (1 - p₁) = 1) : q = 1 := by
  have pos : ∀ {t : ℝ}, t = q ∨ t = q⁻¹ → 0 < t := by
    rintro t (rfl | rfl)
    · exact hq
    · exact inv_pos.mpr hq
  have cj : ∀ {z p : ℂ} (i : Fin 3), EdgeParam z i p →
      EdgeParam ((starRingEnd ℂ) z) i ((starRingEnd ℂ) p) := by
    intro z p i h
    fin_cases i
    · exact congrArg (starRingEnd ℂ) h
    · have := congrArg (starRingEnd ℂ) h
      rwa [map_mul, map_sub, map_one] at this
    · have := congrArg (starRingEnd ℂ) h
      rwa [map_mul, map_sub, map_one] at this
  have e' := congrArg (starRingEnd ℂ) e
  simp only [map_mul, map_sub, map_one] at e'
  exact eq_one_of_edge_equation hq h₀ h₁ (qShapePair (pos h₀)) (qShapePair (pos h₁))
    hp₀ (cj j hp₀) hp₁ (cj k hp₁) e e'

end QOU.HyperbolicVolume.QTetrahedron
