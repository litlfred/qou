# 4He binding deficit: which term carries it

**Date:** 2026-12-06 · **Scope:** (a) probe, nothing wired, nothing Derived · **Preregistration:** `computations/probes/he4_deficit/PREREGISTRATION.md` (committed before any number) · **Probe:** `computations/probes/he4_deficit/he4_probe.py`, output `he4_probe.out.txt`, witness `he4-deficit.witness.json`. mpmath at `set_compute_dps`, proton pin, corpus `coulomb_energy_mev` (not the lattice column). AME2020 is the comparison boundary only; the inversions below (s*, w*) are diagnostics and are not candidate rules.

## Result in one paragraph
Production (PR 12115 path: edge share 1/2, cells capped at three strands, corpus Coulomb, shell) gives B(4He) = 20.167 MeV against AME 28.296 (−28.73 %, deficit 8.128 MeV). **The 1/2 edge share is the term**: it hides 6.352 MeV of the 12.704 MeV edge sum, 78 % of the deficit. Setting the share to 1 (which is also min(1, 2/t) with t = 2 triangles per K4 edge, and the production cap rule with the 1/2 removed) gives 26.519 MeV, −6.28 %. **That leaves 1.776 MeV (0.78 b_pair) that no tested term explains.** The cap is inert at A = 4, Coulomb carries 8.6 % of the deficit, and the cell weight would have to be 1.560 times production to close it alone. No corpus-derived candidate passes the preregistered bars, so the outcome is negative on T1 to T3 and the missing 1.78 MeV is a Reading only (spin-isospin singlet term, not derived).

## Decomposition of B(4He), MeV
| term | value | note |
|---|---|---|
| edges, full weight (6 edges) | 12.704 | 2 p–n-type weights b_pair = 2.278 and like-pair weights |
| edges at share 1/2 | 6.352 | production |
| faces (4) | 11.121 | weight b_pair·ρ_q1, ρ_q1 = 1.2204 |
| tetrahedron (1) | 3.393 | weight b_pair·ρ_q1² |
| hinges | 0 | no hinge at K4 |
| Coulomb (corpus `coulomb_energy_mev`) | −0.699 | |
| shell / pairing / ladder | 0 | none enters at A = 4 on this path |
| **production B** | **20.167** | AME 28.296, deficit 8.128 |

All cap factors (edges, faces, tetrahedron) equal 1.0 at A = 4: every K4 vertex has degree 3 and min(1, 3/deg) = 1. So the cap cannot be the cause for 4He.

## Preregistered single-term tests
| test | outcome | bar | verdict |
|---|---|---|---|
| T1 edge share: candidates 1/2, z_D = 0.6127, 1, min(1,3/deg), min(1,2/t) | B = 20.167, 21.599, 26.519, 26.519, 26.519 (errors −28.73, −23.67, −6.28, −6.28, −6.28 %). Closing share s* = 1.140 (above 1, diagnostic) | some corpus candidate within 1.0 MeV | **fail** (best 1.78 MeV short) |
| T2 common multiplier on faces + tetrahedron | w* = 1.560 (equals 1.278 ρ_q1, 2.546/z_D) | within 5 % of 1, ρ_q1 or z_D | **fail**. 1/z_D = 1.632 is 4.6 % from w*, but 1/z_D was not a preregistered candidate and picking it now is selection against the target; not claimed |
| T3 cap | cells uncapped recovers 0 % (caps already 1); 2H and 3H unchanged | recovers > 50 % | **fail**: the cap is inert; the "edges capped" row equals share 1 |
| T4 singlet residual | after s = 1: 1.776 MeV = 0.780 b_pair; after z_D: 6.697 MeV = 2.939 b_pair | report only | no value derived |
| T5 Coulomb | B without Coulomb = 20.867, recovers 8.6 % of the deficit | cause only if ≥ 50 % | **excluded** (prediction < 10 % held) |

## Cross-checks (what a 4He repair trades)
| rule | 3H err | 3He err | 4He err | 8Be − 2·4He (AME −0.092) |
|---|---|---|---|---|
| production | −29.8 % | −32.8 % | −28.7 % | +4.387 |
| z_D on all edges | −21.3 % | −23.5 % | −23.7 % | +5.818 |
| 4He alone at share 1, 8Be on production | | | −6.3 % | **−8.318** |
| cells uncapped | unchanged | unchanged | unchanged | +21.34 |

The 4He fix and the alpha-multiple test pull in opposite directions: raising the share at 4He alone drives the inter-alpha difference to −8.3 MeV, consistent with PR 12229 (the 8Be sign error sits on bridge edges, which also lie outside the tetrahedron) and PR 12306/12308. Uncapping the cells moves 8Be − 2·4He to +21 MeV, so the cell cap does real work at A = 8 and none at A = 4.

## What this adds to the status table
1. The 4He deficit is not a cap, not Coulomb, not shell, not pairing: it is the edge share (78 %) plus an unexplained 1.78 MeV (6.3 % of B).
2. 4He is exactly the case where the lone-edge rule s = 1 (PR 12136, R4 −6.3 %) lands, and this probe reproduces that number by an independent route (decomposed, not table-wide). The residual −6.3 % is therefore a property of the base weights b_pair, ρ_q1, ρ_q1², not of the share.
3. Whether the 1.78 MeV is the Wigner SU(4) singlet term is untested here; the corpus has no value for it (see `2026-12-05-binding-literature-review.md` §U_q(su4) Casimir lead and `2026-12-05-uploads-ten-papers-review.md` for Elhatisari 2016, whose nonlocal interaction gives alpha multiples as integer ratios and is a comparator only).

## Literature
Held: Elhatisari et al. 2016 (1602.04539, alpha-like ground states as integer multiples of E(4He)) and Lu et al. 2019 (1812.10928) via the ten-paper ingest; Wigner SU(4) supermultiplet energies via the U_q(su4) lead in the binding literature review. No held paper gives a number for a K4 singlet term in this model; no new paper ingested.

## Open, for whoever continues
* Derive a base weight set for the K4 quartet that closes 1.78 MeV without a free datum, or state the singlet term as a Lean class (sibling of `BondShareIsContactCount`) and wire as Conditional only with an owner go.
* The 4He fix must be scored with 8Be − 2·4He in the same run (the trade above).
