import QOU.MathlibExt.IndiscreteSeparation.OverlapNonneg

/-!
# A free map moves small sets of the realization of an indiscrete simplicial set off themselves

`SSet.indiscrete D` has the `(n + 1)`-tuples in `D` as its `n`-simplices. A point of its realization
is a step function from the unit interval to `D`: the tuple gives the values, and the barycentric
coordinates give the lengths of the steps. For a fixed step function `p`, the measure of the set on
which `q` agrees with `p` is a continuous function of `q`. If `σ : D → D` has no fixed point, then `q`
and `σ ∘ q` agree nowhere, so they cannot both agree with `p` on more than half of the interval.

* `SSet.continuous_iff`: a function on a realization is continuous if it is so on each simplex.
* `SSet.exists_isOpen_disjoint`: every point of the realization of `indiscrete D` has a neighbourhood
  `U` such that every map `σ` without fixed points moves `U` off itself.

Archimedean step: T3 `exists_isOpen_disjoint`
-/

open CategoryTheory Opposite Simplicial

universe u

namespace SSet

open TopCat

variable {K : SSet.{u}} {n m : ℕ}

variable {D : Type u}

variable {w : Fin (m + 1) → D} {b : Fin (m + 1) → ℝ}

/-- Every point of the realization of `indiscrete D` has a neighbourhood `U` such that every map
without fixed points moves `U` off itself. -/
theorem exists_isOpen_disjoint (p : toTop.obj (indiscrete D)) :
    ∃ U : Set (toTop.obj (indiscrete D)), IsOpen U ∧ p ∈ U ∧
      ∀ σ : D → D, (∀ d, σ d ≠ d) → ∀ q ∈ U, toTop.map (indiscrete.map σ) q ∉ U := by
  obtain ⟨m, w, s, rfl⟩ := exists_pointOf p
  let F := stepFun (level w (coords s))
  refine ⟨{q | 1 / 2 < F q}, isOpen_lt continuous_const
    (continuous_stepFun _ (continuous_level w _)), ?_, fun σ hσ q hq hq' => ?_⟩
  · have : (1 : ℝ) ≤ F (pointOf w s) := by
      rw [show F (pointOf w s) = _ from stepFun_pointOf _ w s, ← sum_coords s]
      exact Finset.sum_le_sum fun i _ => le_level (coords_nonneg s) i
    exact lt_of_lt_of_le (by norm_num) this
  · obtain ⟨n, v, t, rfl⟩ := exists_pointOf q
    rw [toTop_map_pointOf] at hq'
    have h1 : 1 / 2 < stepSum (level w (coords s)) v (coords t) := by
      rw [← stepFun_pointOf]; exact hq
    have h2 : 1 / 2 < stepSum (level w (coords s)) (σ ∘ v) (coords t) := by
      rw [← stepFun_pointOf]; exact hq'
    have h3 : stepSum (level w (coords s)) v (coords t) +
        stepSum (level w (coords s)) (σ ∘ v) (coords t) ≤ 1 := by
      rw [stepSum, stepSum, ← Finset.sum_add_distrib, ← sum_coords t]
      refine Finset.sum_le_sum fun i _ => ?_
      refine (level_add_le (coords_nonneg s) (hσ (v i)).symm
        (Finset.sum_nonneg fun j _ => coords_nonneg t j) (step_le (coords_nonneg t) i)).trans ?_
      exact (sub_eq_of_eq_add' (stepEnd_eq (coords t) i)).le
    linarith

end SSet
