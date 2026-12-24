# C9-Λ round 9: three derivations of the charged electron anchor (findings)

Date 2026-12-04. Preregistration:
[`2026-12-03-c9-lambda-round9-three-derivations-preregistration.md`](2026-12-03-c9-lambda-round9-three-derivations-preregistration.md)
(commit `f6320c23a`, pushed before any number below was computed). Probe
`computations/qbeta/qbeta_c9_lambda_release_rule_probe.py`, block `round9` of
`qbeta-c9-lambda-release-rule.witness.json`. Proton pin, 50 digits, Jimbo R-matrix.
All scores use R2 (release `Λ·ln(t_L/t_Ω) = 1.575103·Λ`) and `Λ = m_e/(−ln Z)`.
Target `Z_X = 0.357431` (Λ = 0.972 m_e). Readings only; nothing wired. Issue #10846.

## Result

P0 holds: **no derivation lands within 10 %**. The best principled number stays the
round-8 value, +30.96 % (the n = 3 charge sector, Z = c/3).

| derivation | Z | Λ/m_e | Q_β error |
|---|---|---|---|
| round 8 A1, n = 3, Z = c/3 | 0.455851 | 1.2729 | +30.96 % |
| **D1** tower, m = 2 / 4 / 6 (direct) | 0.5470 / 0.5861 / 0.6078 | 1.66 / 1.87 / 2.01 | +70.5 / +92.6 / +106.6 % |
| **D1** tower, m = 100 / 10⁴ (closed form) | 0.6771 / 0.6837 | 2.565 / 2.630 | +163.9 / +170.6 % |
| **D1** limit c/2 | 0.683776 | 2.6307 | **+170.65 %** |
| **D2** Z = c/[3]_q | 0.449305 | 1.2499 | **+28.59 %** |
| **D2** tower, Z = t_u/[n choose u]_q | not monotone, → 0 | → 0 | −99.5 % at m = 100 |
| target | 0.357431 | 0.9720 | 0 |

`c = 1.36755183695` is the weight-space trace of σ₁σ₂σ₁, the same in every sector.

## D1: the tower moves the anchor away

The direct traces on 5, 7 and 9 strands agree with the Vandermonde closed form
`Z(m) = c·Σ_a C(m, u−a)/C(m+3, u)` to all 30 printed digits. The limit is `c/2`, as
predicted (that arithmetic was done while drafting and is disclosed). The full-tower
reading (owner ruling 2026-09-03) therefore gives **+170.65 %**, worse than n = 3. The
n = 3 value of round 8 is not a tower invariant: it is the m = 0 term of a sequence that
increases monotonically to c/2.

## D2: the q-dimension changes little at n = 3 and has no tower limit

At n = 3, dividing by `[3]_q = q² + 1 + q⁻²` in place of 3 gives +28.59 %, 2.4 points
better than round 8. In the tower the q-binomial grows like a power of q while the
idle-strand count grows binomially, so Z → 0 and Q_β → 0. The sequence is not monotone:
m = 6 gives +20.75 %. **That cell is not proposed.** Picking m by its residual would be
selection against the target. No m is singled out by the construction, and the limit is
degenerate.

## D3: the three ruled lepton words agree in every sector

`V₀²V₁`, `V₀V₁V₀` and `V₁V₀²` have identical traces in all seven weight sectors
(u = 0..6: 1, 2.61508, 1.80152, 0.37289, 1.80152, 2.61508, 1). This follows from trace
cyclicity on each weight space, because all three words are cyclic rotations of one
another and every generator preserves weight. R2 is therefore well defined on the ruled
lepton class. This removes one possible defect in R2; it does not move the number.

No new Lean this round. D3 is `Matrix.trace_mul_comm` on a weight block, and D1/D2 are
numerical limits of explicit binomial sums. Neither adds a statement worth a declaration.

## What this settles

- **The charge-sector anchor is not stable.** Its n = 3 value of +31 % is the smallest
  in the tower. The tower limit is +171 %, with or without the q-dimension.
- **The three routes named in the round 8 card are now spent.** Along with rounds 6 to 8:
  - the core 2 ln q is forced (pivot);
  - lepton bookkeeping is forced into R1 or R2 (Wenzl multiplicativity / charge resolution);
  - R2 is word-independent (D3);
  - no derived anchor for Λ lands within 10 % under either rule.
- **Remaining open routes are about Λ itself, not about the lepton sector.** One is a
  derivation of the KMS temperature from the core (a "core clock", round 4 option D).
  The other is a genuinely different release functional.

The 8G·m_e backup (−0.12 % under R1) stays a labelled backup, not derived.

## Selection discipline

Cells computed this round: 4 (D1 direct) + 8 (D1 closed) + 1 (D1 limit) + 1 (D2 n = 3) +
6 (D2 tower) = 20. None is within 10 %, and one non-principled cell (D2 tower m = 6) is
within 21 %. Nothing is proposed from it.
