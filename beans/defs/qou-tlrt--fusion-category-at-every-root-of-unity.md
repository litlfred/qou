---
# qou-tlrt
$schema: bean/1.0.0
title: 'Prove the fusion category of U_q(sl_2) at every root of unity'
status: in-progress
type: task
priority: normal
created_at: 2026-12-23T19:58:00Z
updated_at: 2026-12-23T20:05:00Z
parent: qou-pcit
targets:
    - 'conj:root-of-unity-mtc-truncation'
    - 'prop:truncated-category-every-root'
    - 'prop:restricted-partitions-crystal'
---
Issue #18506. conj:root-of-unity-mtc-truncation item 2 cites the category at roots of unity other than e^{i pi/l}. PROVED in Lean over any commutative ring with [1],...,[k+1] units and [k+2] = 0 (HeckeTemperleyLieb/TLGluedFusionRoot.lean). Lean files go as a Lean-only PR after 18491; text (prop:truncated-category-every-root, prop:restricted-partitions-crystal) waits for the owner's card of 2026-12-23. Close when both are merged. Still cited: the description by tilting modules.
