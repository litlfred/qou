import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.CharZero.Defs
import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.GroupWithZero.Basic

/-! Row 34: channel-wise H is order matching.  The electron's framing-corrected class
`[4]/q³ = (q + q⁻¹)(q² + q⁻²) q⁻³` splits as the rewrite channel `m_rw = [2] h q⁻²`
(first order in `h = q - q⁻¹`) plus `q⁻⁴ [2]²`.  At `q = 1` only the rewrite channel vanishes.
A split `s = h e` read against a channel that does not vanish at `q = 1` has ratio `0` there;
read against the rewrite channel, with `h` cancelled, the ratio is `2 T e`
(nonzero when `T e` is). So channel-wise H (`prop:decay-scale-channel-wise`, owner card 2027-01-01
"Name channel-wise H") is order matching in `h`; nothing in the model states it, and literal H with N
is a consistent model with the other number. Ring-first, no fractions, no measured value. -/

namespace QOU.Nuclear.DecayScaleOrderMatching

variable {R : Type*} [CommRing R]

/-- The skein split of the electron class: whole = rewrite channel + the other channel. -/
theorem electron_class_split (q qi : R) (hq : q * qi = 1) :
    (q + qi) * (q ^ 2 + qi ^ 2) * qi ^ 3
      = (q + qi) * (q - qi) * qi ^ 2 + qi ^ 4 * (q + qi) ^ 2 := by
  linear_combination (q + qi) * (q * qi ^ 2 - qi ^ 3) * hq

/-- At `q = 1` the whole class and the other channel are `4`; the rewrite channel is `0`. -/
theorem channels_at_one :
    ((1 : R) + 1) * (1 ^ 2 + 1 ^ 2) * 1 ^ 3 = 4 ∧ (1 : R) ^ 4 * (1 + 1) ^ 2 = 4 ∧
      ((1 : R) + 1) * (1 - 1) * 1 ^ 2 = 0 := by
  refine ⟨by ring, by ring, by ring⟩

variable [IsDomain R] [CharZero R]

/-- Literal H at `q = 1`: a split that is first order in `h` has ratio `0` to the whole class. -/
theorem literal_ratio_zero_at_one {ρ e : R} (hH : ρ * (((1 : R) + 1) * (1 ^ 2 + 1 ^ 2) * 1 ^ 3)
    = (1 - 1) * e) : ρ = 0 := by
  have h4 : (4 : R) ≠ 0 := by exact_mod_cast (by norm_num : (4 : ℕ) ≠ 0)
  have : ρ * 4 = 0 := by linear_combination hH
  exact (mul_eq_zero.mp this).resolve_right h4

/-- The same against the other channel `q⁻⁴[2]²`. -/
theorem other_channel_ratio_zero_at_one {ρ e : R} (hH : ρ * ((1 : R) ^ 4 * (1 + 1) ^ 2)
    = (1 - 1) * e) : ρ = 0 := by
  have h4 : (4 : R) ≠ 0 := by exact_mod_cast (by norm_num : (4 : ℕ) ≠ 0)
  have : ρ * 4 = 0 := by linear_combination hH
  exact (mul_eq_zero.mp this).resolve_right h4

/-- Channel-wise H with `h` cancelled, `ρ · [2] q⁻² = [2]² T e`, at `q = 1`: `ρ = 2 T e`. -/
theorem channel_ratio_at_one {ρ T e : R}
    (hC : ρ * (((1 : R) + 1) * 1 ^ 2) = ((1 : R) + 1) ^ 2 * T * e) : ρ = 2 * T * e := by
  have h2 : (2 : R) ≠ 0 := by exact_mod_cast (by norm_num : (2 : ℕ) ≠ 0)
  have : 2 * (ρ - 2 * T * e) = 0 := by linear_combination hC
  exact sub_eq_zero.mp ((mul_eq_zero.mp this).resolve_left h2)

end QOU.Nuclear.DecayScaleOrderMatching
