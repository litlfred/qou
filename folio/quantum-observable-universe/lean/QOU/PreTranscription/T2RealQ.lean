import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# The lepton relation makes `q` real (row F35)

`F` is an ordered commutative ring. An element `a + b i` of `F[i]` is written as its two
coordinates, so that no complex numbers and no division are needed.

* `im_eq_zero`: if `M z ^ 2 = v` with `z = a + b i` and `M, v > 0`, then `b = 0`.
* `inv_im_eq_zero`: an element with an inverse in `F` is in `F`.
* `real_of_lepton`: if `M (1 - q⁻¹) ^ 2 = v` with `M, v > 0`, then `q⁻¹` and `q` are in `F`.
* `real_q`: the first and the last of these together.

No measured value: `M` and `v` are any positive elements.
-/

namespace QOU.PreTranscription.T2RealQ

variable {F : Type*} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F]

/-- If the square of `a + b i` is `s + 0 i` with `M s = v`, `M > 0` and `v > 0`, then `b = 0`. -/
theorem im_eq_zero {a b M v : F} (hM : 0 < M) (hv : 0 < v)
    (hre : M * (a ^ 2 - b ^ 2) = v) (him : M * (2 * a * b) = 0) : b = 0 := by
  rcases mul_eq_zero.mp him with h | h
  · exact absurd h hM.ne'
  · rcases mul_eq_zero.mp h with h | h
    · have ha : a = 0 := by linarith
      subst ha
      nlinarith [mul_nonneg hM.le (sq_nonneg b)]
    · exact h

/-- An inverse of a real number is real: `(x + y i)(c + d i) = 1` and `d = 0` give `y = 0`. -/
theorem inv_im_eq_zero {x y c d : F} (hre : x * c - y * d = 1) (him : x * d + y * c = 0)
    (hd : d = 0) : y = 0 := by
  subst hd
  have h : y * c = 0 := by linarith
  rcases mul_eq_zero.mp h with h | h
  · exact h
  · subst h; linarith

/-- With `q = x + y i`, inverse `c + d i`, and `M (1 - q⁻¹)² = v` for `M, v > 0`: `q` is real. -/
theorem real_of_lepton {x y c d M v : F} (h1 : x * c - y * d = 1) (h2 : x * d + y * c = 0)
    (hM : 0 < M) (hv : 0 < v)
    (hre : M * ((1 - c) ^ 2 - d ^ 2) = v) (him : M * (2 * (1 - c) * (-d)) = 0) :
    d = 0 ∧ y = 0 := by
  have hd : d = 0 := by
    have := im_eq_zero (a := 1 - c) (b := -d) hM hv (by rw [neg_sq]; exact hre) him
    linarith
  exact ⟨hd, inv_im_eq_zero h1 h2 hd⟩

/-- Row F35: an element of `F[i]` whose square is a positive element of `F` up to a positive factor
lies in `F`, and so the lepton relation puts `q` in `F`. -/
theorem real_q :
    (∀ a b M v : F, 0 < M → 0 < v → M * (a ^ 2 - b ^ 2) = v → M * (2 * a * b) = 0 → b = 0) ∧
    ∀ x y c d M v : F, x * c - y * d = 1 → x * d + y * c = 0 → 0 < M → 0 < v →
      M * ((1 - c) ^ 2 - d ^ 2) = v → M * (2 * (1 - c) * (-d)) = 0 → d = 0 ∧ y = 0 :=
  ⟨fun _ _ _ _ => im_eq_zero, fun _ _ _ _ _ _ => real_of_lepton⟩

end QOU.PreTranscription.T2RealQ
