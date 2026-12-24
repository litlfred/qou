# C9-Λ round 12: read the anchor with the release's own functional (findings)

Date 2026-12-05. Preregistration:
[`2026-12-05-c9-lambda-round12-same-functional-anchor-preregistration.md`](2026-12-05-c9-lambda-round12-same-functional-anchor-preregistration.md)
(commit `03c79384f`, pushed before computing). Probe block `round12`; witness
`qbeta-c9-lambda-release-rule.witness.json`. Proton pin, 50 digits. Readings only. Issue #10846.

## Result

Both preregistered predictions held, and both are negative.

| cell | Λ/m_e | Q_β |
|---|---|---|
| R1, anchor read by R1 | 4.7920 = 1/(2 ln q) | **0.51099895 MeV = m_e exactly, −34.68 %** |
| R2, anchor read by R2 (electron's one-unit step u = 1 → 2) | none | **degenerate: the step is exactly 0** |

- **R1** is word-independent, so reading the anchor and the release with the same R1 step
  forces Q_β = m_e. The two are the same quantity. That is a sharp scope-(a) negative:
  self-consistent R1 cannot reproduce Q_β ≠ m_e.
- **R2** reads the electron through its sector traces. These are all equal (round 8), so
  every one-unit step is ln(c/c) = 0, with or without dimension normalisation of the central
  step (C(3,1) = C(3,2), and the same for the q-binomials). A self-consistent R2 has no
  electron anchor, so it cannot fix Λ at all.

## Post-hoc observation, disclosed and not proposed

The probe also printed the dimension-normalised steps at the edges of the electron's space
(u = 0 → 1 and u = 2 → 3), which the preregistration did not list as cells. These are
±ln 3 and ±ln[3]_q, because the edge sectors have dimension 1 and 3. Used as the anchor
under R2 they would give:

| post-hoc reading | ln D | Q_β |
|---|---|---|
| ln 3 | 1.09861 | −6.35 % |
| ln [3]_q | 1.11308 | −7.57 % |

These are the first values within 10 % in rounds 8 to 12. **They are not proposed:**

1. They were seen only after running.
2. The edge step changes the charge from −3 to −1. That is not the electron's own ±1 step,
   and the release is a −1 → +1 step.
3. Under R2 the raw edge step is still 0. The number comes entirely from the division by
   the sector dimension, which round 10 showed makes the release itself worse (+229 %).
   Applying it to the anchor but not the release is inconsistent.
4. ln 3 is the log of an integer count, which is the kind of selection the corpus's anti-fit
   rule forbids. It sits near the target only because the target, ln D = 1.029, lies between
   ln 2 and ln 4.

Recorded so that a later agent does not rediscover it and treat it as new.

## Status

Every derived route still misses by 24 % or more. The new structural facts:

- **Self-consistent R1** forces Q_β = m_e.
- **Self-consistent R2** has no electron anchor.

So under either rule, the anchor and the release cannot be read by the same functional. Λ needs
an input from outside the release functional. That is exactly the role CAL-1 plus a separate
anchor rule plays today (the ruled unit). No Lean this round. Both facts are one-line
consequences of `release_decomposition` and the constant sector trace.
