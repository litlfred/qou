import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The squared volume ratio is not a squared matrix element

Bean qou-tr27, `prop:trace-ratio-observable`: the postulate `|M|² ∝ (P_par / P_dau)²`, where `P` is
the Markov-traced chain product. No measured value appears here. Ratios are written without division:
`M · P_f² = κ · P_i²`.

* `reciprocity`: a transition operator and its adjoint have the same matrix element, so `|M|²` is
  the same for a decay and its reverse.
* `fourth_power`: under the postulate this forces `κ P_i⁴ = κ' P_f⁴`, also when the two directions
  have their own constants `κ`, `κ'`.
* `constants_eq`: the free neutron has `P = 1` on both sides, so `κ = κ'`.
* `triton_grouped_ne`, `triton_chain_ne`: for `³H → ³He` the two products differ for every `q > 1`,
  in both ways the paper reads the traced volume. So the postulate fails (`postulate_false`).
* `same_strength_ne`: a second route. The neutron and the triton have equal spin and isospin
  strengths (`FccGamowTellerSelection.mirrorHalf_su4_casimir_three`); the postulate gives unequal ones.
* `ratio_of_rates`: what a ratio of weights does measure is the quotient of the forward and the
  backward rate.
-/

set_option autoImplicit false

namespace QOU.Nuclear.VolumeRatioReciprocity

section Reciprocity

variable {R V W : Type*} [CommRing R]

/-- The squared matrix element of `T` from `i` to `f` is that of its adjoint `T'` from `f` to `i`.
Only the adjoint identity and the symmetry of the pairing on the initial states are used, so the
pairings need not be linear. -/
theorem reciprocity (B : V → V → R) (B' : W → W → R) (T : V → W) (T' : W → V)
    (hB : ∀ x y, B x y = B y x) (hT : ∀ x y, B' (T x) y = B x (T' y)) (i : V) (f : W) :
    (B' (T i) f) ^ 2 = (B (T' f) i) ^ 2 := by
  rw [hT, hB]

end Reciprocity

section Postulate

variable {R : Type*} [CommRing R]

/-- Equal squared elements in both directions force equal fourth powers, up to the constants. -/
theorem fourth_power (M κ κ' Pi Pf : R) (hf : M * Pf ^ 2 = κ * Pi ^ 2)
    (hb : M * Pi ^ 2 = κ' * Pf ^ 2) : κ * Pi ^ 4 = κ' * Pf ^ 4 := by
  linear_combination Pf ^ 2 * hb - Pi ^ 2 * hf

/-- The free neutron, with chain product `1` before and after, makes the constants equal. -/
theorem constants_eq (M κ κ' : R) (hf : M * 1 ^ 2 = κ * 1 ^ 2) (hb : M * 1 ^ 2 = κ' * 1 ^ 2) :
    κ = κ' := by
  linear_combination hb - hf

/-- Two decays with the same squared element, one of them the free neutron: `κ P_i² = κ P_f²`. -/
theorem same_strength (M κ Pi Pf : R) (hn : M * 1 ^ 2 = κ * 1 ^ 2)
    (ht : M * Pf ^ 2 = κ * Pi ^ 2) : κ * Pi ^ 2 = κ * Pf ^ 2 := by
  linear_combination Pf ^ 2 * hn - ht

/-- With a symmetric squared element `M` and final-state weights `w`, forward and backward rates
satisfy detailed balance: their quotient is the quotient of the weights. -/
theorem ratio_of_rates (M wi wf kf kb : R) (hf : kf = M * wf) (hb : kb = M * wi) :
    kf * wi = kb * wf := by
  rw [hf, hb]; ring

end Postulate

section Triton

/-! `³H` is the chain `p, n, n` and `³He` is `p, p, n`. With `h q = q² - 1` and `z (q² + 1) = q³`
the crossing `cσ + d` has `c = 1` and `d = 0`, `-h/2`, `-h` for `pp`, `pn`, `nn`. Here `t` stands for
`h/2`. -/

variable {R : Type*} [CommRing R]

/-- Traced volume `a z + b` of one crossing `σ + d`. -/
def vol1 (z d : R) : R := z + d

/-- Traced volume of two crossings `(σ + d)(σ + d')` with `σ² = hσ + 1`. -/
def vol2 (h z d d' : R) : R := (h + d + d') * z + (1 + d * d')

/-- Traced volume of `(σ + d)σ`: the reading with one more crossing. -/
def vol1' (h z d : R) : R := (h + d) * z + 1

/-- Traced volume of `(σ + d)(σ + d')σ`. -/
def vol2' (h z d d' : R) : R :=
  ((h + d + d') * h + (1 + d * d')) * z + (h + d + d')

/-- Grouped reading: chain products of `³H` and `³He`, cleared. -/
theorem triton_grouped (q h t z : R) (hh : h * q = q ^ 2 - 1) (ht : 2 * t = h)
    (hz : z * (q ^ 2 + 1) = q ^ 3) :
    4 * q ^ 3 * (q ^ 2 + 1) ^ 2 * (vol2 h z (-t) (-t) * vol1 z (-h)) = (q ^ 2 + 1) ^ 3 ∧
      4 * q ^ 3 * (q ^ 2 + 1) ^ 2 * (vol2 h z 0 (-t) * vol1 z (-t)) =
        q ^ 2 * (q ^ 4 + 1) * (q ^ 4 + q ^ 2 + 2) := by
  have a1 : 4 * q ^ 2 * vol2 h z (-t) (-t) = (q ^ 2 + 1) ^ 2 := by
    unfold vol2
    linear_combination (4 * q ^ 2 * (-z) + q ^ 2 * (2 * t + h)) * ht
      + (h * q + q ^ 2 - 1) * hh
  have a2 : q * (q ^ 2 + 1) * vol1 z (-h) = 1 := by
    unfold vol1
    linear_combination q * hz - (q ^ 2 + 1) * hh
  have b1 : 2 * (q ^ 2 + 1) * vol2 h z 0 (-t) = q ^ 4 + q ^ 2 + 2 := by
    unfold vol2
    linear_combination (-(q ^ 2 + 1) * z) * ht + h * hz + q ^ 2 * hh
  have b2 : 2 * q * (q ^ 2 + 1) * vol1 z (-t) = q ^ 4 + 1 := by
    unfold vol1
    linear_combination (-(q * (q ^ 2 + 1))) * ht + 2 * q * hz - (q ^ 2 + 1) * hh
  constructor
  · linear_combination (q * (q ^ 2 + 1) ^ 2 * vol1 z (-h)) * a1 + (q ^ 2 + 1) ^ 3 * a2
  · linear_combination (2 * q ^ 3 * (q ^ 2 + 1) * vol1 z (-t)) * b1
      + (q ^ 2 * (q ^ 4 + q ^ 2 + 2)) * b2

/-- Reading with one more crossing per generator (`cor:spectral-decomposition-qvalue`, item i). -/
theorem triton_chain (q h t z : R) (hh : h * q = q ^ 2 - 1) (ht : 2 * t = h)
    (hz : z * (q ^ 2 + 1) = q ^ 3) :
    4 * q ^ 3 * (q ^ 2 + 1) ^ 2 * (vol2' h z (-t) (-t) * vol1' h z (-h)) =
        q ^ 2 * (q ^ 2 * (q ^ 2 + 1) ^ 3) ∧
      4 * q ^ 3 * (q ^ 2 + 1) ^ 2 * (vol2' h z 0 (-t) * vol1' h z (-t)) =
        q ^ 2 * ((q ^ 4 + q ^ 2 + 2) * (q ^ 6 + q ^ 4 + q ^ 2 - 1)) := by
  have a1 : 4 * q ^ 2 * vol2' h z (-t) (-t) = q ^ 3 * (q ^ 2 + 1) := by
    unfold vol2'
    linear_combination (-3 * h * q ^ 2 * z + 2 * q ^ 2 * t * z - 4 * q ^ 2) * ht
      + (h * q * z + q ^ 2 * z - z) * hh + (q ^ 2 + 1) * hz
  have a2 : vol1' h z (-h) = 1 := by unfold vol1'; ring
  have b1 : 2 * q ^ 2 * (q ^ 2 + 1) * vol2' h z 0 (-t) = q * (q ^ 6 + q ^ 4 + q ^ 2 - 1) := by
    unfold vol2'
    linear_combination (-h * q ^ 4 * z - h * q ^ 2 * z - q ^ 4 - q ^ 2) * ht
      + (h * q ^ 3 * z + h * q * z + q ^ 4 * z + q ^ 3 + q - z) * hh + (q ^ 4 + 1) * hz
  have b2 : 2 * (q ^ 2 + 1) * vol1' h z (-t) = q ^ 4 + q ^ 2 + 2 := by
    unfold vol1'
    linear_combination (-(q ^ 2 + 1) * z) * ht + h * hz + q ^ 2 * hh
  constructor
  · rw [a2]; linear_combination (q * (q ^ 2 + 1) ^ 2) * a1
  · linear_combination (2 * q * (q ^ 2 + 1) * vol1' h z (-t)) * b1
      + (q ^ 2 * (q ^ 6 + q ^ 4 + q ^ 2 - 1)) * b2

end Triton

section Order

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Grouped reading: the `³He` product exceeds the `³H` product for every `q > 1`. -/
theorem triton_grouped_lt (q : K) (hq : 1 < q) :
    (q ^ 2 + 1) ^ 3 < q ^ 2 * (q ^ 4 + 1) * (q ^ 4 + q ^ 2 + 2) := by
  have hq0 : 0 < q := lt_trans one_pos hq
  have h1 : 0 < q ^ 2 - 1 := by nlinarith
  have h2 : 0 < (q ^ 2 - 1) * (q ^ 8 + 2 * q ^ 6 + 4 * q ^ 4 + 2 * q ^ 2 + 1) := by positivity
  linear_combination h2

/-- The reading with one more crossing: the same strict inequality. -/
theorem triton_chain_lt (q : K) (hq : 1 < q) :
    q ^ 2 * (q ^ 2 + 1) ^ 3 < (q ^ 4 + q ^ 2 + 2) * (q ^ 6 + q ^ 4 + q ^ 2 - 1) := by
  have hq0 : 0 < q := lt_trans one_pos hq
  have h1 : 0 < q ^ 2 - 1 := by nlinarith
  have h2 : 0 < (q ^ 2 - 1) * (q ^ 8 + 2 * q ^ 6 + 3 * q ^ 4 + 2 * q ^ 2 + 2) := by positivity
  linear_combination h2

/-- **The postulate fails.** If `D P_i = a`, `D P_f = b` with `0 ≤ a < b`, no symmetric squared
element satisfies it with a non-zero constant, once the free neutron fixes `κ' = κ`. -/
theorem postulate_false (M κ D Pi Pf a b : K) (hκ : κ ≠ 0) (ha : 0 ≤ a) (hab : a < b)
    (hi : D * Pi = a) (hf : D * Pf = b) (h1 : M * Pf ^ 2 = κ * Pi ^ 2)
    (h2 : M * Pi ^ 2 = κ * Pf ^ 2) : False := by
  have h := fourth_power M κ κ Pi Pf h1 h2
  have h3 : κ * (a ^ 4 - b ^ 4) = 0 := by
    rw [← hi, ← hf]; linear_combination D ^ 4 * h
  have h4 : a ^ 4 < b ^ 4 := pow_lt_pow_left₀ hab ha (by norm_num)
  rcases mul_eq_zero.mp h3 with h5 | h5
  · exact hκ h5
  · linarith

/-- The second route: equal strengths of the neutron and the triton also exclude it. -/
theorem same_strength_ne (M κ D Pi Pf a b : K) (hκ : κ ≠ 0) (ha : 0 ≤ a) (hab : a < b)
    (hi : D * Pi = a) (hf : D * Pf = b) (hn : M * 1 ^ 2 = κ * 1 ^ 2)
    (h1 : M * Pf ^ 2 = κ * Pi ^ 2) : False := by
  have h := same_strength M κ Pi Pf hn h1
  have h3 : κ * (a ^ 2 - b ^ 2) = 0 := by
    rw [← hi, ← hf]; linear_combination D ^ 2 * h
  have h4 : a ^ 2 < b ^ 2 := pow_lt_pow_left₀ hab ha (by norm_num)
  rcases mul_eq_zero.mp h3 with h5 | h5
  · exact hκ h5
  · linarith

/-- **Triton, grouped reading.** No squared element that is the same in both directions follows the
squared volume ratio, for any `q > 1` and any non-zero constant. -/
theorem triton_grouped_ne (q h t z M κ : K) (hq : 1 < q) (hh : h * q = q ^ 2 - 1)
    (ht : 2 * t = h) (hz : z * (q ^ 2 + 1) = q ^ 3) (hκ : κ ≠ 0)
    (h1 : M * (vol2 h z 0 (-t) * vol1 z (-t)) ^ 2 = κ * (vol2 h z (-t) (-t) * vol1 z (-h)) ^ 2)
    (h2 : M * (vol2 h z (-t) (-t) * vol1 z (-h)) ^ 2 = κ * (vol2 h z 0 (-t) * vol1 z (-t)) ^ 2) :
    False := by
  obtain ⟨hi, hf⟩ := triton_grouped q h t z hh ht hz
  exact postulate_false M κ _ _ _ _ _ hκ (by positivity) (triton_grouped_lt q hq) hi hf h1 h2

/-- **Triton, reading with one more crossing.** -/
theorem triton_chain_ne (q h t z M κ : K) (hq : 1 < q) (hh : h * q = q ^ 2 - 1)
    (ht : 2 * t = h) (hz : z * (q ^ 2 + 1) = q ^ 3) (hκ : κ ≠ 0)
    (h1 : M * (vol2' h z 0 (-t) * vol1' h z (-t)) ^ 2 =
      κ * (vol2' h z (-t) (-t) * vol1' h z (-h)) ^ 2)
    (h2 : M * (vol2' h z (-t) (-t) * vol1' h z (-h)) ^ 2 =
      κ * (vol2' h z 0 (-t) * vol1' h z (-t)) ^ 2) : False := by
  obtain ⟨hi, hf⟩ := triton_chain q h t z hh ht hz
  have hq0 : 0 < q := lt_trans one_pos hq
  exact postulate_false M κ _ _ _ _ _ hκ (by positivity)
    (mul_lt_mul_of_pos_left (triton_chain_lt q hq) (by positivity)) hi hf h1 h2

end Order

end QOU.Nuclear.VolumeRatioReciprocity
