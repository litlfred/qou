import QOU.Transcendental.BringsSurface.CurveTriangulation.ExistsCurvePoint

/-!
# Quotients of a compact space with the same fibres

Archimedean step: T3 `homeo_of_fibres`
-/

set_option autoImplicit false

namespace QOU.Brings.CurveChambers

open Filter Topology Equiv Set ComplexConjugate
open QOU.Brings.QuinticRoots QOU.Brings.TriangleFold QOU.Brings.TriangleSides QOU.Brings.ChamberTable

variable {X : Type*} [TopologicalSpace X] {E : X → Fin 5 → ℂ}

/-- Two continuous surjections from a compact space with the same fibres have homeomorphic images. -/
theorem homeo_of_fibres {Z A B : Type*} [TopologicalSpace Z] [CompactSpace Z] [TopologicalSpace A] [T2Space A]
    [TopologicalSpace B] [T2Space B] {f : Z → A} {g : Z → B} (hf : Continuous f) (hg : Continuous g)
    (hfs : Function.Surjective f) (hgs : Function.Surjective g) (hfg : ∀ x y, f x = f y ↔ g x = g y) :
    Nonempty (A ≃ₜ B) := by
  haveI : CompactSpace A := ⟨by rw [← hfs.range_eq]; exact isCompact_range hf⟩
  have hq : IsQuotientMap f := hf.isClosedMap.isQuotientMap hf hfs
  let e : A → B := fun a => g (Function.surjInv hfs a)
  have he : ∀ z, e (f z) = g z := fun z => (hfg _ _).1 (Function.surjInv_eq hfs (f z))
  have hec : Continuous e := hq.continuous_iff.2 (hg.congr fun z => (he z).symm)
  have hb : Function.Bijective e := by
    refine ⟨fun a b hab => ?_, fun b => ?_⟩
    · obtain ⟨x, rfl⟩ := hfs a
      obtain ⟨y, rfl⟩ := hfs b
      rw [he, he] at hab; exact (hfg _ _).2 hab
    · obtain ⟨z, rfl⟩ := hgs b
      exact ⟨f z, he z⟩
  exact ⟨hec.homeoOfEquivCompactToT2 (f := Equiv.ofBijective e hb)⟩

end QOU.Brings.CurveChambers
