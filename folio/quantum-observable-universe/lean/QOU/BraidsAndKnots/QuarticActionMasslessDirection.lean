import Mathlib.Algebra.Ring.Defs
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum

/-!
# Second and fourth order in the Dirac operator: which direction of variation is massless

Take the action `c₂ tr 𝒟² + c₄ tr 𝒟⁴` and vary `𝒟 ↦ 𝒟 + θ r` at a point where `𝒟² = m`, with
`m` commuting with `r`. This file checks the operator algebra (in any ring, with no
commutativity assumed) and the scalar bookkeeping (over a commutative ring).

* `sq_of_anticomm`, `quartic_of_anticomm`: if `r` anticommutes with `𝒟`, then
  `(𝒟 + s)² = m + s²` and `(𝒟 + s)⁴ = m² + 2 m s² + s⁴`, where `s = θ r`.
  So there are no odd powers of `θ`, the `θ²` term of the action is
  `(c₂ + 2 c₄ μ) tr r²`, and the `θ⁴` term is `c₄ tr r⁴`.
* `six_words_of_comm`: if `r` commutes with `𝒟`, the six `θ²` words of `(𝒟 + θ r)⁴` sum to
  `6 𝒟² r²`. The `θ²` term of the action is then `(c₂ + 6 c₄ μ) tr r²`.
* `stationary_sq`: on an eigenvalue `d` that is a unit, stationarity `2 c₂ d + 4 c₄ d³ = 0`
  gives `d² = μ := −c₂ / (2 c₄)` when `2 c₄` is a unit.
* `massless_of_anticomm`, `massive_of_comm`: with `c₂ + 2 c₄ μ = 0`, the anticommuting
  direction has `θ²` coefficient `0`, and the commuting one has `−2 c₂`.
  With `c₄ = 0` (the square alone) the anticommuting direction keeps `c₂ tr r²`.

What this does not show, and which is still to be proved in the book's setting: that the
photon's direction anticommutes with `𝒟`, and where the kinetic term `tr [𝒟, r]²` enters
(`docs/audits/2027-01-02-quartic-canonical-action-proposal.md`).
-/

namespace QOU.BraidsAndKnots.QuarticActionMasslessDirection

section Operators
variable {A : Type*} [Ring A]

theorem sq_of_anticomm (D s : A) (h : D * s = -(s * D)) :
    (D + s) * (D + s) = D * D + s * s := by
  have e : (D + s) * (D + s) = D * D + (D * s + s * D) + s * s := by noncomm_ring
  rw [e, h]; abel

theorem quartic_of_anticomm (D s m : A) (h : D * s = -(s * D)) (hm : D * D = m)
    (hms : m * s = s * m) :
    ((D + s) * (D + s)) * ((D + s) * (D + s)) = m * m + 2 * (m * (s * s)) + s * s * (s * s) := by
  rw [sq_of_anticomm D s h, hm]
  have hmss : s * s * m = m * (s * s) := by
    rw [mul_assoc, ← hms, ← mul_assoc, ← hms, mul_assoc]
  have e : (m + s * s) * (m + s * s) = m * m + m * (s * s) + s * s * m + s * s * (s * s) := by
    noncomm_ring
  rw [e, hmss, two_mul]; abel

theorem six_words_of_comm (D r : A) (h : D * r = r * D) :
    D * D * r * r + D * r * D * r + D * r * r * D + r * D * D * r + r * D * r * D
      + r * r * D * D = 6 * (D * D * r * r) := by
  have h1 : ∀ x : A, r * (D * x) = D * (r * x) := fun x => by
    rw [← mul_assoc, ← h, mul_assoc]
  have w2 : D * r * D * r = D * D * r * r := by
    simp only [mul_assoc, h1]
  have w3 : D * r * r * D = D * D * r * r := by
    simp only [mul_assoc, h1, ← h]
  have w4 : r * D * D * r = D * D * r * r := by
    simp only [mul_assoc, h1]
  have w5 : r * D * r * D = D * D * r * r := by
    simp only [mul_assoc, h1, ← h]
  have w6 : r * r * D * D = D * D * r * r := by
    simp only [mul_assoc, h1, ← h]
  rw [w2, w3, w4, w5, w6]
  noncomm_ring
end Operators

variable {R : Type*} [CommRing R]

theorem stationary_sq (c₂ c₄ d : R) (w : Rˣ) (hw : (w : R) = 2 * c₄)
    (hd : IsUnit d) (hs : 2 * c₂ * d + 4 * c₄ * d ^ 3 = 0) :
    d ^ 2 = -(c₂ * ↑w⁻¹) := by
  have h0 : d * (2 * c₂ + 4 * c₄ * d ^ 2) = 0 := by linear_combination hs
  have h1 : 2 * c₂ + 4 * c₄ * d ^ 2 = 0 := (hd.mul_right_eq_zero).mp h0
  have hi : (w : R) * ↑w⁻¹ = 1 := w.mul_inv
  rw [hw] at hi
  linear_combination (c₄ * (↑w⁻¹ : R) ^ 2) * h1
    - ((c₂ * ↑w⁻¹) + d ^ 2 * (1 + 2 * c₄ * ↑w⁻¹)) * hi

theorem massless_of_anticomm (c₂ c₄ μ : R) (h : c₂ + 2 * c₄ * μ = 0) :
    c₂ + c₄ * (2 * μ) = 0 := by linear_combination h

theorem massive_of_comm (c₂ c₄ μ : R) (h : c₂ + 2 * c₄ * μ = 0) :
    c₂ + c₄ * (6 * μ) = -2 * c₂ := by linear_combination 3 * h

/-- Charges of one generation at colour rank `rV`, cleared by `2 rV`
(`c = 2 rV Q`, as in `QOUSpectralActionHeatKernelExhaustionAndUnwantedTermsBridge`):
up type `rV + 1` and down type `−(rV − 1)`, each with multiplicity `2 rV` (both chiralities,
`rV` colours), the charged lepton `−2 rV` with multiplicity `2`, the neutrino `0`.
Then `Σ mult·c = 0` and `Σ mult·c² = 4 rV (rV + 1)²`, i.e. `tr Q = 0` and
`tr Q² = (rV + 1)² / rV` per generation on the matter module `M`. -/
theorem generic_charge_sums (rV : R) :
    2 * rV * (rV + 1) + 2 * rV * (-(rV - 1)) + 2 * (-(2 * rV)) = 0 ∧
    2 * rV * (rV + 1) ^ 2 + 2 * rV * (-(rV - 1)) ^ 2 + 2 * (-(2 * rV)) ^ 2
      = 4 * rV * (rV + 1) ^ 2 := by
  constructor <;> ring

/-- The Standard Model ranks `rV = 3`, `N_g = 3`: `N_g · 4 rV (rV + 1)² = 4 rV² · 16`, so
`tr Q² = 16` on `M`; on `M ⊕ M*` the ordinary trace doubles it to `32`. -/
theorem sm_charge_square : (3 : R) * (4 * 3 * (3 + 1) ^ 2) = 4 * 3 ^ 2 * 16 := by norm_num

end QOU.BraidsAndKnots.QuarticActionMasslessDirection
