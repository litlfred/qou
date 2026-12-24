import QOU.BraidsAndKnots.NucleonWeightSpaceTwoTerm

/-!
# The derived quantum-trace weighting of the two-term charge insertion

Setting as in `NucleonWeightSpaceTwoTerm`: level-2 Jimbo braiding, the proton-type `(2,1)` and
neutron-type `(1,2)` weight spaces of `(C²)^{⊗3}`, the Borromean nucleon `V³ = (σ₁σ₂⁻¹)³`.

**The weighting.** Convention D's Markov trace is the `U_q(sl₂)` quantum trace
`Tr(K^{⊗n} ·) / [2]_q^n` with `K = diag(q, q⁻¹)` per strand. On two strands this is checked
here against the one-crossing `Ř` (`qtrace_crossing_eq_zD`): `Tr(K⊗K Ř)/[2]_q² = q³/(q²+1)`,
the convention-D parameter `z_D`. Since `K^{⊗3}` acts on the `(2,1)` space as `q` and on the
`(1,2)` space as `q⁻¹` (`Kp`, `Kn`), the weight-space trace of an insertion `X` is

  `t_X(W_p) = q · tr(X_p V_p³) / [2]_q³`,   `t_X(W_n) = q⁻¹ · tr(X_n V_n³) / [2]_q³`.

**What is proved.** The charge insertions are in the ninth-units `(3Q) ⊗ (3Q)` of
`NucleonWeightSpaceTwoTerm` §8, so each value below is `9` times the value in charge units.
* `deltaT_adjacent_raw_eq`: the pre-registered adjacent rule (`X = Q₁₂ + Q₂₃`, no subtraction)
  gives `(2q¹⁴−2q¹²−9q¹⁰+20q⁸−26q⁶+18q⁴−13q²+4) / (q⁴(q²+1)³)`.
* `deltaT_adjacent_connected_eq`: with the static `−2·1` (`(−2/9)·1` in charge units) removed
  from the neutron insertion the difference is `(q−1)⁴(q+1)⁴(q²+2)(2q⁴+1) / (q⁴(q²+1)³)`.
* `knkp_connected_eq` / `knkp_eq_qdim_div_three_mul_deltaT_connected`: the historical `KnKp`
  entry of the weighting menu, `q⁻¹·(1/3)tr_conn(n) − q·(1/3)tr_conn(p)`, is the connected
  derived difference times `[2]_q³/3`. It carries the derived weight and the classical
  normalisation `1/3` in place of the quantum dimension `[2]_q³`.
* `deltaT_allPairs_raw_eq` / `deltaT_allPairs_connected_eq_zero`: the permutation-complete
  insertion `Q₁₂ + Q₂₃ + Q₁₃` gives `3P(q)/(q⁴(q²+1)³)` with
  `P = q¹²−3q¹⁰+3q⁸−5q⁶+3q⁴−3q²+1`; its connected part is `0`.

The choice between the adjacent and the all-pairs insertion, between raw and connected, and the
overall sign of the mass contribution are not decided here. No numerical value enters.
-/

namespace QOU.BraidsAndKnots.NucleonWeightSpaceQTrace

open Matrix
open QOU.BraidsAndKnots.NucleonWeightSpaceTraces
open QOU.BraidsAndKnots.NucleonWeightSpaceTwoTerm

variable {R : Type*} [CommRing R]

/-! ## 1. The weighting on one crossing -/

/-- `K ⊗ K` on `C² ⊗ C²` in the basis `uu, ud, du, dd`. -/
noncomputable def KK (q : R) : Matrix (Fin 4) (Fin 4) R :=
  Matrix.diagonal ![q ^ 2, 1, 1, Ring.inverse q ^ 2]

/-- The Jimbo crossing `Ř` on `C² ⊗ C²` in the basis `uu, ud, du, dd`. -/
noncomputable def crossingR (q : R) : Matrix (Fin 4) (Fin 4) R :=
  !![q, 0, 0, 0; 0, 0, 1, 0; 0, 1, q - Ring.inverse q, 0; 0, 0, 0, q]

/-- `[2]_q⁻¹ = q (q² + 1)⁻¹`. -/
theorem inverse_qInt2 (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    Ring.inverse (q + Ring.inverse q) = q * Ring.inverse (q ^ 2 + 1) := by
  have e := Ring.mul_inverse_cancel q hq
  have es := Ring.mul_inverse_cancel _ hq2
  have hu : IsUnit (q + Ring.inverse q) := by
    rw [show q + Ring.inverse q = Ring.inverse q * (q ^ 2 + 1) by linear_combination (-q) * e]
    exact (isUnit_ringInverse.2 hq).mul hq2
  have et := Ring.mul_inverse_cancel _ hu
  linear_combination (-Ring.inverse (q + Ring.inverse q)) * es +
    (-Ring.inverse (q + Ring.inverse q) * Ring.inverse (q ^ 2 + 1)) * e +
    (q * Ring.inverse (q ^ 2 + 1)) * et

/-- `Tr(K⊗K Ř) / [2]_q² = q³/(q²+1)`: the quantum trace on one crossing is the convention-D
Markov parameter `z_D`. -/
theorem qtrace_crossing_eq_zD (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    trace (KK q * crossingR q) * Ring.inverse ((q + Ring.inverse q) ^ 2) =
      q ^ 3 * Ring.inverse (q ^ 2 + 1) := by
  have e := Ring.mul_inverse_cancel q hq
  have es := Ring.mul_inverse_cancel _ hq2
  rw [← Ring.inverse_pow, inverse_qInt2 q hq hq2]
  simp [KK, crossingR, Matrix.trace, Fin.sum_univ_four, Matrix.mul_apply, Matrix.diagonal]
  · linear_combination (-q^2*Ring.inverse (q ^ 2 + 1)*(q^4*Ring.inverse q*Ring.inverse (q ^ 2
      + 1) + q^3*Ring.inverse (q ^ 2 + 1) + q^2*Ring.inverse q*Ring.inverse (q ^ 2
      + 1) - q^2*Ring.inverse q + q*Ring.inverse (q ^ 2
      + 1) - q - Ring.inverse q*Ring.inverse (q ^ 2 + 1))) * e
      + (q^5*Ring.inverse q^2*Ring.inverse (q ^ 2 + 1)) * es

/-! ## 2. Weight-space traces under the quantum-trace weighting -/

private theorem qdim_eq (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    Ring.inverse ((q + Ring.inverse q) ^ 3) = q ^ 3 * Ring.inverse (q ^ 2 + 1) ^ 3 := by
  rw [← Ring.inverse_pow, inverse_qInt2 q hq hq2]
  ring

/-- The pre-registered adjacent rule (raw insertion). -/
theorem deltaT_adjacent_raw_eq (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    (trace (Kn q * ((Q12n + Q23n) * borromeanV3B q)) -
        trace (Kp q * ((Q12p + Q23p) * borromeanV3A q))) *
      Ring.inverse ((q + Ring.inverse q) ^ 3) =
      (2 * q ^ 14 - 2 * q ^ 12 - 9 * q ^ 10 + 20 * q ^ 8 - 26 * q ^ 6 + 18 * q ^ 4
          - 13 * q ^ 2 + 4) * Ring.inverse (q ^ 4 * (q ^ 2 + 1) ^ 3) := by
  rw [Kn, Kp, Matrix.smul_mul, Matrix.smul_mul, Matrix.one_mul, Matrix.one_mul,
    Matrix.trace_smul, Matrix.trace_smul, smul_eq_mul, smul_eq_mul,
    trace_QAdjn_borromeanV3 q hq, trace_QAdjp_borromeanV3 q hq, qdim_eq q hq hq2]
  have e := Ring.mul_inverse_cancel q hq
  have es := Ring.mul_inverse_cancel _ hq2
  simp only [Ring.mul_inverse_rev, ← Ring.inverse_pow]
  · linear_combination (Ring.inverse q^4*Ring.inverse (q ^ 2 + 1)^3*(2*q^15*Ring.inverse q
      + 4*q^14*Ring.inverse q^2
      + 2*q^14 - 2*q^13*Ring.inverse q - 15*q^12*Ring.inverse q^2 - 2*q^12
      - 9*q^11*Ring.inverse q + 24*q^10*Ring.inverse q^2 - 9*q^10
      + 20*q^9*Ring.inverse q - 32*q^8*Ring.inverse q^2 + 20*q^8 - 26*q^7*Ring.inverse q
      + 24*q^6*Ring.inverse q^2 - 26*q^6 + 18*q^5*Ring.inverse q - 15*q^4*Ring.inverse q^2
      + 18*q^4 - 13*q^3*Ring.inverse q + 4*q^2*Ring.inverse q^2 - 13*q^2 + 4*q*Ring.inverse q
      + 4)) * e

/-- The connected adjacent insertion: static `(−2/9)·1` removed from the neutron side (here
`-2·1`, in ninth-units). -/
theorem deltaT_adjacent_connected_eq (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    (Ring.inverse q * (trace ((Q12n + Q23n) * borromeanV3B q) + 2 * trace (borromeanV3B q)) -
        q * trace ((Q12p + Q23p) * borromeanV3A q)) *
      Ring.inverse ((q + Ring.inverse q) ^ 3) =
      (q - 1) ^ 4 * (q + 1) ^ 4 * (q ^ 2 + 2) * (2 * q ^ 4 + 1) *
        Ring.inverse (q ^ 4 * (q ^ 2 + 1) ^ 3) := by
  rw [trace_QAdjn_borromeanV3_connected q hq, trace_QAdjp_borromeanV3 q hq,
    qdim_eq q hq hq2]
  have e := Ring.mul_inverse_cancel q hq
  have es := Ring.mul_inverse_cancel _ hq2
  simp only [Ring.mul_inverse_rev, ← Ring.inverse_pow]
  · linear_combination (Ring.inverse q^4*Ring.inverse (q ^ 2 + 1)^3*(q - 1)^4*(q
      + 1)^4*(2*q^7*Ring.inverse q + 2*q^6*Ring.inverse q^2 + 2*q^6
      + 4*q^5*Ring.inverse q - q^4*Ring.inverse q^2 + 4*q^4 + q^3*Ring.inverse q
      + 2*q^2*Ring.inverse q^2 + q^2 + 2*q*Ring.inverse q + 2)) * e

/-- Closed form of the historical `KnKp` entry on the connected traces (with its `1/3`). -/
theorem knkp_connected_eq (q : R) (hq : IsUnit q) :
    Ring.inverse q * (Ring.inverse 3 * (trace ((Q12n + Q23n) * borromeanV3B q) +
          2 * trace (borromeanV3B q))) -
        q * (Ring.inverse 3 * trace ((Q12p + Q23p) * borromeanV3A q)) =
      (q - 1) ^ 4 * (q + 1) ^ 4 * (q ^ 2 + 2) * (2 * q ^ 4 + 1) * Ring.inverse (3 * q ^ 7) := by
  rw [trace_QAdjn_borromeanV3_connected q hq, trace_QAdjp_borromeanV3 q hq]
  have e := Ring.mul_inverse_cancel q hq
  simp only [Ring.mul_inverse_rev, ← Ring.inverse_pow]
  · linear_combination (-2*q*Ring.inverse q^6*Ring.inverse 3*(q - 1)^4*(q + 1)^4*(q^2 - q
      + 1)*(q^2 + q + 1)) * e

/-- `KnKp = ([2]_q³ / 3) · Δt_derived^{conn}`: the menu entry carries the derived weight with
the normalisation `1/3` in place of `1/[2]_q³`. -/
theorem knkp_eq_qdim_div_three_mul_deltaT_connected (q : R) (hq : IsUnit q)
    (hq2 : IsUnit (q ^ 2 + 1)) :
    Ring.inverse q * (Ring.inverse 3 * (trace ((Q12n + Q23n) * borromeanV3B q) +
          2 * trace (borromeanV3B q))) -
        q * (Ring.inverse 3 * trace ((Q12p + Q23p) * borromeanV3A q)) =
      (q + Ring.inverse q) ^ 3 * Ring.inverse 3 *
        ((Ring.inverse q * (trace ((Q12n + Q23n) * borromeanV3B q) +
              2 * trace (borromeanV3B q)) -
            q * trace ((Q12p + Q23p) * borromeanV3A q)) *
          Ring.inverse ((q + Ring.inverse q) ^ 3)) := by
  have e := Ring.mul_inverse_cancel q hq
  have hu : IsUnit ((q + Ring.inverse q) ^ 3) := by
    rw [show q + Ring.inverse q = Ring.inverse q * (q ^ 2 + 1) by linear_combination (-q) * e]
    exact ((isUnit_ringInverse.2 hq).mul hq2).pow 3
  have eu := Ring.mul_inverse_cancel _ hu
  linear_combination (-(Ring.inverse 3 * (Ring.inverse q * (trace ((Q12n + Q23n) *
      borromeanV3B q) + 2 * trace (borromeanV3B q)) -
      q * trace ((Q12p + Q23p) * borromeanV3A q)))) * eu

/-- The permutation-complete insertion `Q₁₂ + Q₂₃ + Q₁₃` (raw). -/
theorem deltaT_allPairs_raw_eq (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    (trace (Kn q * ((Q12n + Q23n + Q13n) * borromeanV3B q)) -
        trace (Kp q * ((Q12p + Q23p + Q13p) * borromeanV3A q))) *
      Ring.inverse ((q + Ring.inverse q) ^ 3) =
      3 * (q ^ 12 - 3 * q ^ 10 + 3 * q ^ 8 - 5 * q ^ 6 + 3 * q ^ 4 - 3 * q ^ 2 + 1) *
        Ring.inverse (q ^ 4 * (q ^ 2 + 1) ^ 3) := by
  rw [QPairN_eq_sum, QPairP_eq_sum, QPairN, QPairP, Kn, Kp]
  simp only [Matrix.smul_mul, Matrix.one_mul, Matrix.zero_mul, Matrix.mul_zero,
    Matrix.trace_smul, Matrix.trace_zero, smul_eq_mul]
  rw [trace_borromeanV3B q hq, qdim_eq q hq hq2]
  have e := Ring.mul_inverse_cancel q hq
  have es := Ring.mul_inverse_cancel _ hq2
  simp only [Ring.mul_inverse_rev, ← Ring.inverse_pow]
  · linear_combination (3*Ring.inverse q^4*Ring.inverse (q ^ 2 + 1)^3*(q^2*Ring.inverse q^2
      + q*Ring.inverse q + 1)*(q^12 - 3*q^10 + 3*q^8 - 5*q^6 + 3*q^4 - 3*q^2 + 1)) * e

/-- The connected part of the permutation-complete insertion vanishes on `V³`. -/
theorem deltaT_allPairs_connected_eq_zero (q : R) :
    Ring.inverse q * (trace ((Q12n + Q23n + Q13n) * borromeanV3B q) + 3 * trace (borromeanV3B q)) -
        q * trace ((Q12p + Q23p + Q13p) * borromeanV3A q) = 0 := by
  rw [QPairN_eq_sum, QPairP_eq_sum, QPairN, QPairP]
  simp only [Matrix.smul_mul, Matrix.one_mul, Matrix.zero_mul, Matrix.trace_smul,
    Matrix.trace_zero, smul_eq_mul]
  ring

end QOU.BraidsAndKnots.NucleonWeightSpaceQTrace
