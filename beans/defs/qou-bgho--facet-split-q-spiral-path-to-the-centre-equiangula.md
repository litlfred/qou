---
# qou-bgho
$schema: bean/1.0.0
title: 'Facet split: q-spiral path to the centre (equiangular curve), not yet modelled'
status: completed
type: task
created_at: 2026-12-03T22:18:40Z
updated_at: 2026-12-04T01:05:00Z
---

Owner idea (2026-12-03): subdivide the corner angles and follow a q-spiral (Huygens) to the facet centre. Tested so far (PR #11122, reading remark): splitting each corner angle along the altitude, (pi/2-B, pi/2-C), is always concurrent and lands on the adopted centre (Kennelly q-barycentre = orthocentre, Lean kenPt_orthocentre); splitting each corner angle in the fixed ratio 1:q is concurrent only at q=1 (trig Ceva product 0.7716 at q=1.1, 0.1521 at q=2). Not done: the spiral as a curve, i.e. an equiangular (logarithmic) spiral from each vertex with ratio q per turn, and whether the three spirals meet at one point and at which centre. Note the angle split does not change the sign problem, since the centre is the same.

## 2026-12-04 update (issue #11170, PR #11171)
Modelled. Three equal-pitch spirals leaving the corners along the next side share a centre only at a Brocard point:
equal-offset Ceva cubic = (w − Σcot)(w² + 1) (Lean FacetBrocardSpiral.equalPitch_iff), so cot ω = cot A + cot B + cot C,
= √(q+1+q⁻¹) on the chiral facet. Pitch and per-turn ratio exp(2π cot ω) are forced (not q). Brocard ≠ ruled
q-barycentre (orthocentre) for q ≠ 1; sign problem unchanged. Open: owner choice of centre (card in thread).
Audit docs/audits/2026-12-04-facet-q-spiral-brocard-and-flip-window.md.

## 2026-12-04 closed
Owner chose "Name both centres" (card ~00:57Z). Reading remark names the q-barycentre (computation) and the Brocard
point (q-spiral centre); owner-rulings row added. PR #11171. The spiral question this bean asked is answered.
