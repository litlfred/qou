import QOU.Nuclear.FlavourC1LabelledTrace

/-!
# The sector masses at `q = 1`, and equal unit residues

Front G follow-up (Dec 5 2026), for the `Q_β` gap lead of the E₀ thread (PR 11668).

The adopted sector mass (N33, `def:sector-labelled-mass`) reads the β-decay functional as
`m^lab(n) − m^lab(p)`. On `V³` this is the same rational function of `q` as
`ε_flavour(V³)` (`DecayConjectures.sectorDecay_isWeightTrace`), so the classical value
`Q_β/m_e = 3/4` at `q = 1` under U-1 does not move. What the sector reading does add is about
the unit:

1. `trace_V3A_one`, `trace_V3B_one`: at `q = 1` both nucleon weight spaces give trace `3`
   (each is the permutation module `M^(2,1)` of `S₃`, on which `V³` acts by the identity).
2. `sectorMass_at_one`: at `q = 1` the four sector masses of `V³` are `(1, 3, 3, 1)·d`, the
   binomial row; with `d = 1/[2]³ = 1/8` they are the classical `Binomial(3, ½)` weights
   and sum to `1` (`sectorMass_at_one_sum`).
3. `residues_equal`: if each sector carries its own unit with a simple pole at `q = 1`,
   residues `u_p`, `u_n`, the difference `u_n·m_n − u_p·m_p` is regular at `q = 1` only when
   `u_n·m_n(1) = u_p·m_p(1)`; since `m_n(1) = m_p(1) = 3d` and `3d` is a unit, `u_n = u_p`.

So the sector reading forces the two sectors to share one unit residue. It does **not** fix that
residue's value `g(1)`: that stays the U-1 question (Carl's tap). No numerical value enters; the
ratio `8/3` of the whole trace to the proton sector at `q = 1` is recorded in the audit and used
for nothing.

Over any commutative ring (`q` enters only as the point `q = qi = 1`).
-/

namespace QOU.QBeta.SectorMassClassicalLimit

open Matrix
open QOU.QBeta.FlavourC1LabelledTrace

variable {R : Type*} [CommRing R]

/-- `tr_{W_p}(V³) = 3` at `q = 1`. -/
theorem trace_V3A_one : trace (V3A (1 : R) 1) = 3 := by
  rw [trace_V3A_eq]; ring

/-- `tr_{W_n}(V³) = 3` at `q = 1`. -/
theorem trace_V3B_one : trace (V3B (1 : R) 1) = 3 := by
  rw [trace_V3B_eq]; ring

/-- At `q = 1` the pivotal sector weights are all `1`. -/
theorem sectorWeight_one (s : Sector) : sectorWeight (1 : R) 1 s = 1 := by
  cases s <;> simp [sectorWeight]

/-- **The nucleon sector masses at `q = 1`** (colour factor `1`): both equal `3·d`. -/
theorem sectorMass_at_one (d : R) :
    refinedLabelledMass (1 : R) 1 d 1 .uud (V3A 1 1) = 3 * d ∧
    refinedLabelledMass (1 : R) 1 d 1 .udd (V3B 1 1) = 3 * d := by
  refine ⟨?_, ?_⟩
  · simp only [refinedLabelledMass, sectorWeight_one, trace_V3A_one]; ring
  · simp only [refinedLabelledMass, sectorWeight_one, trace_V3B_one]; ring

/-- **The binomial row**: with the one-dimensional sectors `uuu`, `ddd` (on which every `V^k`
acts by `1`, `NucleonPositionSplit.deltaSector_V_pow`), the four sector masses at `q = 1` are
`(1, 3, 3, 1)·d` and sum to `8·d`, i.e. to `1` when `d·[2]³ = d·8 = 1`. -/
theorem sectorMass_at_one_sum (d : R) (hd : d * 8 = 1) :
    sectorWeight (1 : R) 1 .uuu * 1 * d
      + refinedLabelledMass (1 : R) 1 d 1 .uud (V3A 1 1)
      + refinedLabelledMass (1 : R) 1 d 1 .udd (V3B 1 1)
      + sectorWeight (1 : R) 1 .ddd * 1 * d = 1 := by
  obtain ⟨hp, hn⟩ := sectorMass_at_one d
  rw [hp, hn, sectorWeight_one, sectorWeight_one]
  linear_combination hd

/-- **Equal residues.** Per-sector units with simple-pole residues `u_p`, `u_n`: the decay
difference is regular at `q = 1` iff its residue `u_n·m_n(1) − u_p·m_p(1)` vanishes; that forces
`u_n = u_p` as soon as `3·d` is a unit. -/
theorem residues_equal (d up un : R) (h3d : IsUnit (3 * d))
    (hreg : un * refinedLabelledMass (1 : R) 1 d 1 .udd (V3B 1 1)
      = up * refinedLabelledMass (1 : R) 1 d 1 .uud (V3A 1 1)) :
    un = up := by
  obtain ⟨hp, hn⟩ := sectorMass_at_one d
  rw [hp, hn] at hreg
  exact h3d.mul_left_inj.mp hreg

/-- Conversely, equal residues make the residue vanish (so the single shared unit of
`def:sector-labelled-mass` is consistent). -/
theorem residue_zero_of_equal (d u : R) :
    u * refinedLabelledMass (1 : R) 1 d 1 .udd (V3B 1 1)
      - u * refinedLabelledMass (1 : R) 1 d 1 .uud (V3A 1 1) = 0 := by
  obtain ⟨hp, hn⟩ := sectorMass_at_one d
  rw [hp, hn]; ring

end QOU.QBeta.SectorMassClassicalLimit
