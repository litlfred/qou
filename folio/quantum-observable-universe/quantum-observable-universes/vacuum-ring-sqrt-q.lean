import MathlibExt.QuantumSL2.Coaction
import MathlibExt.QuantumSL2.HalfTwist
import QOU.Observations.VacuumRingSqrtQCriterion

/-!
# The braiding of a model gives a square root of its parameter

LaTeX label: `thm:vacuum-ring-sqrt-q`
-/

set_option autoImplicit false

open TensorProduct CategoryTheory MonoidalCategory Functor.LaxMonoidal Functor.OplaxMonoidal MathlibExt.QuantumSL2

namespace QOU.QuantumObservableUniverses

open QOU.Observations.VacuumRingSqrtQCriterion QOU.PreTranscription.T2VacuumAetherHypothesisStrata
open QOU.PreTranscription.T2VacuumAetherHypothesisStrata.AetherExt (qRoot)

universe v₁ u₁ u u'

/-- **The square root of the parameter.** Let `F` be a monoidal functor from a braided category to the modules over a
commutative ring `R`, let `b` be a basis of `F X` with two elements for which the image of the braiding of `X` is
`r • braidingEnd b q` for units `q` and `r`, and let `q² - 1` not be a zero divisor. Let `X` have a coform and a form that
satisfy one snake identity.

1. `r² q = 1`, so `(r q)² = q`.
2. The image of the loop `coev ≫ ev` is the scalar `-(q + q⁻¹)`.
3. For every ring homomorphism from `R` to an aether ring `K[x]/(x² - d x + 1)` that sends `q` to the class of `x`, there
   are `ε` with `ε² = 1` and a unit `t` in `K` with `t² = d + 2 ε`. -/
theorem vacuum_ring_square_root {R : Type u} [CommRing R] {C : Type u₁} [Category.{v₁} C] [MonoidalCategory C]
    [BraidedCategory C] (F : C ⥤ ModuleCat.{u} R) [F.Monoidal] (X : C) (b : Module.Basis (Fin 2) R (F.obj X)) (q r : Rˣ)
    (hc : (fibreEnd F X (β_ X X).hom).hom = (r : R) • braidingEnd b q) (h2 : (q : R) ^ 2 - 1 ∈ nonZeroDivisors R)
    (coev : 𝟙_ C ⟶ X ⊗ X) (ev : X ⊗ X ⟶ 𝟙_ C)
    (h : coev ▷ X ≫ (α_ X X X).hom ≫ X ◁ ev = (λ_ X).hom ≫ (ρ_ X).inv) :
    (r ^ 2 * q = 1 ∧ (r * q) ^ 2 = q) ∧
    ε F ≫ F.map (coev ≫ ev) ≫ η F = (-((q : R) + ((q⁻¹ : Rˣ) : R))) • 𝟙 _ ∧
    ∀ (K : Type u') [CommRing K] (d : K) (φ : R →+* AetherExt K d), φ q = qRoot d → VacuumRingLoopSquare K d := by
  have key : fibreCoeff F X b (β_ X X).hom = (r : R) • braiding q := by
    rw [← endCoeff_braidingEnd b, ← endCoeff_smul, ← hc]
    funext x y
    rw [endCoeff, ← Module.Basis.tensorProduct_apply]
    rfl
  obtain ⟨h3, h4⟩ := sq_mul_eq_one_of_snake key h2 coev ev h
  have e : r ^ 2 * q = 1 := Units.ext (by simpa using h3)
  have e' : (r * q) ^ 2 = q := by rw [mul_pow, sq q, ← mul_assoc, e, one_mul]
  refine ⟨⟨e, e'⟩, h4, fun K _ d φ hφ => loopSquare_of_sqrt (u := φ (r * q : Rˣ)) ?_⟩
  rw [← map_mul, ← sq, ← Units.val_pow_eq_pow_val, e', hφ]

end QOU.QuantumObservableUniverses
