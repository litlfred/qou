# 4He round 2: the 1.78 MeV at share 1, and a joint alpha-multiple score

**Date:** 2026-12-06 · **Scope:** (a) probe, nothing wired, nothing Derived · Follows `2026-12-06-he4-binding-deficit.md` (PR 12335). Preregistration `computations/probes/he4_deficit/PREREGISTRATION_R2.md` (committed before any number). Probe `he4_round2_probe.py`, output `he4_round2_probe.out.txt`, witness `he4-round2.witness.json`. mpmath at `set_compute_dps`, corpus `coulomb_energy_mev`, proton pin, production placement and shell. AME2020 is the comparison boundary only.

## Result
1. **Singlet uniform pair weight (U_a, a Reading) closes 1.776 MeV to 0.811 MeV.** A filled [1^4] quartet has pair density Π_A/6 for every pair regardless of charge labelling (`2026-12-06-bridge-contact-singlet-reduction.md` §3). Giving all six K4 edges the one weight b_pair, instead of 4 b_pair + 2 b_pair·w_like (w_like = 0.78810), adds exactly the predicted 2 b_pair (1 − w_like) = 0.9655 MeV. B(4He) = 27.485 against AME 28.296 (−2.87 %). Bar "within 1 MeV" passes, bar "within 0.3 MeV" fails. **Caveat that stays:** taking b_pair as the class-average weight (rather than the pn-state weight) is not derived; the null control U_b (all edges at the mean of the six labelled weights) changes the total by exactly 0, so the gain is entirely that choice.
2. **Remainder after U_a at share 1: 0.811 MeV = 0.3559 b_pair = 0.2916 b_pair·ρ_q1 = 0.2389 b_pair·ρ_q1² = 1.679 b_pair(1 − w_like).** No corpus unit matches; no candidate is taken from a numerical coincidence.
3. **Joint score (D = B(nα) − n·B(4He), MeV; AME D: 8Be −0.092, 12C 7.275, 16O 14.437, 20Ne 19.167).**

| nucleus | max disjoint tets (n) | D, J0 production | D, J1 (share 1 in quartets) | D, J2 (J1 + U_a) | B error J0 / J1 / J2 |
|---|---|---|---|---|---|
| 8Be | 1 (2) | +4.387 | −1.966 | −2.931 | −20.8 / −9.6 / −7.9 % |
| 12C | 1 (3) | +12.882 | +0.178 | −1.753 | −20.4 / −13.5 / −12.4 % |
| 16O | 2 (4) | +37.030 | +25.520 | +23.761 | −7.8 / +3.1 / +4.8 % |
| 20Ne | 3 (5) | +40.720 | +28.638 | +26.793 | −11.9 / +0.4 / +2.2 % |

Preregistered bar (each D within max(3 MeV, 25 % of AME D), no nucleus error worse than production): **J1 and J2 pass 8Be only; 12C, 16O and 20Ne fail on D** (12C 7.1 and 9.0 MeV off, 16O 11.1 and 9.3, 20Ne 9.5 and 7.6). No nucleus error gets worse (all four improve in magnitude), but 16O and 20Ne change sign.

## Why it cannot be additive (prediction held)
The production complexes for 8Be, 12C, 16O, 20Ne hold only 1, 1, 2 and 3 vertex-disjoint tetrahedra, not 2, 3, 4, 5, in every maximal packing (ranges across 2 to 4 maximal sets were identical). A quartet repair therefore reaches ν < n quartets, so B(nα) rises by about ν·δ while n·B(4He) rises by n·δ, and D moves toward AME only by (n − ν)·δ. That is exactly why the 16O/20Ne excess equals err(nα) − n·err(4He) (PR 12347) and why a 4He-only repair trades against D (round 1: −8.32 MeV at 8Be). The 4He deficit is the carrier, but a per-quartet repair cannot close D; the nα complexes need n tetrahedra in the first place, which is a geometry question (placement), not an energy question.

## Open / not done
* Table-wide (2548) score not run; J1 puts share 1 on every tetrahedron edge, which is the few-cell rule that PR 12151 found over-binds heavy nuclei.
* U_a stays a Reading; the 0.811 MeV remainder has no derived value. A Lean class for the singlet pair weight is not written.
* The placement question (why 8Be..20Ne complexes do not contain n disjoint tetrahedra) is the next lever for D.
