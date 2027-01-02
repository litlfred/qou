import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Pi
import Mathlib.Tactic.Ring
import QOU.Nuclear.ExchangeOnAether

/-!
# A braid word is a state of the aether

* `state`: the word `w` on the strands `X`, closed up by the coevaluation, is a map from the empty strand to
  the aether.
* `state_conj`: it depends only on the closed braid: a word and its conjugate give the same state.
* `state_counit`: the counit of the state is the trace of the word.
* `no_diagonal`: on states with two isospins, a matter term that is diagonal in isospin is never the product of
  two traces, when the product of the two loop values does not vanish. Here the two states are independent.
* `mixing`: the operator that reads a state by the counit and returns the sum of all isospins, each with its loop
  value, does give the product.

Audit: `docs/audits/2027-01-02-braid-word-to-aether-state.md`.
-/

open CategoryTheory MonoidalCategory

namespace QOU.Nuclear.WordState

section Category

open ExchangeOnAether

variable {C : Type*} [Category C] [MonoidalCategory C] {X Y A : C} [HasRightDual X] [HasRightDual Y]

/-- The word `w` on `X`, closed by `k : 𝟙 ⟶ Xᘁ ⊗ X` and sent to the aether by `j`. -/
def state (k : 𝟙_ C ⟶ Xᘁ ⊗ X) (j : Xᘁ ⊗ X ⟶ A) (w : X ⟶ X) : 𝟙_ C ⟶ A := k ≫ (Xᘁ ◁ w) ≫ j

/-- **Only the closed braid counts.** `hk` says that the coevaluations of `X` and `Y` are natural for `v`. -/
theorem state_conj {kX : 𝟙_ C ⟶ Xᘁ ⊗ X} {kY : 𝟙_ C ⟶ Yᘁ ⊗ Y} {jX : Xᘁ ⊗ X ⟶ A} {jY : Yᘁ ⊗ Y ⟶ A}
    (v : X ⟶ Y) (u : Y ⟶ X) (hk : kX ≫ (Xᘁ ◁ v) = kY ≫ (vᘁ ▷ Y)) (hj : Relation jX jY v) :
    state kX jX (v ≫ u) = state kY jY (u ≫ v) := by
  calc state kX jX (v ≫ u) = (kX ≫ (Xᘁ ◁ v)) ≫ (Xᘁ ◁ u) ≫ jX := by simp [state]
    _ = kY ≫ (Yᘁ ◁ u) ≫ (vᘁ ▷ X) ≫ jX := by
        rw [hk, Category.assoc, ← Category.assoc (vᘁ ▷ Y), ← whisker_exchange, Category.assoc]
    _ = state kY jY (u ≫ v) := by rw [hj]; simp [state]

/-- **The counit of the state is the trace of the word.** -/
theorem state_counit {k : 𝟙_ C ⟶ Xᘁ ⊗ X} {j : Xᘁ ⊗ X ⟶ A} {e : A ⟶ 𝟙_ C} (he : j ≫ e = ε_ X (Xᘁ)) (w : X ⟶ X) :
    state k j w ≫ e = k ≫ (Xᘁ ◁ w) ≫ ε_ X (Xᘁ) := by
  simp [state, he]

end Category

section Matter

variable {ι R : Type*} [Fintype ι] [DecidableEq ι] [CommRing R]

/-- **No operator that is a number on each isospin gives the product of two traces.** `x`, `y` are the parts of two
states, `a` the loop values, `D` the numbers. -/
theorem no_diagonal (a D : ι → R) (h : ∀ x y : ι → R, ∑ i, D i * x i * y i = (∑ i, a i * x i) * ∑ i, a i * y i)
    {i k : ι} (hik : i ≠ k) : a i * a k = 0 := by
  have := h (Pi.single i 1) (Pi.single k 1)
  simpa [Pi.single_apply, hik, Finset.sum_ite_eq', eq_comm] using this

omit [DecidableEq ι] in
/-- **An operator that mixes isospins does give it**: `y ↦ (∑ a i * y i) • a`. -/
theorem mixing (a x y : ι → R) : ∑ i, x i * (a i * ∑ k, a k * y k) = (∑ i, a i * x i) * ∑ i, a i * y i := by
  rw [Finset.sum_mul]
  exact Finset.sum_congr rfl fun i _ => by ring

end Matter

end QOU.Nuclear.WordState
