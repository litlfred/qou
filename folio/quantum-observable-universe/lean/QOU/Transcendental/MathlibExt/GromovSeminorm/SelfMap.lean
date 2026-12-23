/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/

import QOU.Transcendental.MathlibExt.GromovSeminorm

/-!
# Vanishing of the Gromov seminorm under a self-map of degree `|d| > 1`

Archimedean step: T3 gromovNorm_eq_zero_of_push_eq_smul

If a continuous self-map sends the class of `z` to `d` times it, with `|d| > 1`, then
`‖z‖ ≤ ‖z‖ / |d|`, so `‖z‖ = 0`. This is how tori, `T² × I` and Seifert-fibred pieces get
simplicial volume zero. The bound on representatives is
`GromovNorm.exists_rep_of_push_eq_smul`.
-/

namespace GromovNorm

/-- **Vanishing under a self-map of degree `d`, `|d| > 1`.** -/
theorem gromovNorm_eq_zero_of_push_eq_smul {X : TopCat.{0}} (f : X ⟶ X) (n : ℕ)
    (z : Chain ℝ X n) (d : ℝ) (hd : 1 < |d|) (hz : push ℝ f n z - d • z ∈ boundaries ℝ X n) :
    gromovNorm X n z = 0 := by
  have hd0 : d ≠ 0 := by rintro rfl; simp at hd; linarith
  obtain ⟨hnn, hle⟩ := mul_gromovNorm_le z z (abs_nonneg d) zero_le_one
    (fun b hb => by simpa using exists_rep_of_push_eq_smul f n z d hd0 hz b hb)
  nlinarith

end GromovNorm
