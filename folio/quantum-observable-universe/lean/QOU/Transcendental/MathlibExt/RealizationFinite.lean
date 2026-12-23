import Mathlib.AlgebraicTopology.SimplicialSet.Boundary
import QOU.Transcendental.MathlibExt.RealizationHomology

/-!
# Homology of the realization: standard simplices and finite simplicial sets

* `SSet.quasiIso_compare_stdSimplex`: the comparison map of a standard simplex.
* `SSet.isAttach_boundary`: the standard simplex is an attachment to its boundary.
* `SSet.isAttach_remove`: removing a nondegenerate simplex that is a face of no other one.
* `SSet.attach_induction`: induction on the attachments of a finite simplicial set.
* `SSet.quasiIso_compare_of_finite`: the comparison map of a simplicial set with finitely many
  nondegenerate simplices.
-/

open CategoryTheory Opposite Simplicial Topology ChainComplex MonoidalCategory

universe u

namespace SSet

variable {k : Type u} [Ring k] {K : SSet.{u}} {m n : ℕ}

/-- The contraction of the standard simplex to its first vertex. -/
def stdSimplexHomotopy (m : ℕ) : (Δ[m] : SSet.{u}) ⊗ Δ[1] ⟶ Δ[m] where
  app n x := stdSimplex.objMk
    ⟨fun i => if stdSimplex.asOrderHom x.2 i = 0 then 0 else stdSimplex.asOrderHom x.1 i,
      fun a b hab => by
        have h₁ := (stdSimplex.asOrderHom x.1).monotone hab
        have h₂ := (stdSimplex.asOrderHom x.2).monotone hab
        dsimp only
        split_ifs with ha hb hb
        · exact le_rfl
        · exact Fin.zero_le _
        · exact absurd (le_antisymm (hb ▸ h₂) (Fin.zero_le _)) ha
        · exact h₁⟩

theorem quasiIso_chains_of_unique {L : SSet.{u}} (f : L ⟶ K) (hL : ∀ n, Nonempty (Unique (L _⦋n⦌)))
    (hK : ∀ n, Nonempty (Unique (K _⦋n⦌))) : QuasiIso ((chains k).map f) := by
  have : IsIso f := by
    have (n : SimplexCategoryᵒᵖ) : IsIso (f.app n) := by
      obtain ⟨a⟩ := hL n.unop.len
      obtain ⟨b⟩ := hK n.unop.len
      exact (isIso_iff_bijective _).mpr ⟨fun x y _ => a.instSubsingleton.elim x y,
        fun y => ⟨a.default, b.instSubsingleton.elim _ y⟩⟩
    exact NatIso.isIso_of_isIso_app f
  infer_instance

theorem uniquePoint (n : ℕ) : Nonempty (Unique ((Δ[0] : SSet.{u}) _⦋n⦌)) :=
  ⟨⟨⟨stdSimplex.const 0 0 _⟩, fun _ => stdSimplex.ext _ _ fun _ => Fin.subsingleton_one.elim _ _⟩⟩

theorem quasiIso_toPoint (m : ℕ) (f : (Δ[m] : SSet.{u}) ⟶ Δ[0]) : QuasiIso ((chains k).map f) := by
  rw [quasiIso_iff]
  intro i
  rw [quasiIsoAt_iff_isIso_homologyMap]
  let g : (Δ[0] : SSet.{u}) ⟶ Δ[m] := yonedaEquiv.symm (stdSimplex.const m 0 _)
  have e₀ : cylinderEnd (Δ[m] : SSet.{u}) 0 ≫ stdSimplexHomotopy m = f ≫ g := by
    refine NatTrans.ext (funext fun n => funext fun x => ?_)
    refine stdSimplex.ext (d := n.unop.len) _ _ fun i => ?_
    rfl
  have e₁ : cylinderEnd (Δ[m] : SSet.{u}) 1 ≫ stdSimplexHomotopy m = 𝟙 _ := by
    refine NatTrans.ext (funext fun n => funext fun x => ?_)
    refine stdSimplex.ext (d := n.unop.len) _ _ fun i => ?_
    rfl
  have H := homologyMap_eq_of_homotopy (k := k) (stdSimplexHomotopy m) i
  rw [e₀, e₁] at H
  have e₂ : g ≫ f = 𝟙 _ := by
    refine NatTrans.ext (funext fun n => funext fun x => ?_)
    obtain ⟨a⟩ := uniquePoint.{u} n.unop.len
    exact a.instSubsingleton.elim _ _
  refine ⟨HomologicalComplex.homologyMap ((chains k).map g) i, ?_, ?_⟩
  · rw [← HomologicalComplex.homologyMap_comp, ← Functor.map_comp, H,
      CategoryTheory.Functor.map_id, HomologicalComplex.homologyMap_id]
  · rw [← HomologicalComplex.homologyMap_comp, ← Functor.map_comp, e₂,
      CategoryTheory.Functor.map_id, HomologicalComplex.homologyMap_id]

/-- The realization of the standard simplex is the simplex. -/
noncomputable def toTopStdSimplex (m : ℕ) : toTop.{u}.obj Δ[m] ≅ TopCat.simplex.{u} m :=
  toTopSimplex.app ⦋m⦌

theorem contractibleSpace_toTop_stdSimplex (m : ℕ) : ContractibleSpace (toTop.{u}.obj Δ[m]) :=
  have := TopCat.contractibleSpace_simplex.{u} m
  (TopCat.homeoOfIso (toTopStdSimplex.{u} m)).contractibleSpace

theorem _root_.TopCat.homotopic_of_contractible {X Y : TopCat.{u}} [ContractibleSpace Y]
    (f g : X ⟶ Y) : f.hom.Homotopic g.hom := by
  obtain ⟨a, ha⟩ := id_nullhomotopic Y
  have h (f : X ⟶ Y) : f.hom.Homotopic (ContinuousMap.const X a) :=
    ha.comp (ContinuousMap.Homotopic.refl f.hom)
  exact (h f).trans (h g).symm

theorem _root_.TopCat.quasiIso_of_contractible {X Y : TopCat.{u}} [ContractibleSpace X]
    [ContractibleSpace Y] (f : X ⟶ Y) : QuasiIso ((TopCat.chains k).map f) := by
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  exact TopCat.quasiIso_chains_of_homotopic f (TopCat.ofHom (ContinuousMap.const _ x))
    (TopCat.homotopic_of_contractible _ _) (TopCat.homotopic_of_contractible _ _)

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

theorem epi_iff_surjective_asOrderHom {l : ℕ} (θ : ⦋l⦌ ⟶ ⦋m⦌) :
    Epi θ ↔ Function.Surjective (stdSimplex.asOrderHom (stdSimplex.objEquiv.{u}.symm θ)) :=
  SimplexCategory.epi_iff_surjective

/-- The nondegenerate top simplex of the standard simplex. -/
def topSimplex (m : ℕ) : (Δ[m] : SSet.{u}) _⦋m⦌ := stdSimplex.objEquiv.symm (𝟙 _)

theorem map_topSimplex {l : ℕ} (θ : ⦋l⦌ ⟶ ⦋m⦌) :
    (Δ[m] : SSet.{u}).map θ.op (topSimplex m) = stdSimplex.objEquiv.symm θ := by
  apply stdSimplex.objEquiv.injective
  exact Category.comp_id θ

theorem isAttach_boundary (m : ℕ) : IsAttach (SSet.boundary.{u} m).ι (topSimplex m) where
  mono := inferInstance
  nonDegenerate := (stdSimplex.objEquiv_symm_mem_nonDegenerate_iff_mono _).mpr inferInstance
  cover l x := by
    obtain ⟨θ, rfl⟩ := stdSimplex.objEquiv.symm.surjective x
    by_cases h : Epi θ
    · exact Or.inr ⟨θ, h, map_topSimplex θ⟩
    · exact Or.inl ⟨⟨_, fun h' => h ((epi_iff_surjective_asOrderHom θ).mpr h')⟩, rfl⟩
  boundary l θ h := by
    rw [map_topSimplex]
    exact ⟨⟨_, fun h' => h ((epi_iff_surjective_asOrderHom θ).mpr h')⟩, rfl⟩
  disjoint a e := a.2 (by
    have : a.1 = topSimplex m := e
    rw [this]
    exact (epi_iff_surjective_asOrderHom _).mp inferInstance)

theorem IsAttach.exists_app_boundary {F : SSet.{u}} {f : F ⟶ K} {y : K _⦋m⦌} (A : IsAttach f y)
    (q : Δ[m] ⟶ K) (hq : q.app _ (topSimplex m) = y)
    (x : (SSet.boundary.{u} m : SSet.{u}) _⦋n⦌) : ∃ a, f.app _ a = q.app _ x.1 := by
  obtain ⟨x, hx⟩ := x
  obtain ⟨θ, rfl⟩ := stdSimplex.objEquiv.symm.surjective x
  obtain ⟨a, ha⟩ := A.boundary n θ fun h' => hx ((epi_iff_surjective_asOrderHom θ).mp h')
  refine ⟨a, ha.trans ?_⟩
  rw [← hq, ← FunctorToTypes.naturality]
  exact congrArg (q.app _) (map_topSimplex θ)

/-- The simplices that do not have `y` as a face. -/
def remove (y : K _⦋m⦌) : K.Subcomplex where
  obj n := {x | ∀ θ : ⦋m⦌ ⟶ n.unop, K.map θ.op x ≠ y}
  map φ x hx θ e := hx (θ ≫ φ.unop) (by
    rw [op_comp, FunctorToTypes.map_comp_apply]; exact e)

theorem isAttach_remove {y : K _⦋m⦌} (hy : y ∈ K.nonDegenerate m)
    (hm : ∀ n, m < n → K.nonDegenerate n = ∅) : IsAttach (SSet.remove y).ι y where
  mono := inferInstance
  nonDegenerate := hy
  cover n x := by
    by_cases h : ∀ θ : ⦋m⦌ ⟶ ⦋n⦌, K.map θ.op x ≠ y
    · exact Or.inl ⟨⟨x, h⟩, rfl⟩
    · push_neg at h
      obtain ⟨θ, hθ⟩ := h
      obtain ⟨l, τ, hτ, z, rfl⟩ := K.exists_nonDegenerate x
      have e : K.map (θ ≫ τ).op z = y := by
        rw [op_comp, FunctorToTypes.map_comp_apply]; exact hθ
      have : Mono (θ ≫ τ) := K.mono_of_nonDegenerate ⟨y, hy⟩ _ _ e
      have le : m ≤ l := SimplexCategory.len_le_of_mono (θ ≫ τ)
      have ge : l ≤ m := by
        by_contra hl
        exact (Set.eq_empty_iff_forall_notMem.mp (hm l (not_le.mp hl))) z.1 z.2
      obtain rfl := le_antisymm le ge
      rw [SimplexCategory.eq_id_of_mono (θ ≫ τ)] at e
      exact Or.inr ⟨τ, hτ, by rw [← e]; simp⟩
  boundary l θ h := by
    refine ⟨⟨K.map θ.op y, fun θ' e => ?_⟩, rfl⟩
    rw [← FunctorToTypes.map_comp_apply, ← op_comp] at e
    have : Mono (θ' ≫ θ) := K.mono_of_nonDegenerate ⟨y, hy⟩ _ _ e
    have i := SimplexCategory.eq_id_of_mono (θ' ≫ θ)
    exact h (SplitEpi.epi ⟨θ', i⟩)
  disjoint a e := a.2 (𝟙 _) (by
    have : a.1 = y := e
    rw [this]; simp)

theorem quasiIso_compare_of_isEmpty (h : ∀ n, IsEmpty (K _⦋n⦌)) : QuasiIso (compare k K) := by
  have (n : SimplexCategoryᵒᵖ) : IsIso ((sSetTopAdj.unit.app K).app n) := by
    refine (isIso_iff_bijective _).mpr ⟨fun x => ((h n.unop.len).false x).elim, fun s => ?_⟩
    obtain ⟨n, x, _⟩ := exists_pointOf (ofSing (n := n.unop.len) s
      (TopCat.vertices _ 0))
    exact ((h n).false x).elim
  have : IsIso (sSetTopAdj.unit.app K) := NatIso.isIso_of_isIso_app _
  exact inferInstanceAs (QuasiIso ((chains k).map _))

theorem isEmpty_of_nonDegenerate (h : ∀ n, K.nonDegenerate n = ∅) (n : ℕ) : IsEmpty (K _⦋n⦌) := by
  refine ⟨fun x => ?_⟩
  obtain ⟨l, _, _, z, _⟩ := K.exists_nonDegenerate x
  exact Set.eq_empty_iff_forall_notMem.mp (h l) z.1 z.2

theorem nonDegenerate_boundary (m n : ℕ) (h : m ≤ n) :
    (SSet.boundary.{u} m : SSet.{u}).nonDegenerate n = ∅ := by
  refine Set.eq_empty_of_forall_notMem fun x hx => ?_
  rw [Subcomplex.mem_nonDegenerate_iff, stdSimplex.mem_nonDegenerate_iff_mono] at hx
  have := SimplexCategory.len_le_of_mono (stdSimplex.objEquiv x.1)
  obtain rfl := le_antisymm h this
  refine x.2 ((epi_iff_surjective_asOrderHom (stdSimplex.objEquiv x.1)).mp ?_)
  exact (SimplexCategory.eq_id_of_mono (stdSimplex.objEquiv x.1)).symm ▸
    (inferInstance : Epi (𝟙 (⦋m⦌ : SimplexCategory)))

theorem finite_boundary (m : ℕ) :
    Finite (Σ n, (SSet.boundary.{u} m : SSet.{u}).nonDegenerate n) := by
  have fin (n : ℕ) : Finite ((Δ[m] : SSet.{u}) _⦋n⦌) :=
    Finite.of_injective (fun x i => stdSimplex.asOrderHom x i) fun x y e =>
      stdSimplex.ext _ _ fun i => congrFun e i
  have lt (z : Σ n, (SSet.boundary.{u} m : SSet.{u}).nonDegenerate n) : z.1 < m := by
    by_contra h
    exact Set.eq_empty_iff_forall_notMem.mp (nonDegenerate_boundary m z.1 (not_lt.mp h)) _ z.2.2
  refine Finite.of_injective (β := Σ n : Fin m, (Δ[m] : SSet.{u}) _⦋n⦌)
    (fun z => ⟨⟨z.1, lt z⟩, z.2.1.1⟩) ?_
  rintro ⟨n, ⟨x, hx⟩, hx'⟩ ⟨l, ⟨y, hy⟩, hy'⟩ e
  obtain ⟨e₁, e₂⟩ := Sigma.mk.inj e
  obtain rfl : n = l := congrArg Fin.val e₁
  obtain rfl : x = y := eq_of_heq e₂
  rfl

/-- Induction on the attachments of a finite simplicial set, by dimension and by the number of
nondegenerate simplices. -/
theorem attach_induction_dim {motive : SSet.{u} → Prop}
    (empty : ∀ K : SSet.{u}, (∀ n, IsEmpty (K _⦋n⦌)) → motive K)
    (attach : ∀ (m : ℕ) (F K : SSet.{u}) (f : F ⟶ K) (y : K _⦋m⦌), IsAttach f y →
      motive (SSet.boundary.{u} m) → motive F → motive K) (d : ℕ) : ∀ (N : ℕ) (K : SSet.{u})
    (_ : ∀ n, d ≤ n → K.nonDegenerate n = ∅) (_ : Finite (Σ n, K.nonDegenerate n))
    (_ : Nat.card (Σ n, K.nonDegenerate n) = N), motive K := by
  induction d with
  | zero =>
    exact fun N K h _ _ =>
      empty K (isEmpty_of_nonDegenerate fun n => h n (Nat.zero_le n))
  | succ d ih =>
    intro N
    induction N using Nat.strong_induction_on with
    | _ N ihN =>
      intro K h fin card
      rcases (K.nonDegenerate d).eq_empty_or_nonempty with h0 | ⟨y, hy⟩
      · refine ih N K (fun n hn => ?_) fin card
        rcases hn.eq_or_lt with rfl | hn
        · exact h0
        · exact h n hn
      · let j : (Σ n, (SSet.remove y : SSet.{u}).nonDegenerate n) → Σ n, K.nonDegenerate n :=
          fun z => ⟨z.1, z.2.1.1, (Subcomplex.mem_nonDegenerate_iff _ _).mp z.2.2⟩
        have hj : Function.Injective j := by
          rintro ⟨n, ⟨x, hx⟩, hx'⟩ ⟨l, ⟨z, hz⟩, hz'⟩ e
          obtain ⟨e₁, e₂⟩ := Sigma.mk.inj e
          subst e₁
          obtain rfl : x = z := congrArg Subtype.val (eq_of_heq e₂)
          rfl
        have A := isAttach_remove hy fun n hn => h n hn
        have hj' : (⟨d, y, hy⟩ : Σ n, K.nonDegenerate n) ∉ Set.range j := by
          rintro ⟨⟨n, ⟨x, hx⟩, hx'⟩, e⟩
          obtain ⟨e₁, e₂⟩ := Sigma.mk.inj e
          obtain rfl : n = d := e₁
          obtain rfl : x = y := congrArg Subtype.val (eq_of_heq e₂)
          exact A.disjoint ⟨x, hx⟩ rfl
        have fin' : Finite (Σ n, (SSet.remove y : SSet.{u}).nonDegenerate n) :=
          Finite.of_injective j hj
        have lt : Nat.card (Σ n, (SSet.remove y : SSet.{u}).nonDegenerate n) < N := by
          have := Fintype.ofFinite (Σ n, K.nonDegenerate n)
          have := Fintype.ofFinite (Σ n, (SSet.remove y : SSet.{u}).nonDegenerate n)
          rw [← card, Nat.card_eq_fintype_card, Nat.card_eq_fintype_card]
          exact Fintype.card_lt_of_injective_of_notMem j hj hj'
        have c₃ := ihN _ lt (SSet.remove y) (fun n hn =>
          Set.eq_empty_of_forall_notMem fun x hx => Set.eq_empty_iff_forall_notMem.mp (h n hn) x.1
            ((Subcomplex.mem_nonDegenerate_iff _ _).mp hx)) fin' rfl
        have c₁ := ih _ (SSet.boundary.{u} d) (nonDegenerate_boundary d) (finite_boundary d) rfl
        exact attach d _ K _ y A c₁ c₃

/-- Induction on the attachments of a finite simplicial set. -/
theorem attach_induction {motive : SSet.{u} → Prop}
    (empty : ∀ K : SSet.{u}, (∀ n, IsEmpty (K _⦋n⦌)) → motive K)
    (attach : ∀ (m : ℕ) (F K : SSet.{u}) (f : F ⟶ K) (y : K _⦋m⦌), IsAttach f y →
      motive (SSet.boundary.{u} m) → motive F → motive K)
    (K : SSet.{u}) [Finite (Σ n, K.nonDegenerate n)] : motive K := by
  obtain ⟨d, hd⟩ := (Set.finite_range fun z : Σ n, K.nonDegenerate n => z.1).bddAbove
  refine attach_induction_dim empty attach (d + 1) _ K (fun n hn => ?_) inferInstance rfl
  exact Set.eq_empty_of_forall_notMem fun x hx =>
    absurd (hd ⟨⟨n, x, hx⟩, rfl⟩) (not_le.mpr hn)

/-- The map of attachments given by the characteristic map of the attached simplex. -/
theorem IsAttach.exists_boundary_map {F : SSet.{u}} {f : F ⟶ K} {y : K _⦋m⦌} (A : IsAttach f y) :
    ∃ p : (SSet.boundary.{u} m : SSet.{u}) ⟶ F,
      (SSet.boundary.{u} m).ι ≫ yonedaEquiv.symm y = p ≫ f := by
  have hq : (yonedaEquiv.symm y).app _ (topSimplex m) = y := yonedaEquiv.apply_symm_apply y
  have := A.mono
  have inj (n : SimplexCategoryᵒᵖ) : Function.Injective (f.app n) :=
    (mono_iff_injective _).mp inferInstance
  choose g hg using fun (n : SimplexCategoryᵒᵖ) (x : (SSet.boundary.{u} m : SSet.{u}).obj n) =>
    A.exists_app_boundary _ hq (n := n.unop.len) x
  refine ⟨{ app := g, naturality := fun n l φ => funext fun x => inj l ?_ }, ?_⟩
  · refine (hg l _).trans (Eq.trans ?_ (FunctorToTypes.naturality _ _ f φ (g n x)).symm)
    exact (FunctorToTypes.naturality _ _ (yonedaEquiv.symm y) φ x.1).trans
      (congrArg (K.map φ) (hg n x).symm)
  · exact NatTrans.ext (funext fun n => funext fun x => (hg n x).symm)

/-- The comparison map of a simplicial set with finitely many nondegenerate simplices is a
quasi-isomorphism. -/
theorem quasiIso_compare_of_finite [Finite (Σ n, K.nonDegenerate n)] : QuasiIso (compare k K) := by
  refine attach_induction (motive := fun K => QuasiIso (compare k K))
    (fun K h => quasiIso_compare_of_isEmpty h) (fun m F K f y A c₁ c₃ => ?_) K
  obtain ⟨p, hp⟩ := A.exists_boundary_map
  exact (isAttach_boundary.{u} m).quasiIso_compare A p _ hp (yonedaEquiv.apply_symm_apply y) c₁
    (quasiIso_compare_stdSimplex m) c₃

end SSet
