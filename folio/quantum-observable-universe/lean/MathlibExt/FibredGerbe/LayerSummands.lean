import MathlibExt.FibredGerbe.TotalTrivialization

/-!
# When the layers of a deformation are direct summands of finite powers of the structure sheaf

`R` is a commutative ring with an ideal `𝔞`, and `𝒪` is a presheaf of commutative `R/𝔞`-algebras.
The layers of a deformation of `𝒪` are the presheaves `(𝔞ⁿ⁺¹/𝔞ⁿ⁺²) ⊗ 𝒪`. The cohomology of `𝒪`
controls that of the layers as soon as every layer is a direct summand of a finite power of `𝒪`
(`LayersAreSummands`). This holds

* if every `𝔞ⁿ⁺¹/𝔞ⁿ⁺²` is a finitely generated projective `R/𝔞`-module
  (`layersAreSummands_of_projective`);
* in particular, if `𝔞` is a finitely generated maximal ideal (`layersAreSummands_of_isMaximal`).
-/

set_option autoImplicit false

universe u

namespace MathlibExt.FibredGerbe

open CategoryTheory Opposite TopologicalSpace MathlibExt.AdicDeformation

variable {X : Type u} [TopologicalSpace X] {R : Type u} [CommRing R]

/-- Every layer `(𝔞ⁿ⁺¹/𝔞ⁿ⁺²) ⊗ 𝒪` is a direct summand of a finite power of `𝒪`. -/
def LayersAreSummands (𝔞 : Ideal R) (𝒪 : (Opens X)ᵒᵖ ⥤ CommAlgCat.{u} R) : Prop :=
  ∀ n : ℕ, ∃ (κ : Type u) (_ : Fintype κ) (i : κ → (layerPresheaf 𝔞 𝒪 n ⟶ addPresheaf 𝒪))
    (r : κ → (addPresheaf 𝒪 ⟶ layerPresheaf 𝔞 𝒪 n)),
    ∀ (T : (Opens X)ᵒᵖ) (s : (layerPresheaf 𝔞 𝒪 n).obj T),
      ∑ a, ((r a).app T).hom (((i a).app T).hom s) = s

variable {𝔞 : Ideal R} {𝒪 : (Opens X)ᵒᵖ ⥤ CommAlgCat.{u} R}
  (h0 : ∀ (T : (Opens X)ᵒᵖ), ∀ r ∈ 𝔞, algebraMap R (𝒪.obj T) r = 0)

include h0

theorem layersAreSummands_of_projective [∀ n, Module.Finite (R ⧸ 𝔞) (grPiece 𝔞 (n + 1))]
    [∀ n, Module.Projective (R ⧸ 𝔞) (grPiece 𝔞 (n + 1))] : LayersAreSummands 𝔞 𝒪 :=
  fun n => exists_summand h0 n

theorem layersAreSummands_of_isMaximal [𝔞.IsMaximal] (hfg : 𝔞.FG) : LayersAreSummands 𝔞 𝒪 := by
  haveI : ∀ n, Module.Finite (R ⧸ 𝔞) (grPiece 𝔞 (n + 1)) := fun n =>
    haveI : Module.Finite R (𝔞 ^ (n + 1) : Ideal R) :=
      Module.Finite.iff_fg.2 (Submodule.FG.pow hfg (n + 1))
    Module.Finite.of_restrictScalars_finite R _ _
  haveI : ∀ n, Module.Projective (R ⧸ 𝔞) (grPiece 𝔞 (n + 1)) := fun n =>
    haveI := @Module.Free.of_divisionRing (R ⧸ 𝔞) (grPiece 𝔞 (n + 1))
      (Ideal.Quotient.field 𝔞).toDivisionRing _ _
    Module.Projective.of_free
  exact layersAreSummands_of_projective h0

end MathlibExt.FibredGerbe
