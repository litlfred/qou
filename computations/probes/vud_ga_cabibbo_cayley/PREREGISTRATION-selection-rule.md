# Preregistration addendum: a selection rule for the depletion weight tr(f2)?

Written 2026-12-18, before any run. Owner card 2026-12-18 (cmsg_01CLiYvjTLE97k3bqmy2GDQMYW62ddtx2t6g18scPGEiwE):
"Look for a selection rule first".

## Question

The census (PREREGISTRATION.md, S1) has four single-block Markov weights of TL_2/TL_3:
tr f2 = [3]/[2]^2, tr e1 = 1/[2]^2, tr f3 = [4]/[2]^3, tr z_(2,1) = 2/[2]^2 (q = 1 values
3/4, 1/4, 1/2, 1/2). The conjecture uses tr f2. Does any rule built from the corpus's
nucleon data pick tr f2? No measured value is used anywhere in this addendum.

## Candidate rules (fixed now), each evaluated as an exact function of q

R1. Nucleon spin-flavour state (`SpinFlavour.pUp`, q = 1 only): probability that a
    spectator pair (slots 1, 2) is spin-symmetric, (1 + <p|P12^spin|p>/<p|p>)/2.
R2. Nucleon block: Markov trace of f2 restricted to the (2,1) block of TL_3,
    tr(f2 z_(2,1)) / tr(z_(2,1)) (the nucleon is spin 1/2, the (2,1) block).
R3. Spin-3/2 block: tr(f2 f3)/tr(f3) (control; expected 1).
R4. Full tracial (Markov) state on 3 strands: tr(f2 (x) 1) (expected tr f2; this is the
    definition of the depletion, recorded to show what rule it is).
R5. Proton braid weighting, beta = (s1 s2^-1)^3 with s = 1 - q^-1 U (TL braid
    representation): tr(beta f2)/tr(beta) and tr(beta^dagger-free) variants
    tr(beta f2 beta^-1 ...) are conjugation-invariant and reduce to R4, so only
    tr(beta f2)/tr(beta) and tr(beta f2 z_(2,1))/tr(beta z_(2,1)) are computed.

## Reading rule, fixed now

- A rule "selects tr f2" iff its value equals [3]/[2]^2 identically in q.
- If only R4 does, the verdict is: the corpus's nucleon data do not select tr f2;
  tr f2 is the tracial (unconditioned two-strand) weight, i.e. the selection is the
  choice of the tracial state, not a property of the nucleon.
- If R1/R2 give 1/2, record that the nucleon's own data select weight 1/2
  (g = 5/6 classically) and that this is not one of the corpus's choices.
