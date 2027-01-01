import QOU.Core.OrderedRingConvexity

/-!
# The open angle simplex of an ideal tetrahedron, over an ordered ring

In the `(α, β)` chart an ideal tetrahedron's angles are `α, β, π − α − β`, all positive.
Here `π` is any element of a strictly ordered commutative ring, as in
`QOU.Core.FiveTwoAngleStructure`. The real simplex of
`IdealTetrahedronConcavity` is the case `π = Real.pi`.

* `mem_lt_pi`: each of the three angles is below `π`.
* `segSet_lt_pi`: the same along a segment `(a + s u, b + s v)`.
* `combo_mem`: the simplex is closed under convex combinations.
* `regular_mem`, `octahedral_mem`: the regular point `(t, t)` with `3 t = π` and the
  octahedral point `(2 t, t)` with `4 t = π` lie in the simplex.
-/

set_option autoImplicit false

namespace QOU.Core.AngleSimplex

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- The open angle simplex in the `(α, β)` chart, with half turn `π`. -/
def angleSimplexR (π : R) : Set (R × R) :=
  {p | 0 < p.1 ∧ 0 < p.2 ∧ p.1 + p.2 < π}

/-- A point of the simplex has all three angles in `(0, π)`. -/
theorem mem_lt_pi {π : R} {p : R × R} (hp : p ∈ angleSimplexR π) :
    p.1 < π ∧ p.2 < π ∧ 0 < π - p.1 - p.2 := by
  obtain ⟨h1, h2, h3⟩ := hp
  exact ⟨by linarith, by linarith, by linarith⟩

/-- Along a segment, three positive angles summing to `π` are each below `π`. -/
theorem segSet_lt_pi {π a b u v s : R} (h1 : 0 < a + s * u) (h2 : 0 < b + s * v)
    (h3 : 0 < π - a - b + s * (-u - v)) :
    a + s * u < π ∧ b + s * v < π ∧ π - a - b + s * (-u - v) < π := by
  refine ⟨by nlinarith, by nlinarith, by nlinarith⟩

/-- The simplex is closed under convex combinations. -/
theorem combo_mem {π : R} {p r : R × R} (hp : p ∈ angleSimplexR π) (hr : r ∈ angleSimplexR π)
    {α β : R} (hα : 0 ≤ α) (hβ : 0 ≤ β) (hαβ : α + β = 1) :
    (α * p.1 + β * r.1, α * p.2 + β * r.2) ∈ angleSimplexR π := by
  obtain ⟨hp1, hp2, hp3⟩ := hp
  obtain ⟨hr1, hr2, hr3⟩ := hr
  refine ⟨OrderedRingConvexity.convex_combo_pos hα hβ hαβ hp1 hr1,
    OrderedRingConvexity.convex_combo_pos hα hβ hαβ hp2 hr2, ?_⟩
  have e : α * p.1 + β * r.1 + (α * p.2 + β * r.2) = α * (p.1 + p.2) + β * (r.1 + r.2) := by
    ring
  show α * p.1 + β * r.1 + (α * p.2 + β * r.2) < π
  rw [e]
  exact OrderedRingConvexity.convex_combo_lt hα hβ hαβ hp3 hr3

/-- The regular point `(t, t)`, with `3 t = π`, lies in the simplex. -/
theorem regular_mem {π t : R} (ht : 0 < t) (h : 3 * t = π) : (t, t) ∈ angleSimplexR π :=
  ⟨ht, ht, by show t + t < π; linarith⟩

/-- The octahedral point `(2 t, t)`, with `4 t = π`, lies in the simplex. -/
theorem octahedral_mem {π t : R} (ht : 0 < t) (h : 4 * t = π) :
    (2 * t, t) ∈ angleSimplexR π :=
  ⟨by show 0 < 2 * t; linarith, ht, by show 2 * t + t < π; linarith⟩

end QOU.Core.AngleSimplex
