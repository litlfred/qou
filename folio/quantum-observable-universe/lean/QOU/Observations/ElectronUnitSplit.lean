/-
# Why the two electron units differ by `τ_e/ℏ_q²`

Companion to `QOU.Observations.EnergyScaleMap` (W6, beans `qou-91w7`, `qou-6gf9`, issue #9164).
The corpus normalises the electron two ways:

* the trace pipeline, electron weight `τ_e = T(σ₀σ₁σ₀)`, the convention-D trace of the ruled
  electron word (`E0WeightCandidates.tau_electron`);
* the mass formula `m(K) = m_e·Vol(K)·ρ(K)/ℏ_q²`, unit `m_e/ℏ_q²`, electron weight `ℏ_q²`.

Their units differ by `R = τ_e/ℏ_q²`. This file derives `R`:

* `electron_21_trace_zero`: the electron word has trace `0` in the `(2,1)` block, so
  `τ_e = q³ · y₍₃₎(q)` (`tau_electron_eq_framing_mul_y3`): framing `q³` (writhe 3) times the
  Ocneanu weight of the one-row block. The whole electron trace lives in that block.
* `y3_split`: `y₍₃₎ = 1/2 + h²/(2[2]²)`, `h = q − q⁻¹`, `[2] = q + q⁻¹`. The constant `1/2` is
  the classical value `2^{c−n}` (`traceD_one`, `c = 2`, `n = 3`).
* `y3_bar`: `y₍₃₎` is bar-invariant, which is why its departure from `1/2` is of order two.
* `y3_quantum_part_eq`: that order-two part is `ℏ_q² · q²(q+1)²/(2(q²+1)²)`.
* `unit_ratio_split`: hence `R = q³/(2ℏ_q²) + q⁵(q+1)²/(2(q²+1)²)` exactly.

And the gap on the mass-formula side:

* `product_weight_ne`: a chart whose weight is a product `V·ρ` cannot match a non-zero
  calibration on an object with `V = 0`. The ruled electron closes to the Hopf link, a torus
  link, whose hyperbolic volume is `0` (Thurston; cited, not formalised). So the mass formula's
  own rule gives the electron weight `0`, and its electron weight `ℏ_q²` is not of the formula's
  form: it is the CAL-1 placement, put in by hand.

Everything here is over a generic field (§7c). No numerical value enters.
-/
import QOU.Nuclear.E0WeightCandidates
import QOU.Core.QStep

namespace QOU.Observations.ElectronUnitSplit

open QOU.QBeta.WeightSpaceMarkov QOU.QBeta.E0WeightCandidates

section RingForm

/-! ### Ring forms

The statements over any commutative ring (`q⁻¹ ↦ Ring.inverse q`, `≠ 0 ↦ IsUnit`, `1/2 ↦ ⅟2`).
The field statements below are corollaries through `hbarQ_eq_R` and the bridges of
`WeightSpaceMarkov` / `E0WeightCandidates`. -/

variable {R : Type*} [CommRing R]

/-- `ℏ_q = 1 − q⁻¹` over a ring. -/
noncomputable def hbarQR (q : R) : R := QStep.stepBwd (Ring.inverse q)

/-- The electron word has trace zero in the `(2,1)` block, over a ring. -/
theorem electron_21_trace_zeroR (q : R) (hq : IsUnit q) :
    (r21aR q * r21bR q * r21aR q).trace = 0 := by
  have e := Ring.mul_inverse_cancel q hq
  simp [r21aR, r21bR, Matrix.trace_fin_two]
  linear_combination (-q + Ring.inverse q) * e

/-- `τ_e = q³ · y₍₃₎` over a ring. -/
theorem tau_electron_eq_framing_mul_y3R (q : R) (hq : IsUnit q) :
    tauD3R q (q ^ 3) (r21aR q * r21bR q * r21aR q) = q ^ 3 * y3R q := by
  unfold tauD3R
  rw [electron_21_trace_zeroR q hq]
  ring

/-- `y₍₃₎ = 1/2 + h²/(2[2]²)` over a ring with `2` invertible. -/
theorem y3_splitR [Invertible (2 : R)] (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    y3R q = ⅟2 + (q - Ring.inverse q) ^ 2 * (⅟2 * Ring.inverse ((q + Ring.inverse q) ^ 2)) := by
  have hy : Ring.inverse ((q + Ring.inverse q) ^ 2) = q ^ 2 * Ring.inverse (q ^ 2 + 1) ^ 2 :=
    y21R_closed q hq hq2
  rw [y3R_closed q hq hq2, hy]
  have e := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ hq2
  have ea : (2 : R) * ⅟2 = 1 := mul_invOf_self _
  generalize Ring.inverse (q ^ 2 + 1) = T at *
  generalize Ring.inverse q = i_q at *
  generalize ⅟(2 : R) = i_a at *
  · linear_combination (-q^2*i_q^2*i_a*(q^2*T + T + 1)) * e2 + (q^5*T^2*i_q*i_a
      + q^4*T^2*i_a - 2*q^3*T^2*i_q*i_a + 2*q^3*T^2*i_q + 2*q^2*T^2 + q*i_q*i_a - q*i_q
      + i_a - 1) * e + (q^2*i_q^2*(2*q^2*T^2 - 1)) * ea

/-- `ℏ_q = (q − 1)·q⁻¹` is a unit when `q` and `q − 1` are. -/
theorem isUnit_hbarQR (q : R) (hq : IsUnit q) (hq1 : IsUnit (q - 1)) : IsUnit (hbarQR q) := by
  have e := Ring.mul_inverse_cancel q hq
  have h : hbarQR q = (q - 1) * Ring.inverse q := by
    unfold hbarQR QStep.stepBwd; linear_combination (-1 : R) * e
  rw [h]; exact hq1.mul hq.ringInverse

/-- The order-two part of `y₍₃₎` is `ℏ_q² · q²(q+1)²/(2(q²+1)²)`, over a ring. -/
theorem y3_quantum_part_eqR [Invertible (2 : R)] (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    (q - Ring.inverse q) ^ 2 * (⅟2 * Ring.inverse ((q + Ring.inverse q) ^ 2)) =
      hbarQR q ^ 2 * (q ^ 2 * (q + 1) ^ 2 * (⅟2 * Ring.inverse ((q ^ 2 + 1) ^ 2))) := by
  have hy : Ring.inverse ((q + Ring.inverse q) ^ 2) = q ^ 2 * Ring.inverse (q ^ 2 + 1) ^ 2 :=
    y21R_closed q hq hq2
  rw [hy, ← Ring.inverse_pow]
  unfold hbarQR QStep.stepBwd
  have e := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ hq2
  generalize Ring.inverse (q ^ 2 + 1) = T at *
  generalize Ring.inverse q = i_q at *
  generalize ⅟(2 : R) = i_a at *
  · linear_combination (-q^2*T^2*i_a*(q*i_q - 2*q + 2*i_q - 1)) * e

/-- The unit ratio over a ring: `τ_e/ℏ_q² = q³/(2ℏ_q²) + q⁵(q+1)²/(2(q²+1)²)`. -/
theorem unit_ratio_splitR [Invertible (2 : R)] (q : R) (hq : IsUnit q) (hq1 : IsUnit (q - 1))
    (hq2 : IsUnit (q ^ 2 + 1)) :
    tauD3R q (q ^ 3) (r21aR q * r21bR q * r21aR q) * Ring.inverse (hbarQR q ^ 2) =
      q ^ 3 * (⅟2 * Ring.inverse (hbarQR q ^ 2)) +
        q ^ 5 * (q + 1) ^ 2 * (⅟2 * Ring.inverse ((q ^ 2 + 1) ^ 2)) := by
  have hh := Ring.mul_inverse_cancel _ ((isUnit_hbarQR q hq hq1).pow 2)
  rw [tau_electron_eq_framing_mul_y3R q hq, y3_splitR q hq hq2, y3_quantum_part_eqR q hq hq2]
  generalize Ring.inverse ((q ^ 2 + 1) ^ 2) = T at *
  generalize Ring.inverse (hbarQR q ^ 2) = H at *
  generalize hbarQR q = h at *
  generalize ⅟(2 : R) = i_a at *
  · linear_combination (q^5*T*i_a*(q + 1)^2) * hh

/-- **A product weight vanishing on the electron cannot match CAL-1.** If a chart's weight is
`V·ρ` and `V e = 0`, its value at `e` is `0`, so it is not a non-zero `m_e`. -/
theorem product_weight_ne {ι : Type*} (V ρ : ι → R) (unit me : R) (e : ι)
    (hV : V e = 0) (hme : me ≠ 0) : unit * (V e * ρ e) ≠ me := by
  rw [hV, zero_mul, mul_zero]
  exact hme.symm

end RingForm

section FieldForm

variable {R : Type*} [CommRing R]

private theorem inverse_inverse_of_isUnit {q : R} (hq : IsUnit q) :
    Ring.inverse (Ring.inverse q) = q := by
  calc Ring.inverse (Ring.inverse q)
      = Ring.inverse (Ring.inverse q) * (Ring.inverse q * q) := by
          rw [Ring.inverse_mul_cancel _ hq, mul_one]
    _ = q := by rw [← mul_assoc, Ring.inverse_mul_cancel _ hq.ringInverse, one_mul]

/-- `ℏ_q = 1 − q⁻¹` over any commutative ring (`Ring.inverse`). -/
noncomputable def hbarQ (q : R) : R := QStep.stepBwd (Ring.inverse q)

theorem hbarQ_eq_R (q : R) : hbarQ q = hbarQR q := rfl

/-- **The electron word has trace zero in the `(2,1)` block.** -/
theorem electron_21_trace_zero (q : R) (hq : IsUnit q) :
    (r21aR q * r21bR q * r21aR q).trace = 0 :=
  electron_21_trace_zeroR q hq

/-- **`τ_e = q³ · y₍₃₎`**: framing times the one-row Ocneanu weight. -/
theorem tau_electron_eq_framing_mul_y3 (q : R) (hq : IsUnit q) :
    tauD3R q (q ^ 3) (r21aR q * r21bR q * r21aR q) = q ^ 3 * y3R q :=
  tau_electron_eq_framing_mul_y3R q hq

private theorem invOf_two_eq (h2 : IsUnit (2 : R)) [Invertible (2 : R)] :
    ⅟(2 : R) = Ring.inverse (2 : R) := by
  rw [← one_mul (Ring.inverse (2 : R)), ← invOf_mul_self (2 : R), mul_assoc,
    Ring.mul_inverse_cancel (2 : R) h2, mul_one]

/-- **`y₍₃₎ = 1/2 + h²/(2[2]²)`.** -/
theorem y3_split (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) (h2 : IsUnit (2 : R)) :
    y3R q = Ring.inverse 2 +
      (q - Ring.inverse q) ^ 2 * Ring.inverse (2 * (q + Ring.inverse q) ^ 2) := by
  let : Invertible (2 : R) := h2.invertible
  have h := y3_splitR q hq hq2
  rw [Ring.mul_inverse_rev]
  rw [invOf_two_eq h2] at h
  linear_combination h

/-- **`y₍₃₎` is bar-invariant for every unit `q`.** -/
theorem y3_bar (q : R) (hq : IsUnit q) : y3R (Ring.inverse q) = y3R q := by
  unfold y3R
  rw [inverse_inverse_of_isUnit hq, add_comm]

/-- **The order-two part of `y₍₃₎` is `ℏ_q² · q²(q+1)²/(2(q²+1)²)`.** -/
theorem y3_quantum_part_eq (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1))
    (h2 : IsUnit (2 : R)) :
    (q - Ring.inverse q) ^ 2 * Ring.inverse (2 * (q + Ring.inverse q) ^ 2) =
      hbarQ q ^ 2 * (q ^ 2 * (q + 1) ^ 2 * Ring.inverse (2 * (q ^ 2 + 1) ^ 2)) := by
  let : Invertible (2 : R) := h2.invertible
  have h := y3_quantum_part_eqR q hq hq2
  rw [hbarQ_eq_R, Ring.mul_inverse_rev, Ring.mul_inverse_rev]
  rw [invOf_two_eq h2] at h
  linear_combination h

theorem hbar_ne_zero [IsDomain R] (q : R) (hq : IsUnit q) (hq1 : q ≠ 1) : hbarQ q ≠ 0 := by
  unfold hbarQ QStep.stepBwd
  intro h
  apply hq1
  have hinv : Ring.inverse q = 1 := by linear_combination -h
  have hmul : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel q hq
  rw [hinv, mul_one] at hmul
  exact hmul

/-- **The unit ratio, exactly:** `τ_e/ℏ_q² = q³/(2ℏ_q²) + q⁵(q+1)²/(2(q²+1)²)`. -/
theorem unit_ratio_split (q : R) (hq : IsUnit q) (hq1 : IsUnit (q - 1))
    (hq2 : IsUnit (q ^ 2 + 1)) (h2 : IsUnit (2 : R)) :
    tauD3R q (q ^ 3) (r21aR q * r21bR q * r21aR q) * Ring.inverse (hbarQ q ^ 2) =
      q ^ 3 * Ring.inverse (2 * hbarQ q ^ 2) +
        q ^ 5 * (q + 1) ^ 2 * Ring.inverse (2 * (q ^ 2 + 1) ^ 2) := by
  let : Invertible (2 : R) := h2.invertible
  have h := unit_ratio_splitR q hq hq1 hq2
  rw [hbarQ_eq_R, Ring.mul_inverse_rev, Ring.mul_inverse_rev]
  rw [invOf_two_eq h2] at h
  linear_combination h

end FieldForm

end QOU.Observations.ElectronUnitSplit
