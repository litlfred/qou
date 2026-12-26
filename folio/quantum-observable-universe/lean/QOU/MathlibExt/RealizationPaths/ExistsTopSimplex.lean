import QOU.Transcendental.MathlibExt.RealizationPaths.PathGenerated

/-!
# RealizationPaths: `exists_topSimplex`

* `exists_topSimplex`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

variable {K F : SSet.{u}} {m n : ℕ}

theorem exists_topSimplex (p : toTop.{u}.obj Δ[m]) : ∃ a, pointOf (topSimplex m) a = p := by
  obtain ⟨n, x, t, rfl⟩ := exists_pointOf p
  obtain ⟨θ, rfl⟩ := stdSimplex.objEquiv.symm.surjective x
  exact ⟨push θ t, (pointOf_map θ _ t).symm.trans
    (congrArg (fun z => pointOf z t) (map_topSimplex θ))⟩

end SSet
