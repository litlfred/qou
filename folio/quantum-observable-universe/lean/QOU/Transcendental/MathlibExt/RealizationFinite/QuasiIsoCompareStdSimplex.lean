import QOU.MathlibExt.RealizationFinite.QuasiIsoOfContractible

/-!
# RealizationFinite: `quasiIso_compare_stdSimplex`

* `quasiIso_compare_stdSimplex`

Archimedean step: T3 `quasiIso_compare_stdSimplex`
-/

open CategoryTheory Opposite Simplicial Topology ChainComplex MonoidalCategory

universe u

namespace SSet

variable {k : Type u} [Ring k] {K : SSet.{u}} {m n : ℕ}

theorem quasiIso_compare_stdSimplex (m : ℕ) : QuasiIso (compare k (Δ[m] : SSet.{u})) := by
  have c := contractibleSpace_toTop_stdSimplex.{u}
  let f : (Δ[m] : SSet.{u}) ⟶ Δ[0] := yonedaEquiv.symm (stdSimplex.const 0 0 _)
  have a := quasiIso_toPoint (k := k) m f
  have b := TopCat.quasiIso_of_contractible (k := k) (toTop.map f)
  have d : QuasiIso (compare k (Δ[0] : SSet.{u})) := by
    have : Unique (toTop.{u}.obj Δ[0]) := by
      have : Unique (TopCat.simplex.{u} 0) :=
        ⟨⟨TopCat.vertices 0 0⟩, fun t => (eq_bary t fun i j => by
          rw [Fin.subsingleton_one.elim i j]).trans (eq_bary _ fun i j => by
          rw [Fin.subsingleton_one.elim i j]).symm⟩
      exact (TopCat.homeoOfIso (toTopStdSimplex.{u} 0)).toEquiv.unique
    exact quasiIso_chains_of_unique _ uniquePoint fun n =>
      ⟨⟨⟨TopCat.toSing (TopCat.ofHom (ContinuousMap.const _ default))⟩, fun s =>
        congrArg ULift.up (TopCat.hom_ext (ContinuousMap.ext fun t => Subsingleton.elim _ _))⟩⟩
  have e := compare_naturality (k := k) f
  have : QuasiIso (compare k (Δ[m] : SSet.{u}) ≫ (TopCat.chains k).map (toTop.map f)) :=
    e ▸ inferInstance
  exact quasiIso_of_comp_right _ ((TopCat.chains k).map (toTop.map f))

end SSet
