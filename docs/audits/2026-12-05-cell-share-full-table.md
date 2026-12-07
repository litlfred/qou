# Cell-level edge share on the full table, heavy nuclei included (2026-12-05, issue 12237)

Scope (a), nothing wired. Preregistration: `computations/probes/binding_error_budget/PREREGISTRATION_CELL_SHARE_FULL.md` (committed with the probe).
Probe `share_full_probe.py`, witness `share-full.witness.json`, console `share_full.out.txt`. Same rows, cells, corpus Coulomb and shell as the
error budget (PR 12236). Rules from PR 12159, 0 parameters: s = z_D^(n_t/n_e) uncapped (N3) and capped at exponent 1 (N1); n_t, n_e = triangles and edges of the complex.

Literature: none new; the q-number idea ([k+1]/[k] shares) reduces to the same cell-count family that PR 12159 owns, so it was not run separately.

| rule | all mean abs % | light A<=20 | medium 20..59 | heavy A>=60 | heavy median signed | all rms MeV |
|---|---|---|---|---|---|---|
| R0 s=1/2 (production) | 6.11 | 15.8 | 11.4 | 4.87 | -4.7 % | 52.7 |
| R1 s=z_D | 7.88 | 13.9 | 4.17 | 8.18 | +8.2 % | 121.9 |
| N1 capped | 7.89 | 14.3 | 4.18 | 8.18 | +8.2 % | 121.9 |
| **N3 uncapped** | **3.92** | 14.3 | 4.59 | **3.35** | **+3.2 %** | 57.2 |

Mean n_t/n_e: 0.85 (A<=20), 1.03 (20..59), 1.12 (60..119), 1.16 (120+). So the cap only matters above A about 28, and it is exactly what makes N1 equal R1 there.

Predictions: Q1 (N1 = R1 for A >= 28, over-binds heavy at 8.2 %): **held**. Q2 (N3 beats R1 on heavy): **held**, and N3 beats production on heavy (3.35 against 4.87 %, median signed +3.2 %, inside the 5 % criterion).
Criterion medium <= 4.2 %: **failed** narrowly (4.59 %, median -1.7 %).

Reading. With no parameter, N3 takes the table from 6.11 to 3.92 % mean error, close to the best single global share (3.73 %, a fit). Its rms is 57.2 MeV against 52.7 for production, so the percent gain
comes from the bulk of heavy nuclei while the MeV scatter at the heaviest end is not better. The light end (14.3 %) is unchanged and is where the shell term and few-cell effects sit.
Hazards: N3 was declared in PR 12159 but scored there only to A = 40, and the exponent n_t/n_e still has no derivation (a Markov step per fused cell, still open); I chose to run it after N1 failed on heavy nuclei, so treat the heavy gain as evidence of shape, not of the law.
Next test (owner: edge-share thread): derive the exponent from a Markov step per fused cell, then score before looking at this table. A Lean class "an edge's share is z_D^(completed cells per edge)" is needed before any Conditional row.
