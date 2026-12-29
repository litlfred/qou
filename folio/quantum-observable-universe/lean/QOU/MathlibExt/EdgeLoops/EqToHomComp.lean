import Mathlib.CategoryTheory.EqToHom

/-!
# EdgeLoops: collecting transports

Identities between composites with `eqToHom`, in any category. They are stated for an
arbitrary category because `simp` does not join the transports in the fundamental groupoid.

* `eqToHom_comp_cancel`
* `eqToHom_comp_collect`
* `comp_eqToHom_regroup`
* `comp_eqToHom_collect_two`
* `eqToHom_square`: a commuting square of transported morphisms gives a commuting square.
-/

open CategoryTheory

namespace SSet

/-- Composition across two transports that cancel. -/
theorem eqToHom_comp_cancel {C : Type*} [Category C] {a a' b b' c c' : C} (e₁ : a = a')
    (f : a' ⟶ b) (e₂ : b = b') (g : b ⟶ c) (e₃ : c = c') :
    (eqToHom e₁ ≫ f ≫ eqToHom e₂) ≫ eqToHom e₂.symm ≫ g ≫ eqToHom e₃ =
      eqToHom e₁ ≫ (f ≫ g) ≫ eqToHom e₃ := by
  subst e₁ e₂ e₃
  simp

/-- Three transports on each side compose to one. -/
theorem eqToHom_comp_collect {C : Type*} [Category C] {a₁ a₂ a₃ a₄ b₁ b₂ b₃ b₄ : C} (e₁ : a₁ = a₂)
    (e₂ : a₂ = a₃) (e₃ : a₃ = a₄) (f : a₄ ⟶ b₄) (d₃ : b₄ = b₃) (d₂ : b₃ = b₂) (d₁ : b₂ = b₁) :
    eqToHom e₁ ≫ (eqToHom e₂ ≫ (eqToHom e₃ ≫ f ≫ eqToHom d₃) ≫ eqToHom d₂) ≫ eqToHom d₁ =
      eqToHom (e₁.trans (e₂.trans e₃)) ≫ f ≫ eqToHom (d₃.trans (d₂.trans d₁)) := by
  subst e₁ e₂ e₃ d₃ d₂ d₁
  simp

/-- Two ways of moving the transports past a morphism. -/
theorem comp_eqToHom_regroup {C : Type*} [Category C] {b p q r s t p' : C} (w : b ⟶ p) (e₁ : p = q)
    (f : q ⟶ r) (e₂ : r = s) (e₃ : s = t) (a₁ : p = p') (a₂ : p' = q) (a₃ : r = t) :
    (w ≫ eqToHom e₁ ≫ f ≫ eqToHom e₂) ≫ eqToHom e₃ =
      (w ≫ eqToHom a₁) ≫ eqToHom a₂ ≫ f ≫ eqToHom a₃ := by
  subst e₁ e₂ e₃ a₁
  simp

/-- The transports between two composable morphisms, and after them, cancel. -/
theorem comp_eqToHom_collect_two {C : Type*} [Category C] {b p q r r₁ r₂ r₃ r₄ s s₁ s₂ : C}
    (w : b ⟶ p) (e₁ : p = q) (f : q ⟶ r) (e₂ : r = r₁) (e₃ : r₁ = r₂) (e₄ : r₂ = r₃) (e₅ : r₃ = r₄)
    (e₆ : r₄ = r) (g : r ⟶ s) (e₇ : s = s₁) (e₈ : s₁ = s₂) (e₉ : s₂ = s) :
    (((w ≫ eqToHom e₁ ≫ f ≫ eqToHom e₂) ≫ eqToHom e₃) ≫ eqToHom e₄ ≫ eqToHom e₅ ≫
      (eqToHom e₆ ≫ g ≫ eqToHom e₇) ≫ eqToHom e₈) ≫ eqToHom e₉ = w ≫ eqToHom e₁ ≫ f ≫ g := by
  subst e₁ e₂ e₃ e₄ e₅ e₇ e₈
  simp

/-- A commuting square of transported morphisms gives a commuting square of the morphisms. -/
theorem eqToHom_square {C : Type*} [Category C] {x y v w m₀ m₁ m₂ q₀ q₁ n₀ : C} {M : m₀ ⟶ m₁}
    {P : m₁ ⟶ m₂} {Q : q₀ ⟶ q₁} {M' : n₀ ⟶ m₂} {e₁ : x = m₀} {e₂ : m₁ = y} {a₁ : y = m₁}
    {a₂ : m₂ = w} {b₁ : x = q₀} {b₂ : q₁ = v} {e₃ : v = n₀} {e₄ : m₂ = w}
    (h : (eqToHom e₁ ≫ M ≫ eqToHom e₂) ≫ eqToHom a₁ ≫ P ≫ eqToHom a₂ =
      (eqToHom b₁ ≫ Q ≫ eqToHom b₂) ≫ eqToHom e₃ ≫ M' ≫ eqToHom e₄)
    (c₁ : q₀ = m₀) (c₂ : q₁ = n₀) :
    (eqToHom c₁ ≫ M) ≫ P = Q ≫ eqToHom c₂ ≫ M' := by
  subst e₁ e₂ a₂ b₁ b₂ e₃
  simpa using h

end SSet
