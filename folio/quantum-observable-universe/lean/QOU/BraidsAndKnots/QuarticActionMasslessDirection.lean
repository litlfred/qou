import Mathlib.Algebra.Ring.Defs
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum

/-!
# Second and fourth order in the Dirac operator: operator identities at a stationary point

Operator identities in any ring (no commutativity assumed) and scalar bookkeeping over a
commutative ring, for the proposal to add `c₄ tr 𝒟⁴` to the canonical action
(`docs/audits/2027-01-02-quartic-canonical-action-proposal.md`). No statement here contains
a trace of the action or the parameter `θ`; the reading in terms of the action is prose.

* `stationary_of_nondegenerate`: with a trace pairing that detects zero, all variations
  allowed, no state term, and `D`, `c₄` units, stationarity gives `D² = −c₄⁻¹ c₂`
  (`c₂ = 2·(coefficient of 𝒟²)`, `c₄ = 4·(coefficient of 𝒟⁴)`). The hypotheses are needed: with
  restricted variations, `diag(d, −d)` is stationary for every `d`. `stationary_sq` is the
  same on one scalar eigenvalue.
* `comm_sq_of_anticomm`, `sq_of_anticomm`, `quartic_of_anticomm`: if `s` anticommutes with
  `D` and `D² = m`, then `s` commutes with `m`, `(D + s)² = m + s²` and
  `(D + s)⁴ = m² + 2 m s² + s⁴`.
* `anticomm_is_commutator`: such an `s` is `[K, D]` with `K = ½ s D⁻¹`. It is tangent to the
  conjugation orbit of `D`, along which every cyclic trace of powers of `D` is constant, for
  every `c₂`, `c₄`. **So the vanishing of the second-order term in this direction is a rotation,
  not a consequence of the fourth-order term, and it is not evidence for a photon.** A physical
  statement needs position-dependent variations and the kinetic term `tr [𝒟, r]²`.
* `six_words_of_comm`, `massive_of_comm`: if `r` commutes with `D`, the six second-order words
  of the fourth power sum to `6 D² r²`, and with `c₂ + 2 c₄ μ = 0` the coefficient
  `c₂ + 6 c₄ μ` is `−2 c₂`.
* `generic_charge_sums`, `sm_charge_square`: the charge sums of one generation at colour rank
  `r_V`, and the Standard Model substitution.
-/

namespace QOU.BraidsAndKnots.QuarticActionMasslessDirection

section Operators
variable {A : Type*} [Ring A]

theorem sq_of_anticomm (D s : A) (h : D * s = -(s * D)) :
    (D + s) * (D + s) = D * D + s * s := by
  have e : (D + s) * (D + s) = D * D + (D * s + s * D) + s * s := by noncomm_ring
  rw [e, h]; abel

/-- If `s` anticommutes with `D`, then `s` commutes with `D²`. -/
theorem comm_sq_of_anticomm (D s : A) (h : D * s = -(s * D)) : D * D * s = s * (D * D) := by
  rw [mul_assoc, h, mul_neg, ← mul_assoc, h, neg_mul, neg_neg, mul_assoc]

theorem quartic_of_anticomm (D s m : A) (h : D * s = -(s * D)) (hm : D * D = m) :
    ((D + s) * (D + s)) * ((D + s) * (D + s)) = m * m + 2 * (m * (s * s)) + s * s * (s * s) := by
  have hms : m * s = s * m := by rw [← hm]; exact comm_sq_of_anticomm D s h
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

/-- **The flat direction is a rotation.** If `D` is a unit, `2` is a unit and `r` anticommutes
with `D`, then `r = K D − D K` with `K = ½ r D⁻¹`. So `r` is tangent to the conjugation orbit
`D ↦ U D U⁻¹`, along which every cyclic trace of powers of `D` is constant, whatever `c₂` and
`c₄` are. The vanishing of the `θ²` term in this direction is therefore a rotation (a gauge or
Goldstone direction), not a consequence of the fourth-order term, and it is not evidence for a
photon. -/
theorem anticomm_is_commutator (D two : Aˣ) (h2 : (two : A) = 2) (r : A)
    (hr : (D : A) * r = -(r * D)) :
    r = (↑two⁻¹ * (r * ↑D⁻¹)) * D - D * (↑two⁻¹ * (r * ↑D⁻¹)) := by
  have hc : ∀ x : A, (↑two⁻¹ : A) * x = x * ↑two⁻¹ := fun x => by
    have : Commute (two : A) x := by rw [h2]; exact Commute.ofNat_left 2 x
    exact (this.units_inv_left).eq
  have hDi : (↑D⁻¹ : A) * D = 1 := D.inv_mul
  have hiD : (D : A) * ↑D⁻¹ = 1 := D.mul_inv
  have e1 : (↑two⁻¹ * (r * ↑D⁻¹)) * (D : A) = ↑two⁻¹ * r := by
    rw [mul_assoc, mul_assoc, hDi, mul_one]
  have e2 : (D : A) * (↑two⁻¹ * (r * ↑D⁻¹)) = -(↑two⁻¹ * r) := by
    rw [← mul_assoc, ← hc, mul_assoc, ← mul_assoc (D : A), hr, neg_mul, mul_assoc, hiD,
      mul_one, mul_neg]
  rw [e1, e2, sub_neg_eq_add, ← two_mul, ← h2, ← mul_assoc, Units.mul_inv, one_mul]

/-- **Stationary point, under the hypotheses it needs.** Let `τ` be an additive trace whose
pairing detects zero (`τ(x a) = 0` for all `a` forces `x = 0`), let all variations be
allowed and the state term vanish, so that stationarity reads `τ(e a) = 0` for every `a`, with
`e = c₂' D + c₄' D³` (`c₂' = 2 c₂`, `c₄' = 4 c₄`, central). If `D` and `c₄'` are units, then
`D² = −c₄'⁻¹ c₂'`. Without these hypotheses it fails: with a restricted set of variations,
`diag(d, −d)` is stationary for every `d`. -/
theorem stationary_of_nondegenerate {R : Type*} [AddCommGroup R] (τ : A →+ R)
    (hnd : ∀ x : A, (∀ a : A, τ (x * a) = 0) → x = 0)
    (D c₄ : Aˣ) (c₂ : A) (hc₂ : ∀ x : A, c₂ * x = x * c₂) (hc₄ : ∀ x : A, (c₄ : A) * x = x * c₄)
    (hst : ∀ a : A, τ ((c₂ * D + c₄ * (D * D * D)) * a) = 0) :
    (D : A) * D = -(↑c₄⁻¹ * c₂) := by
  have he : c₂ * D + c₄ * (D * D * D) = 0 := hnd _ hst
  have hf : (D : A) * (c₂ + c₄ * (D * D)) = 0 := by
    have : (D : A) * (c₂ + c₄ * (D * D)) = c₂ * D + c₄ * (D * D * D) := by
      rw [mul_add, ← hc₂, ← mul_assoc, ← hc₄, mul_assoc, mul_assoc]
    rw [this, he]
  have hg : c₂ + c₄ * ((D : A) * D) = 0 := by
    have := congrArg (fun x => (↑D⁻¹ : A) * x) hf
    simpa [← mul_assoc, D.inv_mul] using this
  have hk : (↑c₄⁻¹ : A) * (c₂ + c₄ * ((D : A) * D)) = 0 := by rw [hg, mul_zero]
  rw [mul_add, ← mul_assoc, Units.inv_mul, one_mul] at hk
  rw [← sub_eq_zero, sub_neg_eq_add, add_comm]; exact hk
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
