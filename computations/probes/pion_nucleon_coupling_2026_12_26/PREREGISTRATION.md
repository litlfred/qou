# Preregistration: the pion–nucleon coupling as a trace (2026-12-26)

Written and committed before anything below was computed. Follows
`docs/audits/2026-12-26-pion-decay-constant-not-derived.md` (PR 20060): the leading-order chiral relations
leave one number free, and that number can be taken to be the pion–nucleon coupling g.

**Question.** Is g a trace of the pion word between nucleon words, formed only from data on main?

**What has already been seen.** The earlier audit listed the g implied by each formula for the decay
constant on main, and the measured size of g is well known to the author. So no result here is compared with
any of those numbers, and closeness to them is not evidence for a candidate.

## Data on main

- V is the two-dimensional module, K = diag(q, 1/q), crossing with eigenvalues q and −1/q, h = q − 1/q.
- Nucleon word: B = (σ₁σ₂⁻¹)³ on three strands, the same for p (labels uud) and n (labels udd).
- Pion word: σ² = 1 + hσ (mirror σ⁻² for the antiparticle), labels (u, d̄).
- Nucleon spin–isospin state u⊗u + [3] w⊗w and the adjoint element Z = diag(1/q, −q)
  (`NucleonCovariantAxial.lean`, `prop:nucleon-q-tensor-element`).

## Candidates

| | Reading of "the pion word between nucleon words" |
|---|---|
| R1 | the pion word shares two strands with the nucleon: tr(B σᵢ^{±2}) / tr(B), i = 1, 2; also with the disconnected part removed, tr(B(σᵢ^{±2} − 1)) / tr(B) |
| R2 | the pion word shares one strand and its other component closes up: a loop around strand i |
| R3 | one charged pion leg: the quantum trace of B times the operator that turns d into u on strand i |
| R4 | one charged pion absorbed on strand j and emitted from strand i, on the proton labels, divided by the same loop on one free strand; read as g² |
| R5 | the reduced element of the covariant insertion Z⊗Z in the nucleon state, squared, divided by the pion two-point trace of the same insertion; the two-point trace is taken as a sum over states or per state, and with or without the colour-singlet normalisation |
| R6 | the coefficient of the isospin exchange operator in σ² between two quarks |

## Criteria: g is derived only if one candidate passes all four

- **C1** it is nonzero for an isovector, charge-changing pion.
- **C2** it does not change when the pion vector is multiplied by a unit t.
- **C3** main singles it out: no equally admissible variant of the same candidate gives a different function of q.
- **C4** it uses something that belongs to the pion and not to every meson with the same quarks and word (the ρ).

## Predictions

- **P1** R1: every connected part is divisible by h, so it vanishes at q = 1; the four variants are not all
  equal. Fails C1 (the word preserves labels) and C3.
- **P2** R2: a scalar that does not depend on B or on the strand, so it carries no information about the nucleon.
- **P3** R3: zero for every i, by weight.
- **P4** R4: the nine values for (i, j) are not all equal, and at q = 1 only i = j survives. Fails C3.
- **P5** R5: passes C1 and C2, equals the square of the bare axial number times a factor that depends only on
  the chosen normalisation, and so fails C3 and C4.
- **P6** R6: a multiple of q² − q⁻². It vanishes at q = 1, sees isospin only, and is the same for the ρ. Fails C4.
- **P7** No candidate passes all four.

If a candidate does pass all four, the result is reported as derived whatever its value.

## Method

Exact symbolic algebra over ℚ(q). No floating point, no measured value read.
