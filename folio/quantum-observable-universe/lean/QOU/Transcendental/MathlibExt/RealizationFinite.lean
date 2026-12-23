import QOU.Transcendental.MathlibExt.RealizationFinite.QuasiIsoCompareOfIsEmpty

/-!
# Homology of the realization: standard simplices and finite simplicial sets

* `SSet.quasiIso_compare_stdSimplex`: the comparison map of a standard simplex.
* `SSet.quasiIso_compare_of_finite`: the comparison map of a simplicial set with finitely many
  nondegenerate simplices.

Archimedean step: T3 `quasiIso_compare_of_finite`
-/

open CategoryTheory Opposite Simplicial Topology ChainComplex MonoidalCategory

universe u

namespace SSet

variable {k : Type u} [Ring k] {K : SSet.{u}} {m n : ℕ}

/-- The comparison map of a simplicial set with finitely many nondegenerate simplices is a
quasi-isomorphism. -/
theorem quasiIso_compare_of_finite [Finite (Σ n, K.nonDegenerate n)] : QuasiIso (compare k K) := by
  refine attach_induction (motive := fun K => QuasiIso (compare k K))
    (fun K h => quasiIso_compare_of_isEmpty h) (fun m F K f y A c₁ c₃ => ?_) K
  obtain ⟨p, hp⟩ := A.exists_boundary_map
  exact (isAttach_boundary.{u} m).quasiIso_compare A p _ hp (yonedaEquiv.apply_symm_apply y) c₁
    (quasiIso_compare_stdSimplex m) c₃

end SSet
