import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.LinearAlgebra.Span.Basic

/-!
# Braid words with vacuum pairs do not see a direction

Two nucleons `N` and any extra strands `W` that start as vacuum (`i : N → W`) and end as vacuum
(`p : W → N`). Every symmetry `s` acts on `N` as `a s` and on `W` as `b s`; the crossings, the start and the
end commute with it.

* `word_commutes`, `reduced_commutes`: what a word leaves on the nucleons commutes with the symmetry.
* `scalar_of_commute`: take a block with a raising map `E`, a lowering map `F` and a top state `v`. Suppose
  every state killed by `E` is a multiple of `v`, and lowering `v` repeatedly spans the block. Then a map
  that commutes with `E` and `F` is a multiple of the identity. A block of one total spin is of this kind.

So a word gives one number on each total spin, and no direction in space can be singled out.
-/

set_option autoImplicit false

namespace QOU.Nuclear.BraidWordsNoDirection

section Reduced

variable {R N W S : Type*} [CommRing R] [AddCommGroup N] [Module R N] [AddCommGroup W] [Module R W]

/-- A product of maps that each commute with `b` commutes with `b`. -/
theorem word_commutes (b : W →ₗ[R] W) (word : List (W →ₗ[R] W)) (h : ∀ c ∈ word, c ∘ₗ b = b ∘ₗ c) :
    word.prod ∘ₗ b = b ∘ₗ word.prod := by
  induction word with
  | nil => rfl
  | cons c t ih =>
    have hc := h c (by simp)
    have ht := ih fun d hd => h d (by simp [hd])
    rw [List.prod_cons, Module.End.mul_eq_comp, LinearMap.comp_assoc, ht, ← LinearMap.comp_assoc, hc,
      LinearMap.comp_assoc]

/-- Start from vacuum, apply a word, end in vacuum: the result commutes with every symmetry. -/
theorem reduced_commutes (a : S → N →ₗ[R] N) (b : S → W →ₗ[R] W) (i : N →ₗ[R] W) (p : W →ₗ[R] N)
    (hi : ∀ s, i ∘ₗ a s = b s ∘ₗ i) (hp : ∀ s, p ∘ₗ b s = a s ∘ₗ p)
    (word : List (W →ₗ[R] W)) (h : ∀ c ∈ word, ∀ s, c ∘ₗ b s = b s ∘ₗ c) (s : S) :
    (p ∘ₗ word.prod ∘ₗ i) ∘ₗ a s = a s ∘ₗ (p ∘ₗ word.prod ∘ₗ i) := by
  have hw := word_commutes (b s) word fun c hc => h c hc s
  ext n
  have h1 := LinearMap.congr_fun (hi s) n
  have h2 := LinearMap.congr_fun hw (i n)
  have h3 := LinearMap.congr_fun (hp s) (word.prod (i n))
  simp only [LinearMap.comp_apply] at h1 h2 h3 ⊢
  rw [h1, h2, h3]

end Reduced

section Block

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]

/-- A map that commutes with raising and lowering is a multiple of the identity on a block with one top
state. -/
theorem scalar_of_commute (E F T : M →ₗ[R] M) (v : M) (hv : E v = 0)
    (htop : ∀ m, E m = 0 → ∃ c : R, m = c • v)
    (hspan : Submodule.span R (Set.range fun n : ℕ => (F ^ n) v) = ⊤)
    (hE : T ∘ₗ E = E ∘ₗ T) (hF : T ∘ₗ F = F ∘ₗ T) :
    ∃ c : R, T = c • LinearMap.id := by
  obtain ⟨c, hc⟩ := htop (T v) (by
    have h := LinearMap.congr_fun hE v
    simp only [LinearMap.comp_apply, hv, map_zero] at h
    exact h.symm)
  refine ⟨c, LinearMap.ext_on_range hspan fun n => ?_⟩
  induction n with
  | zero => simpa using hc
  | succ n ih =>
    have h := LinearMap.congr_fun hF ((F ^ n) v)
    simp only [LinearMap.comp_apply] at h
    rw [pow_succ', Module.End.mul_apply, h, ih]
    simp

end Block

end QOU.Nuclear.BraidWordsNoDirection
