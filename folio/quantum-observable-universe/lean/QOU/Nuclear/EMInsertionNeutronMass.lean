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

variable {R : Type*} [Field R]

/-- **Conjecture (EM insertion adds to `Q`).** The total `Q` is the scored `Q` plus `m_e` times the
raw all-pairs charge insertion `(tr(Kₙ·X·V³ᴮ) − tr(Kₚ·X·V³ᴬ))/[2]_q³`, `X = Q₁₂+Q₂₃+Q₁₃`, stated
times `9` because `X` is in ninth-units. -/
class EMInsertionAddsToQ (q me qTotal qScored : R) : Prop where
  add : 9 * qTotal = 9 * qScored + me *
    ((trace (Kn q * ((Q12n + Q23n + Q13n) * borromeanV3B q)) -
        trace (Kp q * ((Q12p + Q23p + Q13p) * borromeanV3A q))) / (q + q⁻¹) ^ 3)

/-- Under the conjecture the shift is `m_e · P(q) / (3 q⁴ (q²+1)³)`, `P` the flavour polynomial:
`9 (Q_total − Q_scored) = 3 m_e P(q) / (q⁴ (q²+1)³)`. -/
theorem shift_eq (q me qTotal qScored : R) (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0)
    [EMInsertionAddsToQ q me qTotal qScored] :
    9 * (qTotal - qScored) = me * (3 * polyP q / (q ^ 4 * (q ^ 2 + 1) ^ 3)) := by
  rw [mul_sub, EMInsertionAddsToQ.add (q := q) (me := me) (qTotal := qTotal) (qScored := qScored)]
  rw [QOU.BraidsAndKnots.NucleonWeightSpaceQTrace.deltaT_allPairs_raw_eq q hq hq2]
  unfold polyP
  ring

/-- The shift is `m_e · ε_flavour(V³) / (3 (q²−1))`: the flavour weight split divided by three
times the step `q²−1`, stated as `9 (Q_total − Q_scored) = 3 m_e ε_flavour(V³) / (q²−1)`. -/
theorem shift_eq_flavour (q me qTotal qScored : R) (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0)
    (hq1 : q ^ 2 - 1 ≠ 0)
    [EMInsertionAddsToQ q me qTotal qScored] :
    9 * (qTotal - qScored) = me * (3 * epsFlavourV3 q / (q ^ 2 - 1)) := by
  rw [shift_eq q me qTotal qScored hq hq2, epsFlavour_V3_eq q hq hq2]
  unfold fV3
  field_simp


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
      (-3 : R) * q⁻¹ * trace (borromeanV3B q) := by
  rw [pairSum_neutron, pairSum_proton, Kn]
  simp [Matrix.trace_smul]
  ring

end QOU.Nuclear.EMInsertionNeutronMass