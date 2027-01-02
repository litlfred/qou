import Mathlib.Algebra.Module.Equiv.Basic
import Mathlib.LinearAlgebra.Dual.Defs

/-!
# The second label of the aether crosses by the inverse crossing (bean qou-6ldx)

The aether is the coend of the strands. Its elements are matrix coefficients `π φ x`, with `x` a state of a strand object and `φ` a functional on it, and the
relation that defines it says that a map of strands may be moved from one label to the other: `π (φ ∘ f) x = π φ (f x)`. It holds for every map `f`, so for
every braid word on any number of strands. The categorical action is a trace over the aether, so its states carry both labels.

* `opposite`: a crossing on the first label together with the inverse crossing on the second leaves every coefficient as it is.
* `only_opposite`: no other operator on the second label does this, when the counit reads `φ x` and functionals separate states.
* `word`: for a word, the second label goes through the crossings in the same order, each one inverted. That is the mirror word.
* `not_same`: if the same crossing did it, with the Hecke relation, then `q - q⁻¹` would be zero on all states.
-/

namespace QOU.Nuclear.AetherSecondLabel

variable {R M A : Type*} [CommRing R] [AddCommGroup M] [Module R M]

/-- The defining relation of the coend: a map moves from one label to the other. -/
def Moves (π : Module.Dual R M → M → A) : Prop :=
  ∀ (φ : Module.Dual R M) (f : M →ₗ[R] M) (x : M), π (φ ∘ₗ f) x = π φ (f x)

variable {π : Module.Dual R M → M → A}

/-- **The second label crosses by the inverse.** -/
theorem opposite (h : Moves π) (c : M ≃ₗ[R] M) (φ : Module.Dual R M) (x : M) :
    π (φ ∘ₗ c.toLinearMap) (c.symm x) = π φ x := by
  rw [h]; simp

/-- **Nothing else does.** `ε` is the counit, and functionals separate the states of the strands. -/
theorem only_opposite (ε : A → R) (hε : ∀ φ x, ε (π φ x) = φ x)
    (sep : ∀ x y : M, (∀ φ : Module.Dual R M, φ x = φ y) → x = y) (c : M ≃ₗ[R] M) (g : M →ₗ[R] M)
    (hg : ∀ φ x, π (φ ∘ₗ c.toLinearMap) (g x) = π φ x) : g = c.symm.toLinearMap := by
  ext x
  have : c (g x) = x := sep _ _ fun φ => by
    have e := congrArg ε (hg φ x)
    simpa [hε] using e
  exact (c.symm_apply_eq.mpr this.symm).symm

/-- **A word on the first label goes with the mirror word on the second**: the same crossings in the same order, each inverted. -/
theorem word (h : Moves π) (w : List (M ≃ₗ[R] M)) (φ : Module.Dual R M) (x : M) :
    π (w.foldl (fun ψ c => ψ ∘ₗ c.toLinearMap) φ) (w.foldl (fun y c => c.symm y) x) = π φ x := by
  induction w generalizing φ x with
  | nil => rfl
  | cons c w ih => rw [List.foldl_cons, List.foldl_cons, ih, opposite h]

/-- **The same crossing on both labels does not do it**, unless `q - q⁻¹` kills every state. -/
theorem not_same (ε : A → R) (hε : ∀ φ x, ε (π φ x) = φ x)
    (sep : ∀ x y : M, (∀ φ : Module.Dual R M, φ x = φ y) → x = y) (c : M ≃ₗ[R] M) {q p : R}
    (hecke : ∀ x, c (c x) = (q - p) • c x + x) (hs : ∀ φ x, π (φ ∘ₗ c.toLinearMap) (c x) = π φ x) (x : M) :
    (q - p) • x = 0 := by
  have e := only_opposite ε hε sep c c.toLinearMap hs
  have e1 : c (c (c.symm x)) = c.symm x := by
    have := LinearMap.congr_fun e (c (c.symm x))
    simpa using this
  have e2 := hecke (c.symm x)
  rw [e1, c.apply_symm_apply] at e2
  calc (q - p) • x = ((q - p) • x + c.symm x) - c.symm x := (add_sub_cancel_right _ _).symm
    _ = 0 := by rw [← e2, sub_self]

/-- The relation is not empty: the evaluation of functionals on states satisfies it, with the identity as counit. -/
theorem evaluation_moves : Moves (fun (φ : Module.Dual R M) x => φ x) := fun _ _ _ => rfl

end QOU.Nuclear.AetherSecondLabel
