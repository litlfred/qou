import MathlibExt.ConnectedGroupoidGerbe
import MathlibExt.FibreIsomFunctor

/-!
# Two fibre functors, and the gerbe they form

`two_fibre_functors` collects the results on two symmetric fibre functors `T`, `T'` on a rigid abelian
`R`-linear category: the algebra of isomorphisms and its universal property, its faithful flatness, and,
over an algebraically closed field, the isomorphism `T' ≅ T` of monoidal functors.

`fibreFunctors_isEquivalence`: over an algebraically closed field the fibre functors on a rigid abelian
symmetric category, with monoidal natural transformations, form a trivial gerbe under the automorphism
group of any one of them.
-/

set_option autoImplicit false

namespace MathlibExt.FibreIsom

open CategoryTheory MonoidalCategory Limits FibreCoend ConnectedGroupoidGerbe

universe t w v u

variable (R : Type w) [CommRing R] (C : Type u) [Category.{v} C] [MonoidalCategory C] [Abelian C]
  [Linear R C] [BraidedCategory C]

/-- The symmetric fibre functors among the monoidal functors from `C` to `R`-modules. -/
structure IsFibreFunctor (T : LaxMonoidalFunctor C (ModuleCat.{w} R)) : Prop where
  ε_iso : IsIso (Functor.LaxMonoidal.ε T.toFunctor)
  μ_iso : ∀ X Y, IsIso (Functor.LaxMonoidal.μ T.toFunctor X Y)
  braided : ∀ X Y : C, Functor.LaxMonoidal.μ T.toFunctor X Y ≫ T.toFunctor.map (β_ X Y).hom =
    (β_ (T.toFunctor.obj X) (T.toFunctor.obj Y)).hom ≫ Functor.LaxMonoidal.μ T.toFunctor Y X
  finite : ∀ X, Module.Finite R (T.toFunctor.obj X)
  projective : ∀ X, Module.Projective R (T.toFunctor.obj X)
  additive : T.toFunctor.Additive
  linear : T.toFunctor.Linear R
  limits : PreservesFiniteLimits T.toFunctor
  colimits : PreservesFiniteColimits T.toFunctor
  faithful : T.toFunctor.Faithful

/-- The property of being a symmetric fibre functor. -/
def fibreFunctors : ObjectProperty (LaxMonoidalFunctor C (ModuleCat.{w} R)) := IsFibreFunctor R C

variable {R C}

/-- The braided structure of a symmetric fibre functor. -/
noncomputable def IsFibreFunctor.toBraided {T : LaxMonoidalFunctor C (ModuleCat.{w} R)}
    (h : IsFibreFunctor R C T) : T.toFunctor.Braided :=
  haveI := h.ε_iso
  haveI := h.μ_iso
  { Functor.Monoidal.ofLaxMonoidal T.toFunctor with braided := h.braided }

/-- Over an algebraically closed field, any two symmetric fibre functors are isomorphic. -/
theorem nonempty_iso_fibreFunctors [RightRigidCategory C] (hR : IsField R) (hr : HasRoots R)
    (τ τ' : (fibreFunctors R C).FullSubcategory) : Nonempty (τ ≅ τ') := by
  obtain ⟨T, h⟩ := τ
  obtain ⟨T', h'⟩ := τ'
  letI := h.toBraided
  letI := h'.toBraided
  haveI := h.finite
  haveI := h.projective
  haveI := h.additive
  haveI := h.linear
  haveI := h.limits
  haveI := h.colimits
  haveI := h.faithful
  haveI := h'.finite
  haveI := h'.projective
  haveI := h'.additive
  haveI := h'.linear
  haveI := h'.limits
  haveI := h'.colimits
  haveI := h'.faithful
  obtain ⟨α, hα⟩ := nonempty_monoidalIso T'.toFunctor T.toFunctor hR hr
  haveI : NatTrans.IsMonoidal α.hom := ⟨hα.unit, hα.tensor⟩
  exact ⟨ObjectProperty.isoMk _ (LaxMonoidalFunctor.isoMk α)⟩

/-- **The gerbe of fibre functors is trivial over an algebraically closed field.** -/
theorem fibreFunctors_isEquivalence [RightRigidCategory C] (hR : IsField R) (hr : HasRoots R)
    (τ : (fibreFunctors R C).FullSubcategory) : (gerbeFunctor τ).IsEquivalence :=
  (fibreFunctors_gerbe_iff _ τ).2 (nonempty_iso_fibreFunctors hR hr τ)

section summary

variable [RightRigidCategory C] (T T' : C ⥤ ModuleCat.{w} R) [T.Braided] [T'.Braided]
  [∀ X, Module.Finite R (T.obj X)] [∀ X, Module.Projective R (T.obj X)]
  [∀ X, Module.Finite R (T'.obj X)] [∀ X, Module.Projective R (T'.obj X)]
  [T.Additive] [T.Linear R] [PreservesFiniteLimits T] [PreservesFiniteColimits T] [T.Faithful]
  [T'.Additive] [T'.Linear R] [PreservesFiniteLimits T'] [PreservesFiniteColimits T'] [T'.Faithful]

/-- **Two fibre functors.** Let `I = ∫^X (T X)^* ⊗ T' X`.

1. `I` is a commutative `R`-algebra, faithfully flat over `R`.
2. For every `R`-algebra `B`, algebra maps `I → B` correspond to monoidal isomorphisms
   `T' ⊗ B ≅ T ⊗ B`.
3. If `R` is an algebraically closed field, `T'` and `T` are isomorphic as monoidal functors. -/
theorem two_fibre_functors :
    ((∀ a b : Iso (ofFunctor T) (ofFunctor T'), a * b = b * a) ∧
      Module.FaithfullyFlat R (Iso (ofFunctor T) (ofFunctor T'))) ∧
    (∀ (B : Type t) [Ring B] [Algebra R B],
      (∀ f : Iso (ofFunctor T) (ofFunctor T') →ₐ[R] B, ∃ c : IsoOver (ofFunctor T) (ofFunctor T') B,
        ∀ X, c.θ X = theta f.toLinearMap X) ∧
      ∀ c : IsoOver (ofFunctor T) (ofFunctor T') B,
        ∃! f : Iso (ofFunctor T) (ofFunctor T') →ₐ[R] B, ∀ X, c.θ X = theta f.toLinearMap X) ∧
    (IsField R → HasRoots R → ∃ α : T' ≅ T, NatTrans.IsMonoidal α.hom) :=
  ⟨⟨mul_comm' (ofFunctor_isSymm T) (ofFunctor_isSymm T'),
      faithfullyFlat (ofFunctor_isExact T) (ofFunctor_isExact T')
        fun _ _ h => T'.map_injective (ModuleCat.hom_ext (LinearMap.ext h))⟩,
    fun _ _ _ => ⟨fun f => ⟨ofAlgHom f, fun _ => rfl⟩, existsUnique_algHom⟩,
    nonempty_monoidalIso T T'⟩

end summary

end MathlibExt.FibreIsom
