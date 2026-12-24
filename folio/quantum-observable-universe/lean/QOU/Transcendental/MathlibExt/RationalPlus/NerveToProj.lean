import QOU.Transcendental.MathlibExt.RationalPlus.HmapNerveToBijective

/-!
# RationalPlus: `nerveTo_proj`

* `nerveTo_proj`: the projection of the covering is given by the inclusion of the kernel.

Archimedean step: T3 `nerveTo_proj`
-/

open CategoryTheory Opposite Simplicial TensorProduct SSet groupHomology

universe u

namespace TopCat.coneCover

variable (k : Type u) [CommRing k] {A P Q : Type u} [Group A] [Group P] [Group Q] {π : P →* Q}
  (a : A →* P) (h : ∀ x, π (a x) = 1)

/-- The projection of the covering is given by the inclusion of the kernel. -/
theorem nerveTo_proj : nerveTo a h ≫ toSSet.map (proj a h) = nmap π.ker.subtype ≫
    sSetTopAdj.unit.app _ ≫ toSSet.map (mappingCone.incl (classifyingSpace.map a)) := by
  have e₁ : incl a h ≫ proj a h =
      toTop.map (nerveCover.proj π) ≫ mappingCone.incl (classifyingSpace.map a) :=
    doubleCylinder.incl_map ..
  have e₂ : toTop.map (nerveCover.ofKer π) ≫ toTop.map (nerveCover.proj π) =
      toTop.map (nmap π.ker.subtype) := (toTop.map_comp _ _).symm
  have e₃ := sSetTopAdj.unit.naturality (nmap π.ker.subtype)
  rw [nerveTo]
  simp only [Category.assoc, ← Functor.map_comp]
  rw [e₁, reassoc_of% e₂, Functor.map_comp, ← Category.assoc, ← Category.assoc]
  exact congrArg (· ≫ toSSet.map (mappingCone.incl (classifyingSpace.map a))) e₃.symm

end TopCat.coneCover
