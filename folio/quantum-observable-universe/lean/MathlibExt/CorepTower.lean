import MathlibExt.CorepSector

/-!
# Sectors of a product of Hopf algebras, one factor at a time

`H` is a bialgebra over a commutative ring `K`. `Generators K H` is a condition on a homomorphism `f : H → H''` of
bialgebras and a class `S` of comodules of `H''`; the reading is: the images under `f` of the chosen generators of `H` lie in the
sector of `S`.

`Spanned P` says that `H` has a normalised integral and a family of corepresentations whose entries span `H`, whose
endomorphisms split, and whose images are in the sector whenever those of the generators are.

* `Spanned.tensor`: the induction step. If `P` is spanned for `H` and `P'` for `H'`, then `P.tensor P'` is
  spanned for `H ⊗ H'`.
* `spanned_base`, `spanned_line`: the base ring with no generator, and a group algebra with the charges.
* `Spanned.generated`: over a field, if the generators are in the sector of `S`, so is every
  finite-dimensional comodule.
* `Spanned.exists_eq_smul_id`: over a field, every endomorphism of a simple object is a scalar.
-/

set_option autoImplicit false

open TensorProduct Coalgebra CategoryTheory MonoidalCategory
open DualQuasiBialgebra MathlibExt.ForceOfAStrand

universe u

namespace MathlibExt.HopfIntegral

/-- A condition on the images of the generators of `H` in the comodules of another bialgebra. -/
abbrev Generators (K H : Type u) [CommRing K] [Ring H] [Bialgebra K H] : Type (u + 1) :=
  ∀ (H'' : Type u) [Ring H''] [Bialgebra K H''], (H →ₐc[K] H'') → (Comod (ofBialgebra K H'') → Prop) → Prop

section Ring

variable {K H H' : Type u} [CommRing K] [Ring H] [Bialgebra K H] [Ring H'] [Bialgebra K H']

/-- The generators of both factors. -/
def Generators.tensor (P : Generators K H) (P' : Generators K H') : Generators K (H ⊗[K] H') :=
  fun H'' _ _ f S => P H'' (f.comp (inLeft K H H')) S ∧ P' H'' (f.comp (inRight K H H')) S

/-- `H` has a normalised integral and a spanning family with split endomorphisms in the sector of the generators. -/
structure Spanned (P : Generators K H) : Prop where
  exists_integral : ∃ h : H →ₗ[K] K, IsIntegral h
  exists_family : ∃ (Λ : Type u) (ι : Λ → Type) (_ : ∀ a, Fintype (ι a)) (_ : ∀ a, DecidableEq (ι a)) (T : ∀ a, Corep K H (ι a)),
    Submodule.span K {x | ∃ a i j, x = (T a).t i j} = ⊤ ∧ (∀ a, Splits (T a)) ∧
      ∀ (H'' : Type u) [Ring H''] [Bialgebra K H''] (f : H →ₐc[K] H'') (S : Comod (ofBialgebra K H'') → Prop),
        P H'' f S → ∀ a, Generated S ((T a).map f).obj

/-- A stronger condition on the generators keeps the property. -/
theorem Spanned.mono {P Q : Generators K H} (hP : Spanned P)
    (h : ∀ (H'' : Type u) [Ring H''] [Bialgebra K H''] (f : H →ₐc[K] H'') (S : Comod (ofBialgebra K H'') → Prop), Q H'' f S → P H'' f S) :
    Spanned Q := by
  obtain ⟨Λ, ι, i1, i2, T, h1, h2, h3⟩ := hP.exists_family
  exact ⟨hP.exists_integral, Λ, ι, i1, i2, T, h1, h2, fun H'' _ _ f S hS => h3 H'' f S (h H'' f S hS)⟩

/-- **The induction step**: the property passes to the product of two Hopf algebras. -/
theorem Spanned.tensor (hK : IsField K) {P : Generators K H} {P' : Generators K H'} (hP : Spanned P) (hP' : Spanned P') :
    Spanned (P.tensor P') := by
  obtain ⟨h, hh⟩ := hP.exists_integral
  obtain ⟨h', hh'⟩ := hP'.exists_integral
  obtain ⟨Λ, ι, _, _, T, h1, h2, h3⟩ := hP.exists_family
  obtain ⟨Λ', κ, _, _, T', h1', h2', h3'⟩ := hP'.exists_family
  refine ⟨⟨_, hh.prod hh'⟩, Λ × Λ', fun a => ι a.1 × κ a.2, fun _ => inferInstance, fun _ => inferInstance,
    fun a => (T a.1).tmul (T' a.2), span_tmul T T' h1 h1', fun a => .tmul hK (h2 _) (h2' _), fun H'' _ _ f S hS a => ?_⟩
  refine generated_of_iso (.tensor (h3 H'' _ S hS.1 a.1) (h3' H'' _ S hS.2 a.2))
    (Corep.mulIso _ _ ≪≫ Corep.isoOfEntries _ _ (Equiv.refl _) fun i j => ?_).symm
  change f ((T a.1).t i.1 j.1 ⊗ₜ[K] (T' a.2).t i.2 j.2) = f ((T a.1).t i.1 j.1 ⊗ₜ[K] (1 : H')) * f ((1 : H) ⊗ₜ[K] (T' a.2).t i.2 j.2)
  rw [← map_mul, Algebra.TensorProduct.tmul_mul_tmul, _root_.mul_one, _root_.one_mul]

end Ring

section Examples

variable (K : Type u) [CommRing K]

/-- The one-dimensional corepresentation of the base ring. -/
noncomputable def oneCorep : Corep K K Unit where
  t _ _ := 1
  comul_t _ _ := by simp
  counit_t _ _ := by simp

theorem splits_unit {H : Type*} [AddCommGroup H] [Module K H] [Coalgebra K H] (T : Corep K H Unit) : Splits T := by
  refine ⟨1, fun _ => .id, fun _ v => by simp, by simp, fun _ X _ => ⟨X (Pi.single () 1) (), ?_⟩⟩
  refine (Pi.basisFun K Unit).ext fun _ => ?_
  funext x
  simp

/-- The base ring, with no generator. -/
theorem spanned_base : Spanned (K := K) (H := K) fun _ _ _ _ _ => True where
  exists_integral := ⟨.id, { one := rfl, left := fun a => by simp, right := fun a => by simp }⟩
  exists_family := ⟨PUnit, fun _ => Unit, fun _ => inferInstance, fun _ => inferInstance, fun _ => oneCorep K,
    top_le_iff.1 fun x _ => by
      have h : x = x • (1 : K) := by simp
      rw [h]
      exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨⟨⟩, (), (), rfl⟩),
    fun _ => splits_unit K _, fun _ _ _ f _ _ _ => generated_of_iso .vacuum (Corep.oneIso _ fun _ _ => map_one f).symm⟩

/-- **A group algebra**, with the charges. -/
theorem spanned_line (G : Type u) [Group G] : Spanned (K := K) (H := MonoidAlgebra K G)
    fun _ _ _ f S => ∀ g : G, Generated S ((Corep.groupLike K g).map f).obj where
  exists_integral := ⟨_, isIntegral_monoidAlgebra (R := K) G⟩
  exists_family := ⟨G, fun _ => Unit, fun _ => inferInstance, fun _ => inferInstance, fun g => Corep.groupLike K g,
    span_groupLike G, fun g => splits_groupLike K g, fun _ _ _ _ _ hS g => hS g⟩

end Examples

section IsField

variable {K H : Type u} [CommRing K] [Ring H] [HopfAlgebra K H] {P : Generators K H}

/-- **Every finite-dimensional comodule is in the sector of the generators.** -/
theorem Spanned.generated (hK : IsField K) (hP : Spanned P) {S : Comod (ofBialgebra K H) → Prop} (hS : P H (BialgHom.id K H) S)
    (X : Comod (ofBialgebra K H)) [Module.Finite K X.carrier] : Generated S X := by
  obtain ⟨h, hh⟩ := hP.exists_integral
  obtain ⟨Λ, ι, _, _, T, h1, -, h3⟩ := hP.exists_family
  exact generated_of_finite T hK hh h1 (h3 H (BialgHom.id K H) S hS) X

/-- **Every endomorphism of a simple object is a scalar.** -/
theorem Spanned.exists_eq_smul_id (hK : IsField K) (hP : Spanned P) {X : Comod (ofBialgebra K H)} (hX : Simple X) (f : X ⟶ X) :
    ∃ c : K, f = c • 𝟙 X := by
  obtain ⟨h, hh⟩ := hP.exists_integral
  obtain ⟨Λ, ι, _, _, T, h1, h2, -⟩ := hP.exists_family
  exact exists_eq_smul_id_of_simple T hK hh h1 h2 hX f

end IsField

end MathlibExt.HopfIntegral
