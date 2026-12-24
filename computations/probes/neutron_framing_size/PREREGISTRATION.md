# Preregistration: does the corpus fix the antineutrino framing? (pass 11)

Written 2026-12-07 after reading the corpus and before any computation for this pass.

## Corpus facts found (read only)

G1. `QOU/StandardModel/ChiralFermionBraidWords.lean` (from `lepton-number-categorical-properties.md`):
    ν_e = σ₁ and ν̄_e = σ₁⁻¹ in B₂, both closing to the unknot K_{0_1} = T_{2,1}. The writhes are
    derived: w(ν_e) = +1 and w(ν̄_e) = −1 (`writhe_sigma1Pow_carriers`, `writhe_mirror_sigma1Pow_carriers`).
    Lepton number is L = sign(writhe) on every corpus row (a candidate, not a derivation).
G2. `QOU/StandardModel/TwistChargeAnomalyReduction.lean` reads `def:neutrino-knot` as the empty word,
    with no twist (w = 0). This conflicts with G1.
G3. Owner ruling 2026-12-03: positive crossings are matter, and the mirror is the antiparticle map.
    This agrees with G1.

## Consequence for pass 10, stated before computing

Under G1 the antineutrino's writhe is −1, not +1. Pass 10's rule R2 ("right-handed means +1")
contradicts the corpus braid word. The corpus calls ν_L "left-handed" while its word σ₁ is a
positive crossing, which knot theory calls right-handed. So R2 is WITHDRAWN.

## Tests

H1. Size: |w(ν̄)| = 1 under G1 (derived), and 0 under G2.
H2. Sign readings with |w| = 1:
    (i) direct: factor a^{w(ν̄)} = a^{−1} = q². Predict a miss of about +52 %.
    (ii) carried away: the emitted antineutrino removes its framing from what the vertex
        leaves behind, so the factor is a^{−w(ν̄)} = a^{+1} = q⁻². Predict +0.0056 %.
    (iii) G2, w = 0: factor 1. Predict a miss of about +23 %.
H3. Mirror (β⁺ emits ν_e, w = +1) under (ii): factor a^{−1} = q². It must be the bar image of β⁻'s.

## Verdict rule

The size is derived if G1 is the corpus reading. The sign then rests on (ii), a conservation
placement, which replaces pass 10's A2 and R2 by one assumption. G1 against G2 is a corpus
inconsistency for the owner.
