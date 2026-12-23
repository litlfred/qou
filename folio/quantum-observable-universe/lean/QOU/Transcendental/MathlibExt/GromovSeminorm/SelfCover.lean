/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/

import QOU.Transcendental.MathlibExt.GromovSeminorm

/-!
# Self-covers kill the Gromov seminorm

Archimedean step: T3 gromovNorm_eq_zero_of_selfCover

If `p : X → X` is a covering map whose fibres all have `k ≥ 2` points, and the transfer of
`z` is homologous to `z` (as for the fundamental class of a closed manifold), then
`k ‖z‖ ≤ ‖z‖`, so `‖z‖ = 0`. The bound on representatives is
`GromovNorm.exists_rep_of_selfCover`.
-/

namespace GromovNorm

/-- **Self-covers kill the seminorm.** -/
theorem gromovNorm_eq_zero_of_selfCover {X : TopCat.{0}} (p : X ⟶ X) (hp : IsCoveringMap p)
    (hfin : ∀ x, (p ⁻¹' {x}).Finite) (k : ℕ) (hk : ∀ x, Set.ncard (⇑p ⁻¹' {x}) = k)
    (hk2 : 2 ≤ k) (n : ℕ) (z : Chain ℝ X n) (hz : tr ℝ p hp hfin _ z - z ∈ boundaries ℝ X n) :
    gromovNorm X n z = 0 := by
  have hk' : (2 : ℝ) ≤ k := by exact_mod_cast hk2
  have hk0 : (k : ℝ) ≠ 0 := by positivity
  obtain ⟨hnn, hle⟩ := abs_mul_gromovNorm_le z z hk0 zero_le_one
    (fun b hb => by simpa using exists_rep_of_selfCover p hp hfin k hk n z hz b hb)
  rw [abs_of_nonneg (Nat.cast_nonneg k)] at hle
  nlinarith

end GromovNorm
