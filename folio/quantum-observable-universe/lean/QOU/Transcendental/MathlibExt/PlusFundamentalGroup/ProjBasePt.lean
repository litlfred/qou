import QOU.Transcendental.MathlibExt.PlusFundamentalGroup.MapEdgePath

/-!
# PlusFundamentalGroup: `proj_basePt`

* `deckAction`: the action of `Q` on the covering.
* `basePt`: the base point of the covering.
* `proj_basePt`

Archimedean step: T3 `proj_basePt`
-/

open CategoryTheory Opposite Simplicial SSet Topology

universe u

namespace TopCat.coneCover

variable {A P Q : Type u} [Group A] [Group P] [Group Q] {π : P →* Q}
  (a : A →* P) (h : ∀ x, π (a x) = 1)

/-- The action of `Q` on the covering. -/
@[reducible] noncomputable def deckAction : MulAction Q (coneCover a h) where
  smul s := act (deck a h s)
  one_smul x := by
    change act (deck a h 1) x = x
    rw [map_one]; rfl
  mul_smul s t x := by
    change act (deck a h (s * t)) x = _
    rw [map_mul]; rfl

/-- The base point of the covering. -/
noncomputable def basePt : coneCover a h :=
  (toTop.map (nerveCover.ofKer π) ≫ incl a h) (classifyingSpace.pt π.ker)

theorem proj_basePt : proj a h (basePt a h) = mappingCone.incl (classifyingSpace.map a)
    (classifyingSpace.pt P) := by
  have e₁ : incl a h ≫ proj a h =
      toTop.map (nerveCover.proj π) ≫ mappingCone.incl (classifyingSpace.map a) :=
    doubleCylinder.incl_map ..
  have e₂ : toTop.map (nerveCover.ofKer π) ≫ toTop.map (nerveCover.proj π) =
      classifyingSpace.map π.ker.subtype := (toTop.map_comp _ _).symm
  have e₃ : (toTop.map (nerveCover.ofKer π) ≫ incl a h) ≫ proj a h =
      classifyingSpace.map π.ker.subtype ≫ mappingCone.incl (classifyingSpace.map a) := by
    rw [Category.assoc, e₁]
    exact (Category.assoc _ _ _).symm.trans (congrArg (· ≫ mappingCone.incl (classifyingSpace.map a)) e₂)
  exact (ConcreteCategory.congr_hom e₃ (classifyingSpace.pt π.ker)).trans
    (congrArg (mappingCone.incl (classifyingSpace.map a)) (classifyingSpace.map_pt _))

end TopCat.coneCover
