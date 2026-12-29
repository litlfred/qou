import Mathlib.CategoryTheory.Functor.Basic
import Mathlib.CategoryTheory.Iso

/-!
# Measurability condition: categorical Chern classes are the classical ones

Content block `lem:qou-exists-axiom-3`. Categorical Chern classes are defined
through the fibre functor, `c_i(X) := c_i(τ X)`, where `c_i` on bundles
depends only on the isomorphism class (cited: pull-back from the classifying
space). So `τ(Ad A) ≅ Ad P` gives `c_i(Ad A) = c_i(Ad P)`, and each
categorical class vanishes exactly when the classical one does. The vanishing
itself is the measurability condition on the realisation: not an axiom, and not a
consequence.
-/

namespace QOU.QuantumObservableUniverse.Axiom3

open CategoryTheory

variable {C D H : Type*} [Category C] [Category D] [Zero H]

/-- Categorical Chern class through the fibre functor. -/
def catChern (τ : C ⥤ D) (c : D → H) (X : C) : H := c (τ.obj X)

/-- **Categorical and classical Chern classes agree.** If `c` is an isomorphism invariant of bundles and
`τ(Ad A) ≅ Ad P`, then `c(Ad A) = c(Ad P)`, and the categorical class vanishes
iff the classical one does. -/
theorem exists_axiom_3_chern (τ : C ⥤ D) (c : D → H)
    (hc : ∀ {X Y : D}, (X ≅ Y) → c X = c Y) (AdA : C) (AdP : D) (e : τ.obj AdA ≅ AdP) :
    catChern τ c AdA = c AdP ∧ (catChern τ c AdA = 0 ↔ c AdP = 0) := by
  have h : catChern τ c AdA = c AdP := hc e
  exact ⟨h, by rw [h]⟩


-- Ref: [leitner2026] quantum-observable-universe/quantum-observable-universes/qou-exists-axiom-3.ts
end QOU.QuantumObservableUniverse.Axiom3
