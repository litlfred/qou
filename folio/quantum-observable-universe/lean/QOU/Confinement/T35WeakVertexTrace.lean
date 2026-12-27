/-
# The `T(3,5)` weak-vertex word under convention D

Bean `qou-99qc`, route R3 of 2026-11-20. `predicted-spectra/beta-decay-skein-properties`
claims that the weak vertex form factor `𝒲(q) = tr_Markov((σ₁σ₂)⁵)` lies in `ℤ[q^{±1/2}]`.
This file computes it under convention D, using the neutron weight space `W₋ = (3) ⊕ (2,1)`
of `IsospinRaisingRoundTrip` (on which `σᵢ` satisfy the `H₃(q)` relations, proved there).

* `trace_T35_Wm`: `tr_{W₋}((σ₁σ₂)⁵) = q¹⁰ − 1`. With `χ₍₃₎ = q¹⁰` this gives `χ₍₂,₁₎ = −1`.
* `zD_T35`: the convention-D trace `y₃χ₍₃₎ + y₂₁χ₍₂,₁₎` (`y₁₁₁ = 0`) is
  `q²(q¹² + q⁸ − 1)/(q² + 1)²`, whose denominator `(q²+1)²` is not a monomial: the claimed
  membership in `ℤ[q^{±1/2}]` fails under convention D (it was a convention-C statement).

Generic `[CommRing K]` with `q` a unit (`Ring.inverse` for division), no `ℝ`, no `sorry`.

-- Ref: [jones1987] https://doi.org/10.2307/1971403
-/
import QOU.Confinement.IsospinRaisingRoundTrip

namespace QOU.QuarkState.T35WeakVertexTrace

open QOU.QuarkState.IsospinRaisingRoundTrip

variable {K : Type*} [CommRing K] {q : K}

theorem sm12_eq (hq : IsUnit q) :
    sm1 q * sm2 q = kop ![![0, 0, 1], ![q, 0, q - Ring.inverse q], ![0, q, q ^ 2 - 1]] := by
  have e := Ring.mul_inverse_cancel q hq
  refine ext_ent fun i j => ?_
  fin_cases i <;> fin_cases j <;>
    simp [sm1, sm2, ent_mul, ent_kop, Fin.sum_univ_three]
  · linear_combination (-1) * e

theorem trace_T35_Wm (hq : IsUnit q) : trace ((sm1 q * sm2 q) ^ 5) = q ^ 10 - 1 := by
  have e := Ring.mul_inverse_cancel q hq
  rw [sm12_eq hq]
  simp [pow_succ, trace_fin_three, ent_mul, ent_kop, Fin.sum_univ_three]
  · linear_combination (-5*q*(q^5 - q^3 - q^2*Ring.inverse q + q + Ring.inverse q)) * e

/-- **Convention D on `(σ₁σ₂)⁵`.** `χ₍₂,₁₎ = tr_{W₋} − χ₍₃₎ = −1`. (No hypothesis on `q² + 1`
is needed: both sides carry the same `Ring.inverse ((q² + 1)²)`.) -/
theorem zD_T35 (hq : IsUnit q) :
    (q ^ 4 + 1) * Ring.inverse ((q ^ 2 + 1) ^ 2) * q ^ 10 +
        q ^ 2 * Ring.inverse ((q ^ 2 + 1) ^ 2) * (trace ((sm1 q * sm2 q) ^ 5) - q ^ 10) =
      q ^ 2 * (q ^ 12 + q ^ 8 - 1) * Ring.inverse ((q ^ 2 + 1) ^ 2) := by
  rw [trace_T35_Wm hq]
  ring

end QOU.QuarkState.T35WeakVertexTrace
