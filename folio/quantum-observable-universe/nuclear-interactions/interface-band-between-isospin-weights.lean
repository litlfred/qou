import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# The interface band lies strictly between the two isospin weights

-- Ref: [leitner2026] quantum-observable-universe/nuclear-interactions/interface-band-between-isospin-weights.md

Ring-first restatement of `prop:interface-band-between-isospin-weights` and of the
reduction its proof performs at the Markov parameter. Every inverse is carried as
a ring element with its defining product: `qi` with `q * qi = 1`, `w` with
`w * (q + qi) = 1` (so `μ₋ = (q - z) w`, `μ₊ = (z + qi) w`), and `s` with
`s * (q² + 1) = 1` (so `z = q³ s`).

* `band_strictly_between` — the boxed claim: under the two reduced inequalities
  every admissible `μ = z + d`, `d ∈ [-h, 0]`, has `μ₋ < μ < μ₊`.
* `floor_iff`, `ceiling_iff` — at `z = q³/(q²+1)`, `h = q - q⁻¹`, `q > 0` the two
  reduced inequalities are exactly `q³ < q² + 1` and `q⁵ - q⁴ + q³ - q² - 1 < 0`.
* `band_at_markov_param` — the band statement with those polynomial hypotheses.

The numerical roots `≈ 1.4656`, `≈ 1.2499` and the evaluation at `q₀` are not
formalised here.
-/

namespace QOU.Nuclear.InterfaceBandBetweenIsospinWeights

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **The band lies strictly between the isospin weights** (generic loop parameter `z`). -/
theorem band_strictly_between (q qi z h d w : R)
    (hw : w * (q + qi) = 1) (hs : 0 < q + qi)
    (hlo : q - z < (z - h) * (q + qi)) (hhi : z * (q + qi) < z + qi)
    (hd_lo : -h ≤ d) (hd_hi : d ≤ 0) :
    (q - z) * w < z + d ∧ z + d < (z + qi) * w := by
  have hw0 : 0 < w := by
    by_contra hneg
    push_neg at hneg
    nlinarith
  constructor
  · have h1 : (q - z) * w < (z - h) * (q + qi) * w := mul_lt_mul_of_pos_right hlo hw0
    have h2 : (z - h) * (q + qi) * w = z - h := by linear_combination (z - h) * hw
    linarith
  · have h1 : z * (q + qi) * w < (z + qi) * w := mul_lt_mul_of_pos_right hhi hw0
    have h2 : z * (q + qi) * w = z := by linear_combination z * hw
    linarith

/-- Positivity of the carried inverses from `q > 0`. -/
theorem inv_pos_of (q qi s : R) (hq : 0 < q) (hqi : q * qi = 1) (hs : s * (q ^ 2 + 1) = 1) :
    0 < qi ∧ 0 < s := by
  constructor
  · by_contra hneg; push_neg at hneg; nlinarith
  · have : 0 < q ^ 2 + 1 := by positivity
    by_contra hneg; push_neg at hneg; nlinarith

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- At the Markov parameter the band floor is `z - h = q⁻¹ (q²+1)⁻¹`. -/
theorem floor_eq (q qi s : R) (hqi : q * qi = 1) (hs : s * (q ^ 2 + 1) = 1) :
    q ^ 3 * s - (q - qi) = qi * s := by
  linear_combination (q - qi) * hs + (q * s) * hqi

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- `q + q⁻¹ = q⁻¹ (q² + 1)`. -/
theorem sum_eq (q qi : R) (hqi : q * qi = 1) : q + qi = qi * (q ^ 2 + 1) := by
  linear_combination (-q) * hqi

/-- **The floor condition at the Markov parameter** is `q³ < q² + 1`. -/
theorem floor_iff (q qi s : R) (hq : 0 < q) (hqi : q * qi = 1) (hs : s * (q ^ 2 + 1) = 1) :
    q - q ^ 3 * s < (q ^ 3 * s - (q - qi)) * (q + qi) ↔ q ^ 3 < q ^ 2 + 1 := by
  have hK : 0 < q ^ 2 * (q ^ 2 + 1) := by positivity
  have e1 : (q - q ^ 3 * s) * (q ^ 2 * (q ^ 2 + 1)) = q ^ 3 := by
    linear_combination (-q ^ 5) * hs
  have e2 : (q ^ 3 * s - (q - qi)) * (q + qi) * (q ^ 2 * (q ^ 2 + 1)) = q ^ 2 + 1 := by
    rw [floor_eq q qi s hqi hs, sum_eq q qi hqi]
    linear_combination (q ^ 2 + 1) * (q * qi) ^ 2 * hs + (q ^ 2 + 1) * (q * qi + 1) * hqi
  rw [← mul_lt_mul_iff_of_pos_right hK, e1, e2]

/-- **The ceiling condition at the Markov parameter** is `q⁵ - q⁴ + q³ - q² - 1 < 0`. -/
theorem ceiling_iff (q qi s : R) (hq : 0 < q) (hqi : q * qi = 1) (hs : s * (q ^ 2 + 1) = 1) :
    q ^ 3 * s * (q + qi) < q ^ 3 * s + qi ↔ q ^ 5 - q ^ 4 + q ^ 3 - q ^ 2 - 1 < 0 := by
  have hK : 0 < q * (q ^ 2 + 1) := by positivity
  have e1 : q ^ 3 * s * (q + qi) * (q * (q ^ 2 + 1)) = q ^ 3 * (q ^ 2 + 1) := by
    rw [sum_eq q qi hqi]
    linear_combination (q ^ 3 * (q * qi) * (q ^ 2 + 1)) * hs + q ^ 3 * (q ^ 2 + 1) * hqi
  have e2 : (q ^ 3 * s + qi) * (q * (q ^ 2 + 1)) = q ^ 4 + q ^ 2 + 1 := by
    linear_combination q ^ 4 * hs + (q ^ 2 + 1) * hqi
  rw [← mul_lt_mul_iff_of_pos_right hK, e1, e2]
  constructor <;> intro h <;> linarith

/-- **The band at the Markov parameter `z = q³/(q²+1)`, `h = q - q⁻¹`**: under the two
polynomial conditions every admissible interface scalar lies strictly between
`μ₋ = (q - z)/(q + q⁻¹)` and `μ₊ = (z + q⁻¹)/(q + q⁻¹)`. -/
theorem band_at_markov_param (q qi s w d : R) (hq : 0 < q)
    (hqi : q * qi = 1) (hs : s * (q ^ 2 + 1) = 1) (hw : w * (q + qi) = 1)
    (hfloor : q ^ 3 < q ^ 2 + 1) (hceil : q ^ 5 - q ^ 4 + q ^ 3 - q ^ 2 - 1 < 0)
    (hd_lo : -(q - qi) ≤ d) (hd_hi : d ≤ 0) :
    (q - q ^ 3 * s) * w < q ^ 3 * s + d ∧ q ^ 3 * s + d < (q ^ 3 * s + qi) * w := by
  have hqi0 := (inv_pos_of q qi s hq hqi hs).1
  exact band_strictly_between q qi (q ^ 3 * s) (q - qi) d w hw (by linarith)
    ((floor_iff q qi s hq hqi hs).2 hfloor) ((ceiling_iff q qi s hq hqi hs).2 hceil) hd_lo hd_hi

end QOU.Nuclear.InterfaceBandBetweenIsospinWeights
