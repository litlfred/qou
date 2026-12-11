/-
F12n-TL (categorical): the uniqueness half of Turaev's universal property, on generators, in
Mathlib's rigid-monoidal API. Lead: *"one bounded attempt using what Mathlib HAS"*.

In ANY monoidal category, for a duality (ExactPairing Y Y'):
* `evaluation_unique`: the cap (evaluation) is determined by the cup (coevaluation);
* `coevaluation_unique`: the cup is determined by the cap.
Proof idea: `tensorLeftHomEquiv` is a bijection whose forward map uses only the coevaluation and
whose inverse uses only the evaluation; the zigzags identify the image of each.
This is the categorical form of `F12nTL.cup_forced` (#10697). For a monoidal functor
F : Rep U_q(sl₂) → D it says that the data (F V₁, F cup) already fix F cap, the uniqueness half
of EO Thm "turaev1" on the generating morphisms.

Not formalised (residual R-TL, sharply): the existence half and the presentation, i.e.
Rep U_q(sl₂) ≃ Karoubi(TL(−[2])) with TL(δ) the free rigid monoidal category on one self-dual
object of loop value δ. Mathlib has `Idempotents.Karoubi` and `FreeMonoidalCategory` but no free
RIGID (pivotal) category and no skein/Temperley–Lieb category; building one with a
loop-value quotient is a library-scale project, not a probe.
-/
import Mathlib.CategoryTheory.Monoidal.Rigid.Basic

namespace F12nTLCat

open CategoryTheory MonoidalCategory

variable {C : Type*} [Category C] [MonoidalCategory C]

/-- The cap of a duality is determined by its cup. -/
theorem evaluation_unique {Y Y' : C} (p₁ p₂ : ExactPairing Y Y')
    (h : @ExactPairing.coevaluation _ _ _ Y Y' p₁ = @ExactPairing.coevaluation _ _ _ Y Y' p₂) :
    @ExactPairing.evaluation _ _ _ Y Y' p₁ = @ExactPairing.evaluation _ _ _ Y Y' p₂ := by
  apply (@tensorLeftHomEquiv C _ _ Y Y Y' (𝟙_ C) p₁).injective
  have h1 := @ExactPairing.evaluation_coevaluation C _ _ Y Y' p₁
  have h2 := @ExactPairing.evaluation_coevaluation C _ _ Y Y' p₂
  show (λ_ _).inv ≫ (@ExactPairing.coevaluation _ _ _ Y Y' p₁) ▷ _ ≫ (α_ _ _ _).hom ≫
      _ ◁ (@ExactPairing.evaluation _ _ _ Y Y' p₁) =
    (λ_ _).inv ≫ (@ExactPairing.coevaluation _ _ _ Y Y' p₁) ▷ _ ≫ (α_ _ _ _).hom ≫
      _ ◁ (@ExactPairing.evaluation _ _ _ Y Y' p₂)
  rw [h1, h, h2]

/-- The cup of a duality is determined by its cap. -/
theorem coevaluation_unique {Y Y' : C} (p₁ p₂ : ExactPairing Y Y')
    (h : @ExactPairing.evaluation _ _ _ Y Y' p₁ = @ExactPairing.evaluation _ _ _ Y Y' p₂) :
    @ExactPairing.coevaluation _ _ _ Y Y' p₁ = @ExactPairing.coevaluation _ _ _ Y Y' p₂ := by
  apply (@tensorLeftHomEquiv C _ _ (𝟙_ C) Y Y' Y' p₁).symm.injective
  have h1 := @ExactPairing.coevaluation_evaluation C _ _ Y Y' p₁
  have h2 := @ExactPairing.coevaluation_evaluation C _ _ Y Y' p₂
  show Y' ◁ (@ExactPairing.coevaluation _ _ _ Y Y' p₁) ≫ (α_ _ _ _).inv ≫
      (@ExactPairing.evaluation _ _ _ Y Y' p₁) ▷ _ ≫ (λ_ _).hom =
    Y' ◁ (@ExactPairing.coevaluation _ _ _ Y Y' p₂) ≫ (α_ _ _ _).inv ≫
      (@ExactPairing.evaluation _ _ _ Y Y' p₁) ▷ _ ≫ (λ_ _).hom
  have hA : Y' ◁ (@ExactPairing.coevaluation _ _ _ Y Y' p₁) ≫ (α_ _ _ _).inv ≫
        (@ExactPairing.evaluation _ _ _ Y Y' p₁) ▷ Y' =
      Y' ◁ (@ExactPairing.coevaluation _ _ _ Y Y' p₂) ≫ (α_ _ _ _).inv ≫
        (@ExactPairing.evaluation _ _ _ Y Y' p₁) ▷ Y' := by
    rw [h1, h, h2]
  have := congrArg (· ≫ (λ_ Y').hom) hA
  simpa only [Category.assoc] using this

end F12nTLCat
