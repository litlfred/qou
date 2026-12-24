import QOU.BraidsAndKnots.AssociatorLaws
import QOU.Transcendental.BraidsAndKnots.DrinfeldAssociator
import QOU.Transcendental.BraidsAndKnots.AssociatorLaws.MapEPi

/-!
# Associators on complete normed algebras are an instance of the general laws

Bean `qou-tnz5`. `normedClass` is the class of all complete normed `ℂ`-algebras, with the continuous
algebra maps. `ofNormed` turns an associator of the normed structure
`QOU.KZ.DrinfeldAssociator.Associator` into an associator over that class, with half-twist
`e^{−iπX}` and the same `Φ`, so the general laws lose nothing of the normed ones. `kz` is the
Knizhnik–Zamolodchikov associator.

Archimedean step: T2 ofNormed

-- Ref: [drinfeld1990] Leningrad Math. J. 1 (1990) 1419–1457, §2
-/

universe u

namespace QOU.KZ.AssociatorLaws

/-- A complete normed `ℂ`-algebra. -/
structure NormedAlg where
  /-- The underlying type. -/
  carrier : Type u
  [ring : NormedRing carrier]
  [algebra : NormedAlgebra ℂ carrier]
  [complete : CompleteSpace carrier]

attribute [instance] NormedAlg.ring NormedAlg.algebra NormedAlg.complete

/-- Complete normed `ℂ`-algebras, with the continuous `ℂ`-algebra maps. -/
@[reducible] def normedClass : RingClass.{u, u + 1} where
  Obj := NormedAlg.{u}
  carrier X := X.carrier
  Hom {X Y} f := Continuous f ∧ ∀ r : ℂ, f (algebraMap ℂ X.carrier r) = algebraMap ℂ Y.carrier r

/-- An associator of the normed structure satisfies the general laws. -/
noncomputable def ofNormed (Ψ : DrinfeldAssociator.Associator.{u}) :
    Associator normedClass.{u} where
  e X := KZHexagon.eπ X
  zero := by intro X; simp [KZHexagon.eπ]
  Dom _ := ⊤
  dom_map _ _ _ _ := AddSubgroup.mem_top _
  add _ _ h := KZHexagonCentral.eπ_add h
  commute _ h := KZHexagonCentral.commute_eπ h
  map {X Y} f hf A _ := map_eπ (⟨f, hf.2⟩ : X.carrier →ₐ[ℂ] Y.carrier) hf.1 A
  Adm := Ψ.Adm
  dom_of_adm _ := AddSubgroup.mem_top _
  mem_dom _ := AddSubgroup.mem_top _
  adm_of_nonResonant := Ψ.adm_of_nonResonant
  Φ := Ψ.Φ
  swap_mul := Ψ.swap_mul
  zero_left := Ψ.zero_left
  shift_right := Ψ.shift_right
  commute_Φ := Ψ.commute
  map_Φ {X Y} f hf := Ψ.map (⟨f, hf.2⟩ : X.carrier →ₐ[ℂ] Y.carrier) hf.1
  pentagon := Ψ.pentagon
  hexagon := Ψ.hexagon

/-- **The Knizhnik–Zamolodchikov associator**, over all complete normed `ℂ`-algebras. -/
noncomputable def kz : Associator normedClass.{u} := ofNormed DrinfeldAssociator.kz

end QOU.KZ.AssociatorLaws
