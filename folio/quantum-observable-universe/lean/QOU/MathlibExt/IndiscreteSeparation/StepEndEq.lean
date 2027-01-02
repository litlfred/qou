import QOU.Transcendental.MathlibExt.IndiscreteSeparation.ContinuousIff

/-!
# IndiscreteSeparation: `stepStart`

* `stepStart`: the start of the step `i`.
* `stepEnd`: the end of the step `i`.
* `stepEnd_eq`
* `sum_increment`: the increments of a function over the steps of a lower set add up.
* `sum_increment_univ`
* `stepSum`: the sum, over the steps, of the increment of the function given by the value on the
  step.
-/

open CategoryTheory Opposite Simplicial

universe u

namespace SSet

open TopCat

variable {K : SSet.{u}} {n m : ℕ}

section Sums

/-- The start of the step `i`. -/
def stepStart (a : Fin (n + 1) → ℝ) (i : Fin (n + 1)) : ℝ := ∑ j ∈ Finset.Iio i, a j

/-- The end of the step `i`. -/
def stepEnd (a : Fin (n + 1) → ℝ) (i : Fin (n + 1)) : ℝ := ∑ j ∈ Finset.Iic i, a j

theorem stepEnd_eq (a : Fin (n + 1) → ℝ) (i : Fin (n + 1)) : stepEnd a i = stepStart a i + a i := by
  rw [stepEnd, stepStart, ← Finset.Iio_insert, Finset.sum_insert (by simp), add_comm]

/-- The increments of a function over the steps of a lower set add up. -/
theorem sum_increment (a : Fin (n + 1) → ℝ) (G : ℝ → ℝ) (S : Finset (Fin (n + 1)))
    (hS : IsLowerSet (S : Set (Fin (n + 1)))) :
    ∑ j ∈ S, (G (stepEnd a j) - G (stepStart a j)) = G (∑ j ∈ S, a j) - G 0 := by
  induction S using Finset.induction_on_max with
  | empty => simp
  | insert i S hi ih =>
    have hSi : S = Finset.Iio i := by
      ext j
      refine ⟨fun h => Finset.mem_Iio.mpr (hi j h), fun h => ?_⟩
      have := hS (Finset.mem_Iio.mp h).le (Finset.mem_coe.mpr (Finset.mem_insert_self i S))
      exact (Finset.mem_insert.mp (Finset.mem_coe.mp this)).resolve_left (Finset.mem_Iio.mp h).ne
    have hn : i ∉ S := fun h => lt_irrefl _ (hi i h)
    have e : ∑ j ∈ S, a j = stepStart a i := by rw [hSi, stepStart]
    rw [Finset.sum_insert hn, Finset.sum_insert hn, ih (hSi ▸ by
      intro x y h hx; simp only [Finset.coe_Iio, Set.mem_Iio] at hx ⊢; exact h.trans_lt hx), e,
      stepEnd_eq, add_comm (a i)]
    ring

theorem sum_increment_univ (a : Fin (n + 1) → ℝ) (G : ℝ → ℝ) :
    ∑ j, (G (stepEnd a j) - G (stepStart a j)) = G (∑ j, a j) - G 0 :=
  sum_increment a G Finset.univ (by simp [isLowerSet_univ])

end Sums

variable {D : Type u}

/-- The sum, over the steps, of the increment of the function given by the value on the step. -/
def stepSum (W : D → ℝ → ℝ) (v : Fin (n + 1) → D) (a : Fin (n + 1) → ℝ) : ℝ :=
  ∑ i, (W (v i) (stepEnd a i) - W (v i) (stepStart a i))

end SSet
