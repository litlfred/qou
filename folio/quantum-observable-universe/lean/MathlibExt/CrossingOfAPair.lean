import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Module

/-!
# The crossing of a strand that pairs with itself

`P₁`, `P₂` are the cup followed by the cap at the places `1, 2` and `2, 3` of three strands, with loop value `d`. The crossing is
`a + b P`. If a strand slides past the cup, then `a b = 1` and `d = -(a² + b²)`. So the crossing is `a` on one part and `-b³` on the
other, and its square on the cup is `b⁶`.

`unimodular_collapse`: if the two values are also `s` and `-s⁻¹`, then `s² = 1`.
-/

namespace MathlibExt.CrossingOfAPair

variable {R B : Type*} [CommRing R] [Ring B] [Algebra R B]

/-- **Sliding past the cup fixes the crossing.** -/
theorem slide {a b d : R} {P₁ P₂ : B} (h1 : P₁ * P₁ = d • P₁) (h2 : P₂ * P₂ = d • P₂) (h212 : P₂ * P₁ * P₂ = P₂)
    (slides : (a • (1 : B) + b • P₂) * (a • (1 : B) + b • P₁) * P₂ = P₁ * P₂)
    (faithful : ∀ x : R, x • P₂ = 0 → x = 0) (reg : ∀ x : R, x * (d ^ 2 - 1) = 0 → x = 0) :
    a * b = 1 ∧ d = -(a ^ 2 + b ^ 2) := by
  have key : (a * b - 1) • (P₁ * P₂) + (a ^ 2 + a * b * d + b ^ 2) • P₂ = 0 := by
    have e : (a • (1 : B) + b • P₂) * (a • (1 : B) + b • P₁) * P₂ =
        (a * a) • P₂ + (a * b) • (P₁ * P₂) + (b * a) • (P₂ * P₂) + (b * b) • (P₂ * P₁ * P₂) := by
      simp only [add_mul, mul_add, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, smul_add, smul_smul, mul_assoc]
      module
    rw [e, h2, h212, smul_smul] at slides
    rw [← sub_eq_zero] at slides
    rw [← slides]
    module
  have k1 : (a * b - 1) + (a ^ 2 + a * b * d + b ^ 2) * d = 0 := by
    apply faithful
    have := congrArg (P₂ * ·) key
    simp only [mul_add, mul_smul_comm, ← mul_assoc, h212, h2, mul_zero, smul_smul] at this
    rw [add_smul]; exact this
  have k2 : (a * b - 1) * d + (a ^ 2 + a * b * d + b ^ 2) = 0 := by
    apply faithful
    have := congrArg (fun x => P₂ * (P₁ * x)) key
    simp only [mul_add, mul_smul_comm, ← mul_assoc, h1, mul_zero, smul_mul_assoc, smul_smul] at this
    simp only [h212] at this
    rw [add_smul]; exact this
  have hab : a * b - 1 = 0 := reg _ (by linear_combination d * k2 - k1)
  exact ⟨by linear_combination hab, by linear_combination k2 - 2 * d * hab⟩

/-- The value of the crossing on the cup, and its square. -/
theorem on_cup {a b d : R} (h : a * b = 1) (hd : d = -(a ^ 2 + b ^ 2)) :
    a + b * d = -b ^ 3 ∧ (a + b * d) ^ 2 = b ^ 6 := by
  have e : a + b * d = -b ^ 3 := by rw [hd]; linear_combination -a * h
  exact ⟨e, by rw [e]; ring⟩

/-- **The values `s` and `-s⁻¹` are impossible unless `s² = 1`.** -/
theorem unimodular_collapse {a b d s t : R} (hst : s * t = 1) (h : a * b = 1) (hd : d = -(a ^ 2 + b ^ 2))
    (hs : a = s) (ht : a + b * d = -t) : s ^ 2 = 1 := by
  rw [(on_cup h hd).1] at ht
  subst hs
  have hb : b = t := by linear_combination t * h - b * hst
  subst hb
  have h3 : b ^ 2 = 1 := by linear_combination -a * ht - (b ^ 2 - 1) * hst
  linear_combination (a * b + 1) * h - a ^ 2 * h3

/-- The same with the two values exchanged. -/
theorem unimodular_collapse_swap {a b d s t : R} (hst : s * t = 1) (h : a * b = 1) (hd : d = -(a ^ 2 + b ^ 2))
    (ha : a = -t) (hs : a + b * d = s) : s ^ 2 = 1 := by
  rw [(on_cup h hd).1] at hs
  subst ha
  have hb : b = -s := by linear_combination -b * hst - s * h
  have h3 : s ^ 3 = s := by rw [hb] at hs; linear_combination hs
  linear_combination t * h3 - (s ^ 2 - 1) * hst

/-- **The square on the cup for a crossing `r g` with `(g - q) (g + q⁻¹) = 0`**: if the cup has the value `-r q⁻¹`, where `p` is
`q⁻¹`, then the square is `(r² q) q⁻³`. -/
theorem sq_on_cup {a b d r q p : R} (hq : q * p = 1)
    (hv : a + b * d = -(r * p)) : (a + b * d) ^ 2 = r ^ 2 * q * p ^ 3 := by
  rw [hv]; linear_combination -(r ^ 2 * p ^ 2) * hq

/-- The scale: `(r² q)² = 1`. -/
theorem scale_sq {a b d r q p : R} (hq : q * p = 1) (h : a * b = 1) (hd : d = -(a ^ 2 + b ^ 2)) (hs : a = r * q)
    (hv : a + b * d = -(r * p)) : (r ^ 2 * q) ^ 2 = 1 := by
  rw [(on_cup h hd).1] at hv
  have hb : b ^ 3 = r * p := by linear_combination -hv
  have e : a ^ 3 * b ^ 3 = 1 := by rw [← mul_pow, h, one_pow]
  rw [hb, hs] at e
  linear_combination e - r ^ 4 * q ^ 2 * hq

end MathlibExt.CrossingOfAPair
