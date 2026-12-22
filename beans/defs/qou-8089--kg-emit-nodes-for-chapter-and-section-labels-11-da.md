---
# qou-8089
$schema: bean/1.0.0
title: 'KG: emit nodes for chapter and section labels (11 dangling uses edges)'
status: completed
type: task
created_at: 2026-12-22T11:07:48Z
updated_at: 2026-12-22T17:21:12Z
parent: qou-5vkl
---

Filed 2026-12-22 from work item `qou-fjpw` sub-item (d), using the text its audit left ready to file (`docs/audits/2026-12-07-structural-cleanup-fjpw.md`, "Ready-to-file bean").

11 `uses` edges in the qou KG (`prose:intro-opening`, three intro tables, `rem:atomic-mass-gb-nf-interpretation`) point at `sec:`/`chap:`/`app:` labels. Those labels resolve in the chapter manifests but have no `.jsonld` node, so a graph walk reports them as dangling. Either `gen-block-jsonld` emits a node per manifest section (folio-assistant-core), or the walkers resolve manifest labels the way `run-validate` does.

## Done when
A walk over `folio/**/*.jsonld` finds no edge without a target.

## 2026-12-22 — claimed (thread "Clear the stabilization platform chores", lane R5-N4)

## 2026-12-22 — thread "Clear the stabilization platform chores", lane R5-N4
Done. PR #17375 merged (867a39d5f98): `scripts/kg-dangling-edges.py` reads manifest labels, and a walk over the block nodes finds 0 edges without a target.
