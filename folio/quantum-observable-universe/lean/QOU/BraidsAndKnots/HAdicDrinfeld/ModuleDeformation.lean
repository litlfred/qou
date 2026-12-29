import QOU.BraidsAndKnots.AssociatorLaws.Formal
import QOU.BraidsAndKnots.AssociatorLaws.Scale
import QOU.BraidsAndKnots.HAdicDrinfeld.ModuleMonoidal
import QOU.BraidsAndKnots.HAdicDrinfeld.ModuleTwist

/-!
# The h-adic Drinfeld category is a deformation of a symmetric category

Bean `qou-tnz5`. `ModuleMonoidal.lean`, `ModuleHexagon.lean` and `ModuleTwist.lean` build the h-adic
Drinfeld category of a `CasimirData` by hand: associativity `a ∘ ρ(Φ(c t₁₂, c t₂₃))`, braiding
`σ ∘ ρ(E(c t))`, twist `ρ(E(c C))`. This file shows that it is a special case of the general
deformation theorem of `AssociatorLaws/Hexagon.lean`.

* `Plain D U` (`ModuleHexagon.lean`): the category `Rep D` with the tensor product through `Δ` and the
  associativity, unit
  and flip of `k`-modules. It is a `k`-linear symmetric monoidal category.
* `infBraiding`: the action of the invariant tensor `t` is an infinitesimal braiding of `Plain D U`.
* `deformation`: for a scale `c` with `c ^ N = 0` and a formal associator modulo words of length
  `N`, the multiples of `c` are an admissible family for `c t`.
* `associator_eq`, `monoidal_eq`, `braiding_eq`: the deformed associativity, the deformed monoidal
  category and the deformed braiding are those of the h-adic Drinfeld category.
* `infTwist`, `twist_eq`: the Casimir element gives an infinitesimal twist, and the deformed twist
  is that of the h-adic Drinfeld category.

Base ring (§7c): an arbitrary commutative `ℚ`-algebra `k`. Sorry-free.

-- Ref: [drinfeld1990] Leningrad Math. J. 1 (1990) 1419–1457, §2
-- Ref: [kassel1995] Quantum Groups, Ch. XX
-/

namespace QOU.BraidsAndKnots.HAdicDrinfeld

open CategoryTheory MonoidalCategory
open QOU.HeckeTemperleyLieb.QuasiYangBaxterFromHexagon
open QOU.BraidsAndKnots.RationalAssociator
open QOU.KZ.AssociatorLaws (InfBraiding AdmFamily CatAssociator)

universe u w v

variable {k : Type u} {A : Type w} [CommRing k] [Ring A] [Algebra k A]

namespace Rep

variable [Algebra ℚ k] [Algebra ℚ A] [IsScalarTower ℚ k A] {D : CasimirData k A}

/-- **The infinitesimal braiding of `Rep D`**: the action of the invariant tensor `t`. -/
noncomputable def infBraiding (U : CounitData D) : InfBraiding (Plain D U) where
  t X Y := End.of (casimirHom X Y)
  natural f g := hom_ext (map_comm_pairAction f g D.t).symm
  symm X Y := ((QOU.KZ.AssociatorLaws.conj_eq_iff _ _ _).2 (Plain.casimir_symm U X Y).symm).symm
  tensor_left X Y Z := by
    have h23 := Plain.t23_f U 1 X Y Z
    rw [one_smul, one_smul] at h23
    exact End.ext (hom_ext ((Plain.casimir_split U X Y Z).trans
      (congrArg₂ (· + ·) (Plain.t13_f U X Y Z) h23).symm))

variable (P : BraidData D)

/-- The multiples of the scale `c` are an admissible family for `c t`. The half-twist is
`A ↦ E(−A)`, so that the deformed braiding contains `E(c t)`. -/
noncomputable def deformation :
    AdmFamily (CatAssociator.rev (CatAssociator.formal P.hE P.assoc (.ofIdeal
      (QOU.KZ.AssociatorLaws.NilIdeal.ofNilpotent (Plain D P.U) P.c ⟨P.N, P.hc⟩)
      (QOU.KZ.AssociatorLaws.NilIdeal.ofNilpotent_words P.hc))))
      ((infBraiding P.U).scale P.c) :=
  (AdmFamily.formalScale P.hE P.assoc (infBraiding P.U) P.c P.hc).rev

/-- **The associativity of the h-adic Drinfeld category is the deformed associativity.** -/
theorem associator_eq (X Y Z : Plain D P.U) :
    (deformation P).assoc X Y Z = associator P.c P.hc P.U P.assoc.inv X Y Z :=
  Iso.ext (associator_of_plain P X Y Z _ _ (Plain.t12_f P.U P.c X Y Z) (Plain.t23_f P.U P.c X Y Z))

/-- **The braiding of the h-adic Drinfeld category is the deformed braiding.** -/
theorem braiding_eq (X Y : Plain D P.U) :
    AdmFamily.braid (deformation P) X Y = braiding P.hc P.hE X Y :=
  Iso.ext (braiding_of_plain P X Y _ (congrArg End.asHom (neg_neg _)))

/-- **The h-adic Drinfeld category is the deformation** of the symmetric category `Plain D P.U`:
the two monoidal structures are equal. -/
theorem monoidal_eq : monoidal P.toAssocData =
    (inferInstance : MonoidalCategory (QOU.KZ.AssociatorLaws.Deformed (deformation P))) := by
  have h : (monoidal P.toAssocData).toMonoidalCategoryStruct =
      (inferInstance : MonoidalCategory
        (QOU.KZ.AssociatorLaws.Deformed (deformation P))).toMonoidalCategoryStruct := by
    change monoidalStruct P.toAssocData = _
    unfold monoidalStruct
    congr 1
    funext X Y Z
    exact (associator_eq P X Y Z).symm
  exact QOU.KZ.AssociatorLaws.monoidalCategory_eq h

/-- **The Casimir element is an infinitesimal twist** of `t`. -/
noncomputable def infTwist {U : CounitData D} (T : TwistData D U) :
    QOU.KZ.AssociatorLaws.InfTwist (infBraiding U) where
  c X := End.of (centralHom T X)
  natural f := hom_ext (f.comm T.C)
  tensor X Y := End.ext (centralHom_tensor T X Y)

/-- **The twist of the h-adic Drinfeld category is the deformed twist.** -/
theorem twist_eq (M : ℕ) (hEM : P.E = expHalfTrunc M) (T : TwistData D P.U) (X : Plain D P.U) :
    (QOU.KZ.AssociatorLaws.twist ((infTwist T).scale P.c)
      (fun Y => (deformation P).dom ⟨centralHom T Y, rfl⟩) X).hom = twistHom P M T X :=
  twist_of_plain M hEM T X _ (neg_neg (((infTwist T).scale P.c).c X))

end Rep

end QOU.BraidsAndKnots.HAdicDrinfeld
