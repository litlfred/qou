import QOU.Transcendental.MathlibExt.DoubleCylinderHomology
import MathlibExt.NerveChains
import QOU.Transcendental.MathlibExt.RealizationComparison

/-!
# The plus construction does not change homology

* `classifyingSpace.homologyIso`: `H_n(G; k) ≅ H_n(BG; k)`, natural in `G`.
* `plusSpace.quasiIso_incl`: `BP ⟶ BP⁺` is an isomorphism on homology with coefficients in any
  commutative ring, for every group `P`.
* `plusSpace.homologyIso`: `H_n(P; k) ≅ H_n(BP⁺; k)`, natural in `P`.
-/

open CategoryTheory Limits Opposite Simplicial ChainComplex

universe u

variable {k : Type u} [CommRing k]

namespace groupHomology

variable {G H : Type u} [Group G] [Group H]

/-- The map of trivial representations over a homomorphism. -/
noncomputable abbrev trivialMap (k : Type u) [CommRing k] (f : G →* H) :
    Rep.trivial k G k ⟶ (Action.res _ f).obj (Rep.trivial k H k) := 𝟙 _

theorem nerveIso_naturality (f : G →* H) :
    (SSet.chains k).map (nerveMap (SingleObj.mapHom G H f)) ≫ (nerveIso k H).hom =
      (nerveIso k G).hom ≫ chainsMap f (trivialMap k f) := by
  refine HomologicalComplex.hom_ext _ _ fun n => ModuleCat.hom_ext
    ((SSet.chainsBasis (k := k) _ n).ext fun x => ?_)
  have single {G : Type u} [Group G] (x : (nerve (SingleObj G)) _⦋n⦌) :
      ((nerveIso k G).hom).f n (SSet.single (k := k) x) = Finsupp.single (bar x) (1 : k) :=
    Finsupp.domLCongr_single _ _ _
  change ((nerveIso k H).hom).f n
      (((SSet.chains k).map (nerveMap (SingleObj.mapHom G H f))).f n (SSet.single x)) =
    (chainsMap f (trivialMap k f)).f n (((nerveIso k G).hom).f n (SSet.single x))
  rw [SSet.chains_map_single, single, single, bar_map]
  exact (chainsMap_f_single f (trivialMap k f) n (bar x) (1 : k)).symm

end groupHomology

namespace SSet

/-- A simplicial set with one vertex and no homology in positive degrees has the chains of a
point. -/
theorem quasiIso_of_acyclic {K : SSet.{u}} (h₀ : Subsingleton (K _⦋0⦌)) (x₀ : K _⦋0⦌)
    (h : ∀ n, IsZero (((chains k).obj K).homology (n + 1))) (f : K ⟶ Δ[0]) :
    QuasiIso ((chains k).map f) := by
  have d0 {L : SSet.{u}} (hL : Subsingleton (L _⦋0⦌)) (z : ((chains k).obj L).X 1) :
      ((chains k).obj L).d 1 0 z = 0 := by
    refine mem_of_single (LinearMap.ker (((chains k).obj L).d 1 0).hom) (fun x => ?_) z
    refine (chains_d_single (k := k) x).trans ?_
    rw [Fin.sum_univ_two, hL.elim (L.δ 0 x) (L.δ 1 x)]
    simp
  obtain ⟨a⟩ := uniquePoint.{u} 0
  have ex (n) (z : ((chains k).obj (Δ[0] : SSet.{u})).X (n + 1))
      (hz : ((chains k).obj _).d (n + 1) n z = 0) :
      ∃ w, ((chains k).obj _).d (n + 2) (n + 1) w = z := (stdSimplexCone.{u} 0).exact n z hz
  rw [quasiIso_iff_coneAcyclic]
  refine ⟨fun d => ?_, fun n c d hc e => ?_⟩
  · obtain ⟨c, hc⟩ : d ∈ LinearMap.range (((chains k).map f).f 0).hom := by
      refine mem_of_single (LinearMap.range (((chains k).map f).f 0).hom) (fun x => ?_) d
      exact ⟨single x₀, (chains_map_single f x₀).trans (congrArg _ (a.instSubsingleton.elim _ _))⟩
    exact ⟨c, 0, by rw [map_zero, add_zero]; exact hc.symm⟩
  · have hc' : ∃ c', ((chains k).obj K).d (n + 1) n c' = c := by
      cases n with
      | zero =>
        refine ⟨0, ?_⟩
        rw [map_zero]
        refine (chains_map_injective (k := k) f 0 (fun x y _ => h₀.elim x y) ?_).symm
        rw [e, d0 a.instSubsingleton, map_zero]
      | succ n => exact (isZero_homology_succ_iff _ n).mp (h n) c (hc n)
    obtain ⟨c', rfl⟩ := hc'
    obtain ⟨w, hw⟩ := ex n (d - ((chains k).map f).f (n + 1) c') (by
      rw [map_sub, comm_apply, e, sub_self])
    exact ⟨c', w, rfl, by rw [hw]; abel⟩

end SSet

namespace classifyingSpace

variable {G H : Type u} [Group G] [Group H]

variable (k) in
/-- The comparison of inhomogeneous chains with the singular chains of the classifying space. -/
noncomputable def compare (G : Type u) [Group G] :
    groupHomology.inhomogeneousChains (Rep.trivial k G k) ⟶
      (TopCat.chains k).obj (classifyingSpace G) :=
  (groupHomology.nerveIso k G).inv ≫ SSet.compare k (nerve (SingleObj G))

instance quasiIso_compare : QuasiIso (compare k G) := by
  have := SSet.quasiIso_compare k (nerve (SingleObj G))
  rw [compare]; infer_instance

theorem compare_naturality (f : G →* H) :
    groupHomology.chainsMap f (groupHomology.trivialMap k f) ≫ compare k H =
      compare k G ≫ (TopCat.chains k).map (map f) := by
  have := groupHomology.nerveIso_naturality (k := k) f
  rw [compare, compare, Category.assoc, map, ← SSet.compare_naturality, ← Category.assoc,
    ← Category.assoc]
  congr 1
  rw [Iso.comp_inv_eq, Category.assoc, this, Iso.inv_hom_id_assoc]

/-- An acyclic group has an acyclic classifying space. -/
theorem quasiIso_of_isAcyclic (hG : Group.IsAcyclic G) :
    QuasiIso ((TopCat.chains k).map (terminal.from (classifyingSpace G))) := by
  let f : nerve (SingleObj G) ⟶ (Δ[0] : SSet.{u}) :=
    { app := fun n _ => SSet.stdSimplex.const 0 0 n
      naturality := fun _ _ _ => rfl }
  have h : QuasiIso ((SSet.chains k).map f) := by
    refine SSet.quasiIso_of_acyclic ⟨fun x y => (groupHomology.barEquiv G 0).injective
      (Subsingleton.elim _ _)⟩ ((groupHomology.barEquiv G 0).symm 1) (fun n => ?_) f
    exact (hG k k n).of_iso
      ((HomologicalComplex.homologyFunctor _ _ (n + 1)).mapIso (groupHomology.nerveIso k G))
  have a := SSet.quasiIso_compare k (nerve (SingleObj G))
  have b := SSet.quasiIso_compare k (Δ[0] : SSet.{u})
  have c : QuasiIso (SSet.compare k (nerve (SingleObj G)) ≫
      (TopCat.chains k).map (SSet.toTop.map f)) := by
    rw [← SSet.compare_naturality]; infer_instance
  have d := quasiIso_of_comp_left (SSet.compare k (nerve (SingleObj G))) _ (hφφ' := c)
  have := SSet.contractibleSpace_toTop_stdSimplex.{u} 0
  have : ContractibleSpace (⊤_ TopCat.{u} : TopCat.{u}) :=
    (TopCat.homeoOfIso TopCat.terminalIsoPUnit.{u}).contractibleSpace
  have e := TopCat.quasiIso_of_contractible (k := k) (terminal.from (SSet.toTop.{u}.obj Δ[0]))
  have g : terminal.from (classifyingSpace G) = SSet.toTop.map f ≫ terminal.from _ :=
    Subsingleton.elim _ _
  rw [g, Functor.map_comp]
  infer_instance

end classifyingSpace

namespace plusSpace

variable {P P' : Type u} [Group P] [Group P']

/-- **The plus construction does not change homology.** -/
instance quasiIso_incl : QuasiIso ((TopCat.chains k).map (incl P)) :=
  TopCat.doubleCylinder.quasiIso_incl _ _ k
    (classifyingSpace.quasiIso_of_isAcyclic AcyclicCover.isAcyclic)

variable (k) in
/-- The homology of a group is the homology of its plus construction. -/
noncomputable def homologyIso (P : Type u) [Group P] (n : ℕ) :
    groupHomology (Rep.trivial k P k) n ≅
      ((TopCat.chains k).obj (plusSpace P)).homology n :=
  isoOfQuasiIsoAt (classifyingSpace.compare k P ≫ (TopCat.chains k).map (incl P)) n

theorem homologyIso_naturality (f : P →* P') (n : ℕ) :
    groupHomology.map f (groupHomology.trivialMap k f) n ≫ (homologyIso k P' n).hom =
      (homologyIso k P n).hom ≫
        HomologicalComplex.homologyMap ((TopCat.chains k).map (map f)) n := by
  simp only [homologyIso, isoOfQuasiIsoAt_hom, groupHomology.map,
    ← HomologicalComplex.homologyMap_comp]
  rw [← Category.assoc, classifyingSpace.compare_naturality, Category.assoc, Category.assoc,
    ← Functor.map_comp, ← Functor.map_comp, incl_map]

end plusSpace
