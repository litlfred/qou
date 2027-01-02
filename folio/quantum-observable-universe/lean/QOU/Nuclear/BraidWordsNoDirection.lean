import Mathlib.CategoryTheory.Endomorphism
import Mathlib.CategoryTheory.Linear.Basic

/-!
# Braid words with vacuum pairs do not see a direction

Two nucleons `N` and any extra strands: together they form `W`. The extra strands start as vacuum
(`i : N ⟶ W`) and end as vacuum (`p : W ⟶ N`). Every symmetry `s` acts on `N` as `a s` and on `W` as `b s`;
the crossings, the start and the end commute with it.

* `word_commutes`, `reduced_commutes`: what a word leaves on the nucleons commutes with the symmetry. This
  holds in any category.
* `scalar_of_commute`: take a block `V` of an `R`-linear category, with a raising map `E`, a lowering map `F`
  and a top state `v : I ⟶ V`. Suppose every state killed by `E` is a multiple of `v`, and an endomorphism of
  `V` is fixed by its values on the states obtained from `v` by lowering. Then an endomorphism that commutes
  with `E` and `F` is a multiple of the identity. A block of one total spin is of this kind.

So a word gives one number on each total spin, and no direction in space can be singled out.
-/

set_option autoImplicit false

namespace QOU.Nuclear.BraidWordsNoDirection

open CategoryTheory

section Reduced

variable {D : Type*} [Category D] {N W : D} {S : Type*}

/-- A product of endomorphisms that each commute with `b` commutes with `b`. -/
theorem word_commutes (b : End W) (word : List (End W)) (h : ∀ c ∈ word, Commute c b) :
    Commute word.prod b :=
  Commute.list_prod_left word b h

/-- Start from vacuum, apply a word, end in vacuum: the result commutes with every symmetry. -/
theorem reduced_commutes (a : S → (N ⟶ N)) (b : S → End W) (i : N ⟶ W) (p : W ⟶ N)
    (hi : ∀ s, a s ≫ i = i ≫ (b s).asHom) (hp : ∀ s, (b s).asHom ≫ p = p ≫ a s)
    (word : List (End W)) (h : ∀ c ∈ word, ∀ s, Commute c (b s)) (s : S) :
    a s ≫ i ≫ word.prod.asHom ≫ p = (i ≫ word.prod.asHom ≫ p) ≫ a s := by
  have hw : (b s).asHom ≫ word.prod.asHom = word.prod.asHom ≫ (b s).asHom := by
    have hc := congrArg End.asHom (word_commutes (b s) word fun c hc => h c hc s)
    simpa [End.mul_asHom] using hc
  calc a s ≫ i ≫ word.prod.asHom ≫ p = i ≫ ((b s).asHom ≫ word.prod.asHom) ≫ p := by
        rw [← Category.assoc, hi]; simp only [Category.assoc]
    _ = i ≫ word.prod.asHom ≫ (b s).asHom ≫ p := by rw [hw]; simp only [Category.assoc]
    _ = (i ≫ word.prod.asHom ≫ p) ≫ a s := by rw [hp]; simp only [Category.assoc]

end Reduced

section Block

variable {R D : Type*} [CommRing R] [Category D] [Preadditive D] [Linear R D] {I V : D}

/-- The state obtained from `v` by lowering `n` times. -/
def lowered (F : V ⟶ V) (v : I ⟶ V) : ℕ → (I ⟶ V)
  | 0 => v
  | n + 1 => lowered F v n ≫ F

/-- An endomorphism that commutes with raising and lowering is a multiple of the identity on a block with one
top state. -/
theorem scalar_of_commute (E F T : V ⟶ V) (v : I ⟶ V) (hv : v ≫ E = 0)
    (htop : ∀ m : I ⟶ V, m ≫ E = 0 → ∃ c : R, m = c • v)
    (hspan : ∀ f g : V ⟶ V, (∀ n, lowered F v n ≫ f = lowered F v n ≫ g) → f = g)
    (hE : T ≫ E = E ≫ T) (hF : T ≫ F = F ≫ T) :
    ∃ c : R, T = c • 𝟙 V := by
  obtain ⟨c, hc⟩ := htop (v ≫ T) (by
    rw [Category.assoc, hE, ← Category.assoc, hv, Limits.zero_comp])
  refine ⟨c, hspan _ _ fun n => ?_⟩
  induction n with
  | zero => simpa [lowered] using hc
  | succ n ih =>
    calc lowered F v (n + 1) ≫ T = (lowered F v n ≫ T) ≫ F := by
          simp only [lowered, Category.assoc, hF]
      _ = lowered F v (n + 1) ≫ (c • 𝟙 V) := by rw [ih]; simp [lowered]

end Block

end QOU.Nuclear.BraidWordsNoDirection
