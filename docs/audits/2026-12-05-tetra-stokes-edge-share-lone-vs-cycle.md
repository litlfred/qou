# Edge share in the Stokes walk: lone edge versus edge closing a cycle (2026-12-05)

Issue 12112, PR 12113. Preregistration committed first: `computations/probes/tetra_stokes_edge_share/PREREGISTRATION.md`. Exact Fractions, proton-pin rational q, no float64. Nothing wired.
Literature: the Markov property of the Ocneanu trace, tr_M(x s_n) = z tr_M(x) for x in H_n, is textbook (Jones 1987); no new source needed.

## Definition (declared before the run)
share of an edge = tr_M(word with the edge's interface letter) / tr_M(word without it), at z_D, all else in the ordered product unchanged. This is a ratio of ruled traces, not a binding energy share.

## Results (n=9, three Borromean cells on strands 1-9, 30 shapes, validation asserted)
| letter | edge 12 (lone) | edge 23 given 12 (path) | closing edge 13 (cycle) | closing / z |
|---|---|---|---|---|
| sigma | 0.612688037146 | 0.612688037146 | 0.608533540614 | 0.99322 |
| sigma^-1 | 0.403627738351 | 0.403627738351 | 0.394055021937 | 0.97628 |

* P1 and P2 hold exactly (scope b): a lone edge, and each edge of an open path, carries exactly z_D (sigma) or z_D - (q - 1/q) (sigma^-1). That is the Markov property, so it is a derivation, not a measurement: the walk gives a bond letter at the end of the ordered product a fixed factor independent of what else is bonded.
* P3 holds (scope a): the edge that closes the oriented cycle carries a different share, 0.7% below z_D for sigma and 2.4% below for sigma^-1. The effect of the cell is small and not a rational function of z_D alone that I could identify (P4: nothing identified).

## What this says about the production edge share
The walk gives no factor 1/2 for an edge in a cell. A shared edge carries about the lone-edge factor (within 1 to 2.4% for this closing word), reduced slightly. This is evidence only for the ruled-trace ratio on this declared closing letter; it does not decide the production contact-budget share (PR 12115 class `BondShareIsContactCount`), whose quantity is a binding weight and not a trace ratio.

## Not done
Single closing word only (one declared crossing of strands 3 and 7); other closings, the 4-node tetra, face weights rho and the Q_beta and g channels are untested.
