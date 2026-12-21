import QOU.Transcendental.Observations.collatz_three_forms.ExpectedHalvingsEqTwo
import Mathlib.Tactic
import QOU.Core.collatz_three_forms

/-!
# `collatz_three_forms`, step 5 of 5: `classical_limit_is_critical`

Split from `QOU.Transcendental.Observations.collatz_three_forms` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 classical_limit_is_critical
-/


namespace QOU.AppendixSurreals.CollatzThreeForms

variable {R : Type*} [CommRing R]


/-- **The classical case has no margin.** The expected number of halvings per
    tripling at `q = 1` equals the integer threshold `2` established in
    `integer_threshold_eq_two` — the remark's *"There is no margin."*

    Stated as a conjunction of two facts about two different kinds of object (an
    expectation and a sufficiency threshold), deliberately **not** as an
    equivalence between them: they are numerically equal, which is what "critical"
    means here, and nothing stronger is asserted. -/
theorem classical_limit_is_critical :
    (∑' n : ℕ, (n : ℝ) * (1 / 2 : ℝ) ^ n = 2) ∧
    (∀ q : ℝ, 0 < q → ∀ v : ℕ, q ^ 2 + q + 1 < (q + 1) ^ v → 2 ≤ v) :=
  ⟨expected_halvings_eq_two, fun q hq => (integer_threshold_eq_two q hq).2.2⟩

variable {H S : Type*} [One S]


end QOU.AppendixSurreals.CollatzThreeForms
