---
# qou-tlrt
$schema: bean/1.0.0
title: 'Prove the fusion category of U_q(sl_2) at every root of unity'
status: completed
type: task
priority: normal
created_at: 2026-12-23T19:58:00Z
updated_at: 2026-12-31T16:28:37Z
parent: qou-pcit
targets:
    - 'conj:root-of-unity-mtc-truncation'
    - 'prop:truncated-category-every-root'
    - 'prop:restricted-partitions-crystal'
---
Issue #18506. conj:root-of-unity-mtc-truncation item 2 cites the category at roots of unity other than e^{i pi/l}. PROVED in Lean over any commutative ring with [1],...,[k+1] units and [k+2] = 0 (HeckeTemperleyLieb/TLGluedFusionRoot.lean). Lean files go as a Lean-only PR after 18491; text (prop:truncated-category-every-root, prop:restricted-partitions-crystal) waits for the owner's card of 2026-12-23. Close when both are merged. Still cited: the description by tilting modules.

## 2026-12-31 — Verified Closed

Verified closed on `origin/main` (`f5c90ea0fc0a`): `HeckeTemperleyLieb/TLGluedFusionRoot.lean` is present with `0` `sorry`, and both text blocks `folio/meqou-geometry-and-mass/fluid-dynamics/truncated-category-every-root.ts` (`validation: "leanok"`) and `folio/meqou-foundations/braids-and-knots/restricted-partitions-crystal.ts` (`validation: "leanok"`) are merged on `origin/main`.
