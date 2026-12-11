# Preregistration: lowest-spin junction at 21 strands (2026-12-05)

Follow-up to PR #11857 / #11871 (issue #11856), beans `qou-h1e0`, `qou-brng`. Written and committed **before**
any odd-strand (15, 18-with-trimer, 21) value is computed. No AME value anywhere. Nothing wired. Proton-pinned q0.

## Why 21 and what "singlet" means there

21 strands = tetramer (12) + trimer (9). An odd strand count has no j = 0 sector, so Reading S of
`PREREGISTRATION-singlet.md` is undefined for the trimer. Reading S' extends it without choosing anything by score:
**the weight is the Kronecker delta on the lowest total spin of the block's own strands** (j = 0 for even strand
count, j = 1/2, doubled index 1, for odd). For even blocks S' is identical to S, so the committed
`J0(2,2) = 0.548 b`, `J0(2,4) = 0.252 b` are S' values. Same words, same junction `(s2 s3^-1)^3`, same Arb
arithmetic, `J(a,b) = M(a) + M(b) - M(a+b)` with `M` the engine's `M1` with that weight.
This is the SU(2) spin factor only, not the SU(4) singlet of a Wigner quartet; a trimer's doublet is the natural
lowest-spin state of three nucleons but nothing here derives that it is the right state.

## Computed set

`M(m)` for m = 1..7 nucleons (3..21 strands; d = 1, 2, 5, 14, 42, 132, 429, ...; the 21-strand sector has d = 58 786).
This gives `J(a,b)` for all `a+b <= 7`, including `J(3,4)` (21 strands) and the calibration points `J(2,3)` (15),
`J(3,3)` (18).

## Predictions (J / b_pair, b_pair = b1_k2_markov)

- Q1: J(3,4) < J(2,4) = 0.252 (decrease with total size at fixed larger block).
- Q2: J(3,4) lies in [0.10, 0.25]. Reason: continuing the committed series 0.548 -> 0.252, ratio 0.46 per step in a.
  A value above 0.252 falsifies monotonicity of the S' series and the odd-block extension with it.
- Q3 (monotone in the second block): J(3,3) >= J(3,4), and J(2,3) >= J(2,4).
- Q4 (parity): the sequence J(a,3) is smooth in a (no even/odd sawtooth): |J(3,3) - sqrt(J(2,3) J(4,3))| style
  check is not possible without M(7) used twice, so the test is simply that J(2,3), J(3,3), J(3,4), J(2,4) are
  ordered consistently with Q1 and Q3.

## Decision rule for the 24-strand constructor

Bracket for J(4,4)/b, as a trend and never as a derived weight:
upper = J(3,4) (monotone, tested by Q1/Q3); lower = J(3,4) * min(J(3,4)/J(2,4), J(2,4)/J(2,2)).
- If the whole bracket lies **below 0.25**: the 24-strand value cannot land in the audit's 0.25-0.45 neighbourhood
  by a trend, and the sparse 24-strand constructor is **not** needed to answer the neighbourhood question.
- If the whole bracket lies **above 0.45**: likewise not needed.
- If the bracket **meets [0.25, 0.45]**: the 24-strand value is still undetermined by 21 strands and the constructor
  stays needed.
Hitting 0.33 by any of this would not derive a weight (SU(2) only; the audit's 0.328 is known, so a hit is a check).

## Disclosure

The audit's 0.328, the 0.548 and the 0.252 are all known before this file. Q1-Q3 are therefore predictions about
new numbers (odd blocks, 21 strands), not about the old ones.
