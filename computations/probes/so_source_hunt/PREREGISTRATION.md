# Preregistration: derived spin-orbit and orbit-orbit pairs, scored with the exact gap scan

Written 2026-12-20, before any run of `so_source_hunt_probe.py`. Owner card 2026-12-20,
"What should the next magic-numbers step be?", option "Both, write-up first" (this is the
hunt half). Spin-orbit-scale work item: "Framing spin-orbit: the 2l+1 shape is derived, the
scale is not". Nothing is wired. No measured value enters; q0 enters only through the
repo's exact q0 string.

## Literature and corpus (read first)

- `docs/audits/2026-12-20-magic-numbers-exact-region.md` (PR #16202): the single ribbon
  (C = 2D) is excluded exactly at cut-offs 140, 168 and 184. The mu = 1/2 ray has a 7-of-7
  window whose width depends on the cut-off.
- `computations/probes/framing_spin_orbit_dirac_scale_probe.py`: the Dirac three-term
  partition c_orb + 2 c_so + c_reeb = 1, with c_orb = q^-2, c_so = q^-1 (1 - q^-1) and
  c_reeb = (1 - q^-1)^2. Its cut-off is 140.
- `docs/audits/2026-12-06-spin-orbit-ratio-window.md`: the numeric window needs C/D in about
  2.2 to 22.
- Ding et al., arXiv:2504.09148: the l.s strength comes from the spin-to-pseudospin
  transition (relativistic origin), not from the orbit-orbit term.

## Frozen candidate list (no free number; written before any is scored)

Each candidate is a pair (C, D) of exact functions of q, evaluated at q0. "Both" means it is
scored in the plain and the centroid conventions.

| id | C | D | reading |
|---|---|---|---|
| K1 | -2 c_so | -c_reeb | Dirac cross term as l.s, Reeb term as orbit-orbit |
| K2 | -c_so | -c_reeb | the same with the cross coefficient 1 |
| K3 | -2 c_so | -c_reeb/2 | the Reeb term split over two strands |
| K4 | -(q - 1) | -(q - 1)^2 | the bare kinetic pair (an earlier prune; a control) |
| K5 | -(q - q^-1) | -(q - q^-1)^2 / 4 | h and (h/2)^2 |
| K6 | -2 c_so | -c_so / 2 | cross term with mu = 1/2 |
| K7 | -(1 - q^-1) | -(1 - q^-1)/4 | hbar_q with mu = 1/2 |
| K8 | -(q - 1) | -(q - 1)/4 | the corpus mu = 1/2 point (a control; it passes at 140 and fails at 168 and 184) |

Criterion: the 7 largest gaps up to the cumulative cut-off fall exactly at
2, 8, 20, 28, 50, 82, 126, with no tie at the 7th place. Cut-offs: 140, 168, 184. Levels N <= 8.

## Predictions (fixed now)

P10. At cut-off 184, no candidate among K1-K7 gives 7 of 7 in either convention.
P11. K4 gives at most 5 of 7 at every cut-off (the earlier prune).
P12. K8 gives 7 of 7 at 140 and not at 184 (the controls agree with PR #16202).

The candidates' hit counts are reported as they come out, with the number tried (8 pairs x 2
conventions x 3 cut-offs). The list is not extended before the results are published.
