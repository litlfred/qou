import QOU.Transcendental.BraidsAndKnots.AssociatorLaws.NormedClass
import QOU.Transcendental.BraidsAndKnots.AssociatorLaws.FiniteNorm

/-!
# Associators on finite-dimensional `ℂ`-algebras, along every algebra map

Bean `qou-tnz5`. `finiteClass` is the class of all finite-dimensional `ℂ`-algebras with **all**
algebra maps. It is a restriction of `normedClass`, because every linear map out of a finite-dimensional
space is continuous. `kzFinite` is the restricted Knizhnik–Zamolodchikov associator; no norm
appears in its class. `FinitePhi.lean` shows that the norm used does not matter.

Archimedean step: T2 continuous_finite

-- Ref: [drinfeld1990] Leningrad Math. J. 1 (1990) 1419–1457, §2
-/

universe u

namespace QOU.KZ.AssociatorLaws

/-- A finite-dimensional `ℂ`-algebra. -/
structure FiniteAlg where
  /-- The underlying type. -/
  carrier : Type u
  [ring : Ring carrier]
  [algebra : Algebra ℂ carrier]
  [finite : Module.Finite ℂ carrier]

attribute [instance] FiniteAlg.ring FiniteAlg.algebra FiniteAlg.finite

/-- A finite-dimensional algebra with the norm of its regular representation. -/
noncomputable def FiniteAlg.toNormed (X : FiniteAlg.{u}) : NormedAlg.{u} :=
  @NormedAlg.mk X.carrier (finNormedRing X.carrier) (finNormedAlgebra X.carrier)
    (finCompleteSpace X.carrier)

/-- Every algebra map out of a finite-dimensional normed algebra is continuous. -/
theorem continuous_finite {R S : Type u} [NormedRing R] [NormedAlgebra ℂ R] [Module.Finite ℂ R]
    [NormedRing S] [NormedAlgebra ℂ S] (f : R →ₐ[ℂ] S) : Continuous f :=
  LinearMap.continuous_of_finiteDimensional f.toLinearMap

/-- Finite-dimensional `ℂ`-algebras, with all `ℂ`-algebra maps. -/
@[reducible] def finiteClass : RingClass.{u, u + 1} where
  Obj := FiniteAlg.{u}
  carrier X := X.carrier
  Hom {X Y} f := ∀ r : ℂ, f (algebraMap ℂ X.carrier r) = algebraMap ℂ Y.carrier r

/-- An associator on complete normed algebras restricts to finite-dimensional ones. -/
noncomputable def toFinite (Ψ : Associator normedClass.{u}) : Associator finiteClass.{u} :=
  Ψ.comap FiniteAlg.toNormed
    (fun {X Y} f => ∀ r : ℂ, f (algebraMap ℂ X.carrier r) = algebraMap ℂ Y.carrier r)
    (fun {X Y} f hf => ⟨@continuous_finite X.carrier Y.carrier (finNormedRing X.carrier)
      (finNormedAlgebra X.carrier) X.finite (finNormedRing Y.carrier) (finNormedAlgebra Y.carrier)
      (@AlgHom.mk ℂ X.carrier Y.carrier _ _ _ _ _ f hf), hf⟩)

/-- **The Knizhnik–Zamolodchikov associator** on finite-dimensional `ℂ`-algebras. -/
noncomputable def kzFinite : Associator finiteClass.{u} := toFinite kz

end QOU.KZ.AssociatorLaws
