---
# qou-fst2
$schema: bean/1.0.0
title: 'Braid-length filtration on the L<=6 census: decidable b0 (crossing graph, linking graph) and Brunnian predicates in Lean'
status: completed
type: task
priority: medium
tags:
    - filtration
    - hecke
created_at: 2026-12-17T13:37:44Z
updated_at: 2026-12-17T23:10:33Z
parent: qou-fst0
---

Build on QOU/StandardModel/BorromeanPureBraidUniquenessAndNeutronOrientationN26.lean. Prove by census the table in the audit section 3 (pure words by (b0 crossing, b0 linking): L=0 (3,3):1; L=2 (2,2):4; L=4 (2,2):4,(1,2):8,(1,1):16; L=6 (2,2):4,(1,2):80,(1,1):240,(1,3):16), the canonical genus formula 2g = 2b0 + L - n - mu, and the Gauss-diagram triple count m = +-1 on the four Borromean cubes. General n: linking graph connected needs L >= 2(n-1).


Completed in PR `#15425` (`fb28835194b`, `QOU/StandardModel/BraidLengthFiltrationComponentsAndBrunnianBirth.lean`) (2026-12-17T23:10:33Z).
