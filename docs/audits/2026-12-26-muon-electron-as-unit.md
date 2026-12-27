# Why is the electron the unit in the muon law? Candidates (2026-12-26)

Owner card, 2026-12-26: "Open it, then keep deriving". The law reads m_μ/m_e = V/ħ², with V = Vol(4₁) the volume of the connector of the
muon and the electron. The factor 1/ħ² and the coefficient 1 of V in natural units are derived, under assumptions listed in
`2026-12-26-muon-free-dressing-from-symmetry.md`. This note asks why the natural unit is the electron's mass.

## Candidates, written before any proof

- **U1. One rule for all pairs.** The ratio m_x/m_y is the same function of the connector of x and y for every pair of leptons.
- **U2. Exchange.** U1 for the two orders only: m_μ/m_e and m_e/m_μ are both read from their connectors.
- **U3. Normalisation.** One of the derived conditions (additivity, the pole relation, the five-term relation, freeness) fixes the scale.
- **U4. A counted unit.** The mass has a second additive part that counts something whole, such as lepton number or linking number. The electron
  is one unit of it.

To decide by proof only. No measured value is used, and no candidate is judged by how close it comes to a measurement.

## Answer

**None of the four derives it. The electron as unit is an independent assumption: a no-go for the conditions derived so far.**
Lean: `QOU/MassTheory/MuonElectronUnit.lean`.

### U1: one rule for all pairs is impossible

The connector of a particle with itself is trivial and has volume 0. An additive rule gives it 0. But the ratio of a mass to itself is 1
(`no_rule_for_all_pairs`). So V/ħ² cannot be one instance of a general rule "mass ratio = function of the connector". The law is a statement
about one ordered pair.

### U2: exchange is impossible

Reversing a connector does not change its hyperbolic volume. If the law held in both orders, the ratio r would satisfy r² = 1
(`ratio_sq_eq_one_of_exchange`). So the law needs to know which of the two particles is the unit, and the volume does not say.

### U3: the scale is free

Additivity and the pole relation survive multiplication by any constant (`scale_is_free`). The five-term relation is additive, so it does too, and
freeness does not mention the mass. Together the derived conditions give

  m_μ = s · V/ħ²

with s a mass that none of them fixes. "The electron is the unit" is exactly s = m_e. "Coefficient 1" in `2026-12-26-muon-volume-as-residue.md`
means 1 in units of s.

### U4: a counted unit does not fix it, and leaves the muon no room

The electron's connector volume is 0, so its mass must come from a second part of the mass. Suppose that part counts something whole. An
additive mass of (volume class, whole number n) is then s · vol + n · u, with u the mass of one unit (`mass_eq_volume_add_count`). The scales s
and u are independent, and every pair occurs (`exists_mass`). Taking the electron as one counted unit gives u = m_e, but says nothing about s.

There is a partial result. Suppose V satisfies no integer relation with 1, that is, V is irrational, and suppose s is a rational multiple of u.
Then the law with unit u forces s = u and n = 0 for the undressed muon (`unit_law_forces`). So:

- a natural reason for s/m_e to be *rational* would already prove s = m_e. It would need the law itself as input, so this is consistency and not
  a derivation;
- the muon must carry *none* of the units that the electron is made of. Lepton number (1 for both) and linking number (1 for the
  electron, 2 for the muon) are therefore not the counted quantity, if the volume and the count are dressed alike.

Whether Vol(4₁) is irrational is an open problem, so this part is conditional.

## What this means for the gap

The derivation leaves one pure number free, s/m_e. The law sets it to 1. The conditions cannot say whether it is exactly 1, so the gap could be moved
into it, and for that reason it must not be chosen from the gap. A derived correction would have to come from a rule that fixes s.

## What is still assumed

| Part | Status |
|---|---|
| a letter can always be added | free: every cut-off is consistent with the rest |
| the mass is a linear sum over tetrahedra | **open** |
| s = m_e, the electron as unit | **independent** of all the other conditions |

What would change this: a rule that relates a volume to a count. In arithmetic they have different weights. The volume is the regulator of a class
in the Bloch group (weight two), and a count has weight zero, so an additive map that respects the weight cannot relate them.

## Literature

- Goncharov, *Volumes of hyperbolic manifolds and mixed Tate motives*, arXiv:alg-geom/9601021: the volume of a hyperbolic three-manifold as
  the regulator of an extension of ℚ(0) by ℚ(2). This is the source of the weight statement above.
- Milnor, *Hyperbolic geometry: the first 150 years* (1982): conjectures on rational relations among such volumes. Irrationality of
  Vol(4₁) is not known (`2026-11-28-four-one-volume-transcendence-and-error-bounds.md`).
- Corpus: `2026-12-04-electron-mass-origin.md` finds that m_e is an input everywhere. The reversal of a connector was noted by the proton-side
  audit on the scope of the lepton law (PR 19764).
- Not found: a derivation of the electron unit for a volume law of this kind.
