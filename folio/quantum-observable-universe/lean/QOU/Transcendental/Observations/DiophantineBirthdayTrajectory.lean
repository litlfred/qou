import Mathlib.Order.Filter.AtTopBot.Basic

/-!
# QOU.Transcendental.Observations.DiophantineBirthdayTrajectory — the one limit step

Issue 12311 (strangler paydown, owner ruling 2026-12-06): the statements of the
birthday-trajectory development (`QOU.Observations.DiophantineBirthdayTrajectory`) are
algebraic and live outside this boundary.  What is left here is the single limit step they
share: a sequence of witnesses that never stops (`∀ N, ∃ n ≥ N, P n`) is **frequent**, in
Mathlib's sense `∃ᶠ n in atTop, P n`, which is the quantifier `LiouvilleWith` is built on.

Human statement: *if for every `N` some index `n ≥ N` satisfies `P`, then `P` holds
frequently along the naturals.*

Archimedean step: T2 frequently_of_forall_exists_ge

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.AppendixSurreals

open Filter

/-- **The one limit step.**  Infinitely many witnesses, as `∀ N, ∃ n ≥ N`, is Mathlib's
`∃ᶠ n in atTop`. -/
theorem frequently_of_forall_exists_ge {P : ℕ → Prop} (h : ∀ N : ℕ, ∃ n, N ≤ n ∧ P n) :
    ∃ᶠ n in atTop, P n :=
  Filter.frequently_atTop.mpr h

end QOU.AppendixSurreals
