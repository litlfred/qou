import QOU.Transcendental.BringsSurface.AdelicPersistenceL.RiemannHypothesis50a1OfPersistence
import QOU.Transcendental.BringsSurface.BringHasseLocalZeta
import Mathlib.NumberTheory.LSeries.Basic

/-!
# `AdelicPersistenceL`, step 3 of 3: `datum_hasse_on_table`

Split from `QOU.Transcendental.BringsSurface.AdelicPersistenceL` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 datum_hasse_on_table
-/

set_option autoImplicit false

open Complex

namespace QOU.AlgebraicSubstrate


/-- At the listed primes the datum's coefficients are the table values, so the
local hypothesis holds there (the finite part of Hasse's theorem). -/
theorem datum_hasse_on_table (D : L50a1Datum) :
    ∀ x ∈ bringFrobeniusTraces, (D.a x.1.toNat) ^ 2 ≤ 4 * x.1 := by
  intro x hx
  have hprime : x.1.toNat.Prime := by
    simp only [bringFrobeniusTraces, List.mem_cons, List.not_mem_nil, or_false] at hx
    rcases hx with h | h | h | h | h | h | h | h | h | h <;> subst h <;> decide +kernel
  rw [D.a_prime _ hprime, ec50a1Trace_table x hx]
  exact le_of_lt (bring_hasse_table x hx).2


end QOU.AlgebraicSubstrate
