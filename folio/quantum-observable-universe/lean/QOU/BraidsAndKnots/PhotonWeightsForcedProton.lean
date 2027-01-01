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

variable {R : Type*} [CommRing R] [IsDomain R]

/-- **Inside the V-only ansatz, the factorisation of the proton `V³` is forced, for every unit `q`.**
`cd = 1` is derived; `c = d = 1` is assumed. -/
theorem borromeanVA_photon_weights_forced (q : R) (hq : IsUnit q) (c d e f : R)
    (hprod : (c • (1 : Matrix (Fin 3) (Fin 3) R) + e • borromeanVA q) *
        (d • (1 : Matrix (Fin 3) (Fin 3) R) + f • borromeanVA q) = borromeanV3A q) :
    c * d = 1 ∧
      (c = 1 → d = 1 →
        ((e = q * (q - Ring.inverse q) ∧ f = -Ring.inverse q * (q - Ring.inverse q)) ∨
          (e = -Ring.inverse q * (q - Ring.inverse q) ∧ f = q * (q - Ring.inverse q)))) := by
  set I := (1 : Matrix (Fin 3) (Fin 3) R)
  set V := borromeanVA q
  have hcube : borromeanV3A q =
      I + (q - Ring.inverse q) ^ 2 • V - (q - Ring.inverse q) ^ 2 • (V * V) :=
    borromeanV3A_eq_one_add_h_sq_V_sub_V_sq q hq
  have hcomb :
      (c * d - 1) • I + (c * f + e * d - (q - Ring.inverse q) ^ 2) • V +
        (e * f + (q - Ring.inverse q) ^ 2) • (V * V) = 0 := by
    rw [hcube] at hprod
    have hmul :
        (c • I + e • V) * (d • I + f • V) =
          (c * d) • I + (c * f + e * d) • V + (e * f) • (V * V) := by
      simp only [I, add_mul, mul_add, smul_mul_assoc, mul_smul_comm, smul_add, smul_smul,
        mul_one, one_mul, add_smul]
      rw [mul_comm d c, mul_comm f c, mul_comm d e, mul_comm f e]
      abel
    rw [hmul] at hprod
    calc _ = ((c * d) • I + (c * f + e * d) • V + (e * f) • (V * V)) -
              (I + (q - Ring.inverse q) ^ 2 • V - (q - Ring.inverse q) ^ 2 • (V * V)) := by
            simp only [sub_smul, add_smul, one_smul]; abel
      _ = 0 := sub_eq_zero.mpr hprod
  have hli := Fintype.linearIndependent_iff.mp (linearIndependent_one_V_Vsq q hq)
    ![c * d - 1, c * f + e * d - (q - Ring.inverse q) ^ 2, e * f + (q - Ring.inverse q) ^ 2]
  have hzero : ∀ i : Fin 3,
      (![c * d - 1, c * f + e * d - (q - Ring.inverse q) ^ 2,
          e * f + (q - Ring.inverse q) ^ 2] : Fin 3 → R) i = 0 := by
    apply hli
    simpa [I, V, Fin.sum_univ_three, add_assoc] using hcomb
  have h0 : c * d = 1 := sub_eq_zero.mp (hzero 0)
  refine ⟨h0, fun hc hd => ?_⟩
  have h1 : e + f = (q - Ring.inverse q) ^ 2 := by
    have := hzero 1; simp [hc, hd] at this; linear_combination this
  have h2 : e * f = -(q - Ring.inverse q) ^ 2 := by
    have := hzero 2; simp at this; linear_combination this
  have hqinv : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel q hq
  have hfac : (e - q * (q - Ring.inverse q)) * (e - -Ring.inverse q * (q - Ring.inverse q)) = 0 := by
    linear_combination e * h1 - h2 - (q - Ring.inverse q) ^ 2 * hqinv
  rcases mul_eq_zero.mp hfac with he | he
  · left
    have he' : e = q * (q - Ring.inverse q) := sub_eq_zero.mp he
    exact ⟨he', by linear_combination h1 - he'⟩
  · right
    have he' : e = -Ring.inverse q * (q - Ring.inverse q) := sub_eq_zero.mp he
    exact ⟨he', by linear_combination h1 - he'⟩

end QOU.BraidsAndKnots.PhotonWeightsForcedProton
