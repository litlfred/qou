import MathlibExt.FibredGerbe.FilteredGroup
import MathlibExt.AdicDeformationGauge
import Mathlib.Algebra.Category.CommAlgCat.Basic
import Mathlib.Order.LatticeIntervals

/-!
# Twisted associative deformations of a sheaf of commutative algebras

`R` is a commutative ring with an ideal `𝔞`, and `𝒪` is a presheaf of commutative `R`-algebras on a
space `X`. `B` is a set of open sets of `X`; in the application, the acyclic ones.

* `SheafDeformation 𝔞 𝒪 B S`: an associative deformation of `𝒪` over the open set `S`. It is a sheaf
  of `R`-algebras `A` on `S` with a reduction `π : A → 𝒪`, and `A(T)` is an adic deformation of
  `𝒪(T)`, flat and `𝔞`-adically complete with `A(T)/𝔞A(T) = 𝒪(T)`, for every `T` in `B`.
* `TwistedObject 𝒢 𝔞 𝒪 B`: a twisted associative deformation with gauge gerbe `𝒢`. Every object `x`
  of `𝒢` has a deformation `rep x`, every morphism `x → y` gives a gauge transformation, and the
  automorphisms of `x` are the gauge group of `rep x`, the units of `A(S)` that reduce to `1`. The
  automorphism of a gauge element is conjugation by it.
* `TwistedObject.exists_filtration`: the automorphism groups of `𝒢` have a complete central
  filtration with quotients `(𝔞ⁿ⁺¹/𝔞ⁿ⁺²) ⊗ 𝒪`.

In [yekutieli2015-twisted-dq], `R` is a complete local Noetherian algebra over a field of
characteristic zero with maximal ideal `𝔞`, and a deformation is a sheaf `A` of flat, `𝔞`-adically
complete algebras with `A/𝔞A = 𝒪`. By Proposition 4.5 of its reference [Ye9], quoted there in §2,
the sections over an acyclic open set are then an adic deformation. So every twisted object of the
paper is one here. That proposition is not proved here.

-- Ref: [yekutieli2015-twisted-dq] §2 and §4, arXiv:0905.0488.
-/

set_option autoImplicit false

universe w₁ w₂ u

namespace MathlibExt.FibredGerbe

open CategoryTheory Opposite TopologicalSpace AdicDeformation TensorProduct

variable {X : Type u} [TopologicalSpace X] {R : Type u} [CommRing R]

/-- An associative deformation of `𝒪` over the open set `S`. -/
structure SheafDeformation (𝔞 : Ideal R) (𝒪 : (Opens X)ᵒᵖ ⥤ CommAlgCat.{u} R) (B : Set (Opens X))
    (S : Opens X) where
  /-- The sheaf of algebras, on the open sets inside `S`. -/
  A : (Set.Iic S)ᵒᵖ ⥤ AlgCat.{u} R
  /-- The reduction modulo `𝔞`. -/
  π (T : Set.Iic S) : A.obj (op T) →ₐ[R] 𝒪.obj (op T.1)
  π_map {T T' : Set.Iic S} (i : T' ≤ T) (a : A.obj (op T)) :
    π T' ((A.map (homOfLE i).op).hom a) = (𝒪.map (homOfLE (show T'.1 ≤ T.1 from i)).op).hom (π T a)
  isSheaf {ι : Type u} (V : ι → Set.Iic S) (T : Set.Iic S) (hV : ∀ k, V k ≤ T)
    (hT : T.1 ≤ ⨆ k, (V k).1) (s : ∀ k, A.obj (op (V k)))
    (hs : ∀ k l, (A.map (homOfLE (inf_le_left : V k ⊓ V l ≤ V k)).op).hom (s k) =
      (A.map (homOfLE (inf_le_right : V k ⊓ V l ≤ V l)).op).hom (s l)) :
    ∃! t : A.obj (op T), ∀ k, (A.map (homOfLE (hV k)).op).hom t = s k
  formal (T : Set.Iic S) (hT : T.1 ∈ B) : IsAdicDeformation 𝔞 (π T)

namespace SheafDeformation

variable {𝔞 : Ideal R} {𝒪 : (Opens X)ᵒᵖ ⥤ CommAlgCat.{u} R} {B : Set (Opens X)} {S : Opens X}
  (D : SheafDeformation 𝔞 𝒪 B S)

/-- The sections over `T ≤ S`. -/
abbrev Sec (T : Opens X) (h : T ≤ S) : Type u := D.A.obj (op ⟨T, h⟩)

/-- The reduction over `T ≤ S`. -/
abbrev red (T : Opens X) (h : T ≤ S) : D.Sec T h →ₐ[R] 𝒪.obj (op T) := D.π ⟨T, h⟩

/-- The restriction from `T` to `T'`. -/
def rs {T T' : Opens X} (h : T ≤ S) (i : T' ≤ T) : D.Sec T h →ₐ[R] D.Sec T' (i.trans h) :=
  (D.A.map (homOfLE (show (⟨T', i.trans h⟩ : Set.Iic S) ≤ ⟨T, h⟩ from i)).op).hom

theorem red_rs {T T' : Opens X} (h : T ≤ S) (i : T' ≤ T) (a : D.Sec T h) :
    D.red T' (i.trans h) (D.rs h i a) = (𝒪.map (homOfLE i).op).hom (D.red T h a) :=
  D.π_map (T := ⟨T, h⟩) (T' := ⟨T', i.trans h⟩) i a

theorem adic {T : Opens X} (h : T ≤ S) (hT : T ∈ B) : IsAdicDeformation 𝔞 (D.red T h) :=
  D.formal ⟨T, h⟩ hT

end SheafDeformation

/-- **A twisted associative deformation** of `𝒪` with gauge gerbe `𝒢`. -/
structure TwistedObject (𝒢 : FibredGroupoid.{w₁, w₂} (Opens X)) (𝔞 : Ideal R)
    (𝒪 : (Opens X)ᵒᵖ ⥤ CommAlgCat.{u} R) (B : Set (Opens X)) where
  /-- The representation, on objects. -/
  rep {S : Opens X} (x : 𝒢.Obj S) : SheafDeformation 𝔞 𝒪 B S
  /-- The representation, on morphisms: `m : x → y` identifies the restriction of `rep y` with
  `rep x`. -/
  tr {S S' : Opens X} {f : S ⟶ S'} {x : 𝒢.Obj S} {y : 𝒢.Obj S'} (m : 𝒢.Hom f x y) (T : Opens X)
    (h : T ≤ S) : (rep y).Sec T (h.trans (leOfHom f)) ≃ₐ[R] (rep x).Sec T h
  red_tr {S S' : Opens X} {f : S ⟶ S'} {x : 𝒢.Obj S} {y : 𝒢.Obj S'} (m : 𝒢.Hom f x y) (T : Opens X)
    (h : T ≤ S) (a : (rep y).Sec T (h.trans (leOfHom f))) :
    (rep x).red T h (tr m T h a) = (rep y).red T _ a
  rs_tr {S S' : Opens X} {f : S ⟶ S'} {x : 𝒢.Obj S} {y : 𝒢.Obj S'} (m : 𝒢.Hom f x y)
    {T T' : Opens X} (h : T ≤ S) (i : T' ≤ T) (a : (rep y).Sec T (h.trans (leOfHom f))) :
    (rep x).rs h i (tr m T h a) = tr m T' (i.trans h) ((rep y).rs _ i a)
  tr_id {S : Opens X} (x : 𝒢.Obj S) (T : Opens X) (h : T ≤ S) (a : (rep x).Sec T h) :
    tr (𝒢.id x) T h a = a
  tr_comp {S S' S'' : Opens X} {f : S ⟶ S'} {g : S' ⟶ S''} {k : S ⟶ S''} (e : f ≫ g = k)
    {x : 𝒢.Obj S} {y : 𝒢.Obj S'} {z : 𝒢.Obj S''} (m : 𝒢.Hom f x y) (m' : 𝒢.Hom g y z)
    (T : Opens X) (h : T ≤ S) (a : (rep z).Sec T (h.trans (leOfHom k))) :
    tr (𝒢.comp e m m') T h a = tr m T h (tr m' T (h.trans (leOfHom f)) a)
  /-- The coupling isomorphism, from the automorphisms of `x` to the gauge group. -/
  cp {S : Opens X} (x : 𝒢.Obj S) : 𝒢.Hom (𝟙 S) x x ≃ gauge ((rep x).red S le_rfl)
  cp_comp {S : Opens X} (x : 𝒢.Obj S) (c d : 𝒢.Hom (𝟙 S) x x) :
    cp x (𝒢.comp (Category.comp_id _) c d) = cp x d * cp x c
  cp_natural {S S' : Opens X} {f : S ⟶ S'} {x : 𝒢.Obj S} {y : 𝒢.Obj S'} (m : 𝒢.Hom f x y)
    (c : 𝒢.Hom (𝟙 S) x x) (d : 𝒢.Hom (𝟙 S') y y)
    (e : 𝒢.comp (Category.id_comp f) c m = 𝒢.comp (Category.comp_id f) m d) :
    tr m S le_rfl ((rep y).rs le_rfl (leOfHom f) (cp y d).1) = ((cp x c).1 : (rep x).Sec S le_rfl)
  /-- An automorphism acts on the deformation as the conjugation by its gauge element. -/
  tr_eq_conj {S : Opens X} (x : 𝒢.Obj S) (c : 𝒢.Hom (𝟙 S) x x) (T : Opens X) (h : T ≤ S)
    (a : (rep x).Sec T h) :
    (rep x).rs le_rfl h (cp x c).1 * tr c T h a = a * (rep x).rs le_rfl h (cp x c).1

section Layer

variable (𝔞 : Ideal R) (n : ℕ) {O P Q : Type u} [CommRing O] [Algebra R O] [CommRing P]
  [Algebra R P] [CommRing Q] [Algebra R Q]

/-- The map `(𝔞ⁿ⁺¹/𝔞ⁿ⁺²) ⊗ O → (𝔞ⁿ⁺¹/𝔞ⁿ⁺²) ⊗ P` of an algebra homomorphism `O → P`. -/
noncomputable def layerHom (f : O →ₐ[R] P) :
    grPiece 𝔞 (n + 1) ⊗[R] O →+ grPiece 𝔞 (n + 1) ⊗[R] P :=
  (f.toLinearMap.lTensor (grPiece 𝔞 (n + 1))).toAddMonoidHom

theorem layerHom_id : layerHom 𝔞 n (AlgHom.id R O) = AddMonoidHom.id _ :=
  AddMonoidHom.ext fun x => LinearMap.lTensor_id_apply (grPiece 𝔞 (n + 1)) O x

theorem layerHom_comp (g : P →ₐ[R] Q) (f : O →ₐ[R] P) :
    layerHom 𝔞 n (g.comp f) = (layerHom 𝔞 n g).comp (layerHom 𝔞 n f) :=
  AddMonoidHom.ext fun x =>
    LinearMap.lTensor_comp_apply (grPiece 𝔞 (n + 1)) g.toLinearMap f.toLinearMap x

end Layer

/-- The presheaf `(𝔞ⁿ⁺¹/𝔞ⁿ⁺²) ⊗ 𝒪` of abelian groups. -/
noncomputable def layerPresheaf (𝔞 : Ideal R) (𝒪 : (Opens X)ᵒᵖ ⥤ CommAlgCat.{u} R) (n : ℕ) :
    (Opens X)ᵒᵖ ⥤ AddCommGrpCat.{u} where
  obj T := AddCommGrpCat.of (grPiece 𝔞 (n + 1) ⊗[R] 𝒪.obj T)
  map f := AddCommGrpCat.ofHom (layerHom 𝔞 n (𝒪.map f).hom)
  map_id T := by rw [𝒪.map_id, CommAlgCat.hom_id, layerHom_id]; rfl
  map_comp f g := by rw [𝒪.map_comp, CommAlgCat.hom_comp, layerHom_comp]; rfl

namespace TwistedObject

variable {𝒢 : FibredGroupoid.{w₁, w₂} (Opens X)} {𝔞 : Ideal R}
  {𝒪 : (Opens X)ᵒᵖ ⥤ CommAlgCat.{u} R} {B : Set (Opens X)} (G : TwistedObject 𝒢 𝔞 𝒪 B)

/-- A morphism `m : t' → t` as a map from the gauge group of `rep t` to that of `rep t'`. -/
def gaugeTr {T T' : Opens X} {f : T' ⟶ T} {t' : 𝒢.Obj T'} {t : 𝒢.Obj T} (m : 𝒢.Hom f t' t) :
    gauge ((G.rep t).red T le_rfl) →* gauge ((G.rep t').red T' le_rfl) :=
  gaugeMap ((G.tr m T' le_rfl).toAlgHom.comp ((G.rep t).rs le_rfl (leOfHom f)))
    (𝒪.map f.op).hom fun a => (G.red_tr m T' le_rfl _).trans ((G.rep t).red_rs le_rfl (leOfHom f) a)

theorem gaugeTr_cp {T T' : Opens X} {f : T' ⟶ T} {t' : 𝒢.Obj T'} {t : 𝒢.Obj T} (m : 𝒢.Hom f t' t)
    (c : 𝒢.Hom (𝟙 T') t' t') (d : 𝒢.Hom (𝟙 T) t t)
    (e : 𝒢.comp (Category.id_comp f) c m = 𝒢.comp (Category.comp_id f) m d) :
    G.gaugeTr m (G.cp t d) = G.cp t' c :=
  Subtype.ext (Units.ext (G.cp_natural m c d e))

section Value

variable {S : Opens X} {x : 𝒢.Obj S} {T : Opens X} {h : T ≤ S} {t : 𝒢.Obj T}
  (α : 𝒢.Hom (homOfLE h) t x)

/-- The automorphism of `t` that is the automorphism `v` of the restriction of `x`. -/
noncomputable def aut (v : Au x T h) : 𝒢.Hom (𝟙 T) t t :=
  (𝒢.lift (Category.id_comp _) α (v.toFun t α)).choose

omit [CommRing R] in
theorem comp_aut (v : Au x T h) : 𝒢.comp (Category.id_comp _) (aut α v) α = v.toFun t α :=
  (𝒢.lift (Category.id_comp _) α (v.toFun t α)).choose_spec.1

/-- An automorphism of the restriction of `x` to `T` as a gauge element, by a choice `α` of the
restriction. -/
noncomputable def value : Au x T h →* gauge ((G.rep t).red T le_rfl) :=
  MonoidHom.mk' (fun v => G.cp t (aut α v)) fun v w => by
    rw [← G.cp_comp]
    refine congrArg _ (FibredGroupoid.cancel (Category.id_comp _) α ?_)
    rw [comp_aut, 𝒢.assoc _ _ (Category.id_comp _) (Category.id_comp _), comp_aut, ← v.natural,
      comp_aut]
    rfl

theorem value_bijective : Function.Bijective (G.value α) := by
  refine (G.cp t).bijective.comp ⟨fun v w e => ?_, fun c => ?_⟩
  · exact Isom.ext_hom α (by rw [← comp_aut, ← comp_aut, e])
  · obtain ⟨v, hv⟩ := Isom.exists_ofHom α (𝒢.comp (Category.id_comp _) c α)
    exact ⟨v, FibredGroupoid.cancel (Category.id_comp _) α ((comp_aut α v).trans hv)⟩

/-- The values under two choices of restrictions. -/
theorem value_rs {T' : Opens X} (i : T' ≤ T) {t' : 𝒢.Obj T'} (α' : 𝒢.Hom (homOfLE (i.trans h)) t' x)
    (m : 𝒢.Hom (homOfLE i) t' t) (hm : 𝒢.comp rfl m α = α') (v : Au x T h) :
    G.value α' (v.rs i) = G.gaugeTr m (G.value α v) := by
  refine (G.gaugeTr_cp m _ _ (FibredGroupoid.cancel (h := homOfLE (i.trans h)) rfl α ?_)).symm
  rw [𝒢.assoc _ _ rfl (Category.id_comp _), hm, comp_aut, 𝒢.assoc _ _ (Category.id_comp _) rfl,
    comp_aut, ← hm]
  exact v.res_comp rfl rfl m α

theorem value_conj {S' : Opens X} {y : 𝒢.Obj S'} {h' : T ≤ S'} (f : Is x y T h h') (v : Au x T h) :
    G.value (f.toFun t α) (f.conj v) = G.value α v := by
  refine congrArg (G.cp t) (FibredGroupoid.cancel (Category.id_comp _) (f.toFun t α) ?_)
  rw [comp_aut, ← f.natural, comp_aut]
  change f.toFun t (v.toFun t ((f.trans f.symm).toFun t α)) = _
  rw [Isom.trans_symm]
  rfl

theorem value_mem_rs {T' : Opens X} (i : T' ≤ T) {t' : 𝒢.Obj T'}
    (α' : 𝒢.Hom (homOfLE (i.trans h)) t' x) {v : Au x T h} {n : ℕ}
    (hv : G.value α v ∈ IsAdicDeformation.step 𝔞 _ n) :
    G.value α' (v.rs i) ∈ IsAdicDeformation.step 𝔞 _ n := by
  obtain ⟨m, hm, -⟩ := 𝒢.lift (f := homOfLE i) rfl α α'
  rw [G.value_rs α i α' m hm]
  exact gaugeMap_mem _ _ _ hv

theorem symbol_value_rs (hT : T ∈ B) {T' : Opens X} (hT' : T' ∈ B) (i : T' ≤ T) {t' : 𝒢.Obj T'}
    (α' : 𝒢.Hom (homOfLE (i.trans h)) t' x) {v : Au x T h} {n : ℕ}
    (hv : G.value α v ∈ IsAdicDeformation.step 𝔞 _ n) :
    IsAdicDeformation.gaugeSymbol 𝔞 _ n (G.value α' (v.rs i)) =
      LayerGroup.map 𝔞 n (𝒪.map (homOfLE i).op).hom
        (IsAdicDeformation.gaugeSymbol 𝔞 _ n (G.value α v)) := by
  obtain ⟨m, hm, -⟩ := 𝒢.lift (f := homOfLE i) rfl α α'
  rw [G.value_rs α i α' m hm]
  exact gaugeSymbol_gaugeMap ((G.rep t).adic le_rfl hT) ((G.rep t').adic le_rfl hT') _ _ _ hv

theorem value_mem_iff {t' : 𝒢.Obj T} (α' : 𝒢.Hom (homOfLE h) t' x) {v : Au x T h} {n : ℕ} :
    G.value α v ∈ IsAdicDeformation.step 𝔞 _ n ↔ G.value α' v ∈ IsAdicDeformation.step 𝔞 _ n := by
  constructor <;> intro hv
  · have := G.value_mem_rs α le_rfl α' hv
    rwa [Isom.rs_self] at this
  · have := G.value_mem_rs α' le_rfl α hv
    rwa [Isom.rs_self] at this

theorem symbol_value_eq (hT : T ∈ B) {t' : 𝒢.Obj T} (α' : 𝒢.Hom (homOfLE h) t' x) {v : Au x T h}
    {n : ℕ} (hv : G.value α v ∈ IsAdicDeformation.step 𝔞 _ n) :
    IsAdicDeformation.gaugeSymbol 𝔞 _ n (G.value α' v) =
      IsAdicDeformation.gaugeSymbol 𝔞 _ n (G.value α v) := by
  have := G.symbol_value_rs α hT hT le_rfl α' hv
  have e : (𝒪.map (homOfLE (le_refl T)).op).hom = AlgHom.id R _ := by
    rw [show (homOfLE (le_refl T)).op = 𝟙 (op T) from rfl, 𝒪.map_id]; rfl
  rw [Isom.rs_self, e, LayerGroup.map_id] at this
  exact this

end Value

include G in
/-- **The filtration of a twisted deformation.** The automorphisms of the objects of the gauge gerbe
have a complete central filtration over the members of `B`, with quotients `(𝔞ⁿ⁺¹/𝔞ⁿ⁺²) ⊗ 𝒪`. -/
theorem exists_filtration : Nonempty (CentralFiltration 𝒢 (layerPresheaf 𝔞 𝒪) B) := by
  choose t α using fun (S : Opens X) (x : 𝒢.Obj S) (T : Opens X) (h : T ≤ S) => 𝒢.pull (homOfLE h) x
  let a : ∀ {S : Opens X} (x : 𝒢.Obj S) (T : Opens X) (h : T ≤ S),
      𝒢.Hom (homOfLE h) (t S x T h) x :=
    fun {S} x T h => (α S x T h).some
  exact ⟨{
    F := fun n S x T h => (IsAdicDeformation.step 𝔞 _ n).comap (G.value (a x T h))
    gr := fun n S x T h v =>
      Multiplicative.toAdd (IsAdicDeformation.gaugeSymbol 𝔞 _ n (G.value (a x T h) v))
    F_zero := fun x T h hT => by
      rw [((G.rep _).adic le_rfl hT).step_zero, Subgroup.comap_top]
    rs_mem := fun i _ hu => G.value_mem_rs _ i _ hu
    gr_rs := fun hT hT' i _ hu => congrArg Multiplicative.toAdd (G.symbol_value_rs _ hT hT' i _ hu)
    gr_mul := fun hT _ _ hu hv => by
      rw [map_mul, ((G.rep _).adic le_rfl hT).gaugeSymbol_mul hu hv]; rfl
    gr_eq_zero := fun hT _ hu => ((G.rep _).adic le_rfl hT).gaugeSymbol_eq_one hu
    gr_surj := fun n S x T h hT l => by
      obtain ⟨u, hu, e⟩ := ((G.rep (t S x T h)).adic le_rfl hT).gaugeSymbol_surj n
        (Multiplicative.ofAdd l)
      obtain ⟨v, rfl⟩ := (G.value_bijective (a x T h)).2 u
      exact ⟨v, hu, congrArg Multiplicative.toAdd e⟩
    conj_mem := fun f _ hu => by
      refine (G.value_mem_iff (f.toFun _ (a _ _ _)) _).1 ?_
      rw [G.value_conj]; exact hu
    gr_conj := fun hT f _ hu => by
      refine congrArg Multiplicative.toAdd
        ((G.symbol_value_eq (f.toFun _ (a _ _ _)) hT _ ?_).trans ?_)
      · rw [G.value_conj]; exact hu
      · rw [G.value_conj]
    complete := fun x T h hT s hs => by
      obtain ⟨y, hy⟩ := ((G.rep _).adic le_rfl hT).gauge_complete
        (fun n => G.value (a x T h) (s n)) fun n => by
          have := hs n
          rwa [Subgroup.mem_comap, map_mul, map_inv] at this
      obtain ⟨v, rfl⟩ := (G.value_bijective (a x T h)).2 y
      exact ⟨v, fun n => by rw [Subgroup.mem_comap, map_mul, map_inv]; exact hy n⟩
    separated := fun x T h hT u hu => (G.value_bijective (a x T h)).1
      ((((G.rep _).adic le_rfl hT).gauge_separated _ hu).trans (map_one _).symm) }⟩

end TwistedObject

end MathlibExt.FibredGerbe
