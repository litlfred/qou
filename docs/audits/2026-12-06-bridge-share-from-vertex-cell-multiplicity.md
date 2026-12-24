# Bridge share from a cell property: vertex cell multiplicity (negative on the alpha bar; large table gain from one-cell edges)

Date 2026-12-06. Scope (a); nothing wired, nothing Derived. Preregistration `computations/probes/bridge_cell_property/PREREGISTRATION.md` (committed before the run). Probe `bridge_cell_property_probe.py`, witness `bridge-cell-property.witness.json`. mpmath at `set_compute_dps`, corpus `coulomb_energy_mev`, production shell term, proton pin, 2548 AME nuclei with positive binding (the S0 table value 4.56 % weighted is carried from the committed cell probe; S0 was run only on alpha rows).

## Literature first
Held library (grep of `library/*/sections`): no nuclear cluster-model paper is held, so Brink 1966 and Saito's orthogonality-condition model (Pauli blocking between alphas) are named from memory and not verified. Corpus: facet capacitor, Markov step per cell (PR 12242), lone edge z_D (PR 12185), the four negative bridge audits of 2026-12-06, 4He thread (PR 12335: 1/2 hides 6.352 of 12.704 MeV at 4He), 16O/20Ne thread (PR 12347: err(n alpha) - n err(4He) identity). Inter-alpha contact thread (PR 12394): handedness sums cannot separate bridge from bonded weight, which is consistent with the cell-count route used here.

## Candidates (t_e tetrahedra on the edge, t_w tetrahedra at a vertex; z_D = 0.6127)
S0 1/2. L: t_e=0 gives z_D. L1: t_e<=1 gives z_D (one Markov step for an edge in at most one cell), else 1/2. R4b: L, but t_e=0 with t_u=t_v=1 (bridge between two isolated cells) gives z_D^2 = 0.375. R4: R4b plus t_e=1 gives z_D. All equal 1/2 for t_e >= 2.

## Class counts (edges)
| A | edges | t_e>=2 | t_e=1 | t_e=0 surface/lone | t_e=0, t_u=t_v=1 (bridge) |
|---|---|---|---|---|---|
| 8 | 18 | 1 | 10 | 7 | **0** |
| 12 | 32 | 3 | 18 | 8 | 3 |
| 16 | 48 | 6 | 30 | 0 | 12 |
| 20 | 63 | 17 | 38 | 5 | 3 |
| 40 | 150 | 48 | 78 | 24 | 0 |
| 80 | 330 | 180 | 126 | 12 | 12 |
| 208 | 961 | 624 | 294 | 43 | 0 |
Prediction (i) held: at 8Be the overlapping tetrahedra (PR 12297) put every vertex in two cells, so the bridge class is empty. At A=80 twelve surface edges fall in the bridge class, so the property does not cleanly separate alpha bridges from surface edges there.

## Result (MeV; err = B_pred - B_AME; identity = err(n alpha) - n err(4He) = D - D_AME)
| | err 4He | 8Be D (AME -0.09) | 12C D (7.27) | 16O D (14.44) | 20Ne D (19.17) | err 16O | err 20Ne | table mean / weighted |
|---|---|---|---|---|---|---|---|---|
| S0 | -8.13 (-28.7 %) | 4.39 | 12.88 | 37.03 | 40.72 | | | 6.11 / 4.56 % |
| L | -8.13 (-28.7 %) | 6.07 | 15.54 | 40.17 | 42.68 | -6.78 | -17.13 | 5.85 / 4.08 % |
| L1 | -6.70 (-23.7 %) | 5.56 | 15.54 | 42.28 | 44.93 | **+1.05** | -7.73 | **3.25 / 2.14 %** |
| R4b | -8.13 (-28.7 %) | 6.07 | 14.04 | 33.55 | 41.12 | -13.40 | -18.69 | 5.92 / 4.11 % |
| R4 | -6.70 (-23.7 %) | 5.56 | 14.04 | 35.68 | 43.37 | -5.54 | -9.28 | 3.29 / 2.16 % |

## Verdict against the preregistered bar
B1 holds (bulk 1/2 by construction). B2 fails: the bridge class is empty at 8Be and populated by surface edges at A=80. B3 fails: D stays 5 to 40 MeV above AME for every variant, though 4He improves for L1 and R4 (-28.7 to -23.7 %). B4 holds for L1 and R4 (2.14 and 2.16 % weighted against 4.56). Supported only if all hold: **not supported** as a bridge rule (scope a).

Predictions scored: (i) bridge class near empty at 8Be: right. (ii) R4b near L at 8Be: right (6.07 identical). (iii) L1 and R4 raise 4He to about -20 %: right in direction (-23.7); I predicted the table error would rise slightly vs L: wrong, it fell from 4.08 to 2.14 %. (iv) 16O and 20Ne stay over AME by more than 10 MeV in D: right.

## What it means
1. The one-cell edge is the lever, not the bridge. L1 moves the weighted table error to 2.14 % (mean 3.25 %), below every earlier edge-share trial in the gaps status doc (best 3.92 %, global fit 3.73 %), and it comes from t_e=1 edges (294 of 961 at A=208) rising from 1/2 to z_D. Heavy nuclei were already known to want a share near z_D (`2026-12-05-edge-share-by-triangle-count.md`). Caution (selection): L1 was one preregistered trial, but "t_e <= 1 is one Markov step" is a Reading, not a derivation, and a 2.14 % result on 2548 nuclei is exactly the kind that invites wiring; it needs the Lean class and an owner go first. The jump from the bulk 1/2 (t_e=2) to z_D (t_e=1) is non-monotone in the count of cells and has no trace-rule account.
2. D = B(n alpha) - n B(4He) is the wrong score for a bridge rule. With L1 the absolute 16O binding error is +1.05 MeV and 20Ne -7.7 MeV, yet D is 28 and 26 MeV over AME, because 4He is still 6.7 MeV under. Confirms PR 12347: alpha-multiple D excess is mostly the 4He error times n. Scoring bridges by D asks the bridge share to cancel a 4He defect.
3. The bridge-specific piece (R4b against L) acts in the right direction only for 12C to 20Ne (D -1.5, -6.6, -1.6 MeV) and does nothing at 8Be, the case it was meant for. The vertex-multiplicity property t_w = 1 does not describe 8Be bridges at all.
4. Open: what lets 4He edges (t_e=1, share 0.61 here) reach the share about 1 that the 4He deficit wants (PR 12335). A rule with t_e=1 giving 1 (clamped charge, PR 12306 C) overshoots the table (17.9 %). The two defects are still not separated by a derived cell property.

Verification: `OMP_NUM_THREADS=1 python3 -I computations/probes/bridge_cell_property/bridge_cell_property_probe.py` exit 0 (about 4 min on 4 cores). `scripts/nonexact-compute-audit.py --check`: output quoted in the PR.
