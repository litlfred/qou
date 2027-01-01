---
# qou-sn2q
$schema: bean/1.0.0
title: Derive kappa(T_{2,p}) = c_{(p-1)/2} (lem:yekutieli-leading-coefficient)
status: completed
type: task
priority: normal
tags:
    - narrative-proof
created_at: 2026-11-29T16:33:49Z
updated_at: 2026-12-27T17:40:42Z
parent: qou-uisz
---

lem:yekutieli-leading-coefficient (brings-surface) now states: g = 4 the genus of Sigma_4, p >= 11 prime, the level-5 obstruction kappa(T_{2,p}) in H^2(S,B) equals the leading Chebyshev coefficient c_{(p-1)/2} = 1. The proof is a sketch: the nonvanishing at level 5 is computed, the identification with c_{(p-1)/2} is asserted. Derive it, or weaken the lemma to the nonvanishing (and update genus-filtration-ideal-proof, which cites it).

From the narrative-proof owner-items pass, 2026-11-29.



## 2026-12-27 15:40Z claimed
Claimed by 'Prove Bloch group and Borel regulator results' (session_01Qmmkt9PdEQ9PEGgumienYD).

## 2026-12-27T16:28Z
Settled in Lean, branch not pushed yet (bundle /mnt/project-files/bloch-group-drafts/sn2q/draft.bundle). The coefficient of a_p at level k is C(m+k, 2k), m = (p-1)/2 (`FibonacciCurvature.genus_curvature`, over any commutative ring), so at level 5 it is C((p+9)/2, 10), equal to the leading coefficient 1 only for p = 11. The old lemma is replaced by lem:hecke-genus-curvature, with no assumed Stokes expansion. Owner card for the pull request is open (cmsg_01H9cBvdoT3vcjHkS7QAyTqg4dbzqw7SaMJeGy8KuVHFkq).

## 2026-12-27T17:39Z closed
Merged in litlfred/qou#20889 (6262c6d7da): lem:hecke-genus-curvature replaces lem:yekutieli-leading-coefficient, which is in fsh-guts. No assumption remains; the old equality at level 5 holds only for p = 11.



## 2026-12-27 17:41Z: litlfred/qou#20889 merged
The new lem:hecke-genus-curvature is proved in Lean over any commutative ring. It replaces lem:yekutieli-leading-coefficient, which assumed its key formula. The old equality at level 5 holds only for p = 11.
