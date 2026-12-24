import QOU.Observations.ElectronRingMassReading

/-!
# M_tower front F6 — the Markov-move ratios `R_±` and the `[4]` dual

Probe-side Lean for `computations/probes/mtower/f6_markov_invariant_rk_probe.py`
(epic `qou-mtwr`). Not a content block.

Under a Markov move `x ↦ x·l` (`x ∈ H_n`, `l = σₙ^{±1}`) the telescoping ratios
`R_1 … R_n` are unchanged, and one ratio is appended. Its value is
`τ(y·l·l⁺)/(τ(l)²·τ(y)) = (1 + h·τ(l^{±1}))/τ(l)²` (cyclicity plus the Markov property; the probe
checks this to 1e-70). This file proves the closed forms of the two appended ratios over any
commutative ring (§7c, owner ruling 2026-11-27), with `q` and `q² + 1` units and convention-D
parameters `z_D = q³ · (q²+1)⁻¹` and `z̄_D = (q(q²+1))⁻¹` (inverses are `Ring.inverse`):

* `ratio_pos`: `R₊ = (1 + h z_D)/z_D² = [4]/q³`, which is the electron ring mass `massE` (`ratio_pos_eq_massE`);
* `ratio_neg`: `R₋ = (1 − h z̄_D)/z̄_D² = [4]·q³`;
* `ratio_dual`: `R₊/[4] = (R₋/[4])⁻¹` when `[4]` is a unit. So any `g` with `g t = g t⁻¹` takes the same value on
  both appended ratios after dividing by `[4]` (`symm_invariant`). This is the algebraic core of
  candidate (c): `Σ_k [g(R_k/[4]) − g(q³)]` is invariant under both stabilisations.
-/

namespace QOU.SchurWeyl.MTowerF6

open QOU.Observations.ElectronRingMassReading

variable {R : Type*} [CommRing R]

/-- Appended ratio under the positive stabilisation, `(1 + h z_D)/z_D²`. -/
noncomputable def ratioPos (q : R) : R :=
  (1 + (q - Ring.inverse q) * (q ^ 3 * Ring.inverse (q ^ 2 + 1))) *
    Ring.inverse ((q ^ 3 * Ring.inverse (q ^ 2 + 1)) ^ 2)

/-- Appended ratio under the negative stabilisation, `(1 − h z̄_D)/z̄_D²`. -/
noncomputable def ratioNeg (q : R) : R :=
  (1 - (q - Ring.inverse q) * (1 * Ring.inverse (q * (q ^ 2 + 1)))) *
    Ring.inverse ((1 * Ring.inverse (q * (q ^ 2 + 1))) ^ 2)

theorem ratio_pos (q : R) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    ratioPos q = qInt4 q * Ring.inverse (q ^ 3) := by
  have e1 : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
  have hA : (q ^ 2 + 1) * Ring.inverse (q ^ 2 + 1) = 1 := Ring.mul_inverse_cancel _ h2
  have e3 : q ^ 3 * Ring.inverse (q ^ 3) = 1 := Ring.mul_inverse_cancel _ (hq.pow 3)
  have ez : (q ^ 3 * Ring.inverse (q ^ 2 + 1)) ^ 2 *
      Ring.inverse ((q ^ 3 * Ring.inverse (q ^ 2 + 1)) ^ 2) = 1 :=
    Ring.mul_inverse_cancel _ (((hq.pow 3).mul h2.ringInverse).pow 2)
  unfold ratioPos qInt4
  · linear_combination (-q^10*Ring.inverse q^5*Ring.inverse (q ^ 2
      + 1)^3*Ring.inverse (q ^ 3)*Ring.inverse ((q ^ 3 * Ring.inverse (q ^ 2
      + 1)) ^ 2) - q^10*Ring.inverse q^3*Ring.inverse (q ^ 2
      + 1)^3*Ring.inverse (q ^ 3)*Ring.inverse ((q ^ 3 * Ring.inverse (q ^ 2
      + 1)) ^ 2) - q^9*Ring.inverse q^4*Ring.inverse (q ^ 2
      + 1)^3*Ring.inverse (q ^ 3)*Ring.inverse ((q ^ 3 * Ring.inverse (q ^ 2
      + 1)) ^ 2) - q^8*Ring.inverse q^5*Ring.inverse (q ^ 2
      + 1)^3*Ring.inverse (q ^ 3)*Ring.inverse ((q ^ 3 * Ring.inverse (q ^ 2
      + 1)) ^ 2) - 2*q^8*Ring.inverse q^3*Ring.inverse (q ^ 2
      + 1)^3*Ring.inverse (q ^ 3)*Ring.inverse ((q ^ 3 * Ring.inverse (q ^ 2
      + 1)) ^ 2) - q^8*Ring.inverse q^3*Ring.inverse (q ^ 2
      + 1)*Ring.inverse (q ^ 3)*Ring.inverse ((q ^ 3 * Ring.inverse (q ^ 2
      + 1)) ^ 2) - q^7*Ring.inverse q^4*Ring.inverse (q ^ 2
      + 1)^3*Ring.inverse (q ^ 3)*Ring.inverse ((q ^ 3 * Ring.inverse (q ^ 2
      + 1)) ^ 2) - q^6*Ring.inverse q^3*Ring.inverse (q ^ 2
      + 1)^3*Ring.inverse (q ^ 3)*Ring.inverse ((q ^ 3 * Ring.inverse (q ^ 2
      + 1)) ^ 2) - q^6*Ring.inverse q^2*Ring.inverse (q ^ 2
      + 1)*Ring.inverse ((q ^ 3 * Ring.inverse (q ^ 2 + 1)) ^ 2)
      + q^5*Ring.inverse q^3*Ring.inverse (q ^ 2 + 1)*Ring.inverse ((q ^ 3 * Ring.inverse (q ^ 2
      + 1)) ^ 2) + q^5*Ring.inverse q^2*Ring.inverse (q ^ 3)
      - q^5*Ring.inverse q*Ring.inverse (q ^ 2 + 1)*Ring.inverse ((q ^ 3 * Ring.inverse (q ^ 2
      + 1)) ^ 2) + q^4*Ring.inverse q^2*Ring.inverse (q ^ 2
      + 1)*Ring.inverse ((q ^ 3 * Ring.inverse (q ^ 2 + 1)) ^ 2)
      + q^4*Ring.inverse q*Ring.inverse (q ^ 3) - q^4*Ring.inverse (q ^ 2
      + 1)*Ring.inverse ((q ^ 3 * Ring.inverse (q ^ 2 + 1)) ^ 2)
      + q^3*Ring.inverse q^2*Ring.inverse (q ^ 3) + q^3*Ring.inverse q*Ring.inverse (q ^ 2
      + 1)*Ring.inverse ((q ^ 3 * Ring.inverse (q ^ 2 + 1)) ^ 2) + q^3*Ring.inverse (q ^ 3)
      + q^2*Ring.inverse q^5*Ring.inverse (q ^ 3)
      + q^2*Ring.inverse q^3*Ring.inverse (q ^ 3)
      - q^2*Ring.inverse q^2*Ring.inverse ((q ^ 3 * Ring.inverse (q ^ 2 + 1)) ^ 2)
      + q^2*Ring.inverse q*Ring.inverse (q ^ 3) + q*Ring.inverse q^4*Ring.inverse (q ^ 3)
      + q*Ring.inverse q^2*Ring.inverse (q ^ 3)
      - q*Ring.inverse q*Ring.inverse ((q ^ 3 * Ring.inverse (q ^ 2 + 1)) ^ 2)
      + q*Ring.inverse (q ^ 3) + Ring.inverse q^3*Ring.inverse (q ^ 3)
      + Ring.inverse q*Ring.inverse (q ^ 3) - Ring.inverse ((q ^ 3 * Ring.inverse (q ^ 2
      + 1)) ^ 2)) * e1 + (-q^3*Ring.inverse q^3*(q^9*Ring.inverse (q ^ 2
      + 1)^2*Ring.inverse (q ^ 3)*Ring.inverse ((q ^ 3 * Ring.inverse (q ^ 2 + 1)) ^ 2)
      + q^7*Ring.inverse (q ^ 2
      + 1)^2*Ring.inverse (q ^ 3)*Ring.inverse ((q ^ 3 * Ring.inverse (q ^ 2 + 1)) ^ 2)
      + q^6*Ring.inverse q*Ring.inverse (q ^ 2
      + 1)*Ring.inverse (q ^ 3)*Ring.inverse ((q ^ 3 * Ring.inverse (q ^ 2 + 1)) ^ 2)
      + q^5*Ring.inverse (q ^ 2
      + 1)^2*Ring.inverse (q ^ 3)*Ring.inverse ((q ^ 3 * Ring.inverse (q ^ 2 + 1)) ^ 2)
      + q^4*Ring.inverse (q ^ 2 + 1)*Ring.inverse ((q ^ 3 * Ring.inverse (q ^ 2
      + 1)) ^ 2) - q^3*Ring.inverse q*Ring.inverse (q ^ 2
      + 1)*Ring.inverse ((q ^ 3 * Ring.inverse (q ^ 2 + 1)) ^ 2) + q^3*Ring.inverse (q ^ 2
      + 1)^2*Ring.inverse (q ^ 3)*Ring.inverse ((q ^ 3 * Ring.inverse (q ^ 2 + 1)) ^ 2)
      + q^3*Ring.inverse (q ^ 2
      + 1)*Ring.inverse (q ^ 3)*Ring.inverse ((q ^ 3 * Ring.inverse (q ^ 2
      + 1)) ^ 2) - q^3*Ring.inverse (q ^ 3) - q*Ring.inverse (q ^ 3)
      - Ring.inverse q^3*Ring.inverse (q ^ 3) - Ring.inverse q*Ring.inverse (q ^ 3)
      + Ring.inverse ((q ^ 3 * Ring.inverse (q ^ 2 + 1)) ^ 2))) * hA
      + (-q^3*Ring.inverse q^3*Ring.inverse (q ^ 2 + 1)*(q^2 + 1)*(q^9*Ring.inverse (q ^ 2
      + 1)^2*Ring.inverse (q ^ 3)*Ring.inverse ((q ^ 3 * Ring.inverse (q ^ 2 + 1)) ^ 2)
      + q^7*Ring.inverse (q ^ 2
      + 1)^2*Ring.inverse (q ^ 3)*Ring.inverse ((q ^ 3 * Ring.inverse (q ^ 2 + 1)) ^ 2)
      + q^6*Ring.inverse q^3*Ring.inverse (q ^ 2
      + 1)^2*Ring.inverse (q ^ 3)*Ring.inverse ((q ^ 3 * Ring.inverse (q ^ 2 + 1)) ^ 2)
      + q^6*Ring.inverse q*Ring.inverse (q ^ 2
      + 1)^2*Ring.inverse (q ^ 3)*Ring.inverse ((q ^ 3 * Ring.inverse (q ^ 2 + 1)) ^ 2)
      + q^4*Ring.inverse (q ^ 2 + 1)*Ring.inverse ((q ^ 3 * Ring.inverse (q ^ 2
      + 1)) ^ 2) - q^3*Ring.inverse q*Ring.inverse (q ^ 2
      + 1)*Ring.inverse ((q ^ 3 * Ring.inverse (q ^ 2
      + 1)) ^ 2) - q^3*Ring.inverse (q ^ 3) - q*Ring.inverse (q ^ 3)
      - Ring.inverse q^3*Ring.inverse (q ^ 3) - Ring.inverse q*Ring.inverse (q ^ 3)
      + Ring.inverse ((q ^ 3 * Ring.inverse (q ^ 2 + 1)) ^ 2))) * e3
      + (q^6*Ring.inverse q^3*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 3)^2*(q
      + Ring.inverse q)*(q^2 + 1)*(q^2 - q*Ring.inverse q + Ring.inverse q^2 + 1)) * ez

theorem ratio_neg (q : R) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    ratioNeg q = qInt4 q * q ^ 3 := by
  have e1 : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
  have hB : (q * (q ^ 2 + 1)) * Ring.inverse (q * (q ^ 2 + 1)) = 1 :=
    Ring.mul_inverse_cancel _ (hq.mul h2)
  have ez : (1 * Ring.inverse (q * (q ^ 2 + 1))) ^ 2 *
      Ring.inverse ((1 * Ring.inverse (q * (q ^ 2 + 1))) ^ 2) = 1 :=
    Ring.mul_inverse_cancel _ ((isUnit_one.mul (hq.mul h2).ringInverse).pow 2)
  unfold ratioNeg qInt4
  · linear_combination (-q^8*Ring.inverse q^5*Ring.inverse (q * (q ^ 2
      + 1))^3*Ring.inverse ((1 * Ring.inverse (q * (q ^ 2
      + 1))) ^ 2) - q^8*Ring.inverse q^3*Ring.inverse (q * (q ^ 2
      + 1))^3*Ring.inverse ((1 * Ring.inverse (q * (q ^ 2 + 1))) ^ 2)
      + q^8*Ring.inverse q^2 - q^7*Ring.inverse q^4*Ring.inverse (q * (q ^ 2
      + 1))^3*Ring.inverse ((1 * Ring.inverse (q * (q ^ 2 + 1))) ^ 2)
      + q^7*Ring.inverse q - q^6*Ring.inverse q^5*Ring.inverse (q * (q ^ 2
      + 1))^3*Ring.inverse ((1 * Ring.inverse (q * (q ^ 2
      + 1))) ^ 2) - 2*q^6*Ring.inverse q^3*Ring.inverse (q * (q ^ 2
      + 1))^3*Ring.inverse ((1 * Ring.inverse (q * (q ^ 2 + 1))) ^ 2) + q^6*Ring.inverse q^2
      + q^6 + q^5*Ring.inverse q^5 - q^5*Ring.inverse q^4*Ring.inverse (q * (q ^ 2
      + 1))^3*Ring.inverse ((1 * Ring.inverse (q * (q ^ 2 + 1))) ^ 2) + q^5*Ring.inverse q^3
      + q^5*Ring.inverse q + q^4*Ring.inverse q^4 - q^4*Ring.inverse q^3*Ring.inverse (q * (q ^ 2
      + 1))^3*Ring.inverse ((1 * Ring.inverse (q * (q ^ 2 + 1))) ^ 2) + q^4*Ring.inverse q^2
      + q^4 + q^3*Ring.inverse q^3 + q^3*Ring.inverse q^2*Ring.inverse (q * (q ^ 2
      + 1))*Ring.inverse ((1 * Ring.inverse (q * (q ^ 2 + 1))) ^ 2)
      + q^3*Ring.inverse q - q^2*Ring.inverse q^2*Ring.inverse ((1 * Ring.inverse (q * (q ^ 2
      + 1))) ^ 2) + q^2*Ring.inverse q*Ring.inverse (q * (q ^ 2
      + 1))*Ring.inverse ((1 * Ring.inverse (q * (q ^ 2
      + 1))) ^ 2) - q*Ring.inverse q^2*Ring.inverse (q * (q ^ 2
      + 1))*Ring.inverse ((1 * Ring.inverse (q * (q ^ 2
      + 1))) ^ 2) - q*Ring.inverse q*Ring.inverse ((1 * Ring.inverse (q * (q ^ 2 + 1))) ^ 2)
      + q*Ring.inverse (q * (q ^ 2 + 1))*Ring.inverse ((1 * Ring.inverse (q * (q ^ 2
      + 1))) ^ 2) - Ring.inverse q*Ring.inverse (q * (q ^ 2
      + 1))*Ring.inverse ((1 * Ring.inverse (q * (q ^ 2
      + 1))) ^ 2) - Ring.inverse ((1 * Ring.inverse (q * (q ^ 2 + 1))) ^ 2)) * e1
      + (-q^2*Ring.inverse q^3*(q^7*Ring.inverse (q * (q ^ 2
      + 1))^2*Ring.inverse ((1 * Ring.inverse (q * (q ^ 2 + 1))) ^ 2) - q^7
      + q^5*Ring.inverse (q * (q ^ 2 + 1))^2*Ring.inverse ((1 * Ring.inverse (q * (q ^ 2
      + 1))) ^ 2) - q^5 - q^4*Ring.inverse q^3 - q^4*Ring.inverse q
      + q^4*Ring.inverse (q * (q ^ 2 + 1))*Ring.inverse ((1 * Ring.inverse (q * (q ^ 2
      + 1))) ^ 2) + q^3*Ring.inverse (q * (q ^ 2
      + 1))^2*Ring.inverse ((1 * Ring.inverse (q * (q ^ 2 + 1))) ^ 2)
      + q*Ring.inverse (q * (q ^ 2 + 1))^2*Ring.inverse ((1 * Ring.inverse (q * (q ^ 2
      + 1))) ^ 2) + q*Ring.inverse ((1 * Ring.inverse (q * (q ^ 2 + 1))) ^ 2)
      + Ring.inverse (q * (q ^ 2 + 1))*Ring.inverse ((1 * Ring.inverse (q * (q ^ 2
      + 1))) ^ 2))) * hB + (q^7*Ring.inverse q^3*Ring.inverse (q * (q ^ 2 + 1))*(q
      + Ring.inverse q)*(q^2 + 1)*(q^2 - q*Ring.inverse q + Ring.inverse q^2 + 1)) * ez

/-- The positive-move ratio is the electron's ring mass `[4]/q³`. -/
theorem ratio_pos_eq_massE (q : R) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    ratioPos q = massE q := by
  rw [ratio_pos q hq h2, massE_eq q hq (Or.inl h2)]

theorem ratio_mul (q : R) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    ratioPos q * ratioNeg q = qInt4 q ^ 2 := by
  have e3 : q ^ 3 * Ring.inverse (q ^ 3) = 1 := Ring.mul_inverse_cancel _ (hq.pow 3)
  rw [ratio_pos q hq h2, ratio_neg q hq h2]
  linear_combination qInt4 q ^ 2 * e3

/-- **The `[4]` dual:** `R₊/[4]` and `R₋/[4]` are mutually inverse (`= q^{∓3}`). -/
theorem ratio_dual (q : R) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) (h4 : IsUnit (qInt4 q)) :
    ratioPos q * Ring.inverse (qInt4 q) = Ring.inverse (ratioNeg q * Ring.inverse (qInt4 q)) := by
  rw [ratio_pos q hq h2, ratio_neg q hq h2, mul_right_comm, Ring.mul_inverse_cancel _ h4, one_mul,
    mul_right_comm, Ring.mul_inverse_cancel _ h4, one_mul]

/-- Any inversion-symmetric `g` gives the same appended term for both moves. -/
theorem symm_invariant (g : R → R) (hg : ∀ t, g t = g (Ring.inverse t))
    (q : R) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) (h4 : IsUnit (qInt4 q)) :
    g (ratioPos q * Ring.inverse (qInt4 q)) = g (ratioNeg q * Ring.inverse (qInt4 q)) := by
  rw [ratio_dual q hq h2 h4, ← hg]

end QOU.SchurWeyl.MTowerF6
