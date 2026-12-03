---
# qou-bgho
title: 'Facet split: q-spiral path to the centre (equiangular curve), not yet modelled'
status: todo
type: task
created_at: 2026-12-03T22:18:40Z
updated_at: 2026-12-03T22:18:40Z
---

Owner idea (2026-12-03): subdivide the corner angles and follow a q-spiral (Huygens) to the facet centre. Tested so far (PR #11122, reading remark): splitting each corner angle along the altitude, (pi/2-B, pi/2-C), is always concurrent and lands on the adopted centre (Kennelly q-barycentre = orthocentre, Lean kenPt_orthocentre); splitting each corner angle in the fixed ratio 1:q is concurrent only at q=1 (trig Ceva product 0.7716 at q=1.1, 0.1521 at q=2). Not done: the spiral as a curve, i.e. an equiangular (logarithmic) spiral from each vertex with ratio q per turn, and whether the three spirals meet at one point and at which centre. Note the angle split does not change the sign problem, since the centre is the same.
