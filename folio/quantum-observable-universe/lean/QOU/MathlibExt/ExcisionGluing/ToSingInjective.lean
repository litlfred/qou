import QOU.Transcendental.MathlibExt.ExcisionGluing.SubMap

/-!
# ExcisionGluing: `toSing_injective`

* `toSing_injective`
-/

open CategoryTheory Opposite Simplicial Limits ChainComplex

universe u

namespace TopCat

variable {k : Type u} [Ring k] {X Y : TopCat.{u}}

theorem toSing_injective {n : ℕ} {f : X ⟶ Y} (hf : Function.Injective f) :
    Function.Injective ((toSSet.map f).app (op ⦋n⦌)) := by
  rintro ⟨a⟩ ⟨b⟩ h
  refine ULift.ext _ _ (ConcreteCategory.hom_ext _ _ fun p => hf ?_)
  exact ConcreteCategory.congr_hom (congrArg ULift.down h) p

end TopCat
