---
# qou-q90g
$schema: bean/1.0.0
title: 'Photon-pair polygon: cubic, transfer matrix, q-normal, exact three-particle LP'
status: todo
type: task
priority: normal
tags:
    - github-issue
created_at: 2026-11-29T00:58:51Z
updated_at: 2026-12-22T11:22:39Z
parent: qou-qdpz
targets:
    - 'def:photon-pair-transfer'
    - 'prop:photon-pair-cubic'
    - 'def:q-normal'
    - 'prop:q-normal-perpendicular'
    - 'rem:photon-pair-polygon'
---

Thread 'Try polytope methods for three particles' (owner 2026-11-29, card 'Lean + blocks, draft PR', plus 'also transfer matrix. formalize defintions'). Branch claude/polytope-three-particle-2026-11-29. Lean QOU.Confinement.PhotonPairPolygon; KG def:photon-pair-transfer, prop:photon-pair-cubic, def:q-normal, prop:q-normal-perpendicular, rem:photon-pair-polygon; probe photon_pair_polygon_exact_lp_probe.py (exact rational reading-3 LP, exact 1.874093 threshold). Open: chain-direction transfer matrix.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-22 drain lane D3: re-measured, unchanged

Checked on main 34df18fb90d. Nothing new lands on the open part since the last entry; status stays todo, no claim taken.

For qou-q90g: the five blocks (def:photon-pair-transfer, prop:photon-pair-cubic, def:q-normal, prop:q-normal-perpendicular, rem:photon-pair-polygon), `QOU/Confinement/PhotonPairPolygon.lean` and `photon_pair_polygon_exact_lp_probe.py` are on main; the chain-direction transfer matrix is the open part.



Also tracks GitHub issue https://github.com/litlfred/qou/issues/10264 (#10264: ), linked 2026-12-22 when the owner chose "File all of them".
