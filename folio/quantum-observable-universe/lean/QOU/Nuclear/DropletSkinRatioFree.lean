import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The droplet form of the symmetry energy, and its free surface ratio

Share an asymmetry `D = x + y` of a nucleus with `A = n³` nucleons between the volume (`x`) and the
surface (`y`), at the cost `a_v x² / n³ + a_s y² / n²` with `a_v, a_s > 0`. Cleared of `n³` the cost
is `a_v x² + n a_s y²`.

* `skin_split_identity`: `(a_v + n a_s)(a_v x² + n a_s y²) = n a_v a_s (x + y)² + (a_v x − n a_s y)²`.
* `skin_split_min`: so the least cost at fixed `D` is `n a_v a_s D² / (a_v + n a_s)`, reached exactly
  when `a_v x = n a_s y`. With `κ = a_v / a_s` this is `a_v D² / (1 + κ / n)`, the droplet form.
* `skin_split_attained`: such a split exists.
* `skin_ratio_free`: every `κ > 0` is the ratio of two positive stiffnesses, and two different ratios
  give different least costs as soon as `D ≠ 0`. So the form does not fix the ratio.

Everything is over a commutative ring, ordered where an inequality is stated. Bean qou-9gk7.

-- Ref: [myers-swiatecki1969] Ann. Phys. 55 (1969), 395-505.
-- Ref: [danielewicz2003] Nucl. Phys. A 727 (2003), 233-268.
-/

namespace QOU.Nuclear.DropletSkinRatioFree

variable {R : Type*} [CommRing R]

/-- Cost of a split `(x, y)` of the asymmetry between volume and surface, times `A = n³`. -/
def splitCost (av as n x y : R) : R := av * x ^ 2 + n * as * y ^ 2

/-- The cost of a split is the droplet cost plus a square. -/
theorem skin_split_identity (av as n x y : R) :
    (av + n * as) * splitCost av as n x y =
      n * av * as * (x + y) ^ 2 + (av * x - n * as * y) ^ 2 := by
  unfold splitCost
  ring

/-- The cheapest split exists: `(a_v + n a_s) d` is the sum of `x = n a_s d` and `y = a_v d`, and these
satisfy `a_v x = n a_s y`. -/
theorem skin_split_attained (av as n d : R) :
    n * as * d + av * d = (av + n * as) * d ∧ av * (n * as * d) = n * as * (av * d) :=
  ⟨by ring, by ring⟩

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- **The droplet form is the least cost.** At fixed `D = x + y` the cost is at least
`n a_v a_s D² / (a_v + n a_s)`, with equality exactly when `a_v x = n a_s y`. -/
theorem skin_split_min (av as n x y : R) :
    n * av * as * (x + y) ^ 2 ≤ (av + n * as) * splitCost av as n x y ∧
      ((av + n * as) * splitCost av as n x y = n * av * as * (x + y) ^ 2 ↔
        av * x = n * as * y) := by
  rw [skin_split_identity]
  refine ⟨by linarith [sq_nonneg (av * x - n * as * y)], ?_, fun h => ?_⟩
  · intro h
    have h0 : (av * x - n * as * y) ^ 2 = 0 := by linarith
    exact sub_eq_zero.mp (pow_eq_zero_iff (two_ne_zero)|>.mp h0)
  · rw [h]; ring

/-- **Every surface ratio occurs, and different ratios give different energies.** For each `κ > 0`
and each surface stiffness `a_s > 0` the volume stiffness `κ a_s` is positive, and the least cost `E`
then satisfies `(κ + n) E = n (κ a_s) D²`. At one volume stiffness `a_v > 0` and `D ≠ 0`, if `E₁, E₂`
satisfy `(κᵢ + n) Eᵢ = n a_v D²` with `κ₁ < κ₂`, then `E₂ < E₁`. -/
theorem skin_ratio_free (n : R) (hn : 0 < n) :
    (∀ κ as : R, 0 < κ → 0 < as → 0 < κ * as ∧ ∀ D E : R,
      (κ * as + n * as) * E = n * (κ * as) * as * D ^ 2 → (κ + n) * E = n * (κ * as) * D ^ 2) ∧
    ∀ av D κ₁ κ₂ E₁ E₂ : R, 0 < av → D ≠ 0 → 0 < κ₁ → κ₁ < κ₂ →
      (κ₁ + n) * E₁ = n * av * D ^ 2 → (κ₂ + n) * E₂ = n * av * D ^ 2 → E₂ < E₁ := by
  refine ⟨fun κ as hκ ha => ⟨mul_pos hκ ha, fun D E h => ?_⟩, ?_⟩
  · refine mul_left_cancel₀ (ne_of_gt ha) ?_
    linear_combination h
  · intro av D κ₁ κ₂ E₁ E₂ ha hD h1 h12 e1 e2
    have hpos : 0 < n * av * D ^ 2 := mul_pos (mul_pos hn ha) (sq_pos_of_ne_zero hD)
    have k1 : 0 < κ₁ + n := add_pos h1 hn
    have k2 : 0 < κ₂ + n := by linarith
    have hE1 : 0 < E₁ := by
      refine pos_of_mul_pos_right (a := κ₁ + n) ?_ k1.le
      rw [e1]; exact hpos
    by_contra hle
    have hle' : E₁ ≤ E₂ := not_lt.mp hle
    have a := mul_le_mul_of_nonneg_left hle' k2.le
    have b := mul_lt_mul_of_pos_right (by linarith : κ₁ + n < κ₂ + n) hE1
    linarith

end QOU.Nuclear.DropletSkinRatioFree
