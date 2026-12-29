import QOU.BraidsAndKnots.AssociatorLaws.Duals
import QOU.Transcendental.BraidsAndKnots.AssociatorLaws.FiniteCategory

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Drinfeld's category at finite order is rigid

Bean `qou-tnz5`. Let `C` be a rigid `ℂ`-linear symmetric monoidal category with finite-dimensional
spaces of morphisms. The deformation of `C` by an associator on
finite-dimensional algebras, for an infinitesimal braiding in a nilpotent tensor ideal, is again
rigid (`finiteRigid`); `kzRigid` is the case of the Knizhnik–Zamolodchikov associator and `ħt`.

The endomorphisms of `X` in the ideal form an ideal of the finite-dimensional algebra `End X`. The
quotient map kills the arguments of `Φ`, so by naturality it carries `Φ` to `1`. Hence `Φ` is the
identity up to the ideal, which is the hypothesis of `Duals.lean`.

Archimedean step: T2 kzRigid

-- Ref: [drinfeld1990] Leningrad Math. J. 1 (1990) 1419–1457, §§1–2
-/

universe v u w

namespace QOU.KZ.AssociatorLaws

open CategoryTheory MonoidalCategory Limits QOU.KZ.FuchsianFormal

variable (C : Type u) [Category.{v} C] [Preadditive C] [Linear ℂ C] [MonoidalCategory C]
  [MonoidalPreadditive C] [MonoidalLinear ℂ C]
  [∀ X Y : C, Module.Finite ℂ (X ⟶ Y)] [SymmetricCategory C] [RigidCategory C]

/-- The deformation of a rigid category by an associator on finite-dimensional algebras is rigid. -/
noncomputable def finiteRigid (Ψ : Associator finiteClass.{v}) (I : InfBraiding C) (N : NilIdeal C)
    (ht : ∀ X Y : C, (I.t X Y).asHom ∈ N.J (X ⊗ Y) (X ⊗ Y)) :
    RigidCategory (Deformed (finiteFamily C Ψ I N ht)) :=
  rigid _ (N := N) (by
    intro X A B hA hB
    haveI := N.ideal_isTwoSided X
    let Q : FiniteAlg.{v} := ⟨End X ⧸ N.ideal X⟩
    have h0 : Ψ.Adm (X := Q) 0 := Ψ.adm_of_nonResonant (nonResonant_of_isNilpotent (fun k hk => by
      have := (IsUnit.mk0 (k : ℂ) (Nat.cast_ne_zero.2 hk.ne')).map (algebraMap ℂ Q.carrier)
      rwa [map_natCast] at this) IsNilpotent.zero)
    have h := Ψ.map_Φ_eq_one (X := endAlg C X) (Y := Q) (Ideal.Quotient.mk (N.ideal X))
      (fun _ => rfl) A B ((finiteFamily C Ψ I N ht).adm hA) ((finiteFamily C Ψ I N ht).adm hB) h0
      (Ideal.Quotient.eq_zero_iff_mem.2 hA) (Ideal.Quotient.eq_zero_iff_mem.2 hB)
    exact Ideal.Quotient.eq.1 (h.trans (map_one (Ideal.Quotient.mk (N.ideal X))).symm))

/-- **Drinfeld's braided monoidal category at finite order is rigid.** -/
noncomputable def kzRigid {R : Type w} [CommRing R] [Linear R C] [MonoidalLinear R C]
    (I : InfBraiding C) (h : R) (hh : IsNilpotent h) :
    RigidCategory (Deformed (kzFamily C I h hh)) :=
  finiteRigid C kzFinite _ _ _

end QOU.KZ.AssociatorLaws
