import QOU.Core.SurfacePeriods

/-!
# Curves that cross pass through a common triangle
-/

set_option autoImplicit false

namespace QOU.Core.AngledGluing.Sides

variable {D : Type*} [DecidableEq D] {S : Sides D}

/-- **Two curves with a crossing number that is not `0`** pass through a common triangle. The function `F` is constant on triangles. -/
theorem Curve.exists_common (C C' : S.Curve) (hc : C.crossing C' ≠ 0) {α : Type*} {F : D → α} (hF : ∀ d, F (S.rot d) = F d) :
    ∃ i j, F (walk S.move C.start C.turns i) = F (walk S.move C'.start C'.turns j) := by
  have hx : ∀ b d, F (S.exit b d) = F d := fun b d => by
    cases b
    · exact (hF _).trans (hF _)
    · exact hF _
  obtain ⟨j, -, hj⟩ := Finset.exists_ne_zero_of_sum_ne_zero
    (show ∑ j ∈ Finset.range C'.length, S.arc (S.flux C.start C.turns C.length) (C'.turns j) (walk S.move C'.start C'.turns j) ≠ 0 from hc)
  have h1 : S.flux C.start C.turns C.length (S.exit (!C'.turns j) (walk S.move C'.start C'.turns j)) ≠ 0 := fun h => hj (by
    unfold arc; rw [h, smul_zero])
  obtain ⟨i, -, hi⟩ := Finset.exists_ne_zero_of_sum_ne_zero h1
  refine ⟨i, j, ?_⟩
  rw [← hx (!C'.turns j) (walk S.move C'.start C'.turns j)]
  by_cases h2 : S.exit (C.turns i) (walk S.move C.start C.turns i) = S.exit (!C'.turns j) (walk S.move C'.start C'.turns j)
  · rw [← h2, hx]
  · by_cases h3 : walk S.move C.start C.turns i = S.exit (!C'.turns j) (walk S.move C'.start C'.turns j)
    · rw [h3]
    · rw [if_neg h2, if_neg h3, sub_zero] at hi
      exact absurd rfl hi

end QOU.Core.AngledGluing.Sides
