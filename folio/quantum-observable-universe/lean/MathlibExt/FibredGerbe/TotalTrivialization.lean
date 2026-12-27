import MathlibExt.FibredGerbe.CohomologySplit
import MathlibExt.FibredGerbe.TwistedObject
import Mathlib.RingTheory.Finiteness.Projective

/-!
# Total trivialization of twisted deformations

`R` is a commutative ring with an ideal `𝔞`, and `𝒪` is a sheaf of commutative `R/𝔞`-algebras on a
space `X`. An open set `U` is acyclic if `Hⁱ(U, 𝒪) = 0` for all `i > 0`, and there are enough
acyclic open sets if every open cover has a refinement whose finite intersections are acyclic.
`G` is a twisted associative deformation of `𝒪` with gauge gerbe `𝒢` (`TwistedObject`).

`yekutieli_theorem_7_2`: if every `𝔞ⁿ/𝔞ⁿ⁺¹`, `n ≥ 1`, is a finitely generated projective
`R/𝔞`-module, then for every open set `U`

1. if `H²(U, 𝒪) = 0`, the groupoid `𝒢(U)` is nonempty;
2. if `H¹(U, 𝒪) = 0`, the groupoid `𝒢(U)` is connected.

In the paper `R/𝔞` is a field of characteristic zero and `𝔞` is finitely generated, so the
hypothesis on `𝔞ⁿ/𝔞ⁿ⁺¹` holds (`yekutieli_theorem_7_2_of_isMaximal`). Neither a field, nor its
characteristic, nor completeness of `R` is needed. The hypothesis cannot simply be dropped in this
proof: it makes `(𝔞ⁿ/𝔞ⁿ⁺¹) ⊗ 𝒪` a direct summand of a finite power of `𝒪`, and so transfers the
vanishing of the cohomology of `𝒪` to the quotients of the filtration of `G`.

**Proof.** The automorphism groups of `𝒢` have a complete central filtration with quotients
`(𝔞ⁿ⁺¹/𝔞ⁿ⁺²) ⊗ 𝒪` (`TwistedObject.exists_filtration`). The vanishing of the cohomology splits the
cocycles with values in `𝒪`, hence those with values in the quotients. The theorem on gerbes with a
filtration applies (`CentralFiltration.nonempty_obj`, `CentralFiltration.nonempty_isom`).

The paper also treats Poisson deformations, whose gauge group is defined by the
Baker-Campbell-Hausdorff formula. `CentralFiltration.nonempty_obj` and
`CentralFiltration.nonempty_isom` apply to every gerbe with a filtration, but the filtration is
constructed here in the associative case only.

-- Ref: [yekutieli2015-twisted-dq] Thm 7.2, arXiv:0905.0488.
-/

set_option autoImplicit false

universe w₁ w₂ w w' u

namespace MathlibExt.FibredGerbe

open CategoryTheory Opposite TopologicalSpace AdicDeformation TensorProduct

variable {X : Type u} [TopologicalSpace X]

/-! ### Cocycles with values in a direct summand of a finite power -/

section Summand

variable {F G : (Opens X)ᵒᵖ ⥤ AddCommGrpCat.{u}} {κ : Type u} [Fintype κ] {ι : Type w'}
  {V : ι → Opens X} (i : κ → (F ⟶ G)) (r : κ → (G ⟶ F))
  (h : ∀ (T : (Opens X)ᵒᵖ) (s : F.obj T), ∑ a, ((r a).app T).hom (((i a).app T).hom s) = s)

include h

theorem SplitOne.of_summand (hG : CentralFiltration.SplitOne G V) :
    CentralFiltration.SplitOne F V := by
  intro c hc
  choose e he using fun a => hG (fun k l => ((i a).app _).hom (c k l)) fun k l m => by
    rw [rsL_app, rsL_app, rsL_app, ← map_add, hc]
  refine ⟨fun k => ∑ a, ((r a).app _).hom (e a k), fun k l => ?_⟩
  rw [← h _ (c k l), rsL, rsL, map_sum, map_sum, ← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [he, map_sub, ← rsL_app, ← rsL_app]

theorem SplitTwo.of_summand (hG : SplitTwo G V) : SplitTwo F V := by
  intro c hc
  choose e he using fun a => hG (fun k l m => ((i a).app _).hom (c k l m))
    fun k l m n T hk hl hm hn hT => by
      rw [rsL_app, rsL_app, rsL_app, rsL_app, ← map_add, ← map_add, hc k l m n T hk hl hm hn hT]
  refine ⟨fun k l => ∑ a, ((r a).app _).hom (e a k l), fun k l m => ?_⟩
  rw [← h _ (c k l m), rsL, rsL, rsL, map_sum, map_sum, map_sum, ← Finset.sum_add_distrib,
    ← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [he, map_sub, map_add, ← rsL_app, ← rsL_app, ← rsL_app]

end Summand

variable {R : Type u} [CommRing R]

/-- The underlying presheaf of abelian groups of a presheaf of algebras. -/
def addPresheaf (𝒪 : (Opens X)ᵒᵖ ⥤ CommAlgCat.{u} R) : (Opens X)ᵒᵖ ⥤ AddCommGrpCat.{u} where
  obj T := AddCommGrpCat.of (𝒪.obj T)
  map f := AddCommGrpCat.ofHom ((𝒪.map f).hom : _ →+ _)
  map_id T := by rw [𝒪.map_id]; rfl
  map_comp f g := by rw [𝒪.map_comp]; rfl

/-- If `𝔞ⁿ/𝔞ⁿ⁺¹` is finitely generated and projective over `R/𝔞`, it has finitely many coordinates
with values in `R/𝔞`. -/
theorem exists_coordinates_of_projective (𝔞 : Ideal R) (n : ℕ) [Module.Finite (R ⧸ 𝔞) (grPiece 𝔞 n)]
    [Module.Projective (R ⧸ 𝔞) (grPiece 𝔞 n)] :
    ∃ (κ : Type u) (_ : Fintype κ) (m : κ → grPiece 𝔞 n) (c : κ → grPiece 𝔞 n →ₗ[R] R ⧸ 𝔞),
      ∀ x, ∃ r : κ → R, (∀ a, Ideal.Quotient.mk 𝔞 (r a) = c a x) ∧ ∑ a, r a • m a = x := by
  obtain ⟨k, f, g, -, -, e⟩ := Module.Finite.exists_comp_eq_id_of_projective (R ⧸ 𝔞) (grPiece 𝔞 n)
  refine ⟨ULift (Fin k), inferInstance, fun a => f (Pi.single a.down 1),
    fun a => ((LinearMap.proj a.down).comp g).restrictScalars R, fun x => ?_⟩
  choose r hr using fun a => Ideal.Quotient.mk_surjective (I := 𝔞) (g x a)
  refine ⟨fun a => r a.down, fun a => hr a.down, ?_⟩
  have h1 : ∀ a, r a • f (Pi.single a 1) = f (Pi.single a (g x a)) := fun a => by
    rw [← hr, ← map_one (Ideal.Quotient.mk 𝔞), ← mul_one (Ideal.Quotient.mk 𝔞 (r a)),
      ← smul_eq_mul, Pi.single_smul, map_smul, map_one]
    rfl
  have h2 : ∑ a : Fin k, r a • f (Pi.single a 1) = x := by
    simp only [h1]
    rw [← map_sum, Finset.univ_sum_single]
    exact LinearMap.congr_fun e x
  exact (Equiv.ulift.sum_comp fun a => r a • f (Pi.single a 1)).trans h2

section Layers

variable {𝔞 : Ideal R} {𝒪 : (Opens X)ᵒᵖ ⥤ CommAlgCat.{u} R}
  (h0 : ∀ (T : (Opens X)ᵒᵖ), ∀ r ∈ 𝔞, algebraMap R (𝒪.obj T) r = 0)

include h0

/-- The layer `(𝔞ⁿ⁺¹/𝔞ⁿ⁺²) ⊗ 𝒪` is a direct summand of a finite power of `𝒪`. -/
theorem exists_summand (n : ℕ) [Module.Finite (R ⧸ 𝔞) (grPiece 𝔞 (n + 1))]
    [Module.Projective (R ⧸ 𝔞) (grPiece 𝔞 (n + 1))] :
    ∃ (κ : Type u) (_ : Fintype κ) (i : κ → (layerPresheaf 𝔞 𝒪 n ⟶ addPresheaf 𝒪))
      (r : κ → (addPresheaf 𝒪 ⟶ layerPresheaf 𝔞 𝒪 n)),
      ∀ (T : (Opens X)ᵒᵖ) (s : (layerPresheaf 𝔞 𝒪 n).obj T),
        ∑ a, ((r a).app T).hom (((i a).app T).hom s) = s := by
  obtain ⟨κ, _, m, c, hc⟩ := exists_coordinates_of_projective 𝔞 (n + 1)
  let g : ∀ T, R ⧸ 𝔞 →ₐ[R] 𝒪.obj T := fun T => Ideal.Quotient.liftₐ 𝔞 (Algebra.ofId R _) (h0 T)
  refine ⟨κ, inferInstance, fun a =>
    { app := fun T => AddCommGrpCat.ofHom (coordMap (c a) (g T)).toAddMonoidHom
      naturality := fun T T' f => AddCommGrpCat.hom_ext <| AddMonoidHom.ext fun z =>
        (map_coordMap (c a) (g T) (g T') (𝒪.map f).hom z).symm }, fun a =>
    { app := fun T => AddCommGrpCat.ofHom
        (TensorProduct.mk R (grPiece 𝔞 (n + 1)) (𝒪.obj T) (m a)).toAddMonoidHom
      naturality := fun T T' f => AddCommGrpCat.hom_ext <| AddMonoidHom.ext fun z => rfl },
    fun T s => sum_coordMap hc (g T) s⟩

end Layers

/-! ### The theorem -/

/-- An open set `U` is `F`-acyclic if `Hⁱ(U, F) = 0` for all `i > 0`. -/
def acyclicOpens [HasExt.{w} (AbSheaf X)] (F : AbSheaf X) : Set (Opens X) :=
  {U | ∀ i, 0 < i → Vanishes F i U}

/-- **Total trivialization of twisted deformations** (Yekutieli, Theorem 7.2, associative case),
over a commutative ring `R` with an ideal `𝔞` such that every `𝔞ⁿ⁺¹/𝔞ⁿ⁺²` is finitely generated and
projective over `R/𝔞`. -/
theorem yekutieli_theorem_7_2 [HasExt.{w} (AbSheaf X)] {𝔞 : Ideal R}
    [∀ n, Module.Finite (R ⧸ 𝔞) (grPiece 𝔞 (n + 1))]
    [∀ n, Module.Projective (R ⧸ 𝔞) (grPiece 𝔞 (n + 1))]
    {𝒪 : (Opens X)ᵒᵖ ⥤ CommAlgCat.{u} R}
    (h0 : ∀ (T : (Opens X)ᵒᵖ), ∀ r ∈ 𝔞, algebraMap R (𝒪.obj T) r = 0)
    (h𝒪 : Presheaf.IsSheaf (Opens.grothendieckTopology X) (addPresheaf 𝒪))
    (hE : Enough (acyclicOpens.{w} ⟨addPresheaf 𝒪, h𝒪⟩))
    {𝒢 : FibredGroupoid.{w₁, w₂} (Opens X)}
    (h𝒢 : FibredGroupoid.IsGerbe.{u} 𝒢 (Opens.grothendieckTopology X))
    (G : TwistedObject 𝒢 𝔞 𝒪 (acyclicOpens.{w} ⟨addPresheaf 𝒪, h𝒪⟩)) (U : Opens X) :
    (Vanishes ⟨addPresheaf 𝒪, h𝒪⟩ 2 U → Nonempty (𝒢.Obj U)) ∧
      (Vanishes ⟨addPresheaf 𝒪, h𝒪⟩ 1 U → ∀ x y : 𝒢.Obj U, Nonempty (𝒢.Hom (𝟙 U) x y)) := by
  obtain ⟨Λ⟩ := G.exists_filtration
  have one : ∀ {T : Opens X}, Vanishes ⟨addPresheaf 𝒪, h𝒪⟩ 1 T → ∀ n {ι : Type u}
      (V : ι → Opens X), ⨆ k, V k = T → CentralFiltration.SplitOne (layerPresheaf 𝔞 𝒪 n) V :=
    fun h n ι V hV => by
      obtain ⟨κ, _, i, r, hr⟩ := exists_summand h0 n
      exact SplitOne.of_summand i r hr (splitOne_of_cohomology ⟨addPresheaf 𝒪, h𝒪⟩ hV h)
  refine ⟨fun h2 => ?_, fun h1 x y => ?_⟩
  · refine Λ.nonempty_obj h𝒢 hE.enoughCovers (fun T hT => one (hT 1 one_pos))
      fun n ι V hV hB => ?_
    obtain ⟨κ, _, i, r, hr⟩ := exists_summand h0 n
    exact SplitTwo.of_summand i r hr (splitTwo_of_cohomology ⟨addPresheaf 𝒪, h𝒪⟩ hV h2
      fun k => hB k 1 one_pos)
  · obtain ⟨f⟩ := Λ.nonempty_isom h𝒢 hE.enoughCovers (one h1) x y
    exact Isom.nonempty_hom f

/-- **Total trivialization of twisted deformations** (Yekutieli, Theorem 7.2, associative case),
in the setting of the paper: `𝔞` is a finitely generated maximal ideal of `R`.

Cited result: arxiv-0905.0488v5#theorem:7.2 -/
theorem yekutieli_theorem_7_2_of_isMaximal [HasExt.{w} (AbSheaf X)] {𝔞 : Ideal R} [𝔞.IsMaximal]
    (hfg : 𝔞.FG) {𝒪 : (Opens X)ᵒᵖ ⥤ CommAlgCat.{u} R}
    (h0 : ∀ (T : (Opens X)ᵒᵖ), ∀ r ∈ 𝔞, algebraMap R (𝒪.obj T) r = 0)
    (h𝒪 : Presheaf.IsSheaf (Opens.grothendieckTopology X) (addPresheaf 𝒪))
    (hE : Enough (acyclicOpens.{w} ⟨addPresheaf 𝒪, h𝒪⟩))
    {𝒢 : FibredGroupoid.{w₁, w₂} (Opens X)}
    (h𝒢 : FibredGroupoid.IsGerbe.{u} 𝒢 (Opens.grothendieckTopology X))
    (G : TwistedObject 𝒢 𝔞 𝒪 (acyclicOpens.{w} ⟨addPresheaf 𝒪, h𝒪⟩)) (U : Opens X) :
    (Vanishes ⟨addPresheaf 𝒪, h𝒪⟩ 2 U → Nonempty (𝒢.Obj U)) ∧
      (Vanishes ⟨addPresheaf 𝒪, h𝒪⟩ 1 U → ∀ x y : 𝒢.Obj U, Nonempty (𝒢.Hom (𝟙 U) x y)) := by
  haveI : ∀ n, Module.Finite (R ⧸ 𝔞) (grPiece 𝔞 (n + 1)) := fun n =>
    haveI : Module.Finite R (𝔞 ^ (n + 1) : Ideal R) :=
      Module.Finite.iff_fg.2 (Submodule.FG.pow hfg (n + 1))
    Module.Finite.of_restrictScalars_finite R _ _
  haveI : ∀ n, Module.Projective (R ⧸ 𝔞) (grPiece 𝔞 (n + 1)) := fun n =>
    haveI := @Module.Free.of_divisionRing (R ⧸ 𝔞) (grPiece 𝔞 (n + 1))
      (Ideal.Quotient.field 𝔞).toDivisionRing _ _
    Module.Projective.of_free
  exact yekutieli_theorem_7_2 h0 h𝒪 hE h𝒢 G U

/-- The deformations of two isomorphic objects of the gauge gerbe are gauge equivalent: isomorphic
over every open set, compatibly with the restrictions and the reductions. -/
theorem TwistedObject.exists_gauge_equivalence {𝔞 : Ideal R} {𝒪 : (Opens X)ᵒᵖ ⥤ CommAlgCat.{u} R}
    {B : Set (Opens X)} {𝒢 : FibredGroupoid.{w₁, w₂} (Opens X)} (G : TwistedObject 𝒢 𝔞 𝒪 B)
    {U : Opens X} {x y : 𝒢.Obj U} (h : Nonempty (𝒢.Hom (𝟙 U) x y)) :
    ∃ φ : ∀ (T : Opens X) (i : T ≤ U), (G.rep y).Sec T i ≃ₐ[R] (G.rep x).Sec T i,
      (∀ T i a, (G.rep x).red T i (φ T i a) = (G.rep y).red T i a) ∧
      ∀ {T T' : Opens X} (i : T ≤ U) (j : T' ≤ T) a,
        (G.rep x).rs i j (φ T i a) = φ T' (j.trans i) ((G.rep y).rs i j a) := by
  obtain ⟨m⟩ := h
  exact ⟨fun T i => G.tr m T i, fun T i a => G.red_tr m T i a, fun i j a => G.rs_tr m i j a⟩

end MathlibExt.FibredGerbe
