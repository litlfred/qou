/-
# The electron's weight on the mass-formula scale: closed form of its energy reading

Thread "Derive the electron's categorical weight", second part (2026-11-27). Analytic half:
`QOU.Transcendental.MassTheory.ElectronMassChartWeight`. Audit:
`docs/audits/2026-11-27-electron-categorical-weight.md` §7.

The mass formula `m(K) = m_e·Vol(K)·ρ(K)/ℏ_q²` gives the electron the weight `1` by hand: its
own rule gives `0` (`ElectronUnitSplit.product_weight_ne`). Its rule, made canonical in #9692,
is the energy reading `w = q ∂_q log Z` (the muon's q-volume `G` is this reading of the quantum
dilogarithm). This file gives the same reading of the electron trace `τ_e` in closed form,
over a generic field:

* `dTauE`: the derivative of `τ_e = q³(q⁴+1)/(q²+1)²`, written out.
* `q_mul_dTauE`: `q·τ_e' = τ_e·w_e`, with
  `w_e = 3 + 4q²(q²−1)/((q⁴+1)(q²+1))` (`wE`).
* `wE_one`: `w_e(1) = 3`, the writhe of `σ₀σ₁σ₀`.
* `wE_bar`: `w_e(q⁻¹) = 6 − w_e(q)`. The non-writhe part is odd under bar.

No measured value enters.
-/
import QOU.Observations.ElectronWeightAdditivity
import QOU.Core.RingInverse

namespace QOU.Observations.ElectronMassChartWeight

open QOU.Observations.ElectronWeightAdditivity

variable {R : Type*} [CommRing R]

/-- The electron's energy-reading weight `w_e = q ∂_q log τ_e`, in closed form (`/` as `Ring.inverse`). -/
noncomputable def wE (q : R) : R :=
  3 + 4 * q ^ 2 * (q ^ 2 - 1) * Ring.inverse ((q ^ 4 + 1) * (q ^ 2 + 1))

/-- The derivative of `τ_e`, written out (quotient rule, `/` as `Ring.inverse`). -/
noncomputable def dTauE (q : R) : R :=
  (3 * q ^ 2 * (q ^ 4 + 1) + q ^ 3 * (4 * q ^ 3)) * Ring.inverse ((q ^ 2 + 1) ^ 2) -
    q ^ 3 * (q ^ 4 + 1) * (2 * (q ^ 2 + 1) * (2 * q)) * Ring.inverse (((q ^ 2 + 1) ^ 2) ^ 2)

/-- **`q·τ_e' = τ_e·w_e`** over any commutative ring where `q⁴ + 1` and `q² + 1` are units. -/
theorem q_mul_dTauE (q : R) (h4 : IsUnit (q ^ 4 + 1)) (h2 : IsUnit (q ^ 2 + 1)) :
    q * dTauE q = tauE q * wE q := by
  unfold dTauE tauE wE
  have e4 := Ring.mul_inverse_cancel _ h4
  have e2 := Ring.mul_inverse_cancel _ h2
  rw [Ring.mul_inverse_rev, ← Ring.inverse_pow, ← Ring.inverse_pow, ← Ring.inverse_pow]
  set i4 := Ring.inverse (q ^ 4 + 1)
  set i2 := Ring.inverse (q ^ 2 + 1)
  clear_value i4 i2
  linear_combination (-4*q^5*i2^2*(q^8*i4*i2^2 - q^6*i4*i2 - q^6*i2^2 + q^4*i4*i2 - q^4*i2^2
      - q^2*i4*i2 - q^2*i2^2 + q^2 - i4*i2^2 + i4*i2 - i2^2)) * e4
    + (4*q^5*i4*i2^2*(q^4 + 1)*(q^6*i4*i2 - q^4*i4*i2 - q^4*i2 + q^2*i4*i2 - q^2*i2 - q^2 - i4*i2)) * e2

/-- **`w_e(1) = 3`**: the writhe, in every commutative ring. -/
theorem wE_one : wE (1 : R) = 3 := by
  unfold wE; simp

/-- **Bar symmetry:** `w_e(q⁻¹) = 6 − w_e(q)` over any commutative ring where `q`, `q⁴ + 1`, `q² + 1`
are units. -/
theorem wE_bar (q : R) (hq : IsUnit q) (h4 : IsUnit (q ^ 4 + 1)) (h2 : IsUnit (q ^ 2 + 1)) :
    wE (Ring.inverse q) = 6 - wE q := by
  have eq1 := Ring.mul_inverse_cancel _ hq
  have e4 := Ring.mul_inverse_cancel _ h4
  have e2 := Ring.mul_inverse_cancel _ h2
  set qi := Ring.inverse q
  set i4 := Ring.inverse (q ^ 4 + 1)
  set i2 := Ring.inverse (q ^ 2 + 1)
  have hinv_prod : Ring.inverse ((qi ^ 4 + 1) * (qi ^ 2 + 1)) = q ^ 6 * i4 * i2 := by
    refine QOU.Core.RingInverse.inverse_eq_of_mul_eq_one ?_
    grind
  unfold wE
  change 3 + 4 * qi ^ 2 * (qi ^ 2 - 1) * Ring.inverse ((qi ^ 4 + 1) * (qi ^ 2 + 1)) =
    6 - (3 + 4 * q ^ 2 * (q ^ 2 - 1) * Ring.inverse ((q ^ 4 + 1) * (q ^ 2 + 1)))
  rw [hinv_prod, Ring.mul_inverse_rev]
  change 3 + 4 * qi ^ 2 * (qi ^ 2 - 1) * (q ^ 6 * i4 * i2) =
    6 - (3 + 4 * q ^ 2 * (q ^ 2 - 1) * (i2 * i4))
  grind

end QOU.Observations.ElectronMassChartWeight
