import QOU.Transcendental.MathlibExt.SmallChains.SubIncl

/-!
# SmallChains: `contractibleSpace_simplex`

* `contractibleSpace_simplex`: the simplex is contractible.
* `sdIter`: the iterated subdivision.
-/

open CategoryTheory Opposite Simplicial Limits

universe u

namespace TopCat

variable {k : Type u} [Ring k] {X : TopCat.{u}}

/-- The simplex is contractible. -/
theorem contractibleSpace_simplex (n : ℕ) : ContractibleSpace (simplex.{u} n) := by
  refine contractible_iff_id_nullhomotopic _ |>.mpr ⟨vertices n 0, ⟨?_⟩⟩
  exact
    { toContinuousMap := contraction n
      map_zero_left := fun x => by
        refine hom_ext_coord fun i => ?_
        refine (comb_apply _ _ _).trans ?_
        rw [Fin.sum_univ_two]
        change ((unitInterval.toNNReal 0 : NNReal) : ℝ) * (vertices.{u} n 0).down.1 i +
          ((unitInterval.toNNReal (unitInterval.symm 0) : NNReal) : ℝ) * x.down.1 i = x.down.1 i
        rw [show ((unitInterval.toNNReal 0 : NNReal) : ℝ) = 0 from rfl, show unitInterval.symm 0 = 1 by simp,
          show ((unitInterval.toNNReal 1 : NNReal) : ℝ) = 1 from rfl, zero_mul, one_mul, zero_add]
      map_one_left := fun x => by
        refine hom_ext_coord fun i => ?_
        refine (comb_apply _ _ _).trans ?_
        rw [Fin.sum_univ_two]
        change ((unitInterval.toNNReal 1 : NNReal) : ℝ) * (vertices.{u} n 0).down.1 i +
          ((unitInterval.toNNReal (unitInterval.symm 1) : NNReal) : ℝ) * x.down.1 i = (vertices.{u} n 0).down.1 i
        rw [show ((unitInterval.toNNReal 1 : NNReal) : ℝ) = 1 from rfl, show unitInterval.symm 1 = 0 by simp,
          show ((unitInterval.toNNReal 0 : NNReal) : ℝ) = 0 from rfl, zero_mul, one_mul, add_zero] }

variable (k) in
/-- The iterated subdivision. -/
noncomputable def sdIter (N : ℕ) : (chains.{u} k ⟶ chains k) :=
  match N with
  | 0 => 𝟙 _
  | N + 1 => sdIter N ≫ sd k

end TopCat
