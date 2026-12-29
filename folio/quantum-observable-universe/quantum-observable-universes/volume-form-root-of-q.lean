import MathlibExt.StrandRootOfQ

/-!
# A volume form of degree `k` gives a `k`-th root of `q`

LaTeX label: `thm:volume-form-root-of-q`
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory MathlibExt.StrandRootOfQ

namespace QOU.QuantumObservableUniverses

universe v₁ u₁ u

/-- **The root of the parameter.** Let `F` be a monoidal functor from a braided category to the
modules over `R`, let `B` be a basis of `F X`, and let `l 0, …, l (m + 1)` be a word whose last
letter crosses the earlier letters with the factor `r` and itself with the factor `r q`.

1. If a form of degree `k = m + 2` on `X` takes a unit value on the word, then `r^k q = 1`.
2. If `u² = q` and `w³ = q`, then `t = u / w` satisfies `t⁶ = q`, `t³ = u` and `t² = w`, and it is
   the only unit with the last two properties.
3. If `r₁² q₁ = 1` and `r₁³ q₁ = 1`, then `r₁ = q₁ = 1`.
4. The ring `R[x]/(x² - d x + 1)` contains a cube root `a + b x` of `x` exactly when
   `d = t³ - 3 ε t` with `ε³ = 1` and `t² - ε` a unit. -/
theorem volume_form_root {R : Type u} [CommRing R] {C : Type u₁} [Category.{v₁} C]
    [MonoidalCategory C] [BraidedCategory C] (F : C ⥤ ModuleCat.{u} R) [F.Monoidal] (X : C)
    {ι : Type*} (B : Module.Basis ι R (F.obj X)) (l : ℕ → ι) (m : ℕ) (q r : R)
    (h : ∀ i ≤ m, (F.map (β_ X X).hom).hom (mu F X X (B (l i)) (B (l (m + 1)))) =
      r • mu F X X (B (l (m + 1))) (B (l i)))
    (h' : (F.map (β_ X X).hom).hom (mu F X X (B (l (m + 1))) (B (l (m + 1)))) =
      (r * q) • mu F X X (B (l (m + 1))) (B (l (m + 1)))) :
    (∀ (e : pow X (m + 1) ⟶ 𝟙_ C) (a : R), IsUnit a →
      (F.map e).hom (word B l (m + 1)) = a • one F → r ^ (m + 2) * q = 1) ∧
    (∀ q₁ u w : Rˣ, u ^ 2 = q₁ → w ^ 3 = q₁ → (u / w) ^ 6 = q₁ ∧ (u / w) ^ 3 = u ∧
      (u / w) ^ 2 = w ∧ ∀ t : Rˣ, t ^ 3 = u → t ^ 2 = w → t = u / w) ∧
    (∀ q₁ r₁ : R, r₁ ^ 2 * q₁ = 1 → r₁ ^ 3 * q₁ = 1 → r₁ = 1 ∧ q₁ = 1) ∧
    ∀ d : R, (∃ a b : R, a * (a * a - b * b) - b * (2 * a * b + d * b * b) = 0 ∧
      a * (2 * a * b + d * b * b) + b * (a * a - b * b) + d * b * (2 * a * b + d * b * b) = 1) ↔
      ∃ ε t s : R, ε ^ 3 = 1 ∧ (t ^ 2 - ε) * s = 1 ∧ t ^ 3 - 3 * ε * t = d :=
  ⟨fun e a ha he => pow_mul_eq_one B l m h h' e a ha he, fun _ _ _ => sixth_root,
    fun _ _ => eq_one_of_common_scalar, cubeRoot_iff⟩

end QOU.QuantumObservableUniverses
