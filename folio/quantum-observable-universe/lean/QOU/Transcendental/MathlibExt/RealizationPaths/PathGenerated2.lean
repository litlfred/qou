import QOU.MathlibExt.RealizationPaths.ExistsTopSimplex

/-!
# RealizationPaths: `IsAttach.pathGenerated`

* `IsAttach.pathGenerated`

Archimedean step: T3 `IsAttach.pathGenerated`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

variable {K F : SSet.{u}} {m n : ℕ}

theorem IsAttach.pathGenerated {f : F ⟶ K} {y : K _⦋m⦌} (A : IsAttach f y)
    (hF : PathGenerated F) : PathGenerated K := by
  intro P hP hS
  refine hP.all (fun b : Bool => bif b then punctured y else openCell f) ?_ ?_ ?_
  · rintro (_ | _)
    · exact A.isOpen_openCell
    · exact isOpen_punctured y
  · refine Set.eq_univ_of_forall fun p => Set.mem_iUnion.mpr ?_
    rcases A.punctured_union.symm ▸ Set.mem_univ p with h | h
    · exact ⟨true, h⟩
    · exact ⟨false, h⟩
  · rintro (_ | _) x x' γ hγ
    · have B := isAttach_boundary.{u} m
      let q : Δ[m] ⟶ K := yonedaEquiv.symm y
      have hq : q.app _ (topSimplex m) = y := yonedaEquiv.apply_symm_apply y
      let e := B.cellIso A q hq
      have he (z) : toTop.map q (e.inv z).1 = z.1 :=
        congrArg Subtype.val (ConcreteCategory.congr_hom e.inv_hom_id z)
      have hγ' (t) : γ t ∈ openCell f := hγ ⟨t, rfl⟩
      let ε : Path (e.inv ⟨γ 0, hγ' 0⟩).1 (e.inv ⟨γ 1, hγ' 1⟩).1 :=
        { toFun := fun t => (e.inv ⟨γ t, hγ' t⟩).1
          continuous_toFun := continuous_subtype_val.comp (e.inv.hom.continuous.comp
            (γ.continuous.subtype_mk _))
          source' := rfl
          target' := rfl }
      obtain ⟨a, ha⟩ := exists_topSimplex (e.inv ⟨γ 0, hγ' 0⟩).1
      obtain ⟨b, hb⟩ := exists_topSimplex (e.inv ⟨γ 1, hγ' 1⟩).1
      have := contractibleSpace_simplex.{u} m
      have := contractibleSpace_toTop_stdSimplex.{u} m
      obtain ⟨δ⟩ := PathConnectedSpace.joined a b
      let δ' := (δ.map (charMap (topSimplex.{u} m)).hom.continuous).cast ha.symm hb.symm
      have h₁ : P _ _ (δ'.map (toTop.map q).hom.continuous) :=
        PathClosed.congr (fun t => (map_pointOf q hq (δ t)).symm) (hS m y a b δ)
      exact PathClosed.congr (fun t => he ⟨γ t, hγ' t⟩)
        (hP.homotopic (Path.homotopic_of_map (toTop.map q).hom δ' ε) h₁)
    · have hγ' (t) : γ t ∈ punctured y := hγ ⟨t, rfl⟩
      let G : C(I × I, toTop.obj K) := ⟨fun w => A.homotopyFun w.1 ⟨γ w.2, hγ' w.2⟩,
        A.continuous_homotopyFun.comp (continuous_fst.prodMk
          ((γ.continuous.comp continuous_snd).subtype_mk _))⟩
      have track (p : punctured y) (u v : I) {x x' : toTop.obj K} (β : Path x x')
          (hβ : ∀ s, β s = A.homotopyFun (seg u v s) p) : P _ _ β := by
        obtain ⟨z, rfl⟩ := A.isQuotientMap_total.surjective.restrictPreimage (punctured y) p
        have hz (s) : β s = preHomotopy (seg u v s) z := (hβ s).trans (A.homotopyFun_total _ z)
        obtain ⟨c | t, hz'⟩ := z
        · exact PathClosed.congr (fun s => (hz s).symm) (hS.refl (toTop.map f c))
        · have c : Continuous fun s => radial s ⟨t, fun e => hz' (congrArg (pointOf y) e)⟩ :=
            continuous_radial.comp (continuous_id.prodMk continuous_const)
          exact PathClosed.congr (fun s => (hz s).symm) (hS m y _ _ ((seg u v).map c))
      refine hP.square G γ (fun t => A.homotopyFun_zero _)
        (track ⟨γ 0, hγ' 0⟩ 0 1 _ fun s => rfl) ?_ (track ⟨γ 1, hγ' 1⟩ 1 0 _ fun s => rfl)
      let R : C(I, toTop.obj F) := A.retract.hom.comp ⟨fun t => ⟨γ t, hγ' t⟩,
        γ.continuous.subtype_mk _⟩
      refine PathClosed.congr (fun t => ?_) (hF _ (hP.comap (toTop.map f).hom) (hS.comap f) _ _
        ((seg 0 1).map R.continuous))
      exact A.map_retract _

end SSet
