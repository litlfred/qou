import Mathlib.Tactic

set_option autoImplicit false

/-!
# U-1's factor `q` has no Hecke reason: the parity no-go (T9)

Issue #11264, bean `qou-b7w0`. Preregistration:
`docs/audits/2026-12-04-electron-closure-unit-preregistration.md`; results:
`docs/audits/2026-12-04-e0-pole-in-decay.md` (T7–T9).

Convention D: `σ² = hσ + 1`, `h = q − q⁻¹`, Markov parameter `z = q³/(q²+1)`. The sign
automorphism `θ : σᵢ ↦ −σᵢ, q ↦ −q` preserves the Hecke relation, and the Markov trace of a word of
length `ℓ` satisfies `tr(w)(−q) = (−1)^ℓ tr(w)(q)` (checked exactly in
`computations/qbeta/e0_closure_unit_parity_probe.py`). Call `f` **θ-homogeneous** if
`f(−x) = s·f(x)` with `s = ±1`.

## What is proved (no measured value enters)

1. `parity_simple_zero_forces_zero_at_neg_one`: if `w` is θ-homogeneous and `w = (x−1)·g`, then
   `g(−1) = 0`.
2. `u1_leftover_not_from_homogeneous`: so U-1's leftover `g = id` (`E₀ = m_e/(q(q−1))`) is the
   leftover of no θ-homogeneous weight.
3. `u1_weight_not_homogeneous`: the U-1 weight `x(x−1)` itself is not θ-homogeneous.
4. `u1_parity_sectors`: `1/(x(x−1)) = 1/(x²−1) + 1/(x(x²−1))`, the even and odd sectors of the
   resolvent `Σ_{k≥2} x^{−k}`; each sector has the θ-homogeneous pole `x² − 1`.
5. `closure_channel_odd`: the electron's closure rewrite channel `h z²` is odd, so the T5 unit
   `m_e/(h z²)` is θ-homogeneous; its leftover `g` vanishes at `−1` as item 1 requires.

Reading: the factor `q` in U-1 appears only by adding the two parity sectors with weights `1` and
`q⁻¹`. No single Hecke/Markov quantity of convention D produces it.

**Ground ring**: `ℚ` (functions `ℚ → ℚ`; items 4–5 away from the poles).
-/

namespace QOU.Observations.E0ParityNoGo

/-! Over any commutative ring `K` (the corpus reads `K = ℚ`); `1 / y` is `Ring.inverse y`, the
inverse of a unit, and `y ≠ 0` reads `IsUnit y`. -/

variable {K : Type*} [CommRing K]

private theorem inverse_eq_of_mul_eq_one {a b : K} (h : a * b = 1) : Ring.inverse a = b :=
  Ring.inverse_unit (⟨a, b, h, by rw [mul_comm]; exact h⟩ : Kˣ)

/-- `Ring.inverse (−y) = −Ring.inverse y`. -/
theorem inverse_neg (y : K) : Ring.inverse (-y) = -Ring.inverse y := by
  by_cases h : IsUnit y
  · exact inverse_eq_of_mul_eq_one (by rw [neg_mul_neg]; exact Ring.mul_inverse_cancel _ h)
  · rw [Ring.inverse_non_unit _ (fun h' => h (by simpa using h'.neg)), Ring.inverse_non_unit _ h,
      neg_zero]

/-- θ-homogeneity of a function of `q`. -/
def ThetaHomogeneous (w : K → K) : Prop :=
  ∃ s : K, (s = 1 ∨ s = -1) ∧ ∀ x, w (-x) = s * w x

/-- A θ-homogeneous weight with a simple factor `(x − 1)` has leftover vanishing at `−1`
(`2` a unit; over `ℚ` automatic). -/
theorem parity_simple_zero_forces_zero_at_neg_one (h2 : IsUnit (2 : K)) (w g : K → K)
    (hw : ThetaHomogeneous w) (hfac : ∀ x, w x = (x - 1) * g x) : g (-1) = 0 := by
  obtain ⟨s, _, hpar⟩ := hw
  have h1 : w 1 = 0 := by rw [hfac]; ring
  have hm : w (-1) = 0 := by rw [hpar 1, h1, mul_zero]
  have : (-1 - 1 : K) * g (-1) = 0 := by rw [← hfac]; exact hm
  have e2 := Ring.mul_inverse_cancel _ h2
  linear_combination (-Ring.inverse (2 : K)) * this - g (-1) * e2

/-- U-1's leftover `g = id` is not the leftover of any θ-homogeneous weight. -/
theorem u1_leftover_not_from_homogeneous [Nontrivial K] (h2 : IsUnit (2 : K)) (w : K → K)
    (hfac : ∀ x, w x = (x - 1) * x) : ¬ ThetaHomogeneous w := by
  intro hw
  have := parity_simple_zero_forces_zero_at_neg_one h2 w id hw (by intro x; simp [hfac x])
  simp at this

/-- The U-1 weight `x(x−1)` is not θ-homogeneous. -/
theorem u1_weight_not_homogeneous [Nontrivial K] (h2 : IsUnit (2 : K)) :
    ¬ ThetaHomogeneous (fun x : K => x * (x - 1)) :=
  u1_leftover_not_from_homogeneous h2 _ (by intro x; ring)

/-- The resolvent `1/(x(x−1))` is the sum of its even and odd parity sectors. -/
theorem u1_parity_sectors (x : K) (hx : IsUnit x) (h1 : IsUnit (x - 1)) (h2 : IsUnit (x + 1)) :
    Ring.inverse (x * (x - 1)) = Ring.inverse (x ^ 2 - 1) + Ring.inverse (x * (x ^ 2 - 1)) := by
  have ex := Ring.mul_inverse_cancel _ hx
  have e1 := Ring.mul_inverse_cancel _ h1
  have e2 := Ring.mul_inverse_cancel _ h2
  rw [show x ^ 2 - 1 = (x - 1) * (x + 1) by ring]
  simp only [Ring.mul_inverse_rev]
  linear_combination (-(Ring.inverse (x - 1))*(Ring.inverse (x + 1)) +
      (Ring.inverse (x - 1)) - (Ring.inverse (x + 1))) * ex + ((Ring.inverse x)*(Ring.inverse (x +
      1)) - (Ring.inverse x) + (Ring.inverse (x + 1))) * e1 +
      ((Ring.inverse x) - (Ring.inverse (x - 1))) * e2

/-- Each parity sector is θ-homogeneous: the even sector is even. -/
theorem even_sector_even (x : K) : Ring.inverse ((-x) ^ 2 - 1) = Ring.inverse (x ^ 2 - 1) := by
  rw [neg_sq]

/-- The odd sector is odd. -/
theorem odd_sector_odd (x : K) :
    Ring.inverse ((-x) * ((-x) ^ 2 - 1)) = -Ring.inverse (x * (x ^ 2 - 1)) := by
  rw [neg_sq, neg_mul, inverse_neg]

/-- The electron's closure rewrite channel `h z²` (convention D). -/
noncomputable def closureChannel (x : K) : K :=
  (x - Ring.inverse x) * (x ^ 3 * Ring.inverse (x ^ 2 + 1)) ^ 2

/-- `h z²` is odd, so the T5 closure unit is θ-homogeneous. -/
theorem closure_channel_odd (x : K) : closureChannel (-x) = -closureChannel x := by
  unfold closureChannel
  rw [inverse_neg, neg_sq]
  ring

/-- `h z² = (x − 1)·g` with `g = x⁵(x+1)/(x²+1)²`, and `g(−1) = 0`. -/
theorem closure_channel_factor (x : K) (hx : IsUnit x) (hA : IsUnit (x ^ 2 + 1)) :
    closureChannel x = (x - 1) * (x ^ 5 * (x + 1) * Ring.inverse ((x ^ 2 + 1) ^ 2)) := by
  have ex := Ring.mul_inverse_cancel _ hx
  have eA := Ring.mul_inverse_cancel _ hA
  unfold closureChannel
  rw [← Ring.inverse_pow]
  linear_combination (-(Ring.inverse (x ^ 2 + 1))^2*x^5) * ex

theorem closure_leftover_at_neg_one :
    ((-1 : ℚ) ^ 5 * ((-1) + 1) / ((-1) ^ 2 + 1) ^ 2) = 0 := by norm_num

end QOU.Observations.E0ParityNoGo

-- Ref: [leitner2026] nuclear-interactions/energy-scale-planck (rem:energy-scale-planck)
