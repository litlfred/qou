import Mathlib.Algebra.Field.Basic
import Mathlib.Tactic.Abel
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Bloch–Suslin rigidity: the algebraic layer

This file holds the parts of the rigidity argument for the Bloch–Wigner function that
are pure algebra. They are stated over an arbitrary commutative ring `R`, with values in an
arbitrary additive group `A`; "`z ≠ 0`, `z ≠ 1`" becomes "`z` and `1 - z` are units" and `z⁻¹`
becomes `Ring.inverse z`. Over a field these are the same conditions, and the field forms
(`five_term_rearranged`, `two_term`, `cocycle_of_mixed`) are corollaries in one `[Field]` section.
No topology, order or analysis is used.

The analytic steps live in separate files and are named as separate propositions:

* `Regularity.lean`: a continuous five-term solution is `C^∞`.

## Why the analysis cannot be removed

The hypotheses "inversion-odd, conjugation-odd and five-term" are `ℚ`-linear. Every
additive map from the minus part of the pre-Bloch group `𝒫(ℂ)` to `ℝ` satisfies them,
and `B(ℂ) ⊗ ℚ ≅ K₃^ind(ℂ) ⊗ ℚ` has infinite `ℚ`-rank (Borel, Suslin). So a statement of
the form "every solution is a multiple of `D`" needs some regularity hypothesis, and the
proof must contain an analytic step.
-/

namespace QOU.Archimedean.BlochRigidity

section Ring

variable {R : Type*} [CommRing R]

local notation "ri" => Ring.inverse

private theorem ri_eq {a b : R} (h : a * b = 1) : ri a = b := by
  have ha : IsUnit a := isUnit_of_mul_eq_one a b h
  calc ri a = ri a * (a * b) := by rw [h, mul_one]
    _ = b := by rw [← mul_assoc, Ring.inverse_mul_cancel a ha, one_mul]

variable {A : Type*} [AddCommGroup A]

/-- **The rearranged five-term relation, over a commutative ring.** If `φ : R → A` is
inversion-odd on `{z : z, 1 - z units}` and satisfies Suslin's five-term relation (with the ring
inverse), then `φ x = φ y - φ (y x⁻¹) - φ ((1 - y⁻¹)(1 - x⁻¹)⁻¹) + φ ((1 - y)(1 - x)⁻¹)`. -/
theorem five_term_rearrangedR {φ : R → A}
    (hinv : ∀ z : R, IsUnit z → IsUnit (1 - z) → φ (ri z) = -φ z)
    (h5 : ∀ x y : R, IsUnit x → IsUnit (1 - x) → IsUnit y → IsUnit (1 - y) → IsUnit (x - y) →
      φ x - φ y + φ (y * ri x) - φ ((1 - ri x) * ri (1 - ri y)) + φ ((1 - x) * ri (1 - y)) = 0)
    {x y : R} (hx0 : IsUnit x) (hx1 : IsUnit (1 - x)) (hy0 : IsUnit y) (hy1 : IsUnit (1 - y))
    (hxy : IsUnit (x - y)) :
    φ x = φ y - φ (y * ri x) - φ ((1 - ri y) * ri (1 - ri x)) + φ ((1 - y) * ri (1 - x)) := by
  have Ex := Ring.mul_inverse_cancel x hx0
  have Ey := Ring.mul_inverse_cancel y hy0
  have Ex1 := Ring.mul_inverse_cancel _ hx1
  have Ey1 := Ring.mul_inverse_cancel _ hy1
  have hux : IsUnit (1 - ri x) := by
    rw [show 1 - ri x = -((1 - x) * ri x) by linear_combination -Ex]
    exact (hx1.mul hx0.ring_inverse).neg
  have huy : IsUnit (1 - ri y) := by
    rw [show 1 - ri y = -((1 - y) * ri y) by linear_combination -Ey]
    exact (hy1.mul hy0.ring_inverse).neg
  have EX := Ring.mul_inverse_cancel _ hux
  have EY := Ring.mul_inverse_cancel _ huy
  have ha0 : IsUnit ((1 - ri y) * ri (1 - ri x)) := huy.mul hux.ring_inverse
  have ha1 : IsUnit (1 - (1 - ri y) * ri (1 - ri x)) := by
    rw [show 1 - (1 - ri y) * ri (1 - ri x) = (x - y) * ri x * ri y * ri (1 - ri x) by
      linear_combination -EX - (ri (1 - ri x) * ri y) * Ex + (ri (1 - ri x) * ri x) * Ey]
    exact ((hxy.mul hx0.ring_inverse).mul hy0.ring_inverse).mul hux.ring_inverse
  have ria : ri ((1 - ri y) * ri (1 - ri x)) = (1 - ri x) * ri (1 - ri y) :=
    ri_eq (by linear_combination ((1 - ri x) * ri (1 - ri x)) * EY + EX)
  have hb0 : IsUnit ((1 - y) * ri (1 - x)) := hy1.mul hx1.ring_inverse
  have hb1 : IsUnit (1 - (1 - y) * ri (1 - x)) := by
    rw [show 1 - (1 - y) * ri (1 - x) = -((x - y) * ri (1 - x)) by linear_combination -Ex1]
    exact (hxy.mul hx1.ring_inverse).neg
  have rib : ri ((1 - y) * ri (1 - x)) = (1 - x) * ri (1 - y) :=
    ri_eq (by linear_combination ((1 - x) * ri (1 - x)) * Ey1 + Ex1)
  have e := h5 x y hx0 hx1 hy0 hy1 hxy
  have ea := hinv _ ha0 ha1
  have eb := hinv _ hb0 hb1
  rw [ria] at ea
  rw [rib] at eb
  rw [ea, eb] at e
  calc φ x = φ x - (φ x - φ y + φ (y * ri x) - -φ ((1 - ri y) * ri (1 - ri x))
        + -φ ((1 - y) * ri (1 - x))) := by rw [e, sub_zero]
    _ = _ := by abel

/-- **The two-term relation is algebraic, over a commutative ring.** Inversion oddness and the
five-term relation give `3 • (φ t + φ (1 - t)) = 0` when `t`, `1 - t`, `t - 2` and `t² - t + 1`
are units. The proof sums the four five-term instances `(t, (1-t)⁻¹)`, `(t, t/(t-1))`,
`(t, (t-1)/t)`, `(1-t, (1-t)⁻¹)`. -/
theorem two_termR {φ : R → A}
    (hinv : ∀ z : R, IsUnit z → IsUnit (1 - z) → φ (ri z) = -φ z)
    (h5 : ∀ x y : R, IsUnit x → IsUnit (1 - x) → IsUnit y → IsUnit (1 - y) → IsUnit (x - y) →
      φ x - φ y + φ (y * ri x) - φ ((1 - ri x) * ri (1 - ri y)) + φ ((1 - x) * ri (1 - y)) = 0)
    {t : R} (ht0 : IsUnit t) (ht1 : IsUnit (1 - t)) (ht2 : IsUnit (t - 2))
    (ht6 : IsUnit (t ^ 2 - t + 1)) :
    3 • (φ t + φ (1 - t)) = 0 := by
  have E0 := Ring.mul_inverse_cancel t ht0
  have E1 := Ring.mul_inverse_cancel _ ht1
  have ht1' : IsUnit (t - 1) := by rw [show t - 1 = -(1 - t) by ring]; exact ht1.neg
  have V := Ring.mul_inverse_cancel _ ht1'
  have hu := ht0.ring_inverse
  have hv := ht1'.ring_inverse
  have hw := ht1.ring_inverse
  have h1t : IsUnit (1 - (1 - t)) := by rw [sub_sub_cancel]; exact ht0
  have hw1 : IsUnit (1 - ri (1 - t)) := by
    rw [show 1 - ri (1 - t) = -t * ri (1 - t) by linear_combination -E1]; exact ht0.neg.mul hw
  have hA4 : IsUnit ((t - 1) * ri t) := ht1'.mul hu
  have hA4' : IsUnit (1 - (t - 1) * ri t) := by
    rw [show 1 - (t - 1) * ri t = ri t by linear_combination -E0]; exact hu
  -- inverses that occur
  have iw : ri (ri (1 - t)) = 1 - t := ri_eq (by rw [mul_comm]; exact E1)
  have k : ri (1 - ri (1 - t)) = -(1 - t) * ri t := ri_eq (by linear_combination E0 + ri t * E1)
  have iA4 : ri ((t - 1) * ri t) = t * ri (t - 1) :=
    ri_eq (by linear_combination ((t - 1) * ri (t - 1)) * E0 + V)
  have j1 : ri (t * ri (t - 1)) = (t - 1) * ri t :=
    ri_eq (by linear_combination ((t - 1) * ri (t - 1)) * E0 + V)
  have j2 : ri (1 - (t - 1) * ri t) = t := ri_eq (by linear_combination (-(t - 1)) * E0)
  have j3 : ri (1 - t * ri (t - 1)) = -(t - 1) := ri_eq (by linear_combination t * V)
  -- inversion oddness at the arguments that occur
  have hinvW : φ (ri (1 - t)) = -φ (1 - t) := hinv _ ht1 h1t
  have hinvA1 : φ (ri (t * (1 - t))) = -φ (t * (1 - t)) :=
    hinv _ (ht0.mul ht1) (by rw [show 1 - t * (1 - t) = t ^ 2 - t + 1 by ring]; exact ht6)
  have hinvA4 : φ (t * ri (t - 1)) = -φ ((t - 1) * ri t) := by rw [← iA4]; exact hinv _ hA4 hA4'
  have hinvA7 : φ (ri ((t - 1) ^ 2)) = -φ ((t - 1) ^ 2) :=
    hinv _ (ht1'.pow 2) (by
      rw [show 1 - (t - 1) ^ 2 = -(t * (t - 2)) by ring]; exact (ht0.mul ht2).neg)
  -- e1: (t, (1-t)⁻¹)
  have e1 := h5 t (ri (1 - t)) ht0 ht1 hw hw1 (by
    rw [show t - ri (1 - t) = -((t ^ 2 - t + 1) * ri (1 - t)) by linear_combination (-t) * E1]
    exact (ht6.mul hw).neg)
  have r1 : ri (1 - t) * ri t = ri (t * (1 - t)) :=
    (ri_eq (by linear_combination (t * ri t) * E1 + E0)).symm
  have r2 : (1 - ri t) * ri (1 - ri (ri (1 - t))) = (t - 1) * ri t ^ 2 := by
    rw [iw, sub_sub_cancel]; linear_combination (-ri t) * E0
  have r3 : (1 - t) * ri (1 - ri (1 - t)) = -((t - 1) ^ 2 * ri t) := by rw [k]; ring
  rw [r1, r2, r3, hinvA1] at e1
  -- e2: (t, t/(t-1))
  have e2 := h5 t (t * ri (t - 1)) ht0 ht1 (ht0.mul hv) (by
    rw [show 1 - t * ri (t - 1) = -ri (t - 1) by linear_combination -V]; exact hv.neg) (by
    rw [show t - t * ri (t - 1) = t * (t - 2) * ri (t - 1) by linear_combination (-t) * V]
    exact (ht0.mul ht2).mul hv)
  have s1 : t * ri (t - 1) * ri t = ri (t - 1) := by linear_combination ri (t - 1) * E0
  have s2 : (1 - ri t) * ri (1 - ri (t * ri (t - 1))) = t - 1 := by
    rw [j1, j2]; linear_combination -E0
  have s3 : (1 - t) * ri (1 - t * ri (t - 1)) = (t - 1) ^ 2 := by rw [j3]; ring
  rw [s1, s2, s3, hinvA4] at e2
  -- e3: (t, (t-1)/t)
  have e3 := h5 t ((t - 1) * ri t) ht0 ht1 hA4 hA4' (by
    rw [show t - (t - 1) * ri t = (t ^ 2 - t + 1) * ri t by linear_combination (-t) * E0]
    exact ht6.mul hu)
  have p1 : (t - 1) * ri t * ri t = (t - 1) * ri t ^ 2 := by ring
  have p2 : (1 - ri t) * ri (1 - ri ((t - 1) * ri t)) = -((t - 1) ^ 2 * ri t) := by
    rw [iA4, j3]; linear_combination (t - 1) * E0
  have p3 : (1 - t) * ri (1 - (t - 1) * ri t) = t * (1 - t) := by rw [j2]; ring
  rw [p1, p2, p3] at e3
  -- e4: (1-t, (1-t)⁻¹)
  have e4 := h5 (1 - t) (ri (1 - t)) ht1 h1t hw hw1 (by
    rw [show 1 - t - ri (1 - t) = t * (t - 2) * ri (1 - t) by
      linear_combination (-(1 - t)) * E1]
    exact (ht0.mul ht2).mul hw)
  have q1 : ri (1 - t) * ri (1 - t) = ri ((t - 1) ^ 2) :=
    (ri_eq (by linear_combination ((1 - t) * ri (1 - t) + 1) * E1)).symm
  have q2 : (1 - ri (1 - t)) * ri (1 - ri (ri (1 - t))) = ri (t - 1) := by
    rw [iw, sub_sub_cancel]
    linear_combination (-ri (1 - t)) * E0 + (ri (t - 1) - ri t) * E1 + ri (1 - t) * V
  have q3 : (1 - (1 - t)) * ri (1 - ri (1 - t)) = t - 1 := by
    rw [k]; linear_combination (-(1 - t)) * E0
  rw [q1, q2, q3, hinvA7] at e4
  rw [hinvW] at e1 e4
  have h := congrArg₂ (· + ·) (congrArg₂ (· + ·) e1 e2) (congrArg₂ (· + ·) e3 e4)
  simp only [add_zero] at h
  rw [← h]
  abel

/-- **The mixed-derivative identity is the cocycle identity, over a commutative ring.** Ring form
of `cocycle_of_mixed`: every `a / b` is `a * Ring.inverse b`, and `x, 1 - x, 1 - y, X, 1 - X,
1 - Y` are units. -/
theorem cocycle_of_mixedR {x y X Y p r s : R}
    (hx0 : IsUnit x) (hy1 : IsUnit (1 - y)) (hX0 : IsUnit X) (hY1 : IsUnit (1 - Y))
    (H : p * (-Y * ri (X ^ 2)) * ri x
        - r * (-Y * ri (X ^ 2 * (1 - Y))) * ((1 - x) * ri (x * (1 - y) ^ 2))
        + s * (-1 * ri (1 - Y)) * ((1 - x) * ri ((1 - y) ^ 2)) = 0) :
    r * ((y * ri x * ((1 - x) * ri (1 - y))) * (Y * ri X * ((1 - X) * ri (1 - Y)))
          * (1 - y * ri x * ((1 - x) * ri (1 - y))) * (1 - Y * ri X * ((1 - X) * ri (1 - Y))))
      = p * ((y * ri x) * (Y * ri X) * (1 - y * ri x) * (1 - Y * ri X)) * ((1 - X) * ri (1 - Y))
        + y * ri x * (s * (((1 - x) * ri (1 - y)) * ((1 - X) * ri (1 - Y))
            * (1 - (1 - x) * ri (1 - y)) * (1 - (1 - X) * ri (1 - Y)))) := by
  have Ex := Ring.mul_inverse_cancel x hx0
  have Ey := Ring.mul_inverse_cancel _ hy1
  have EX := Ring.mul_inverse_cancel X hX0
  have EY := Ring.mul_inverse_cancel _ hY1
  simp only [Ring.mul_inverse_rev, ← Ring.inverse_pow] at H
  linear_combination (-ri (1 - Y)*ri x*y*(X - 1)*(X - Y)*(x - y)) * H + ((ri (1 - Y))*y*(X - 1)*(X*Y^2*(ri X)^2*(ri (1 - Y))*(ri x)*(ri (1 - y))^2*r*x*y - 2*X*Y^2*(ri X)^2*(ri (1 - Y))*(ri x)*(ri (1 - y))^2*r*y + X*Y^2*(ri X)^2*(ri (1 - Y))*(ri (1 - y))^2*r*y + X*Y^2*(ri X)^2*(ri (1 - Y))*(ri (1 - y))*r - X*Y*(ri X)^2*(ri (1 - Y))*(ri x)*(ri (1 - y))^2*r*x + X*Y*(ri X)^2*(ri (1 - Y))*(ri x)*(ri (1 - y))^2*r*y + X*Y*(ri X)^2*(ri (1 - Y))*(ri x)*(ri (1 - y))^2*r - X*Y*(ri X)^2*(ri (1 - Y))*(ri (1 - y))^2*r - X*Y*(ri X)^2*(ri x)*p - X*(ri (1 - Y))*(ri (1 - y))^2*s*y + X*(ri (1 - Y))*(ri (1 - y))^2*s - X*(ri (1 - Y))*(ri (1 - y))*s - Y^2*(ri X)^2*(ri (1 - Y))*(ri x)*(ri (1 - y))^2*r*x*y + Y^2*(ri X)^2*(ri (1 - Y))*(ri x)*(ri (1 - y))^2*r*x + Y^2*(ri X)^2*(ri (1 - Y))*(ri x)*(ri (1 - y))^2*r*y - Y^2*(ri X)^2*(ri (1 - Y))*(ri x)*(ri (1 - y))^2*r - Y^2*(ri X)^2*(ri (1 - Y))*(ri (1 - y))^2*r*y + Y^2*(ri X)^2*(ri (1 - Y))*(ri (1 - y))^2*r - Y^2*(ri X)^2*(ri (1 - Y))*(ri (1 - y))*r + Y^2*(ri X)^2*(ri x)*p + Y*(ri X)*(ri x)*(ri (1 - y))^2*r*x*y - 2*Y*(ri X)*(ri x)*(ri (1 - y))^2*r*y + Y*(ri X)*(ri (1 - y))^2*r*y + Y*(ri X)*(ri (1 - y))*r - Y*(ri (1 - Y))*(ri (1 - y))^2*s*x + Y*(ri (1 - Y))*(ri (1 - y))^2*s*y + Y*(ri (1 - Y))*(ri (1 - y))^2*s + (ri (1 - Y))*(ri (1 - y))^2*s*x - 2*(ri (1 - Y))*(ri (1 - y))^2*s + (ri (1 - Y))*(ri (1 - y))*s - (ri (1 - y))^2*s*x + 2*(ri (1 - y))^2*s - (ri (1 - y))*s)) * Ex + ((ri (1 - Y))*(X - 1)*(-X*Y^2*(ri X)^2*(ri (1 - Y))*(ri x)^2*(ri (1 - y))*r*y - X*Y^2*(ri X)^2*(ri (1 - Y))*(ri x)^2*(ri (1 - y))*r + X*Y^2*(ri X)^2*(ri (1 - Y))*(ri x)^2*r + 2*X*Y^2*(ri X)^2*(ri (1 - Y))*(ri x)*(ri (1 - y))*r*y + 2*X*Y^2*(ri X)^2*(ri (1 - Y))*(ri x)*(ri (1 - y))*r - X*Y^2*(ri X)^2*(ri (1 - Y))*(ri x)*r - X*Y^2*(ri X)^2*(ri (1 - Y))*(ri (1 - y))*r*y - X*Y^2*(ri X)^2*(ri (1 - Y))*(ri (1 - y))*r + X*Y*(ri X)^2*(ri (1 - Y))*(ri x)^2*(ri (1 - y))*r*y + X*Y*(ri X)^2*(ri (1 - Y))*(ri x)^2*(ri (1 - y))*r - X*Y*(ri X)^2*(ri (1 - Y))*(ri x)^2*r - X*Y*(ri X)^2*(ri (1 - Y))*(ri x)*(ri (1 - y))*r*y - 2*X*Y*(ri X)^2*(ri (1 - Y))*(ri x)*(ri (1 - y))*r + X*Y*(ri X)^2*(ri (1 - Y))*(ri x)*r + X*Y*(ri X)^2*(ri (1 - Y))*(ri (1 - y))*r - X*(ri (1 - Y))*(ri x)*(ri (1 - y))*s*y + X*(ri (1 - Y))*(ri (1 - y))*s*y - Y^2*(ri X)^2*(ri (1 - Y))*(ri x)*(ri (1 - y))*r*y + Y^2*(ri X)^2*(ri (1 - Y))*(ri (1 - y))*r*y - Y*(ri X)*(ri x)^2*(ri (1 - y))*r*y - Y*(ri X)*(ri x)^2*(ri (1 - y))*r + Y*(ri X)*(ri x)^2*r + 2*Y*(ri X)*(ri x)*(ri (1 - y))*r*y + 2*Y*(ri X)*(ri x)*(ri (1 - y))*r - Y*(ri X)*(ri x)*r - Y*(ri X)*(ri (1 - y))*r*y - Y*(ri X)*(ri (1 - y))*r + Y*(ri (1 - Y))*(ri x)*(ri (1 - y))*s*y + Y*(ri (1 - Y))*(ri x)*(ri (1 - y))*s - Y*(ri (1 - Y))*(ri x)*s + Y*(ri (1 - Y))*(ri (1 - y))*s*x - Y*(ri (1 - Y))*(ri (1 - y))*s*y - 2*Y*(ri (1 - Y))*(ri (1 - y))*s + Y*(ri (1 - Y))*s - (ri (1 - Y))*(ri x)*(ri (1 - y))*s + (ri (1 - Y))*(ri x)*s - (ri (1 - Y))*(ri (1 - y))*s*x + 2*(ri (1 - Y))*(ri (1 - y))*s - (ri (1 - Y))*s + (ri x)*(ri (1 - y))*s - (ri x)*s + (ri (1 - y))*s*x - 2*(ri (1 - y))*s + s)) * Ey + (Y*(ri (1 - Y))*(X*Y*(ri X)*(ri (1 - Y))*(ri x)^2*(ri (1 - y))^2*r - 2*X*Y*(ri X)*(ri (1 - Y))*(ri x)^2*(ri (1 - y))*r + X*Y*(ri X)*(ri (1 - Y))*(ri x)^2*r - 2*X*Y*(ri X)*(ri (1 - Y))*(ri x)*(ri (1 - y))^2*r + 3*X*Y*(ri X)*(ri (1 - Y))*(ri x)*(ri (1 - y))*r - X*Y*(ri X)*(ri (1 - Y))*(ri x)*r + X*Y*(ri X)*(ri (1 - Y))*(ri (1 - y))^2*r - X*Y*(ri X)*(ri (1 - Y))*(ri (1 - y))*r - X*(ri X)*(ri (1 - Y))*(ri x)^2*(ri (1 - y))^2*r + 2*X*(ri X)*(ri (1 - Y))*(ri x)^2*(ri (1 - y))*r - X*(ri X)*(ri (1 - Y))*(ri x)^2*r + 2*X*(ri X)*(ri (1 - Y))*(ri x)*(ri (1 - y))^2*r - 3*X*(ri X)*(ri (1 - Y))*(ri x)*(ri (1 - y))*r + X*(ri X)*(ri (1 - Y))*(ri x)*r - X*(ri X)*(ri (1 - Y))*(ri (1 - y))^2*r + X*(ri X)*(ri (1 - Y))*(ri (1 - y))*r + X*(ri X)*(ri x)^2*p*y^2 - X*(ri X)*(ri x)*p*y - Y*(ri X)*(ri (1 - Y))*(ri x)^2*(ri (1 - y))^2*r + 2*Y*(ri X)*(ri (1 - Y))*(ri x)^2*(ri (1 - y))*r - Y*(ri X)*(ri (1 - Y))*(ri x)^2*r + 2*Y*(ri X)*(ri (1 - Y))*(ri x)*(ri (1 - y))^2*r - 3*Y*(ri X)*(ri (1 - Y))*(ri x)*(ri (1 - y))*r + Y*(ri X)*(ri (1 - Y))*(ri x)*r - Y*(ri X)*(ri (1 - Y))*(ri (1 - y))^2*r + Y*(ri X)*(ri (1 - Y))*(ri (1 - y))*r + Y*(ri (1 - Y))*(ri x)^2*(ri (1 - y))^2*r - 2*Y*(ri (1 - Y))*(ri x)^2*(ri (1 - y))*r + Y*(ri (1 - Y))*(ri x)^2*r - 2*Y*(ri (1 - Y))*(ri x)*(ri (1 - y))^2*r + 3*Y*(ri (1 - Y))*(ri x)*(ri (1 - y))*r - Y*(ri (1 - Y))*(ri x)*r + Y*(ri (1 - Y))*(ri (1 - y))^2*r - Y*(ri (1 - Y))*(ri (1 - y))*r + (ri X)*(ri (1 - Y))*(ri x)^2*(ri (1 - y))^2*r - 2*(ri X)*(ri (1 - Y))*(ri x)^2*(ri (1 - y))*r + (ri X)*(ri (1 - Y))*(ri x)^2*r - 2*(ri X)*(ri (1 - Y))*(ri x)*(ri (1 - y))^2*r + 3*(ri X)*(ri (1 - Y))*(ri x)*(ri (1 - y))*r - (ri X)*(ri (1 - Y))*(ri x)*r + (ri X)*(ri (1 - Y))*(ri (1 - y))^2*r - (ri X)*(ri (1 - Y))*(ri (1 - y))*r - (ri X)*(ri x)^2*p*y^2 + (ri X)*(ri x)*p*y - (ri (1 - Y))*(ri x)^2*(ri (1 - y))^2*r + 2*(ri (1 - Y))*(ri x)^2*(ri (1 - y))*r - (ri (1 - Y))*(ri x)^2*r + 2*(ri (1 - Y))*(ri x)*(ri (1 - y))^2*r - 3*(ri (1 - Y))*(ri x)*(ri (1 - y))*r + (ri (1 - Y))*(ri x)*r - (ri (1 - Y))*(ri (1 - y))^2*r + (ri (1 - Y))*(ri (1 - y))*r + (ri x)^2*(ri (1 - y))^2*r - 2*(ri x)^2*(ri (1 - y))*r + (ri x)^2*r - 2*(ri x)*(ri (1 - y))^2*r + 3*(ri x)*(ri (1 - y))*r - (ri x)*r + (ri (1 - y))^2*r - (ri (1 - y))*r)) * EX + ((ri (1 - Y))*((ri (1 - y)) - 1)*(X*(ri x)*(ri (1 - y))*s - X*(ri x)*s + X*(ri (1 - y))*s*x - 2*X*(ri (1 - y))*s + X*s + Y*(ri X)*(ri x)^2*(ri (1 - y))*r - Y*(ri X)*(ri x)^2*r - 2*Y*(ri X)*(ri x)*(ri (1 - y))*r + Y*(ri X)*(ri x)*r + Y*(ri X)*(ri (1 - y))*r - Y*(ri x)^2*(ri (1 - y))*r + Y*(ri x)^2*r + 2*Y*(ri x)*(ri (1 - y))*r - Y*(ri x)*r - Y*(ri (1 - y))*r - (ri x)*(ri (1 - y))*s + (ri x)*s - (ri (1 - y))*s*x + 2*(ri (1 - y))*s - s)) * EY

end Ring

section Field

variable {F : Type*} [Field F]

theorem one_sub_inv_ne_zero {x : F} (hx1 : x ≠ 1) : 1 - x⁻¹ ≠ 0 := by
  rw [sub_ne_zero]; intro h; apply hx1; rw [eq_comm, inv_eq_one] at h; exact h

/-- The two "flipped" five-term arguments `(1 - y⁻¹)/(1 - x⁻¹)` and `(1 - y)/(1 - x)` avoid
`0` and `1` whenever `x, y ≠ 1` and `x ≠ y`. -/
theorem flip_args {x y : F} (hx1 : x ≠ 1) (hy1 : y ≠ 1) (hxy : x ≠ y) :
    ((1 - y⁻¹) / (1 - x⁻¹) ≠ 0 ∧ (1 - y⁻¹) / (1 - x⁻¹) ≠ 1) ∧
    ((1 - y) / (1 - x) ≠ 0 ∧ (1 - y) / (1 - x) ≠ 1) := by
  have hx' := one_sub_inv_ne_zero hx1
  have hy' := one_sub_inv_ne_zero hy1
  have hx'' : 1 - x ≠ 0 := sub_ne_zero.2 (Ne.symm hx1)
  have hy'' : 1 - y ≠ 0 := sub_ne_zero.2 (Ne.symm hy1)
  refine ⟨⟨div_ne_zero hy' hx', ?_⟩, ⟨div_ne_zero hy'' hx'', ?_⟩⟩
  · rw [Ne, div_eq_one_iff_eq hx', sub_right_inj, inv_inj]; exact Ne.symm hxy
  · rw [Ne, div_eq_one_iff_eq hx'', sub_right_inj]; exact Ne.symm hxy

variable {A : Type*} [AddCommGroup A]

private theorem ne_one_of_isUnit_sub {z : F} (h : IsUnit (1 - z)) : z ≠ 1 :=
  fun e => h.ne_zero (by rw [e, sub_self])

private theorem one_sub_isUnit {z : F} (h : z ≠ 1) : IsUnit (1 - z) :=
  (sub_ne_zero.2 (Ne.symm h)).isUnit

private theorem hinv_ring {φ : F → A} (hinv : ∀ z : F, z ≠ 0 → z ≠ 1 → φ z⁻¹ = -φ z) :
    ∀ z : F, IsUnit z → IsUnit (1 - z) → φ (Ring.inverse z) = -φ z := fun z h0 h1 => by
  rw [Ring.inverse_eq_inv]; exact hinv z h0.ne_zero (ne_one_of_isUnit_sub h1)

private theorem h5_ring {φ : F → A}
    (h5 : ∀ x y : F, x ≠ 0 → x ≠ 1 → y ≠ 0 → y ≠ 1 → x ≠ y →
      φ x - φ y + φ (y / x) - φ ((1 - x⁻¹) / (1 - y⁻¹)) + φ ((1 - x) / (1 - y)) = 0) :
    ∀ x y : F, IsUnit x → IsUnit (1 - x) → IsUnit y → IsUnit (1 - y) → IsUnit (x - y) →
      φ x - φ y + φ (y * Ring.inverse x) - φ ((1 - Ring.inverse x) * Ring.inverse (1 - Ring.inverse y))
        + φ ((1 - x) * Ring.inverse (1 - y)) = 0 := fun x y hx hx1 hy hy1 hxy => by
  simpa only [Ring.inverse_eq_inv, div_eq_mul_inv] using
    h5 x y hx.ne_zero (ne_one_of_isUnit_sub hx1) hy.ne_zero (ne_one_of_isUnit_sub hy1)
      (sub_ne_zero.1 hxy.ne_zero)

/-- **The rearranged five-term relation.** Over any field, with values in any additive
group: if `φ` is inversion-odd on `F ∖ {0,1}` and satisfies Suslin's five-term relation,
then
`φ x = φ y - φ (y/x) - φ ((1 - y⁻¹)/(1 - x⁻¹)) + φ ((1 - y)/(1 - x))`.
The variable `x` now occurs only in denominators. This is the identity the regularity
argument integrates against a bump function in `y`. Field form of `five_term_rearrangedR`. -/
theorem five_term_rearranged {φ : F → A}
    (hinv : ∀ z : F, z ≠ 0 → z ≠ 1 → φ z⁻¹ = -φ z)
    (h5 : ∀ x y : F, x ≠ 0 → x ≠ 1 → y ≠ 0 → y ≠ 1 → x ≠ y →
      φ x - φ y + φ (y / x) - φ ((1 - x⁻¹) / (1 - y⁻¹)) + φ ((1 - x) / (1 - y)) = 0)
    {x y : F} (hx0 : x ≠ 0) (hx1 : x ≠ 1) (hy0 : y ≠ 0) (hy1 : y ≠ 1) (hxy : x ≠ y) :
    φ x = φ y - φ (y / x) - φ ((1 - y⁻¹) / (1 - x⁻¹)) + φ ((1 - y) / (1 - x)) := by
  simpa only [Ring.inverse_eq_inv, div_eq_mul_inv] using
    five_term_rearrangedR (hinv_ring hinv) (h5_ring h5) hx0.isUnit (one_sub_isUnit hx1)
      hy0.isUnit (one_sub_isUnit hy1) (sub_ne_zero.2 hxy).isUnit

/-- **The two-term relation is algebraic.** Over any field, with values in any additive group:
inversion oddness and the five-term relation give `3 • (φ t + φ (1 - t)) = 0` for `t ≠ 0, 1, 2`
with `t² - t + 1 ≠ 0`. Field form of `two_termR`; the four five-term instances
`(t, (1-t)⁻¹)`, `(t, t/(t-1))`, `(t, (t-1)/t)`, `(1-t, (1-t)⁻¹)` were found by a
linear-algebra search over five-term instances with Möbius-related arguments. -/
theorem two_term {φ : F → A}
    (hinv : ∀ z : F, z ≠ 0 → z ≠ 1 → φ z⁻¹ = -φ z)
    (h5 : ∀ x y : F, x ≠ 0 → x ≠ 1 → y ≠ 0 → y ≠ 1 → x ≠ y →
      φ x - φ y + φ (y / x) - φ ((1 - x⁻¹) / (1 - y⁻¹)) + φ ((1 - x) / (1 - y)) = 0)
    {t : F} (ht0 : t ≠ 0) (ht1 : t ≠ 1) (ht2 : t ≠ 2) (ht6 : t ^ 2 - t + 1 ≠ 0) :
    3 • (φ t + φ (1 - t)) = 0 :=
  two_termR (hinv_ring hinv) (h5_ring h5) ht0.isUnit (one_sub_isUnit ht1)
    (sub_ne_zero.2 ht2).isUnit ht6.isUnit

/-- **The mixed-derivative identity is the cocycle identity (generic field).** Differentiating
the five-term relation once in `y` and once in `x̄` gives a three-term identity in the values
`p, r, s` of the second-derivative coefficient `β` at `a = y/x`, `ab`, `b = (1-x)/(1-y)`. Here `X, Y`
stand for the conjugates of `x, y`. That identity is the nonzero multiple
`x(Y-1) / (y(X-1)(X-Y)(x-y))` of the cocycle identity for `ρ = β·N`, `N(z) = z Z (1-z)(1-Z)`.
Field form of `cocycle_of_mixedR`. -/
theorem cocycle_of_mixed {x y X Y p r s : F}
    (hx0 : x ≠ 0) (_hx1 : x ≠ 1) (hy1 : y ≠ 1) (_hxy : x ≠ y)
    (hX0 : X ≠ 0) (_hX1 : X ≠ 1) (hY1 : Y ≠ 1) (_hXY : X ≠ Y)
    (H : p * (-Y / X ^ 2) * (1 / x)
        - r * (-Y / (X ^ 2 * (1 - Y))) * ((1 - x) / (x * (1 - y) ^ 2))
        + s * (-1 / (1 - Y)) * ((1 - x) / (1 - y) ^ 2) = 0) :
    r * ((y / x * ((1 - x) / (1 - y))) * (Y / X * ((1 - X) / (1 - Y)))
          * (1 - y / x * ((1 - x) / (1 - y))) * (1 - Y / X * ((1 - X) / (1 - Y))))
      = p * ((y / x) * (Y / X) * (1 - y / x) * (1 - Y / X)) * ((1 - X) / (1 - Y))
        + y / x * (s * (((1 - x) / (1 - y)) * ((1 - X) / (1 - Y))
            * (1 - (1 - x) / (1 - y)) * (1 - (1 - X) / (1 - Y)))) := by
  have := cocycle_of_mixedR (p := p) (r := r) (s := s) hx0.isUnit (one_sub_isUnit hy1) hX0.isUnit
    (one_sub_isUnit hY1) (by simpa only [Ring.inverse_eq_inv, div_eq_mul_inv, one_mul] using H)
  simpa only [Ring.inverse_eq_inv, div_eq_mul_inv] using this

end Field

end QOU.Archimedean.BlochRigidity
