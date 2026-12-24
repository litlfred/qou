# Preregistration: singlet-sector junction between Wigner-quartet-sized blocks (2026-12-05)

Follow-up to PR #11857 (issue #11856), same beans `qou-h1e0`, `qou-brng`. Written and pushed **before**
any 18-strand singlet value is computed. No AME value anywhere. Nothing wired.

## Reading S (stated here, not selected by score)

A Wigner quartet is an SU(4) singlet. The only part of that the exact engine carries is the SU(2)
spin factor: the singlet sector `j_tot = 0` of the block's own strands. Reading S: the junction weight
between two singlet blocks is

    J0(a,b) = M0(chain_a) + M0(chain_b) - M0(chain_{a+b}),

with `M0` the engine's `M1` functional with the Markov weight `[j+1]_q` replaced by `delta_{j,0}`,
same words, same junction `(s2 s3^-1)^3`, same Arb arithmetic, proton-pinned q0. (The earlier value
`J0(2,2) = 0.548 b_pair` was added **after** seeing the unprojected numbers and is not a prediction;
it is the first point of the trend below.)

## Reach

18 strands (6 nucleons, `j=0` sector dimension 4862): dimer + tetramer, `J0(2,4)`. The tetramer is
Wigner-quartet-sized (12 strands, 4 nucleons). The 24-strand `J0(4,4)` has sector dimension 208 012;
the engine's column-by-column cost is about d^2 times the word length (~90 generators), about 4e12
Arb operations: **not attempted**, and no claim is made about it.

## Predictions (J0 / b_pair, b_pair = b1_k2_markov)

- P1: J0(2,4)/b <= J0(2,2)/b = 0.548 (decrease with block size, as in the unprojected series).
- P2: J0(2,4)/b lies in [0.25, 0.45] (the neighbourhood of the audit's 0.33).
- P3 (extrapolation guard): if J0(2,4)/J0(2,2) > 0.82 then a block-size extrapolation to J0(4,4)
  stays above 0.45 and the quartet reading cannot be said to reach 0.33 by a trend; the extrapolation
  is reported as a trend only, never as a derived weight.

## Disclosure

The audit's measured 0.328 and the post-hoc 0.548 are both known. P2 is therefore a check, and a hit
would not derive the weight (block size 2+4, not 4+4; SU(2) singlet only, not the SU(4) singlet).
