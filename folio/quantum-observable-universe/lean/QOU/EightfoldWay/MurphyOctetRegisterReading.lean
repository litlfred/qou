/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.EightfoldWay.MurphyOctetQDeformedGmo

/-!
# The `Λ`–`Σ⁰` order of the weighted Murphy operator does not depend on the mass sign

Bean `qou-4065`. `MurphyOctetQDeformedGmo.signs_of_orientation` fixes the order of `Λ` and `Σ⁰`
by the time orientation `χ`, for `1 < q` and a strange weight above the light ones (`0 < δ`).
The order is stated there for the masses themselves, so it could still depend on two signs that
the corpus keeps as premises: the sign of the strange-weight offset `δ`, and the overall sign of
the mass readout (the slot-cost sign N24).

This file states the order relative to `Ξ − N`. The product `(Σ⁰ − Λ)(Ξ − N)` is linear in each
factor's weights, so it is unchanged when every mass is negated and when `δ` changes sign. It is
negative for the forward operator (`χ = true`: `Λ` lies on the same side of `Σ⁰` as `Ξ` of `N`)
and positive for the reversed one, for every `δ ≠ 0` and every base weight `a`.

So once the orientation is fixed, the side of `Σ⁰` on which `Λ` lies, measured in the direction
from `N` to `Ξ`, is fixed too, whatever N24 and the sign of `δ` are.

Ordered commutative ring algebra only (`0 [Field]`, `0 Matrix`). No measured value enters.
-/

namespace QOU.EightfoldWay.MurphyOctetRegisterReading

open QOU.EightfoldWay.MurphyOctetQDeformedGmo

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Forward orientation.** For `1 < q` and any `δ ≠ 0`, `(Σ⁰ − Λ)(Ξ − N) < 0`:
`Λ` sits on the `Ξ` side of `Σ⁰`. -/
theorem forward_lambda_toward_xi (q a δ : R) (hq : 1 < q) (hδ : δ ≠ 0) :
    (massSigma0 q a a (a + δ) - massLambda q a a (a + δ)) *
        (massXi q a (a + δ) - massN q a a) < 0 := by
  rw [sigma0_minus_lambda, xi_minus_n]
  have hq0 : 0 < q := lt_trans zero_lt_one hq
  have hq4m1 : 0 < q ^ 4 - 1 := sub_pos.mpr (one_lt_pow₀ hq (by norm_num))
  have hδ2 : 0 < δ ^ 2 := by positivity
  have hp : 0 < 3 * q ^ 8 * (q ^ 2 + 1) ^ 2 * (q ^ 4 + q ^ 2 + 1) * (q ^ 2 + 3) *
      (q ^ 4 - 1) * δ ^ 2 := by positivity
  have e : -(3 * q ^ 4 * (q ^ 2 + 1) * δ * (q ^ 4 - 1)) *
      (q ^ 4 * (q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1) * δ * (q ^ 2 + 3)) =
      -(3 * q ^ 8 * (q ^ 2 + 1) ^ 2 * (q ^ 4 + q ^ 2 + 1) * (q ^ 2 + 3) *
        (q ^ 4 - 1) * δ ^ 2) := by ring
  rw [e]; linarith

/-- **Reversed orientation.** For `1 < q` and any `δ ≠ 0`, `0 < (Σ⁰ − Λ)(Ξ − N)`:
`Σ⁰` sits on the `Ξ` side of `Λ`. -/
theorem reversed_sigma0_toward_xi (q a δ : R) (hq : 1 < q) (hδ : δ ≠ 0) :
    0 < (massSigma0Rev q a a (a + δ) - massLambdaRev q a a (a + δ)) *
        (massXiRev q a (a + δ) - massNRev q a a) := by
  rw [sigma0_minus_lambda_rev, xi_minus_n_rev]
  have hq0 : 0 < q := lt_trans zero_lt_one hq
  have hq4m1 : 0 < q ^ 4 - 1 := sub_pos.mpr (one_lt_pow₀ hq (by norm_num))
  have hδ2 : 0 < δ ^ 2 := by positivity
  have e : q ^ 2 * (q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1) * δ * (q ^ 4 - 1) *
      (q ^ 2 * (q ^ 2 + 1) * δ * (2 * q ^ 8 + q ^ 6 + 3 * q ^ 4 + 4 * q ^ 2 + 2)) =
      q ^ 4 * (q ^ 2 + 1) ^ 2 * (q ^ 4 + q ^ 2 + 1) * (q ^ 4 - 1) *
        (2 * q ^ 8 + q ^ 6 + 3 * q ^ 4 + 4 * q ^ 2 + 2) * δ ^ 2 := by ring
  rw [e]; positivity

/-- **The order is one bit.** For `1 < q` and `δ ≠ 0`: `(Σ⁰ − Λ)(Ξ − N) < 0 ↔ χ = true`. -/
theorem lambda_toward_xi_iff (χ : Bool) (q a δ : R) (hq : 1 < q) (hδ : δ ≠ 0) :
    (massSigma0χ χ q a a (a + δ) - massLambdaχ χ q a a (a + δ)) *
        (massXiχ χ q a (a + δ) - massNχ χ q a a) < 0 ↔ χ = true := by
  cases χ
  · simp only [massSigma0χ, massLambdaχ, massXiχ, massNχ, Bool.false_eq_true, if_false,
      iff_false, not_lt]
    exact (reversed_sigma0_toward_xi q a δ hq hδ).le
  · simp only [massSigma0χ, massLambdaχ, massXiχ, massNχ, if_true, iff_true]
    exact forward_lambda_toward_xi q a δ hq hδ

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- **Negating every mass changes nothing.** The product is the same for the masses `M` and
`−M` (the two signs of the readout N24). -/
theorem product_neg_masses (s0 l x n : R) :
    ((-s0) - (-l)) * ((-x) - (-n)) = (s0 - l) * (x - n) := by ring

end QOU.EightfoldWay.MurphyOctetRegisterReading
