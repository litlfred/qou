# The dn2m overlap test gives two verdicts: both are recorded, nothing is refreshed

Owner card tap 2026-12-26 21:07:42Z (decision cmsg_011bkBLBMGfXd4kzKFRJBWKu94HeJhZreihR7trcojHAEw), verbatim option *"Record both, refresh nothing"*.

## What the test is

Amendment 3 of `computations/probes/alpha_q_casimir_drivers/PREREGISTRATION.md` (preregistered 2026-12-12, commit 7a3b89c) asks whether the alpha-Q worsening under the R3 Casimir replacement is concentrated in nuclides where the ΔN=2 deformation-plus-mixing shell correction X is large. The three outcome tests and the verdict rule are unchanged here:

- O1: mixed transitions carry a share of the worsening above 1.5 times their share of the population.
- O2: at least 10 of the 15 largest worsenings are mixed.
- O3: |Spearman(X_parent, w)| above 0.3.
- Verdict: the overlap is confirmed if O1 and O2 hold; there is no overlap if O1 and O3 both fail.

## The two runs

Both runs use the same producer, `alpha_q_dn2m_overlap_probe.py` (scriptHash a36c2aa9bef4), the same X (1190 nuclides, 956 with A ≥ 150, threshold X ≥ 2.164904 ħω), and the same population (853 transitions, 238 of them mixed, 27.90 %).

| | First run (committed witness, 2026-12-12; re-stamped 2026-12-20) | Re-run on main 2026-12-26 |
|---|---|---|
| Share of the worsening carried by mixed transitions | 0.3830 | 0.4603 |
| O1 factor (needs > 1.5) | 1.373, **fails** | 1.650, **holds** |
| O2 mixed in top 15 (needs ≥ 10) | 11, holds | 12, holds |
| O3 Spearman (needs > 0.3) | 0.1797, fails | 0.1136, fails |
| Verdict by the rule | **no overlap** | **overlap confirmed** |

## Why the verdict moved

The producer did not change. What changed is its input: the mass table it reads. Since 2026-12-18 that table uses the FCC site-sum Coulomb energy for A ≥ 5 (owner card 2026-12-07). That moves B_pred, and with it the worsening w of each transition. The mixed set (X) is the same in both runs; only w moved.

## What is recorded and what is not

- The committed witness `alpha-q-dn2m-overlap.witness.json` keeps its first-run data and its verdict "no overlap". It is not refreshed. The preregistration's Amendment 3 result paragraph stands as written.
- The re-run is recorded only here. It is not a new preregistered result: the change of input was known before this run, so it does not satisfy the preregistration's "run once" condition.
- Reading (scope a): the verdict sits near the O1 threshold, and the mass-table Coulomb change alone moves it across that threshold. Neither verdict should be cited without the other. O3 fails in both runs, so the worsening is not ranked by X in either run.

Nothing is wired from either run.
