# N-table full-strand audit: N24, N44, N47 (read-only, scope a)

Owner rule (2026-12-12): a node is a strand, three per nucleon, never one node per nucleon.
Question: does each row's supporting computation count strands, or nucleons as single nodes?

## Preregistration (before reading the sources)
Verdict per row is one of: **full-strand** (the cited probe or Lean statement is built on 3A strands),
**nucleon-level by design** (the row is a geometric or coarse-grained statement whose quantity is defined
per nucleon), **unknown**. A row is *unknown* unless I can point at the line that settles it.
This audit is a reading of the cited sources; no probe was re-run, so it is not a numerical test.

## Literature
Not applicable: this is a bookkeeping check of corpus sources, not a derivation.

## Results
| Row | Verdict | Evidence |
|---|---|---|
| N24 (sign of the tower term) | full-strand for the K = 1 slice; k >= 2 not computed | `computations/probes/mtower/f10j_c_probe.py` header: "the colour-k >= 2 cost on 6-12 strands", exact in the TL link-state modules; B is defined on whole coupled nucleus words. The K >= 2 multiplicity-space engine is still a request, so the sign claim rests on the K = 1 slice plus the truncation bound `(A+1) sum_{k>K} w_k`. |
| N44 (few-cell edge-share rule) | strand-port by construction | The row states each K4 vertex has degree three, "matching the three constituent ports"; unit edge share s = 1 is a per-port statement. The bulk share z_D is a trace value on the edge cell. Not independently re-run here. |
| N47 (nuclear length = pion Compton length) | nucleon-level by design, with one strand-level piece | d = (3/2) lambda_bar_pi is a nucleon-to-nucleon spacing of the lattice (nucleon as one touching ball); a = lambda_bar_pi/2 is the strand-pair range. The strong part reads only a/d = 1/3. So the row mixes a nucleon-level length with a strand-level one, and a/d = 1/3 equals 1/(number of strands per nucleon), which is a coincidence to check, not a result. |

## What stays open
- N24 at A = 2 on 6 strands for k >= 2 needs the multiplicity-space engine (not run).
- Whether a/d = 1/3 is the strand count or an accident is untested (no preregistered probe yet).
- N44 and N47 were not re-computed. This is scope (a): a reading, not a refutation or a derivation.
