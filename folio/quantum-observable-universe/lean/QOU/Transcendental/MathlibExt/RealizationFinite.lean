import QOU.Transcendental.MathlibExt.RealizationHomology

/-!
# Homology of the realization: standard simplices and finite simplicial sets

* `SSet.quasiIso_compare_stdSimplex`: the comparison map of a standard simplex.
* `SSet.quasiIso_compare_of_finite`: the comparison map of a simplicial set with finitely many
  nondegenerate simplices.
-/

open CategoryTheory Opposite Simplicial Topology ChainComplex MonoidalCategory

universe u

namespace SSet

variable {k : Type u} [Ring k] {K : SSet.{u}} {m n : ℕ}

/-- The realization of the standard simplex is the simplex. -/
noncomputable def toTopStdSimplex (m : ℕ) : toTop.{u}.obj Δ[m] ≅ TopCat.simplex.{u} m :=
  toTopSimplex.app ⦋m⦌

theorem contractibleSpace_toTop_stdSimplex (m : ℕ) : ContractibleSpace (toTop.{u}.obj Δ[m]) :=
  have := TopCat.contractibleSpace_simplex.{u} m
  (TopCat.homeoOfIso (toTopStdSimplex.{u} m)).contractibleSpace

/-- Any two maps to a contractible space are homotopic. -/
theorem _root_.ContractibleSpace.homotopic {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [ContractibleSpace Y] (f g : C(X, Y)) : ContinuousMap.Homotopic f g := by
  obtain ⟨a, ha⟩ := id_nullhomotopic Y
  have h (f : C(X, Y)) : f.Homotopic (ContinuousMap.const X a) :=
    ha.comp (ContinuousMap.Homotopic.refl f)
  exact (h f).trans (h g).symm

/-- The constant map. -/
def _root_.TopCat.constHom {X : TopCat.{u}} (Y : TopCat.{u}) (x : X) : Y ⟶ X :=
  TopCat.ofHom (ContinuousMap.const _ x)

/-- A map between contractible spaces is a quasi-isomorphism on singular chains. -/
theorem _root_.TopCat.quasiIso_of_contractible {X Y : TopCat.{u}} [ContractibleSpace X]
    [ContractibleSpace Y] (f : X ⟶ Y) : QuasiIso ((TopCat.chains k).map f) := by
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  exact TopCat.quasiIso_chains_of_homotopic f (TopCat.constHom _ x)
    (ContractibleSpace.homotopic _ _) (ContractibleSpace.homotopic _ _)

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

theorem quasiIso_compare_of_isEmpty (h : ∀ n, IsEmpty (K _⦋n⦌)) : QuasiIso (compare k K) := by
  have (n : SimplexCategoryᵒᵖ) : IsIso ((sSetTopAdj.unit.app K).app n) := by
    refine (isIso_iff_bijective _).mpr ⟨fun x => ((h n.unop.len).false x).elim, fun s => ?_⟩
    obtain ⟨n, x, _⟩ := exists_pointOf (ofSing (n := n.unop.len) s
      (TopCat.vertices _ 0))
    exact ((h n).false x).elim
  have : IsIso (sSetTopAdj.unit.app K) := NatIso.isIso_of_isIso_app _
  exact inferInstanceAs (QuasiIso ((chains k).map _))

/-- The comparison map of a simplicial set with finitely many nondegenerate simplices is a
quasi-isomorphism. -/
theorem quasiIso_compare_of_finite [Finite (Σ n, K.nonDegenerate n)] : QuasiIso (compare k K) := by
  refine attach_induction (motive := fun K => QuasiIso (compare k K))
    (fun K h => quasiIso_compare_of_isEmpty h) (fun m F K f y A c₁ c₃ => ?_) K
  obtain ⟨p, hp⟩ := A.exists_boundary_map
  exact (isAttach_boundary.{u} m).quasiIso_compare A p _ hp (yonedaEquiv.apply_symm_apply y) c₁
    (quasiIso_compare_stdSimplex m) c₃

end SSet
