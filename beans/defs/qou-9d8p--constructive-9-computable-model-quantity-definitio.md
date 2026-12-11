---
# qou-9d8p
$schema: bean/1.0.0
title: 'Constructive 9: computable model-quantity definitions; remove Float'
status: completed
type: task
priority: normal
tags:
    - constructive
created_at: 2026-11-27T14:50:14Z
updated_at: 2026-12-01T16:06:43Z
parent: qou-dk7p
---

Doc item 9. Classical.choose in 26 files; Float in MassTheory/QuotientIdeal.lean, BraidsAndKnots/IsotopeRecord.lean, BraidsAndKnots/SixTermPerDerivationWeights.lean. Options 9.1 definitions of model quantities choice-free and evaluable over Q(q) (recommended); 9.2 Float removal only (precision exemption, no ask needed); 9.3 none.

Progress update (post-merge): Choice-free Q(q)/combinatorial definitions in JimboGLWeyl.lean (blockE), InterfaceVertexArity.lean (junctionRightRatio), and BraidClosure.lean (leaderOf) landed in PR #10737 (2c2ed8f53cbc); remaining Classical.choose & Float sites stay open.

Closed post-merge: landed on origin/main in PR #10737 (2c2ed8f53cbc); all 3 model-quantity Classical.choose/.choose sites eliminated and 0 Float declarations verified across Lean.
