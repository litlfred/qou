import QOU.MassTheory.LinearLayoutNoBulk
import QOU.Transcendental.MassTheory.CoordinationBulkCriterion

/-!
# QOU.Mass.LinearLayoutNoBulk — the real-valued `HasBulk` corollary

Split out of `QOU.MassTheory.LinearLayoutNoBulk` (qou-dk7p, boundary blind spot): the graph
theory stays outside the cut over `Fin n`; this one theorem reads its surface count through
`CoordinationBulkCriterion.HasBulk`, which lives behind the cut with the real-power surface
laws. Same namespace and name as before, so citations are unchanged.
-/

namespace QOU.Mass.LinearLayoutNoBulk

open SimpleGraph Finset

/-- **No family of connected linear-layout graphs has a bulk.** Take one such graph `G A` on
`Fin A` for every `A`; its surface count is `2` from `A = 2` on, so it neither diverges nor is
`o(A)`. This is the scope-(b) closure of Avenue 2 over the framework's encoding: the invariant is
linear layout, and every word `atom_braid_word_3A` builds has it. -/
theorem linearLayout_family_not_hasBulk
    (G : ∀ A : ℕ, SimpleGraph (Fin A)) [∀ A, DecidableRel (G A).Adj]
    (hL : ∀ A, LinearLayout (G A)) (hc : ∀ A, Chained (G A)) :
    ¬ CoordinationBulkCriterion.HasBulk (fun A : ℝ => (surface (G ⌊A⌋₊) : ℝ)) := by
  rintro ⟨hdiv, _⟩
  obtain ⟨A₀, hA₀⟩ := hdiv 3
  let A : ℝ := max A₀ 2
  have hA3 : (3 : ℝ) ≤ (surface (G ⌊A⌋₊) : ℝ) := hA₀ A (le_max_left _ _)
  have hA2 : (2 : ℝ) ≤ A := le_max_right _ _
  have hfloor : 2 ≤ ⌊A⌋₊ := Nat.le_floor (by exact_mod_cast hA2)
  rw [surface_eq_two (G ⌊A⌋₊) (hL _) (hc _) hfloor] at hA3
  norm_num at hA3

end QOU.Mass.LinearLayoutNoBulk
