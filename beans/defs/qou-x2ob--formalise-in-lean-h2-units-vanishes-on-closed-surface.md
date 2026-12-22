---
# qou-x2ob
$schema: bean/1.0.0
title: 'Formalise in Lean the vanishing of H^2(M, O_M^x) on a closed surface (prop:yekutieli-lifting)'
status: in-progress
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
created_at: 2026-12-22T16:45:00Z
updated_at: 2026-12-22T16:45:00Z
parent: qou-pcit
---

Proved in prose in `prf:yekutieli-lifting` from the exponential sequence, not in Lean. The lifting criterion itself is `QOU.LiftingDescent.yekutieli_gerbe_tower_lift_iff`.

## Done when

A Lean statement over a site derives H²(M, O^×) = 0 from the exponential sequence with H²(M, O) = 0 and H³(M, Z) = 0, and those two inputs are proved or cited with a locator.

2026-12-22: claimed by thread "Complete the lifting and climax-volume results".

2026-12-22 (thread "Complete the lifting and climax-volume results"): the exact-sequence step is proved over any site: `MathlibExt.sheaf_H_subsingleton_of_shortExact` (H^n of the middle and H^(n+1) of the left sheaf zero give H^n of the quotient zero). File `SheafCohomologyVanishing.lean` in /mnt/project-files/milestone-drain-2026-12-22/round5/R5-F2-followon-lean/, waiting for the owner card. Open: exactness of the exponential sequence, H^2(M, O) = 0 and H^3(M, Z) = 0 on a closed surface, or a citation with a locator for each.
