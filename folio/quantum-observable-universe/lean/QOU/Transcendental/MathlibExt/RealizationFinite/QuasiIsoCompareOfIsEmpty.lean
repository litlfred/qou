import QOU.Transcendental.MathlibExt.RealizationFinite.QuasiIsoCompareStdSimplex

/-!
# RealizationFinite: `quasiIso_compare_of_isEmpty`

* `quasiIso_compare_of_isEmpty`

Archimedean step: T3 `quasiIso_compare_of_isEmpty`
-/

open CategoryTheory Opposite Simplicial Topology ChainComplex MonoidalCategory

universe u

namespace SSet

variable {k : Type u} [Ring k] {K : SSet.{u}} {m n : ℕ}

theorem quasiIso_compare_of_isEmpty (h : ∀ n, IsEmpty (K _⦋n⦌)) : QuasiIso (compare k K) := by
  have (n : SimplexCategoryᵒᵖ) : IsIso ((sSetTopAdj.unit.app K).app n) := by
    refine (isIso_iff_bijective _).mpr ⟨fun x => ((h n.unop.len).false x).elim, fun s => ?_⟩
    obtain ⟨n, x, _⟩ := exists_pointOf (ofSing (n := n.unop.len) s
      (TopCat.vertices _ 0))
    exact ((h n).false x).elim
  have : IsIso (sSetTopAdj.unit.app K) := NatIso.isIso_of_isIso_app _
  exact inferInstanceAs (QuasiIso ((chains k).map _))

end SSet
