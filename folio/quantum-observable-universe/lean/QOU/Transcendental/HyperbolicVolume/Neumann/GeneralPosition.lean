import QOU.Transcendental.HyperbolicVolume.Neumann.CurveNull
import QOU.Transcendental.HyperbolicVolume.Neumann.GeneralPosition.VolumeBadVectors

/-!
# Moving curves off curves

For almost every vector `v`, the motion `x ↦ x + b x • v` carries the points of countably many given curves with `b x ≠ 0` off countably many
other curves.

Archimedean step: T3 exists_general_position
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Metric Topology

/-- **A small vector that moves the curves `c i` off the curves `d k`.** -/
theorem exists_general_position {b : (Fin 3 → ℝ) → ℝ} (hb : ContDiff ℝ 1 b) {ι κ : Type*} [Countable ι] [Countable κ] {c : ι → ℝ → Fin 3 → ℝ}
    {d : κ → ℝ → Fin 3 → ℝ} (hc : ∀ i, ContDiff ℝ 1 (c i)) (hd : ∀ k, ContDiff ℝ 1 (d k)) {ε : ℝ} (hε : 0 < ε) :
    ∃ v : Fin 3 → ℝ, ‖v‖ < ε ∧ ∀ i k x y, b (c i x) ≠ 0 → c i x + b (c i x) • v ≠ d k y := by
  have h0 : volume (⋃ (i) (k), {v | ∃ x y, b (c i x) ≠ 0 ∧ c i x + b (c i x) • v = d k y}) = 0 :=
    measure_iUnion_null fun i => measure_iUnion_null fun k => volume_bad_vectors hb (hc i) (hd k)
  have h1 : ¬ ball (0 : Fin 3 → ℝ) ε ⊆ ⋃ (i) (k), {v | ∃ x y, b (c i x) ≠ 0 ∧ c i x + b (c i x) • v = d k y} := fun h =>
    (measure_ball_pos volume (0 : Fin 3 → ℝ) hε).ne' (measure_mono_null h h0)
  obtain ⟨v, hv, hn⟩ := not_subset.1 h1
  refine ⟨v, by simpa using hv, fun i k x y hx e => hn ?_⟩
  simp only [mem_iUnion]
  exact ⟨i, k, x, y, hx, e⟩

end QOU.HyperbolicVolume.Neumann
