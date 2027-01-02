import QOU.BraidsAndKnots.AssociatorLaws.Nilpotent
import QOU.BraidsAndKnots.AssociatorLaws.BlockEnd
import QOU.Transcendental.BraidsAndKnots.AssociatorLaws.FiniteClass

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The Knizhnik–Zamolodchikov associator deforms symmetric monoidal categories

Bean `qou-tnz5`. Let `C` be a `ℂ`-linear symmetric monoidal category with finite-dimensional spaces
of morphisms and binary biproducts. Every associator on finite-dimensional `ℂ`-algebras gives one on
the endomorphism rings of `C`, natural in the morphisms of `C` (`ofFinite`); `kzCat` is the one of
the Knizhnik–Zamolodchikov equation.

If moreover `C` is linear over a commutative ring `R`, `ħ ∈ R` is nilpotent and `t` is an
infinitesimal braiding, then `kzFamily` supplies the admissible arguments, and
`Deformed (kzFamily C I ħ hħ)` is a braided monoidal category with associativity
`Φ_KZ(ħt₁₂, ħt₂₃)` and braiding `e^{−iπħt}` followed by the symmetry (`Hexagon.lean`). This is
Drinfeld's construction with the formal parameter truncated at a finite order.

Archimedean step: T2 ofFinite

-- Ref: [drinfeld1990] Leningrad Math. J. 1 (1990) 1419–1457, §2
-/

universe v u w

namespace QOU.KZ.AssociatorLaws

open CategoryTheory MonoidalCategory Limits QOU.KZ.FuchsianFormal

variable (C : Type u) [Category.{v} C] [Preadditive C] [Linear ℂ C] [MonoidalCategory C]
  [MonoidalPreadditive C] [MonoidalLinear ℂ C]
  [∀ X Y : C, Module.Finite ℂ (X ⟶ Y)]

instance (X : C) : Module.Finite ℂ (End X) := Module.Finite.equiv (End.linearEquiv (R := ℂ) (X := X)).symm

/-- `End X` as a finite-dimensional algebra. -/
def endAlg (X : C) : FiniteAlg.{v} := ⟨End X⟩

/-- Finiteness of the spaces of morphisms passes to the additive envelope. -/
instance (M N : Mat_ C) : Module.Finite ℂ (M ⟶ N) :=
  inferInstanceAs (Module.Finite ℂ (∀ i j, M.X i ⟶ N.X j))

variable (Ψ : Associator finiteClass.{v})

/-- `End X × End Y` as a finite-dimensional algebra. -/
def pairAlg (X Y : C) : FiniteAlg.{v} := ⟨End X × End Y⟩

/-- An associator on finite-dimensional `ℂ`-algebras gives one on the endomorphism rings of `C`,
natural in the morphisms of `C`. -/
noncomputable def ofFinite : CatAssociator C where
  toAssociatorOn := (Ψ.comap (endAlg C) (fun f => WhiskerMap C f) (by
    intro X Y f hf r
    cases hf with
    | right X Z =>
      refine End.ext ?_
      change (r • 𝟙 X) ▷ Z = r • 𝟙 (X ⊗ Z)
      simp
    | left W X =>
      refine End.ext ?_
      change W ◁ (r • 𝟙 X) = r • 𝟙 (W ⊗ X)
      simp)).toAssociatorOn
  Joint {X Y} A A' := Ψ.Adm (X := pairAlg C X Y) (A, A') ∧
    Ψ.Adm (X := endAlg (Mat_ C) (blockObj X Y)) (blockHom X Y (A, A'))
  e_comp {X Y} f A A' _ _ h := by
    have c := Ψ.commute (X := endAlg (Mat_ C) (blockObj X Y)) (Ψ.mem_dom _)
      ((offDiag_comm f A.asHom A'.asHom).2 h)
    have m := Ψ.map (X := pairAlg C X Y) (Y := endAlg (Mat_ C) (blockObj X Y)) (blockHom X Y)
      (blockHom_scalar X Y) (A, A') (Ψ.mem_dom _)
    have p1 := Ψ.map (X := pairAlg C X Y) (Y := endAlg C X) (RingHom.fst _ _)
      (fun _ => rfl) (A, A') (Ψ.mem_dom _)
    have p2 := Ψ.map (X := pairAlg C X Y) (Y := endAlg C Y) (RingHom.snd _ _)
      (fun _ => rfl) (A, A') (Ψ.mem_dom _)
    have c' := (offDiag_comm f _ _).1 ((congrArg (fun z => Commute (offDiag f) z) m).mpr c)
    exact (congrArg (fun z : End X => z.asHom ≫ f) p1).symm.trans
      (c'.trans (congrArg (fun z : End Y => f ≫ z.asHom) p2))
  Φ_comp {X Y} f A B A' B' hA hB hA' hB' jA jB h h' := by
    have c := Ψ.commute_Φ (X := endAlg (Mat_ C) (blockObj X Y)) jA.2 jB.2
      ((offDiag_comm f A.asHom A'.asHom).2 h)
      ((offDiag_comm f B.asHom B'.asHom).2 h')
    have m := Ψ.map_Φ (X := pairAlg C X Y) (Y := endAlg (Mat_ C) (blockObj X Y)) (blockHom X Y)
      (blockHom_scalar X Y) (A, A') (B, B') jA.1 jB.1 jA.2 jB.2
    have p1 := Ψ.map_Φ (X := pairAlg C X Y) (Y := endAlg C X) (RingHom.fst _ _) (fun _ => rfl)
      (A, A') (B, B') jA.1 jB.1 hA hB
    have p2 := Ψ.map_Φ (X := pairAlg C X Y) (Y := endAlg C Y) (RingHom.snd _ _) (fun _ => rfl)
      (A, A') (B, B') jA.1 jB.1 hA' hB'
    have c' := (offDiag_comm f _ _).1 ((congrArg (fun z => Commute (offDiag f) z) m).mpr c)
    exact (congrArg (fun z : End X => z.asHom ≫ f) p1).symm.trans
      (c'.trans (congrArg (fun z : End Y => f ≫ z.asHom) p2))

/-- **The Knizhnik–Zamolodchikov associator** of a `ℂ`-linear monoidal category with
finite-dimensional spaces of morphisms. -/
noncomputable def kzCat : CatAssociator C := ofFinite C kzFinite

variable [SymmetricCategory C]

/-- If `t` lies in a nilpotent tensor ideal, its endomorphisms are admissible for `ofFinite`. -/
noncomputable def finiteFamily (I : InfBraiding C) (N : NilIdeal C)
    (ht : ∀ X Y : C, (I.t X Y).asHom ∈ N.J (X ⊗ Y) (X ⊗ Y)) : AdmFamily (ofFinite C Ψ) I :=
  have key : ∀ (Z : FiniteAlg.{v}) (a : Z.carrier), IsNilpotent a → Ψ.Adm (X := Z) a :=
    fun Z _ h => Ψ.adm_of_nonResonant (nonResonant_of_isNilpotent (fun k hk => by
      have := (IsUnit.mk0 (k : ℂ) (Nat.cast_ne_zero.2 hk.ne')).map (algebraMap ℂ Z.carrier)
      rwa [map_natCast] at this) h)
  AdmFamily.ofNilIdeal _ I N ht (fun {X} _ h => key (endAlg C X) _ h)
    (fun {X Y} _ _ h h' => ⟨key (pairAlg C X Y) _ (isNilpotent_pair h h'),
      key (endAlg (Mat_ C) (blockObj X Y)) _ ((isNilpotent_pair h h').map (blockHom X Y))⟩)

/-- The admissible family of `ħ t`, for a nilpotent scalar `ħ` and any infinitesimal braiding `t`.
`Deformed (kzFamily C I ħ hħ)` is **Drinfeld's braided monoidal category** at finite order. -/
noncomputable def kzFamily {R : Type w} [CommRing R] [Linear R C] [MonoidalLinear R C]
    (I : InfBraiding C) (h : R) (hh : IsNilpotent h) : AdmFamily (kzCat C) (I.scale h) :=
  finiteFamily C kzFinite _ (NilIdeal.ofNilpotent C h hh) (I.scale_mem h hh)

/-- Drinfeld's braided monoidal category at finite order. -/
noncomputable example {R : Type w} [CommRing R] [Linear R C] [MonoidalLinear R C]
    (I : InfBraiding C) (h : R) (hh : IsNilpotent h) :
    BraidedCategory (Deformed (kzFamily C I h hh)) := inferInstance

end QOU.KZ.AssociatorLaws
