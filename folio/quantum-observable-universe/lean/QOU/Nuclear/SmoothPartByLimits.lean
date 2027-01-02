import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Ring.Units
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The smooth part of an energy, without a smoothing order or width

An energy `E R` of a nucleus of radius `R` may have a part that grows in whole powers of `R` and an
oscillating part. Call `E - (v R³ + s R² + c R)` a remainder of order below `R` if it is at most
`ε R` for large `R`, for every `ε > 0`.

* `smoothPart_unique`: `E` has at most one such triple `v, s, c`. So the smooth part with these
  three powers is a property of `E`. It needs no order and no width.
* `no_constant_of_unbounded`: if the remainder is unbounded, no constant `d` can be added with a
  remainder that becomes small. So the list of powers stops at `R` and the stopping point is not
  chosen.

Whether the energy of a given well has a remainder of order below `R` that is unbounded is a
hypothesis here. It is not proved for the folded-Yukawa well.
-/

namespace QOU.Nuclear.SmoothPartByLimits

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- `g R` is at most `ε R` for large `R`, for every `ε > 0`. -/
def BelowLinear (g : K → K) : Prop := ∀ ε > 0, ∃ R₀, ∀ R ≥ R₀, |g R| ≤ ε * R

/-- `g R` is at most `ε` for large `R`, for every `ε > 0`. -/
def Vanishing (g : K → K) : Prop := ∀ ε > 0, ∃ R₀, ∀ R ≥ R₀, |g R| ≤ ε

/-- `g` takes values above every bound at arbitrarily large `R`. -/
def Unbounded (g : K → K) : Prop := ∀ B R₀, ∃ R ≥ R₀, B < |g R|

/-- The whole powers `R³, R², R`. -/
def powers (v s c R : K) : K := v * R ^ 3 + s * R ^ 2 + c * R

private theorem half_pos_of_pos (h2 : IsUnit (2 : K)) {ε : K} (hε : 0 < ε) :
    0 < Ring.inverse (2 : K) * ε := by
  have h2pos : (0 : K) < 2 := by linarith [zero_lt_one (α := K)]
  have hi2 : (0 : K) < Ring.inverse (2 : K) := by
    by_contra hc
    have hle : (2 : K) * Ring.inverse (2 : K) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos h2pos.le (not_lt.mp hc)
    rw [Ring.mul_inverse_cancel _ h2] at hle
    exact not_lt_of_ge hle zero_lt_one
  exact mul_pos hi2 hε

omit [LinearOrder K] [IsStrictOrderedRing K] in
private theorem half_add_half (h2 : IsUnit (2 : K)) (ε : K) :
    Ring.inverse (2 : K) * ε + Ring.inverse (2 : K) * ε = ε := by
  have e := Ring.mul_inverse_cancel (2 : K) h2
  calc Ring.inverse (2 : K) * ε + Ring.inverse (2 : K) * ε
      = ((2 : K) * Ring.inverse (2 : K)) * ε := by ring
    _ = 1 * ε := by rw [e]
    _ = ε := one_mul ε

theorem eq_zero_of_abs_le (h2 : IsUnit (2 : K)) {x : K} (h : ∀ ε > 0, |x| ≤ ε) : x = 0 := by
  by_contra hx
  have h0 : 0 < |x| := abs_pos.mpr hx
  have hhalf := half_pos_of_pos h2 h0
  have hsum := half_add_half h2 |x|
  have := h (Ring.inverse (2 : K) * |x|) hhalf
  linarith

/-- A combination of the three powers that stays below every `ε R` is zero. -/
theorem powers_eq_zero (h2 : IsUnit (2 : K)) {v s c : K} (h : BelowLinear (powers v s c)) :
    v = 0 ∧ s = 0 ∧ c = 0 := by
  have q : ∀ ε > 0, ∃ R₀ ≥ (1 : K), ∀ R ≥ R₀, |v * R ^ 2 + s * R + c| ≤ ε := by
    intro ε hε
    obtain ⟨R₀, hR⟩ := h ε hε
    refine ⟨max R₀ 1, le_max_right _ _, fun R hRR => ?_⟩
    have h1 : (1 : K) ≤ R := le_trans (le_max_right _ _) hRR
    have hp : 0 < R := by linarith
    have := hR R (le_trans (le_max_left _ _) hRR)
    rw [show powers v s c R = (v * R ^ 2 + s * R + c) * R by unfold powers; ring, abs_mul,
      abs_of_pos hp] at this
    exact le_of_mul_le_mul_right this hp
  have hv : v = 0 := by
    refine eq_zero_of_abs_le h2 fun ε hε => ?_
    have hsum := half_add_half h2 ε
    obtain ⟨R₀, h1, hR⟩ := q (Ring.inverse (2 : K) * ε) (half_pos_of_pos h2 hε)
    have a1 := abs_le.mp (hR R₀ le_rfl)
    have a2 := abs_le.mp (hR (2 * R₀) (by linarith))
    have a3 := abs_le.mp (hR (3 * R₀) (by linarith))
    have hsq : 1 ≤ R₀ ^ 2 := one_le_pow₀ h1
    have hb : |v * R₀ ^ 2| ≤ ε := abs_le.mpr ⟨by linarith [a1.1, a2.2, a3.1], by
      linarith [a1.2, a2.1, a3.2]⟩
    rw [abs_mul, abs_of_nonneg (by linarith : (0 : K) ≤ R₀ ^ 2)] at hb
    exact le_trans (le_mul_of_one_le_right (abs_nonneg v) hsq) hb
  subst hv
  have hs : s = 0 := by
    refine eq_zero_of_abs_le h2 fun ε hε => ?_
    have hsum := half_add_half h2 ε
    obtain ⟨R₀, h1, hR⟩ := q (Ring.inverse (2 : K) * ε) (half_pos_of_pos h2 hε)
    have a1 := abs_le.mp (hR R₀ le_rfl)
    have a2 := abs_le.mp (hR (2 * R₀) (by linarith))
    have hb : |s * R₀| ≤ ε := abs_le.mpr ⟨by linarith [a1.2, a2.1], by linarith [a1.1, a2.2]⟩
    rw [abs_mul, abs_of_nonneg (by linarith : (0 : K) ≤ R₀)] at hb
    exact le_trans (le_mul_of_one_le_right (abs_nonneg s) h1) hb
  subst hs
  refine ⟨rfl, rfl, eq_zero_of_abs_le h2 fun ε hε => ?_⟩
  obtain ⟨R₀, -, hR⟩ := q ε hε
  simpa using hR R₀ le_rfl

/-- The three coefficients are determined by the energy. -/
theorem smoothPart_unique (h2 : IsUnit (2 : K)) {E : K → K} {v s c v' s' c' : K}
    (h : BelowLinear fun R => E R - powers v s c R)
    (h' : BelowLinear fun R => E R - powers v' s' c' R) : v = v' ∧ s = s' ∧ c = c' := by
  have : BelowLinear (powers (v - v') (s - s') (c - c')) := by
    intro ε hε
    have hsum := half_add_half h2 ε
    obtain ⟨R₁, h₁⟩ := h (Ring.inverse (2 : K) * ε) (half_pos_of_pos h2 hε)
    obtain ⟨R₂, h₂⟩ := h' (Ring.inverse (2 : K) * ε) (half_pos_of_pos h2 hε)
    refine ⟨max R₁ R₂, fun R hR => ?_⟩
    have b₁ := abs_le.mp (h₁ R (le_trans (le_max_left _ _) hR))
    have b₂ := abs_le.mp (h₂ R (le_trans (le_max_right _ _) hR))
    have e : powers (v - v') (s - s') (c - c') R =
        (E R - powers v' s' c' R) - (E R - powers v s c R) := by unfold powers; ring
    have hsumR : Ring.inverse (2 : K) * ε * R + Ring.inverse (2 : K) * ε * R = ε * R := by
      rw [← add_mul, hsum]
    rw [e]
    exact abs_le.mpr ⟨by linarith [b₁.2, b₂.1, hsumR], by linarith [b₁.1, b₂.2, hsumR]⟩
  obtain ⟨h1, h2', h3⟩ := powers_eq_zero h2 this
  exact ⟨sub_eq_zero.mp h1, sub_eq_zero.mp h2', sub_eq_zero.mp h3⟩

/-- An unbounded remainder does not approach any constant. -/
theorem no_constant_of_unbounded {g : K → K} (h : Unbounded g) (d : K) :
    ¬ Vanishing fun R => g R - d := by
  intro hv
  obtain ⟨R₀, hR⟩ := hv 1 one_pos
  obtain ⟨R, hRR, hB⟩ := h (1 + |d|) R₀
  have := hR R hRR
  have t : |g R| ≤ |g R - d| + |d| := by simpa using abs_add_le (g R - d) d
  linarith

end QOU.Nuclear.SmoothPartByLimits
