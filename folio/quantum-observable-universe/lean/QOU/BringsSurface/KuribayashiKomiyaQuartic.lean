/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.BringsSurface.ReyesCaroccaWeierstrass
import Mathlib.RingTheory.MvPolynomial.Homogeneous
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# The Kuribayashi–Komiya quartic: algebra

The quartic `x⁴ + y⁴ + z⁴ + t (x²y² + y²z² + z²x²) = 0` is smooth for `t ∉ {-1, 2, -2}`, over every integral domain with `2 ≠ 0`. It lies over
the conic `X² + Y² + Z² + t (XY + YZ + ZX) = 0` by the squares of the coordinates; `tangent_line` is about the tangent of this conic at its
point `[0 : r : 1]`.
-/

open MvPolynomial

namespace KuribayashiKomiya

open QOU.BringsSurface.ReyesCaroccaWeierstrass

variable {k : Type*} [CommRing k] [IsDomain k] {t x y z : k}

/-- The quartic `x⁴ + y⁴ + z⁴ + t (x²y² + y²z² + z²x²) = 0` has no singular point when `2 ≠ 0` and `t ∉ {-1, 2, -2}`. -/
theorem eq_zero_of_gradient (h2 : (2 : k) ≠ 0) (ht : t ≠ -1 ∧ t ≠ 2 ∧ t ≠ -2) (hx : x * (2 * x ^ 2 + t * (y ^ 2 + z ^ 2)) = 0)
    (hy : y * (2 * y ^ 2 + t * (x ^ 2 + z ^ 2)) = 0) (hz : z * (2 * z ^ 2 + t * (x ^ 2 + y ^ 2)) = 0) : x = 0 ∧ y = 0 ∧ z = 0 := by
  have t1 : 1 + t ≠ 0 := fun h => ht.1 (by linear_combination h)
  have t2 : 2 - t ≠ 0 := fun h => ht.2.1 (by linear_combination -h)
  have t3 : 2 + t ≠ 0 := fun h => ht.2.2 (by linear_combination h)
  have two : ∀ {a b : k}, a * (2 * a ^ 2 + t * b ^ 2) = 0 → b * (2 * b ^ 2 + t * a ^ 2) = 0 → a = 0 ∧ b = 0 := fun {a b} ha hb => by
    have one : ∀ {c : k}, 2 * c ^ 3 = 0 → c = 0 := fun h => pow_eq_zero_iff three_ne_zero |>.1 ((mul_eq_zero.1 h).resolve_left h2)
    by_cases a0 : a = 0
    · exact ⟨a0, one (by rw [a0] at hb; linear_combination hb)⟩
    by_cases b0 : b = 0
    · exact ⟨one (by rw [b0] at ha; linear_combination ha), b0⟩
    have e1 := (mul_eq_zero.1 ha).resolve_left a0
    have e2 := (mul_eq_zero.1 hb).resolve_left b0
    exact absurd (show (2 - t) * ((2 + t) * a ^ 2) = 0 by linear_combination 2 * e1 - t * e2)
      (mul_ne_zero t2 (mul_ne_zero t3 (pow_ne_zero 2 a0)))
  by_cases x0 : x = 0
  · subst x0
    obtain ⟨h3, h4⟩ := two (a := y) (b := z) (by linear_combination hy) (by linear_combination hz)
    exact ⟨rfl, h3, h4⟩
  by_cases y0 : y = 0
  · subst y0
    obtain ⟨h3, h4⟩ := two (a := x) (b := z) (by linear_combination hx) (by linear_combination hz)
    exact ⟨h3, rfl, h4⟩
  by_cases z0 : z = 0
  · subst z0
    obtain ⟨h3, h4⟩ := two (a := x) (b := y) (by linear_combination hx) (by linear_combination hy)
    exact ⟨h3, h4, rfl⟩
  have e1 := (mul_eq_zero.1 hx).resolve_left x0
  have e2 := (mul_eq_zero.1 hy).resolve_left y0
  have e3 := (mul_eq_zero.1 hz).resolve_left z0
  exact absurd (show 2 * ((1 + t) * ((2 - t) * x ^ 2)) = 0 by linear_combination (2 + 2 * t) * e1 - t * (e1 + e2 + e3))
    (mul_ne_zero h2 (mul_ne_zero t1 (mul_ne_zero t2 (pow_ne_zero 2 x0))))

variable {r X Y Z : k}

/-- The constant of the tangent line is not zero. -/
theorem const_ne_zero (ht : t ≠ -1 ∧ t ≠ 2 ∧ t ≠ -2) (hr : r ^ 2 + t * r + 1 = 0) :
    r ≠ 0 ∧ r - 1 ≠ 0 ∧ (r ^ 2 + 1) ^ 2 + r * (r - 1) ^ 2 ≠ 0 := by
  have r0 : r ≠ 0 := fun h => one_ne_zero (α := k) (by rw [h] at hr; linear_combination hr)
  refine ⟨r0, fun h => ht.2.2 ?_, fun h => ?_⟩
  · obtain rfl : r = 1 := by linear_combination h
    linear_combination hr
  · have h1 : r ^ 2 * ((t - 2) * (t + 1)) = 0 := by
      linear_combination h + (t * r - (r ^ 2 + 1) - r) * hr
    rcases mul_eq_zero.1 ((mul_eq_zero.1 h1).resolve_left (pow_ne_zero 2 r0)) with h2 | h2
    · exact ht.2.1 (by linear_combination h2)
    · exact ht.1 (by linear_combination h2)

/-- The tangent line of the conic `X² + Y² + Z² + t (XY + YZ + ZX) = 0` at its point `[0 : r : 1]` meets the conic only there. -/
theorem tangent_line (ht : t ≠ -1 ∧ t ≠ 2 ∧ t ≠ -2) (hr : r ^ 2 + t * r + 1 = 0) (hQ : X ^ 2 + Y ^ 2 + Z ^ 2 + t * (X * Y + Y * Z + Z * X) = 0)
    (hM : (r - 1) * (Y - r * Z) - (r ^ 2 + 1) * X = 0) : X = 0 ∧ Y = r * Z := by
  obtain ⟨r0, r1, hK⟩ := const_ne_zero ht hr
  have h1 : ((r ^ 2 + 1) ^ 2 + r * (r - 1) ^ 2) * X ^ 2 = 0 := by
    linear_combination (r - 1) ^ 2 * r * hQ - (r - 1) ^ 2 * (X * Y + Y * Z + Z * X) * hr - ((r - 1) * (r * Y - Z) + (r ^ 2 + 1) * X) * hM
  have h2 : X = 0 := pow_eq_zero_iff two_ne_zero |>.1 ((mul_eq_zero.1 h1).resolve_left hK)
  refine ⟨h2, sub_eq_zero.1 ((mul_eq_zero.1 (show (r - 1) * (Y - r * Z) = 0 by linear_combination hM + (r ^ 2 + 1) * h2)).resolve_left r1)⟩

/-- The equation of the quartic as a family with one member. -/
noncomputable def kkFamily (t : ℂ) (_ : Fin 1) : MvPolynomial (Fin 3) ℂ := kkQuartic t

theorem range_kkFamily (t : ℂ) : Set.range (kkFamily t) = {kkQuartic t} := Set.range_const

theorem eval_kkQuartic (t : ℂ) (v : Fin 3 → ℂ) : eval v (kkQuartic t) =
    v 0 ^ 4 + v 1 ^ 4 + v 2 ^ 4 + t * (v 0 ^ 2 * v 1 ^ 2 + v 1 ^ 2 * v 2 ^ 2 + v 2 ^ 2 * v 0 ^ 2) := by simp [kkQuartic]

theorem kkFamily_homogeneous (t : ℂ) (j : Fin 1) : ∃ d, (kkFamily t j).IsHomogeneous d := by
  have h : ∀ i : Fin 3, (X i ^ 4 : MvPolynomial (Fin 3) ℂ).IsHomogeneous 4 := fun i => by simpa using (isHomogeneous_X ℂ i).pow 4
  have h' : ∀ i j : Fin 3, (X i ^ 2 * X j ^ 2 : MvPolynomial (Fin 3) ℂ).IsHomogeneous 4 := fun i j => by
    simpa using ((isHomogeneous_X ℂ i).pow 2).mul ((isHomogeneous_X ℂ j).pow 2)
  exact ⟨4, (((h 0).add (h 1)).add (h 2)).add (by simpa using (isHomogeneous_C _ t).mul (((h' 0 1).add (h' 1 2)).add (h' 2 0)))⟩

end KuribayashiKomiya
