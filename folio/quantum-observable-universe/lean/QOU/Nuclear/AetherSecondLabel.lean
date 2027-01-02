import Mathlib.CategoryTheory.Preadditive.Basic

/-!
# The second label of the aether under an exchange (bean qou-6ldx)

The aether is the coend of the strands. Its elements are matrix coefficients `π φ x`, with `x : I ⟶ X` a state of a strand object and `φ : X ⟶ J` a functional on it, and the
relation that defines it says that a map of strands may be moved from one label to the other: `π (f ≫ φ) x = π φ (x ≫ f)`.
Everything here is in a category, before transcription.

The *exchange rule* asks that exchanging whole coefficients leaves them unchanged. It is a hypothesis about the exchange and not part of the relation.

* `opposite`: a crossing on the first label together with the inverse crossing on the second obeys the rule.
* `only_opposite`: no other operator on the second label obeys it, when the counit reads `x ≫ φ` and functionals separate states.
* `word`: for a word, the second label goes through the crossings in the same order, each one inverted.
* `not_same`: the same crossing on both labels obeys the rule only if the step `s` of the quadratic relation,
  which is `q - q⁻¹`, kills all states.
-/

open CategoryTheory

namespace QOU.Nuclear.AetherSecondLabel

variable {C : Type*} [Category C] {I J X : C} {A : Type*}

/-- The defining relation of the coend: a map of strands moves from one label to the other. `S` says which maps
of `X` are maps of strands. States and functionals may be only linear, and then not every map of `X` is in `S`. -/
def Moves (S : (X ⟶ X) → Prop) (π : (X ⟶ J) → (I ⟶ X) → A) : Prop :=
  ∀ (φ : X ⟶ J) (f : X ⟶ X) (x : I ⟶ X), S f → π (f ≫ φ) x = π φ (x ≫ f)

variable {S : (X ⟶ X) → Prop} {π : (X ⟶ J) → (I ⟶ X) → A}

/-- **Crossing the second label by the inverse obeys the exchange rule.** -/
theorem opposite (h : Moves S π) (c : X ≅ X) (hc : S c.hom) (φ : X ⟶ J) (x : I ⟶ X) : π (c.hom ≫ φ) (x ≫ c.inv) = π φ x := by
  rw [h _ _ _ hc]; simp

/-- **Nothing else does.** `ε` is the counit, and functionals separate the states of the strands. -/
theorem only_opposite (ε : A → (I ⟶ J)) (hε : ∀ φ x, ε (π φ x) = x ≫ φ)
    (sep : ∀ x y : I ⟶ X, (∀ φ : X ⟶ J, x ≫ φ = y ≫ φ) → x = y) (c : X ≅ X) (g : (I ⟶ X) → (I ⟶ X))
    (hg : ∀ φ x, π (c.hom ≫ φ) (g x) = π φ x) (x : I ⟶ X) : g x = x ≫ c.inv := by
  have : g x ≫ c.hom = x := sep _ _ fun φ => by
    have e := congrArg ε (hg φ x)
    rwa [hε, hε, ← Category.assoc] at e
  exact (Iso.eq_comp_inv c).mpr this

/-- **A word**: the second label goes through the same crossings in the same order, each inverted. -/
theorem word (h : Moves S π) (w : List (X ≅ X)) (hw : ∀ c ∈ w, S c.hom) (φ : X ⟶ J) (x : I ⟶ X) :
    π (w.foldl (fun ψ c => c.hom ≫ ψ) φ) (w.foldl (fun y c => y ≫ c.inv) x) = π φ x := by
  induction w generalizing φ x with
  | nil => rfl
  | cons c w ih =>
    rw [List.foldl_cons, List.foldl_cons, ih fun d hd => hw d (List.mem_cons_of_mem _ hd),
      opposite h c (hw c List.mem_cons_self)]

/-- **The same crossing on both labels does not**, unless the step `s` of the relation `c² = s c + 1` kills every state. -/
theorem not_same [Preadditive C] (ε : A → (I ⟶ J)) (hε : ∀ φ x, ε (π φ x) = x ≫ φ)
    (sep : ∀ x y : I ⟶ X, (∀ φ : X ⟶ J, x ≫ φ = y ≫ φ) → x = y) (c : X ≅ X) (s : X ⟶ X)
    (quad : c.hom ≫ c.hom = s ≫ c.hom + 𝟙 X) (hs : ∀ φ x, π (c.hom ≫ φ) (x ≫ c.hom) = π φ x) (x : I ⟶ X) :
    x ≫ s = 0 := by
  have e : x ≫ c.hom = x ≫ c.inv := only_opposite ε hε sep c (fun y => y ≫ c.hom) hs x
  have e2 : x ≫ c.hom ≫ c.hom = x := by rw [← Category.assoc, e]; simp
  rw [quad, Preadditive.comp_add, Category.comp_id] at e2
  have e3 : (x ≫ s) ≫ c.hom = 0 := by rw [Category.assoc]; exact add_eq_right.mp e2
  calc x ≫ s = ((x ≫ s) ≫ c.hom) ≫ c.inv := by simp
    _ = 0 := by rw [e3, Limits.zero_comp]

/-- The relation is not empty: composing a state with a functional satisfies it. This is the counit. -/
theorem counit_moves : Moves S (fun (φ : X ⟶ J) (x : I ⟶ X) => x ≫ φ) := fun _ _ _ _ => (Category.assoc _ _ _).symm

end QOU.Nuclear.AetherSecondLabel
