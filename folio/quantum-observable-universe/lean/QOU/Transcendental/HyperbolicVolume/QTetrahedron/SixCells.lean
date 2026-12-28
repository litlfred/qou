import QOU.Transcendental.HyperbolicVolume.QTetrahedron.Angles
import QOU.Transcendental.HyperbolicVolume.QTetrahedron.ValenceSix

set_option autoImplicit false

/-!
# Six ideal q-tetrahedra around an edge: `six_cells_iff`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.QTetrahedron`.

Archimedean step: T3 `six_cells_iff`
-/

open Complex

namespace QOU.HyperbolicVolume.QTetrahedron

/-- **Six cells around an edge.** For fixed real numbers `a, b, c`, the angles of `a`, `b` and `c`
copies of the three kinds of edge of the ideal q-tetrahedron make a full turn for every `q > 1`
exactly when `a = b = c = 2`. -/
theorem six_cells_iff (a b c : ℝ) :
    (∀ q : ℝ, 1 < q → a * arg (qShape q) + b * arg (1 / (1 - qShape q))
      + c * arg ((qShape q - 1) / qShape q) = 2 * Real.pi) ↔ a = 2 ∧ b = 2 ∧ c = 2 := by
  constructor
  · intro h
    refine valence_eq_two fun q hq => ?_
    have := h q hq
    obtain ⟨h1, h2, h3⟩ := arg_qShape (zero_lt_one.trans hq)
    rwa [h1, h2, h3] at this
  · rintro ⟨rfl, rfl, rfl⟩ q hq
    have q0 : 0 < q := zero_lt_one.trans hq
    obtain ⟨h1, h2, h3⟩ := arg_qShape q0
    have := arctan_angles_sum q0 (Real.sqrt_pos.mpr (by positivity))
      (Real.sq_sqrt (by positivity : (0 : ℝ) ≤ q + 1 + q⁻¹))
    rw [h1, h2, h3]; linarith

end QOU.HyperbolicVolume.QTetrahedron
