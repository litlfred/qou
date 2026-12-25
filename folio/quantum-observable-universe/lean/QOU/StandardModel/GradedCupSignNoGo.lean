import Mathlib.Tactic

/-!
# Muon g−2: no graded sign for a cup, and every positive readout gives a non-positive one-cup term

Owner convention `δ = q + q⁻¹` (card 2026-12-18 23:21Z): `σ^{±1} = q^{±1} − e`. Preregistered tests
G1–G3 (`computations/probes/muon_g2_2026_12_18/V7-graded-cup/PREREGISTRATION.md`).

* `cup_not_odd` (G1): if `e² = δ·e` and an involutive ring automorphism `γ` fixes the scalars and
  sends `e ↦ −e`, then `2δ·e = 0`, so `e = 0` whenever `2δ` is regular. A nonzero cup is never odd
  in any ℤ/2-grading, so no graded sign on a cup is available.
* `firstV_state_nonpos` (G2): the first-order part of `V = σ₀σ₁⁻¹` is `−(q⁻¹ e₀ + q e₁)`. For any
  additive functional `ω` that is non-negative on the cups (every positive state, because
  `e = δ·p` with `p` a self-adjoint projection at `δ ≥ 2`), with `q, q⁻¹ ≥ 0`, it gives
  `ω(first V) ≤ 0`. This covers open (vector-state) readouts, closed (trace) readouts and framed
  readouts alike, since framing multiplies by positive powers of `q` (G3).
-/

namespace QOU.StandardModel.GradedCupSignNoGo

/-- **G1: a cup is never odd.** -/
theorem cup_not_odd {R A : Type*} [CommRing R] [Ring A] (ι : R →+* A) (γ : A →+* A)
    (δ : R) (e : A) (hγι : ∀ r, γ (ι r) = ι r) (hodd : γ e = -e)
    (hsq : e * e = ι δ * e) (hreg : ∀ x : A, ι (2 * δ) * x = 0 → x = 0) : e = 0 := by
  apply hreg
  have h1 : γ (e * e) = e * e := by rw [map_mul, hodd, neg_mul_neg]
  have h2 : γ (ι δ * e) = -(ι δ * e) := by rw [map_mul, hγι, hodd, mul_neg]
  rw [hsq] at h1
  have key : ι δ * e = -(ι δ * e) := by rw [← h2, h1]
  have h2δ : ι (2 * δ) * e = ι δ * e + ι δ * e := by
    rw [two_mul, map_add, add_mul]
  rw [h2δ]
  nth_rewrite 2 [key]
  exact add_neg_cancel _

/-- **G2: every functional that is non-negative on cups gives a non-positive one-cup term.**
`first V = −(qi·e₀ + q·e₁)` (`β = β' = −1` under `δ = q + q⁻¹`), scalars entering through `ι`. -/
theorem firstV_state_nonpos {R A : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    [Ring A] (ι : R →+* A) (ω : A →+ R) (hω : ∀ r x, ω (ι r * x) = r * ω x)
    (e₀ e₁ : A) (q qi : R) (hq : 0 ≤ q) (hqi : 0 ≤ qi)
    (h0 : 0 ≤ ω e₀) (h1 : 0 ≤ ω e₁) :
    ω (-(ι qi * e₀ + ι q * e₁)) ≤ 0 := by
  rw [map_neg, map_add, hω, hω, neg_nonpos]
  exact add_nonneg (mul_nonneg hqi h0) (mul_nonneg hq h1)

end QOU.StandardModel.GradedCupSignNoGo
