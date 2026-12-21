import QOU.Transcendental.BringsSurface.AdelicPersistenceL
import QOU.Transcendental.BringsSurface.BringHasseLocalZeta
import Mathlib.NumberTheory.LSeries.Basic

/-!
# `AdelicPersistenceL`, step 2 of 3: `riemannHypothesis50a1_of_persistence`

Split from `QOU.Transcendental.BringsSurface.AdelicPersistenceL` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 riemannHypothesis50a1_of_persistence
-/

set_option autoImplicit false

open Complex

namespace QOU.AlgebraicSubstrate


/-- Composition: persistence plus local alignment gives RH for `L(E, s)`. -/
theorem riemannHypothesis50a1_of_persistence (D : L50a1Datum)
    [AdelicCriticalLinePersistenceL D]
    (h_local : ∀ p : ℕ, p.Prime → ¬ p ∣ 10 → (D.a p) ^ 2 ≤ 4 * (p : ℤ)) :
    RiemannHypothesis50a1 D :=
  AdelicCriticalLinePersistenceL.persistence h_local


end QOU.AlgebraicSubstrate
