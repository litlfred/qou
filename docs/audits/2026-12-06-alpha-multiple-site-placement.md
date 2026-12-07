# Site placement for alpha-multiple complexes: no canonical rule reaches n disjoint tetrahedra

**Date:** 2026-12-06 · **Scope:** (a) probe, nothing wired, nothing Derived · Issue 12363 · Preregistration `computations/probes/alpha_placement_disjoint_tets/PREREGISTRATION.md` (committed before any number). Probes `structure_probe.py`, `score_probe.py`, `joint_probe.py` and their outputs in the same directory. mpmath at `set_compute_dps`, corpus `coulomb_energy_mev`, proton pin, production shell term, no float64. AME2020 is a comparison column only. Follows PR 12347 (excess = err(n alpha) − n·err(4He)) and PR 12357 (singlet repair; per-quartet repair cannot be additive).

## Literature first
Held in the corpus as audits (not re-read from source): Wefelmeier 1937, Wheeler 1937, Hafstad–Teller 1938 (alpha clusters, constant energy per alpha–alpha contact; `2026-12-04-tetra-fold-magic-shell-PREREGISTRATION.md`, `2026-07-11-gap1-max-contact-a5plus.md`), Cook–Dallacasa FCC oscillator layers, Elhatisari et al. 2016 (PR 12225 review; arXiv 1602.04539 and 1812.10928 are not in `library/`, no full text read). Corpus placement rules: production fills FCC sites in Euclidean shells about the tetrahedral hole (1/2,1/2,1/2), most contacts first within a shell (`build_fcc_shell_ordering`, owner card 2026-12-04); the layer fold F1 is superseded; max contacts is the Hafstad–Teller principle. **No corpus rule makes alpha clusters a placement unit.** The corpus places nucleons, and alpha structure is whatever the contact geometry produces.

## Rules (FCC {x+y+z even}, contact = squared distance 2)
P0 production radial; P1 layer fold F1; G1 site greedy (next site = most contacts, ties nearest the hole, then lexicographic: the corpus max-contact principle with no alpha concept); G2 tetrahedron greedy (add whole vertex-disjoint unit tetrahedra maximising contacts: assumes alpha = unit tetrahedron).

## Structure (E edges / T tetrahedra / maximum vertex-disjoint tetrahedra, exact; `structure_probe.out.txt`)
| A | needed | P0 = P1 | G1 | G2 |
|---|---|---|---|---|
| 8 | 2 | 18/2/**1** | 18/2/**1** | 18/2/2 |
| 12 | 3 | 32/4/**1** | 32/4/**1** | 31/4/3 |
| 16 | 4 | 48/7/**2** | 48/7/**2** | 45/7/4 |
| 20 | 5 | 63/12/**3** | 64/11/**2** | 60/11/5 |
| 24 | 6 | 79/17/3 | 79/13/3 | 74/14/6 |
| 40 | 10 | 150/29/10 | 150/29/10 | 138/31/10 |

P0 reproduces 1, 1, 2, 3 (S1 held). **S2 failed: G1 (the corpus principle alone) does not reach the counts at 8, 12, 16, 20**, so alpha clusters are not emergent from max-contact placement and G2 is a genuine extra assumption, not a relabelling. G2 reaches floor(A/4) everywhere by construction (S3), at the price of fewer contacts: 1, 3, 3 edges fewer at 12, 16, 20 than P0 (31 against 32, 45 against 48, 60 against 63); at A = 8 the edge count is equal (18). 4He is identical under all rules (S4 held). The maximum-contact set at A = 12 to 20 therefore contains fewer disjoint tetrahedra than the alpha packing, and the alpha packing is not the max-contact set: the two principles conflict from A = 12.

## Scoring (MeV; LE = uncapped edge share plus Pauli ladder, S0 = production share 1/2)
Alpha multiples, excess = D_model − D_AME. P0 reproduces PR 12347 (LE 5.83, 8.16, 26.71, 25.01).

| rule, base | 8Be | 12C | 16O | 20Ne |
|---|---|---|---|---|
| P0 S0 | 4.48 | 5.61 | 22.59 | 21.55 |
| G2 S0 | 5.38 | 6.11 | 19.85 | 17.20 |
| P0 LE | 5.83 | 8.16 | 26.71 | 25.01 |
| G2 LE | 6.73 | 8.41 | 23.93 | 20.61 |

**S5 held as predicted: G2 lowers the 16O and 20Ne excess by 2.7 to 4.4 MeV but leaves 17 to 24 MeV; 8Be and 12C rise.** Joint with the 4He quartet repair (PR 12357 rules J1, J2; `joint_probe.out.txt`): under G2 the n quartets are disjoint, so the repair is additive in the edge sum. D at 8Be and 12C is identical for J0, J1, J2 (5.284, 13.389); at 16O it moves 34.285 to 36.610 and at 20Ne 36.364 to 37.381, because the share change also touches shell and cell terms that are not additive across quartets. The remaining excess after any per-quartet repair is the inter-quartet part: G2 has 21 and 30 inter-quartet edges at 16O and 20Ne against 6 and 8 AME contacts (Hafstad–Teller), so each contact carries about 3 to 4 production edges.
Nucleus error with J1: G2 16O +11.8 %, 20Ne +5.8 %, against P0 J1 +3.1 %, +0.4 %. G2 + repair over-binds.

4He error: identical (−8.128 MeV S0, −5.316 LE) under every rule.

Table (`score_*_A120.json`; sample of **746** AME nuclei: every nucleus with A ≤ 60 plus every fifth A up to 120, the preregistered fallback, capped at A = 120 for run time; **not the 2542 table**):

| rule | S0 mean abs error % | S0 median | LE mean | LE median | LE mean, A ≥ 16 |
|---|---|---|---|---|---|
| P0 | 20.68 | 9.58 | 32.81 | 5.66 | 6.29 |
| G1 | 21.64 | 10.44 | 34.01 | 7.16 | 7.60 |
| G2 | 25.64 | 16.36 | 38.50 | 12.20 | 12.59 |

**S6 failed: G2 raises the mean by +5.0 pp (S0) and +5.7 pp (LE) against a bar of +0.5 pp; G1 by +1.0 and +1.2 pp.** The mean over all A is dominated by light and exotic nuclei and is large for P0 itself; the median and the A ≥ 16 mean carry the same ordering.

## Verdict (scope a, negative)
No canonical placement is found. The only rule reaching n disjoint tetrahedra (G2) assumes the alpha unit, which no corpus rule states, and G1 (the corpus principle) fails the counts. G2 does not close the alpha-multiple excess (17 to 24 MeV remain at 16O and 20Ne), because once the quartets are disjoint the quartet repair is additive and D is carried by the inter-alpha contacts, which the model weights about 3 to 4 times the AME Hafstad–Teller value. G2 also worsens the table by 5 to 6 pp in mean and 7 pp in median. Diagnosis: the 16O/20Ne excess is an inter-alpha contact-weight defect, not a placement defect; this agrees with PR 12347 (the model contact energy is about twice AME) and with the 4He thread.

## What it does not show
Only a 746-nucleus sample was scored. No alternative alpha-unit rule beyond G2 (for example tetrahedra sharing an edge, as Wefelmeier draws 8Be) was tried. Whether a derived inter-alpha contact weight (about 1/3 of the production edge weight) exists is not tested; that is the next lever, and a candidate would need a corpus derivation, not a fit to 2.4 MeV. P1 is identical to P0 on these A; Coulomb is the corpus column.
