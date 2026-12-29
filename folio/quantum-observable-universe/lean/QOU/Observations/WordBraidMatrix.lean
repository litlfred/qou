import QOU.Core.LayeredGluing.Draw
import QOU.Observations.LeptonChargeClassTrace

/-!
# The braid word of a word in `R` and `L`

The half twists of the letters of a word end at the inverse of the linear map `wordEquiv w m` of its layered triangulation (`word_closed_braid`). Here this
inverse is compared with the map `B₃ → SL(2, ℤ)` of `LeptonChargeClassTrace`, `σ₀ ↦ R` and `σ₁⁻¹ ↦ L`.

* `braidOf w m`: the braid word with a letter `σ₀` for each `true` and a letter `σ₁⁻¹` for each `false`, the last letter first, as for the composition of maps.
* `word_symm_eq_img`: the end of the half twists is the image of this braid word in `SL(2, ℤ)`.

So the crossings of the two letters have opposite signs, as in the words `σ₀ⁿ σ₁⁻¹`. The direction of the half turns is `capChart_orientation`.
-/

set_option autoImplicit false

namespace QOU.Core.LayeredGluing

open QOU.Observations.LeptonChargeClassTrace

/-- The braid word of the first `m` letters, the last one first. -/
def braidOf (w : ℕ → Bool) : ℕ → List (Fin 2 × Bool)
  | 0 => []
  | m + 1 => (bif w m then (0, true) else (1, false)) :: braidOf w m

/-- The entries of the image of a word with one more letter. -/
theorem img_cons (a : Fin 2 × Bool) (l : List (Fin 2 × Bool)) (i j : Fin 2) :
    imgZ (a :: l) i j = genZ a.1 a.2 i 0 * imgZ l 0 j + genZ a.1 a.2 i 1 * imgZ l 1 j :=
  Fin.sum_univ_two fun k => genZ a.1 a.2 i k * imgZ l k j

/-- **The end of the half twists of a word is the image of its braid word** in `SL(2, ℤ)`. -/
theorem word_symm_eq_img {R : Type*} [CommRing R] (w : ℕ → Bool) (m : ℕ) (x : R × R) :
    (wordEquiv w m).symm x = ((imgZ (braidOf w m) 0 0 : R) * x.1 + (imgZ (braidOf w m) 0 1 : R) * x.2,
      (imgZ (braidOf w m) 1 0 : R) * x.1 + (imgZ (braidOf w m) 1 1 : R) * x.2) := by
  induction m with
  | zero => change x = _; simp [braidOf, imgZ]
  | succ m ih =>
    change (letterEquiv (w m)).symm ((wordEquiv w m).symm x) = _
    rw [ih]
    cases h : w m
    · change (_, _ + _) = _
      simp [braidOf, img_cons, h, genZ]
      ring
    · change (_ + _, _) = _
      simp [braidOf, img_cons, h, genZ]
      ring

end QOU.Core.LayeredGluing
