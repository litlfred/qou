# Which doublet carries the H_2 shapes, and two relayed leads (qou-r6r0, #12121)

Preregistration `computations/probes/pairing_strand_scale/PREREGISTRATION_MAP.md` (committed before running; 2 + 3 trials), `map_probe.py`, `map.witness.json`. Reading, scope (a); zero-fit; nothing wired.

## Literature
Jimbo 1986 q-Schur–Weyl duality (comparison only, not verified from text): H_2(q) acts on V⊗V for any sl₂ doublet V, so the exact identities y_(2) = [3]/[2]² and y_(1,1) = 1/[2]² (0.752702 / 0.247298 at q₀) hold whichever doublet it is.

## Lead 2: the deuteron cell (PR 13741, e-bond × y_(2) = 2.223 MeV, −0.07 %)
A nucleon pair has two doublets. Like pair nn/pp: spin singlet, isospin triplet. Deuteron: spin triplet, isospin singlet. The corpus does not say which doublet H_2 acts on.
| trial | assumption | deuteron weight | B(²H) | vs AME 2.2246 | within 2 % |
|---|---|---|---|---|---|
| L2a | H_2 tracks **spin** | y_(2) (triplet) | 2.2227 MeV | 0.084 % | yes |
| L2b | H_2 tracks **isospin** | y_(1,1) (singlet) | 0.7303 MeV | 67.2 % | no |
(The 0.084 % here uses e = 2.953 MeV as printed; their 0.07 % uses unrounded e.) So the deuteron cell is consistent only if the H_2 shape tracks spin, which is also the assignment of this audit's original pairing mechanism (like pair → spin singlet → shape (1,1)). That consistency is a coherence check, not a derivation: the spin-vs-isospin map is not derived, the identity S3 holds for either doublet, and my earlier wording "isospin-doublet share" should read "doublet share". The match is one cell of twelve and cannot extend to A ≥ 3 (their note). Reading.

## Lead 1: the per-contact scalar near 1.04 (PR 13745)
R is flat to 6.5 % (1.093 → 1.026, median 1.042). Candidates with the stated mechanism (second-order singlet admixture): F1 = 1 + y_(1,1)² = 1.0612 (inside), F2 = 1/(1 − y_(1,1)²) = 1.0651 (inside), F3 = 2/(1 + y_(2)) = 1.1411 (outside). Declared non-discriminating beforehand: the window width 0.067 admits any 1 + y^k, so the two inside values are not evidence and no mechanism is derived. Also, the 13745 thread's note that y_(2) = 0.7527 as an edge share overshoots their A-declining edge share by 24–42 % is consistent: y_(2) here is a channel weight of a pair, not an edge energy share. The A-declining scalar and the pairing weights are two objects.
