import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination

/-!
# Braid words with vacuum pairs do not see a direction

Two nucleons `N` and any extra strands `W` that start as vacuum (`i : N → W`) and end as vacuum
(`p : W → N`). Every symmetry `s` acts on `N` as `a s` and on `W` as `b s`; the crossings, the start and the
end commute with it.

* `word_commutes`, `reduced_commutes`: what a word leaves on the nucleons commutes with the symmetry.
* `scalar_of_commute`: on a three-dimensional block with raising steps `x, y` and lowering steps `z, w`, a
  matrix commuting with both is a multiple of the identity. Total spin 1 is such a block.

So a word gives one number on total spin 1, and no direction in space can be singled out.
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

variable {R : Type*} [CommRing R] [IsDomain R]

/-- Raising map of a three-state block. -/
def up (x y : R) : Matrix (Fin 3) (Fin 3) R := !![0, x, 0; 0, 0, y; 0, 0, 0]
/-- Lowering map of a three-state block. -/
def down (z w : R) : Matrix (Fin 3) (Fin 3) R := !![0, 0, 0; z, 0, 0; 0, w, 0]

/-- A matrix that commutes with raising and lowering is a multiple of the identity. -/
theorem scalar_of_commute {x y z w : R} (hx : x ≠ 0) (hy : y ≠ 0) (hz : z ≠ 0) (hw : w ≠ 0)
    (M : Matrix (Fin 3) (Fin 3) R) (hu : M * up x y = up x y * M) (hd : M * down z w = down z w * M) :
    M = M 0 0 • (1 : Matrix (Fin 3) (Fin 3) R) := by
  have u := fun i j => congrFun (congrFun hu i) j
  have d := fun i j => congrFun (congrFun hd i) j
  simp only [Matrix.mul_apply, Fin.sum_univ_three, up, down] at u d
  have u00 := u 0 0; have u01 := u 0 1; have u10 := u 1 0; have u12 := u 1 2; have u11 := u 1 1
  have d00 := d 0 0; have d01 := d 0 1; have d22 := d 2 2; have d12 := d 1 2; have d11 := d 1 1
  simp at u00 u01 u10 u12 u11 d00 d01 d22 d12 d11
  have m10 : M 1 0 = 0 := by simpa [hx] using u00
  have m20 : M 2 0 = 0 := by simpa [hy] using u10
  have m01 : M 0 1 = 0 := by simpa [hz] using d00
  have m02 : M 0 2 = 0 := by simpa [hw] using d01
  have m21 : M 2 1 = 0 := by
    have := u11; rw [m10] at this; simpa [hy] using this
  have m12 : M 1 2 = 0 := by
    have := d22; simpa [hw] using this
  have m11 : M 1 1 = M 0 0 := by
    apply mul_left_cancel₀ hx; linear_combination -u01
  have m22 : M 2 2 = M 1 1 := by
    apply mul_left_cancel₀ hy; linear_combination -u12
  ext i j
  fin_cases i <;> fin_cases j <;> simp [m10, m20, m01, m02, m21, m12, m11, m22]

end Block

end QOU.Nuclear.BraidWordsNoDirection
