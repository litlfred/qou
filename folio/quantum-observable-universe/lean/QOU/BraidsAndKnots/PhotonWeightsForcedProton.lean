import QOU.BraidsAndKnots.NucleonWeightSpaceTwoTerm
import QOU.StandardModel.PhotonWeightsForced

/-!
# `1, V, V²` are linearly independent on the proton weight space, for every `q ≠ 0`

Bean `qou-99qc`. Owner 2026-11-22: "Try independence first".

`QOU.PhotonWeightsForced.vOnly_factorisation_forced` takes the linear independence of
`1, V, V²` as a hypothesis. Here it is discharged on the proton `(2,1)` weight space, where
`V = σ₀σ₁⁻¹` is `borromeanVA q`. Three matrix entries suffice: `(0,0)`, `(0,1)` and `(1,0)`.
Their coefficient matrix is triangular with determinant `1`, so the only hypothesis is `q ≠ 0`.

Consequence (`borromeanVA_photon_weights_forced`): on the proton weight space, *inside the V-only
ansatz* (each photon of the shape `c + eV`, i.e. `φ₀ = φ₁ = 0`), a factorisation
`V³ = (c + eV)(d + fV)` forces `cd = 1`, and if moreover `c = d = 1` then `{e, f} = {qh, −q⁻¹h}`.
The independence hypothesis is discharged here, so `q ≠ 0` is the only one left *besides the
ansatz and `c = d = 1`*. The owner ruling of 2026-11-21 does not supply the V-only shape, so the
weights `qh, −q⁻¹h` remain ruled, not derived (see `QOU.PhotonWeightsForced`).
-/

namespace QOU.BraidsAndKnots.PhotonWeightsForcedProton

open Matrix
open QOU.BraidsAndKnots.NucleonWeightSpaceTraces
open QOU.BraidsAndKnots.NucleonWeightSpaceTwoTerm
open QOU.PhotonWeightsForced

section Ring

variable {R : Type*} [CommRing R]

/-- **`1, V, V²` are linearly independent on the proton weight space**, over any commutative ring in which
`q` is a unit. -/
theorem linearIndependent_one_V_Vsq (q : R) (hq : IsUnit q) :
    LinearIndependent R ![(1 : Matrix (Fin 3) (Fin 3) R), borromeanVA q,
      borromeanVA q * borromeanVA q] := by
  rw [Fintype.linearIndependent_iff]
  intro g hg
  have e00 := congrFun (congrFun hg 0) 0
  have e01 := congrFun (congrFun hg 0) 1
  have e10 := congrFun (congrFun hg 1) 0
  simp [Fin.sum_univ_three, borromeanVA, A₁, A₂Inv] at e00 e01 e10
  have h2 : g 2 = 0 := by linear_combination q * e10 - g 2 * Ring.mul_inverse_cancel q hq
  rw [h2, zero_mul, add_zero] at e01 e00
  have h1 : g 1 = 0 := by
    linear_combination Ring.inverse q * e01 - g 1 * Ring.mul_inverse_cancel q hq
  rw [h1, zero_mul, add_zero] at e00
  intro i; fin_cases i <;> simp [e00, h1, h2]

end Ring

variable {R : Type*} [Field R]

/-- **Inside the V-only ansatz, the factorisation of the proton `V³` is forced, for every `q ≠ 0`.**
`cd = 1` is derived; `c = d = 1` is assumed. -/
theorem borromeanVA_photon_weights_forced (q : R) (hq : q ≠ 0) (c d e f : R)
    (hprod : (c • (1 : Matrix (Fin 3) (Fin 3) R) + e • borromeanVA q) *
        (d • (1 : Matrix (Fin 3) (Fin 3) R) + f • borromeanVA q) = borromeanV3A q) :
    c * d = 1 ∧
      (c = 1 → d = 1 →
        ((e = q * (q - q⁻¹) ∧ f = -q⁻¹ * (q - q⁻¹)) ∨
          (e = -q⁻¹ * (q - q⁻¹) ∧ f = q * (q - q⁻¹)))) := by
  have hcube : borromeanVA q * borromeanVA q * borromeanVA q =
      (1 : Matrix (Fin 3) (Fin 3) R) + (q - q⁻¹) ^ 2 • borromeanVA q +
        (-(q - q⁻¹) ^ 2) • (borromeanVA q * borromeanVA q) := by
    have := borromeanV3A_eq_one_add_h_sq_V_sub_V_sq q hq.isUnit
    simp only [Ring.inverse_eq_inv'] at this
    rw [borromeanV3A] at this
    rw [this, neg_smul, sub_eq_add_neg]
  exact vOnly_factorisation_forced (borromeanVA q) q hq
    (linearIndependent_one_V_Vsq q hq.isUnit) hcube c d e f (by rw [hprod]; rfl)

end QOU.BraidsAndKnots.PhotonWeightsForcedProton
