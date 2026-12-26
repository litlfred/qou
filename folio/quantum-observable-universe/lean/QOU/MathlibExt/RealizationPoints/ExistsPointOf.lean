import QOU.Transcendental.MathlibExt.RealizationPoints.DescFunPointOf

/-!
# RealizationPoints: `exists_pointOf`

* `exists_pointOf`: every point of the realization lies in a simplex.
-/

open CategoryTheory Opposite Simplicial

universe u

namespace SSet

open TopCat

variable {K L : SSet.{u}} {n m : ℕ}

/-- Every point of the realization lies in a simplex. -/
theorem exists_pointOf (p : toTop.obj K) : ∃ (n : ℕ) (x : K _⦋n⦌) (t : simplex.{u} n),
    pointOf x t = p := by
  let S := ULift.{u} Prop
  have h : toTrivial (S := S) (fun p : toTop.obj K =>
      ⟨∃ (n : ℕ) (x : K _⦋n⦌) (t : simplex.{u} n), pointOf x t = p⟩) =
      toTrivial fun _ => ⟨True⟩ :=
    toTop_hom_ext fun n x t => congrArg ULift.up (eq_true ⟨n, x, t, rfl⟩)
  exact of_eq_true (congrArg ULift.down (ConcreteCategory.congr_hom h p))

end SSet
