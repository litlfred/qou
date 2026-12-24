import QOU.Transcendental.MassTheory.A4InterfaceMagnitude.MagnitudeFormSurjective

/-!
# `A4InterfaceMagnitude`, step 8 of 9: `documented_targets_all_reachable`

Split from `QOU.Transcendental.MassTheory.A4InterfaceMagnitude` so that each module carries one archimedean step
(issue #12834). The file's overview is in `A4InterfaceMagnitude.lean`.

Archimedean step: T3 documented_targets_all_reachable
-/

namespace QOU.MassTheory.A4InterfaceMagnitude

open Real

/-- Documented A=4 magnitude targets (probe constants; TARGETS, never inverted into
production): the `[1⁴]` connected cumulant `b₄ ≈ 9.243 MeV`, the 4-body simplex residual
`|μ₄| ≈ 4.591 MeV`, and the full binding `B(⁴He) ≈ 28.296 MeV`.  Each is positive, hence
each is reachable by `magnitude_form_surjective` via a target-dependent `m` (a fit). -/
theorem documented_targets_all_reachable :
    (∃ m : ℝ, 0 < m ∧ 5 * m ^ 2 < 1 ∧ b4 m = 9.243) ∧
    (∃ m : ℝ, 0 < m ∧ 5 * m ^ 2 < 1 ∧ b4 m = 4.591048) ∧
    (∃ m : ℝ, 0 < m ∧ 5 * m ^ 2 < 1 ∧ b4 m = 28.29566) :=
  ⟨magnitude_form_surjective _ (by norm_num),
   magnitude_form_surjective _ (by norm_num),
   magnitude_form_surjective _ (by norm_num)⟩

/-! ### Capstone: WALL(scope-(a)) with the surviving mechanism pinned to one scalar -/

end QOU.MassTheory.A4InterfaceMagnitude
