# Face-cell port rule (h1e0 open item, preregistered 2026-12-05 before scoring)

Free item taken from the binding thread's split (qou-h1e0). Diagnostic only (scope a); nothing wired.

## Premise (corpus, proved)
`BondPortNeutrality.lean` / audit 2026-12-05-bond-port-count-valence-rule.md: a single oriented strand
per bond is neutral only inside oriented cycles (K3 has a neutral single-strand orientation; K2, K4 do not).
So a bond may draw ONE fundamental port only if it lies on a 3-cycle (a triangle face of the
nearest-neighbour cluster graph); otherwise it keeps the production conjugate pair.

## Rule (one, parameter-free, fixed now)
Edge (u,v) with degrees du, dv: cap = sqrt(min(1,6/du)*min(1,6/dv)) if (u,v) lies in >= 1 triangle,
else the production cap ce. Same weights as the W6 probe. Rows: A >= 5 as in bond_port_neutrality_probe.

## Predictions and judgement (fixed now)
Metric: mean |relative binding error| over A >= 5, per band 5-16, 17-56, 57-150, 151-400 and overall.
Reference numbers computed in the same run: production (all pair caps) and W6 (all one-port).
PASS iff the face rule's overall mean error is below BOTH production and W6 and the light band (5-16)
error is below W6's. A face rule that only interpolates the two (between them in every band) is
reported as NO NEW INFORMATION. Not a derivation of the cluster weights either way.

## Result (2026-12-05, `python3 -I face_rule_probe.py`, output `face_rule.out.txt`)
Overall mean |error| over 2542 rows (A >= 5): production 29.99 %, W6 7.94 %, face rule 7.94 %.
Per band, face equals W6 to every printed digit (5-16: 46.55; 17-56: 13.23; 57-150: 6.66; 151-400: 5.27).
Judgement: NOT PASS (face is not below W6) and the preregistered reading is NO NEW INFORMATION: in the
production nearest-neighbour clusters every edge lies in at least one triangle, so the face rule selects the
one-port cap everywhere and collapses to W6. The face-cell route does not separate W6 from the valence rule
at the edge level; the obstruction (Result 1, edge as conjugate pair) and the face reading cannot be told
apart by this data. Scope (a). Incidentally confirms the earlier note that light nuclei are overbound by
W6 (46.5 % at A 5-16). Nothing wired. Next lever would need face weights that differ from edge weights,
which is the actual derivation (oriented-cycle cell weight), not a cap switch.
