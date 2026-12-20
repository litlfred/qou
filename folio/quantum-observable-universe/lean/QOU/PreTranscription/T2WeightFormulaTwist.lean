import QOU.PreTranscription.T2ColourTwistValue

/-!
# Stage `T2`: the weight formula for the twist, as a Conditional class, and its sl₃ arithmetic

For a highest-weight object of weight `λ` the twist is `θ = q^{(λ, λ+2ρ)}`.  With `t³ = q` this is
`t^{3(λ,λ+2ρ)}`, an honest power of `t` when `3(λ,λ+2ρ)` is a natural number.  This file states
that datum as the **Conditional class** `WeightTwist` (no instance: nothing here proves that the
twist of a given object is this scalar) and proves two things from it:

* the arithmetic `3(λ,λ+2ρ) = 2(a²+ab+b²) + 6(a+b)` for `λ = aω₁ + bω₂` in `sl₃` (`weight3`), with
  the values `8, 8, 18, 20` for `3, 3̄, 8, 6` (same numbers as the classical Casimir of PR 13751,
  `Sl3QuadraticCasimir.lean`, which proves `3C = 8` on the fundamental by matrices; this file does
  not import it and does not re-prove it);
* `colourTwistValue_of_weightTwist`: `ColourTwistValue T W W' t` follows from `WeightTwist` for `W`
  of weight `ω₁` and `W'` of weight `ω₂`.

**Concrete witness (PR 13751, not imported, unmerged).** `QOU.EightfoldWay.UqSl3.ribbon_twist` proves, for the explicit Jimbo braiding on `W ⊗ W` with `q = t³`, that the quantum partial trace (K_{2ρ}) of the normalised braiding is `t⁸ • 1`, and `ribbon_twist_inv` gives `t⁻⁸`. Convention-dependent (coproduct, pivotal). It is a matrix-model scalar, not an abstract `Twist C`; identifying that model with a `Twist C` on a braided monoidal category is **not done**, so `WeightTwist` has no instance.

**Remains assumed** (the whole content): that `θ_W = t^8 • 𝟙` and `θ_{W'} = t^8 • 𝟙`.  No `sorry`.
Scope (a), nothing wired.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace QOU.PreTranscription.T2WeightFormulaTwist

open CategoryTheory MonoidalCategory BraidedCategory
open QOU.PreTranscription.T0FullTwist QOU.PreTranscription.T2ColourTwistValue

universe v u

/-- `3(λ, λ+2ρ)` for `λ = aω₁ + bω₂` in `sl₃`, using `(ω₁,ω₁)=(ω₂,ω₂)=2/3`, `(ω₁,ω₂)=1/3`,
`(ω_i, ρ) = 1`. -/
def weight3 (a b : ℕ) : ℕ := 2 * (a ^ 2 + a * b + b ^ 2) + 6 * (a + b)

theorem weight3_fund : weight3 1 0 = 8 := by decide
theorem weight3_antifund : weight3 0 1 = 8 := by decide
theorem weight3_adjoint : weight3 1 1 = 18 := by decide
theorem weight3_sym2 : weight3 2 0 = 20 := by decide

variable {R : Type*} [CommRing R] {C : Type u} [Category.{v} C] [Preadditive C] [Linear R C]
  [MonoidalCategory C] [MonoidalPreadditive C] [MonoidalLinear R C] [BraidedCategory C]

/-- **Conditional class (no instance).** The twist acts on `X` by `t^n`, `n = 3(λ,λ+2ρ)`, where
`t³ = q`. -/
class WeightTwist (T : Twist C) (X : C) (t : R) (n : ℕ) : Prop where
  twist_eq : T.θ.hom.app X = t ^ n • 𝟙 X

theorem colourTwistValue_of_weightTwist (T : Twist C) (W W' : C) (t : R)
    [hW : WeightTwist T W t (weight3 1 0)] [hW' : WeightTwist T W' t (weight3 0 1)] :
    ColourTwistValue T W W' t where
  twist_W := by rw [hW.twist_eq, weight3_fund]
  twist_W' := by rw [hW'.twist_eq, weight3_antifund]

end QOU.PreTranscription.T2WeightFormulaTwist
