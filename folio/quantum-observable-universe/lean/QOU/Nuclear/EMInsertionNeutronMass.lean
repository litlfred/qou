import QOU.BraidsAndKnots.NucleonWeightSpaceQTrace
import QOU.Nuclear.FlavourWeightSplit

/-!
# The raw all-pairs charge insertion as a candidate electromagnetic term in `Q_β` (conjecture)

Scope (a): a labelled comparison, never a derived row. The scored neutron mass is
`m_n = m_p + m_e + Q`, with `Q = |ε_flavour(V³)|·E₀` (`QOU.QBeta.DecayConjectures`). The scored
path adds no electromagnetic term (the connected part of the covariant all-pairs insertion
vanishes on `V³`, `deltaT_allPairs_connected_eq_zero`), but the RAW all-pairs insertion

  `Δ_EM := m_e · (tr(Kₙ(Q₁₂+Q₂₃+Q₁₃)V³ᴮ) − tr(Kₚ(Q₁₂+Q₂₃+Q₁₃)V³ᴬ)) / [2]_q³`

(in charge units). The pair matrices of `NucleonWeightSpaceTwoTerm` §8 are in ninth-units
`(3Q) ⊗ (3Q)`, so the statements below carry `9 Δ_EM`, which keeps them free of fractions.

is nonzero and negative. The class below states the single open hypothesis: this raw term is
added to the scored `Q`. It is a primary conjecture (content-bearing, no instance). The two
theorems DERIVE, from the class and the proved closed form of the insertion, the explicit size of
the shift and its relation to the flavour weight split `ε_flavour(V³)`.

Nothing here asserts the hypothesis. Measured effect (probe
`computations/probes/neutron_mass_decomposition/`): the scored `Q = 0.948344` MeV moves to
`0.891838` MeV, still `+14.0 %` against the comparison number, closing 34 % of the gap.

-- Ref: [leitner2026] docs/audits/2026-12-06-neutron-mass-offset-decomposition.md
-/

namespace QOU.Nuclear.EMInsertionNeutronMass

open Matrix
open QOU.BraidsAndKnots.NucleonWeightSpaceTwoTerm
open QOU.BraidsAndKnots.NucleonWeightSpaceTraces
open QOU.QBeta.FlavourWeightSplit

variable {R : Type*} [CommRing R]

/-- `Ring.inverse a = b` from `a * b = 1`. -/
private theorem inverse_eq_of_mul_eq_one {a b : R} (h : a * b = 1) : Ring.inverse a = b := by
  have ha : IsUnit a := IsUnit.of_mul_eq_one (a := a) b h
  calc Ring.inverse a = Ring.inverse a * (a * b) := by rw [h, mul_one]
    _ = b := by rw [← mul_assoc, Ring.inverse_mul_cancel a ha, one_mul]

private theorem inv_qdim_cube (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    Ring.inverse ((q + Ring.inverse q) ^ 3) = q ^ 3 * Ring.inverse (q ^ 2 + 1) ^ 3 := by
  have e := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ hq2
  apply inverse_eq_of_mul_eq_one
  · linear_combination (-q^8*Ring.inverse q^2*Ring.inverse (q ^ 2
      + 1)^3 - q^7*Ring.inverse q*Ring.inverse (q ^ 2
      + 1)^3 - 3*q^6*Ring.inverse q^2*Ring.inverse (q ^ 2 + 1)^3 - q^6*Ring.inverse (q ^ 2
      + 1)^3 - 3*q^5*Ring.inverse q*Ring.inverse (q ^ 2
      + 1)^3 - 3*q^4*Ring.inverse q^2*Ring.inverse (q ^ 2 + 1)^3 + q^2*Ring.inverse q^2
      + q*Ring.inverse q + 1) * e + (q^3*Ring.inverse q^3*(q^4*Ring.inverse (q ^ 2 + 1)^2
      + 2*q^2*Ring.inverse (q ^ 2 + 1)^2 + q^2*Ring.inverse (q ^ 2 + 1) + Ring.inverse (q ^ 2
      + 1)^2 + Ring.inverse (q ^ 2 + 1) + 1)) * e2

private theorem inv_denom (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    Ring.inverse (q ^ 4 * (q ^ 2 + 1) ^ 3) = Ring.inverse q ^ 4 * Ring.inverse (q ^ 2 + 1) ^ 3 := by
  have e := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ hq2
  apply inverse_eq_of_mul_eq_one
  · linear_combination ((q*Ring.inverse q + 1)*(q^2*Ring.inverse q^2 + 1)) * e
      + (q^4*Ring.inverse q^4*(q^4*Ring.inverse (q ^ 2 + 1)^2 + 2*q^2*Ring.inverse (q ^ 2 + 1)^2
      + q^2*Ring.inverse (q ^ 2 + 1) + Ring.inverse (q ^ 2 + 1)^2 + Ring.inverse (q ^ 2 + 1)
      + 1)) * e2

/-- **Conjecture (EM insertion adds to `Q`).** The total `Q` is the scored `Q` plus `m_e` times the
raw all-pairs charge insertion `(tr(Kₙ·X·V³ᴮ) − tr(Kₚ·X·V³ᴬ))/[2]_q³`, `X = Q₁₂+Q₂₃+Q₁₃`, stated
times `9` because `X` is in ninth-units. Over any commutative ring, `q⁻¹` and `x / y` read as
`Ring.inverse q` and `x * Ring.inverse y` (the field forms over a field). -/
class EMInsertionAddsToQ (q me qTotal qScored : R) : Prop where
  add : 9 * qTotal = 9 * qScored + me *
    ((trace (Kn q * ((Q12n + Q23n + Q13n) * borromeanV3B q)) -
        trace (Kp q * ((Q12p + Q23p + Q13p) * borromeanV3A q))) *
      Ring.inverse ((q + Ring.inverse q) ^ 3))

/-- Under the conjecture the shift is `m_e · P(q) / (3 q⁴ (q²+1)³)`, `P` the flavour polynomial:
`9 (Q_total − Q_scored) = 3 m_e P(q) / (q⁴ (q²+1)³)`. -/
theorem shift_eq (q me qTotal qScored : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1))
    [EMInsertionAddsToQ q me qTotal qScored] :
    9 * (qTotal - qScored) = me * (3 * polyP q * Ring.inverse (q ^ 4 * (q ^ 2 + 1) ^ 3)) := by
  have e := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ hq2
  have h3 := inv_qdim_cube q hq hq2
  have h4 := inv_denom q hq hq2
  rw [mul_sub, EMInsertionAddsToQ.add (q := q) (me := me) (qTotal := qTotal) (qScored := qScored),
    h3, h4, QPairN_eq_sum, QPairP_eq_sum, QPairN, QPairP, Kn, Kp]
  simp only [Matrix.smul_mul, Matrix.one_mul, Matrix.zero_mul, Matrix.mul_zero,
    Matrix.trace_smul, Matrix.trace_zero, smul_eq_mul]
  rw [trace_borromeanV3B q hq]
  unfold polyP
  · linear_combination (3*me*Ring.inverse q^4*Ring.inverse (q ^ 2 + 1)^3*(q^2*Ring.inverse q^2
      + q*Ring.inverse q + 1)*(q^12 - 3*q^10 + 3*q^8 - 5*q^6 + 3*q^4 - 3*q^2 + 1)) * e

/-- The shift is `m_e · ε_flavour(V³) / (3 (q²−1))`: the flavour weight split divided by three
times the step `q²−1`, stated as `9 (Q_total − Q_scored) = 3 m_e ε_flavour(V³) / (q²−1)`. -/
theorem shift_eq_flavour (q me qTotal qScored : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1))
    (hq1 : IsUnit (q ^ 2 - 1))
    [EMInsertionAddsToQ q me qTotal qScored] :
    9 * (qTotal - qScored) = me * (3 * epsFlavourV3 q * Ring.inverse (q ^ 2 - 1)) := by
  have e := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ hq2
  have e1 := Ring.mul_inverse_cancel _ hq1
  have h3 := inv_qdim_cube q hq hq2
  rw [shift_eq q me qTotal qScored hq hq2]
  unfold epsFlavourV3 epsN epsP qd2
  rw [h3, trace_borromeanV3A q hq, trace_borromeanV3B q hq]
  have h4 := inv_denom q hq hq2
  rw [h4]
  unfold polyP
  · linear_combination (3*me*Ring.inverse q^4*Ring.inverse (q ^ 2 + 1)^3*(q^12 - 3*q^10
      + 3*q^8 - 5*q^6 + 3*q^4 - 3*q^2 + 1)*(q^8*Ring.inverse q^6*Ring.inverse (q ^ 2 - 1)
      + q^7*Ring.inverse q^5*Ring.inverse (q ^ 2 - 1) - q^6*Ring.inverse q^6*Ring.inverse (q ^ 2
      - 1) - q^6*Ring.inverse q^6
      + q^6*Ring.inverse q^4*Ring.inverse (q ^ 2 - 1) - q^5*Ring.inverse q^5*Ring.inverse (q ^ 2
      - 1) - q^5*Ring.inverse q^5
      + q^5*Ring.inverse q^3*Ring.inverse (q ^ 2 - 1) - q^4*Ring.inverse q^4*Ring.inverse (q ^ 2
      - 1) - q^4*Ring.inverse q^4
      + q^4*Ring.inverse q^2*Ring.inverse (q ^ 2 - 1) - q^3*Ring.inverse q^3*Ring.inverse (q ^ 2
      - 1) - q^3*Ring.inverse q^3 - q^2*Ring.inverse q^2 - q*Ring.inverse q - 1)) * e
      + (3*q^7*me*Ring.inverse q^11*Ring.inverse (q ^ 2
      + 1)^3*(q^2*Ring.inverse (q ^ 2 - 1) - Ring.inverse (q ^ 2 - 1)
      - 1)*(q^4*Ring.inverse (q ^ 2 + 1)^2 + 2*q^2*Ring.inverse (q ^ 2 + 1)^2
      + q^2*Ring.inverse (q ^ 2 + 1) + Ring.inverse (q ^ 2 + 1)^2 + Ring.inverse (q ^ 2 + 1)
      + 1)*(q^12 - 3*q^10 + 3*q^8 - 5*q^6 + 3*q^4 - 3*q^2 + 1)) * e2
      + (-3*q^7*me*Ring.inverse q^11*Ring.inverse (q ^ 2 + 1)^6*(q^2 + 1)^3*(q^12 - 3*q^10
      + 3*q^8 - 5*q^6 + 3*q^4 - 3*q^2 + 1)) * e1


/-! ## Which operators the insertion touches

The summed pair charge `Q₁₂+Q₂₃+Q₁₃` is a scalar on each nucleon: `0` on the proton and
`-3` on the neutron (ninth-units; `-1/3` in charge units). So the insertion is central (commutes with every braid operator on the
weight space), vanishes on the proton, and sees the neutron only through the plain trace of
`V³ᴮ`. It carries no separate handedness information beyond that trace. -/

theorem pairSum_proton :
    (Q12p + Q23p + Q13p : Matrix (Fin 3) (Fin 3) R) = 0 := by
  rw [QPairP_eq_sum]; rfl

theorem pairSum_neutron :
    (Q12n + Q23n + Q13n : Matrix (Fin 3) (Fin 3) R) = (-3 : R) • 1 := by
  rw [QPairN_eq_sum]; rfl

/-- The pair-sum operator commutes with every operator on the neutron weight space. -/
theorem pairSum_neutron_central (M : Matrix (Fin 3) (Fin 3) R) :
    (Q12n + Q23n + Q13n) * M = M * (Q12n + Q23n + Q13n) := by
  rw [pairSum_neutron]; simp

/-- The raw insertion depends on the braid only through `tr V³ᴮ`. -/
theorem insertion_only_trace (q : R) :
    trace (Kn q * ((Q12n + Q23n + Q13n) * borromeanV3B q)) -
        trace (Kp q * ((Q12p + Q23p + Q13p) * borromeanV3A q)) =
      (-3 : R) * Ring.inverse q * trace (borromeanV3B q) := by
  rw [pairSum_neutron, pairSum_proton, Kn]
  simp [Matrix.trace_smul]
  ring

end QOU.Nuclear.EMInsertionNeutronMass