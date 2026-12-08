import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky.Cl2Duplication

/-!
# `BlochWignerLobachevsky`, step 10 of 16: `Cl_2_two_pi_div_three`

Split from `QOU.Transcendental.MathlibExt.BlochWignerLobachevsky` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BlochWignerLobachevsky.lean`.

Archimedean step: T1 Cl_2_two_pi_div_three
-/

namespace BlochWignerLobachevsky
open _root_.ClausenFunctionMathlibFiller
open Complex

/-- **Consistency with the corpus's figure-8 value.** The regular ideal
tetrahedron has all three angles `π/3`, so the general formula gives
`3·Λ(π/3) = 3·Cl₂(2π/3)/2`, and duplication at `θ = π/3` forces
`Cl₂(2π/3) = (2/3)·Cl₂(π/3)`, returning exactly `Cl₂(π/3)` — the
per-tetrahedron value behind `Vol(4₁) = 2·Cl₂(π/3)`.

This is the check that was missing: it is *not* `rfl`, and it validates the
non-unit-circle definition against a case the corpus already trusts. -/
theorem Cl_2_two_pi_div_three :
    Cl_2 (2 * (Real.pi / 3)) = 2 / 3 * Cl_2 (Real.pi / 3) := by
  have hdup := Cl_2_duplication (Real.pi / 3)
  have hsub : Real.pi - Real.pi / 3 = 2 * (Real.pi / 3) := by ring
  rw [hsub] at hdup
  linarith

end BlochWignerLobachevsky
