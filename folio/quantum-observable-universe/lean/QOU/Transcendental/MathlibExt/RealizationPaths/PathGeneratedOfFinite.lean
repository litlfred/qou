import QOU.Transcendental.MathlibExt.RealizationPaths.PathGenerated2

/-!
# RealizationPaths: `pathGenerated_of_finite`

* `pathGenerated_of_finite`

Archimedean step: T3 `pathGenerated_of_finite`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

variable {K F : SSet.{u}} {m n : ℕ}

theorem pathGenerated_of_finite (K : SSet.{u}) [Finite (Σ n, K.nonDegenerate n)] :
    PathGenerated K := by
  refine attach_induction (motive := PathGenerated) (fun K h P _ _ x _ _ => ?_)
    (fun m F K f y A _ hF => A.pathGenerated hF) K
  obtain ⟨n, z, _⟩ := exists_pointOf x
  exact ((h n).false z).elim

end SSet
