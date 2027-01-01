import TwistedFrobeniusHopf.PairingVariationalDerivative
import TwistedFrobeniusHopf.FrobeniusFormScaleFree

/-!
# Quadratic actions, pairings and the scale of a Frobenius form, in one statement each

`quadratic_action_pairings` states every item of the page `quadratic-action-pairings` and
`frobenius_form_scale_free` every item of `frobenius-form-scale-free`.

**Status:** no sorry; no axioms beyond Lean's standard three.
-/

open CategoryTheory MonoidalCategory

universe v u

namespace QOU.Variational

/-- **Quadratic actions and pairings.** The value and the variation of a quadratic action determine
each other by polarization, `ε ⊗ ε` is a quadratic action, and the value at one vector does not
determine the variation there. In an `R`-linear category the contraction with a co-pairing
`η : 𝟙 ⟶ X` is linear, its values determine a pairing `X ⟶ 𝟙` up to its kernel, and if every
contraction were injective then there would be at most one pairing. A linear reading of a contraction
gives a quadratic action on pairings. -/
theorem quadratic_action_pairings {R : Type*} [CommRing R] {W : Type*} [AddCommGroup W] [Module R W]
    {C : Type u} [Category.{v} C] [MonoidalCategory C] [Preadditive C] [Linear R C] (X : C) :
    (∀ (Q : QuadraticAction R W) (e h : W), Q.value e = Q.form e e ∧ Q.variation e h = 2 * Q.form e h ∧
      Q.value (e + h) = Q.value e + Q.variation e h + Q.value h) ∧
    ((∀ (Q : QuadraticAction R W) (r : R) (e : W), Q.value (r • e) = r ^ 2 * Q.value e) ∧
      (∀ (Q : QuadraticAction R W) (e : W), Q.variation e e = 2 * Q.value e) ∧
      ∀ (Q : QuadraticAction R W) (e h : W),
        Q.variation e h = Q.value (e + h) - Q.value e - Q.value h) ∧
    (∀ (ε : W →ₗ[R] R) (e h : W), (QuadraticAction.ofFunctional ε).form e h = ε e * ε h ∧
      (QuadraticAction.ofFunctional ε).value e = ε e ^ 2 ∧
      (QuadraticAction.ofFunctional ε).variation e h = 2 * ε e * ε h) ∧
    (∃ Q : QuadraticAction ℤ ℤ, (∀ x y, Q.form x y = x * y) ∧ Q.value 1 = Q.value (-1) ∧
      Q.variation 1 ≠ Q.variation (-1)) ∧
    ((∀ (η : 𝟙_ C ⟶ X) (T : X ⟶ 𝟙_ C), Linear.leftComp R (𝟙_ C) η T = η ≫ T) ∧
      ∀ (η : 𝟙_ C ⟶ X) (G T : X ⟶ 𝟙_ C),
        η ≫ G = η ≫ T ↔ G - T ∈ LinearMap.ker (Linear.leftComp R (𝟙_ C) η)) ∧
    ((∀ (η : 𝟙_ C ⟶ X) (G T : X ⟶ 𝟙_ C), η ≫ G = η ≫ T → G = T) → Subsingleton (X ⟶ 𝟙_ C)) ∧
    ∀ (η : 𝟙_ C ⟶ X) (ε : (𝟙_ C ⟶ 𝟙_ C) →ₗ[R] R) (T δ : X ⟶ 𝟙_ C),
      (QuadraticAction.ofFunctional (ε ∘ₗ Linear.leftComp R (𝟙_ C) η)).value T = ε (η ≫ T) ^ 2 ∧
      (QuadraticAction.ofFunctional (ε ∘ₗ Linear.leftComp R (𝟙_ C) η)).variation T δ
        = 2 * ε (η ≫ T) * ε (η ≫ δ) := by
  refine ⟨fun Q e h => ⟨rfl, Q.variation_apply e h, Q.value_add e h⟩,
    ⟨fun Q => Q.value_smul, fun Q => Q.euler, fun Q => Q.polarization⟩,
    fun ε e h => ⟨rfl, QuadraticAction.ofFunctional_value ε e,
      QuadraticAction.ofFunctional_variation ε e h⟩,
    ⟨QuadraticAction.ofFunctional LinearMap.id, fun _ _ => rfl, by
      simp [QuadraticAction.ofFunctional_value], fun h => ?_⟩,
    ⟨fun _ _ => rfl, fun η G T => ?_⟩, fun h => ⟨fun G T => h 0 G T (by simp)⟩,
    fun η ε T δ => ⟨QuadraticAction.ofFunctional_value _ T,
      QuadraticAction.ofFunctional_variation _ T δ⟩⟩
  · have := LinearMap.congr_fun h (1 : ℤ)
    simp only [QuadraticAction.ofFunctional_variation, LinearMap.id_apply] at this
    revert this; decide
  · rw [LinearMap.sub_mem_ker_iff]; rfl

end QOU.Variational

namespace QOU.MassTheory.FrobeniusFormScaleFree

/-- **The scale of a Frobenius form is not fixed by the snake identities.** If the form is multiplied
by a unit `s` and the co-evaluation by `s⁻¹`, then both snake identities stay true, the pairing with a
state is multiplied by `s`, and the closed composite with an endomorphism does not change. -/
theorem frobenius_form_scale_free {F : Type*} [CommRing F] {C : Type u} [Category.{v} C]
    [MonoidalCategory C] [Preadditive C] [Linear F C] [MonoidalPreadditive C] [MonoidalLinear F C]
    (A : C) (mul : A ⊗ A ⟶ A) (φ : A ⟶ 𝟙_ C) (coev : 𝟙_ C ⟶ A ⊗ A) (s : Fˣ) :
    (((ρ_ A).inv ≫ (A ◁ coev) ≫ (α_ A A A).inv ≫ ((mul ≫ φ) ▷ A) ≫ (λ_ A).hom = 𝟙 A →
        (ρ_ A).inv ≫ (A ◁ (((s⁻¹ : Fˣ) : F) • coev)) ≫ (α_ A A A).inv ≫
          ((mul ≫ ((s : F) • φ)) ▷ A) ≫ (λ_ A).hom = 𝟙 A) ∧
      ((λ_ A).inv ≫ (coev ▷ A) ≫ (α_ A A A).hom ≫ (A ◁ (mul ≫ φ)) ≫ (ρ_ A).hom = 𝟙 A →
        (λ_ A).inv ≫ ((((s⁻¹ : Fˣ) : F) • coev) ▷ A) ≫ (α_ A A A).hom ≫
          (A ◁ (mul ≫ ((s : F) • φ))) ≫ (ρ_ A).hom = 𝟙 A)) ∧
    (∀ (x : 𝟙_ C ⟶ A) (t : F), x ≫ (t • φ) = t • (x ≫ φ)) ∧
    ∀ f : A ⟶ A, (((s⁻¹ : Fˣ) : F) • coev) ≫ (f ▷ A) ≫ mul ≫ ((s : F) • φ)
      = coev ≫ (f ▷ A) ≫ mul ≫ φ :=
  ⟨⟨snake_left_rescale A mul φ coev s, snake_right_rescale A mul φ coev s⟩,
    pairing_rescale A φ, fun f => leftTrace_rescale A mul φ coev f s⟩

end QOU.MassTheory.FrobeniusFormScaleFree
