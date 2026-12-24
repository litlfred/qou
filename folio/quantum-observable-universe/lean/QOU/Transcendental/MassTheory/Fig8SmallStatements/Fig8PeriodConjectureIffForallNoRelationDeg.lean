import QOU.Transcendental.MassTheory.Fig8SmallStatements.Mono

/-!
# `Fig8SmallStatements`, step 2 of 5: `fig8PeriodConjecture_iff_forall_noRelationDeg`

Split from `QOU.Transcendental.MassTheory.Fig8SmallStatements` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Fig8SmallStatements.lean`.

Archimedean step: T1 fig8PeriodConjecture_iff_forall_noRelationDeg
-/

namespace QOU.Archimedean.Fig8Motive

open MvPolynomial

/-- **The conjecture is exactly the union of its degree rungs.** -/
theorem fig8PeriodConjecture_iff_forall_noRelationDeg :
    Fig8PeriodConjecture ↔ ∀ d, Fig8NoRelationDeg d := by
  unfold Fig8PeriodConjecture
  rw [algebraicIndependent_iff]
  exact ⟨fun h _ p _ hz => h p hz, fun h p hz => h p.totalDegree p le_rfl hz⟩

end QOU.Archimedean.Fig8Motive
