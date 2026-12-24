---
# qou-kgs1
$schema: bean/1.0.0
title: Knowledge-graph search is not published because two processes share one id
status: completed
type: bug
priority: high
tags:
    - site
created_at: 2026-12-22T22:24:10Z
updated_at: 2026-12-23T01:56:16Z
parent: qou-ufju
---

Issue #17708, PR #17675. Thread "Clear the stabilization platform chores".

qou and cat-harness both declared `Process_EvidenceGatheringAndProvenance`, so `gen-slice-sqlite --slice kg` failed on `UNIQUE constraint failed: nodes.iri` (runs 51158607613, 51154226803, 51161128633). The process and its step `Task_AssessRelevancy` were each there twice. qou's is renamed to `Process_QouEvidenceGatheringAndProvenance`; the slice then builds with 4574 nodes.

Upstream follow-up (cat-harness-tools): the kg slice should name the clashing nodes, and a failed slice should be reported as a finding rather than one log line.

## 2026-12-22 — PR #17675 merged (1f70d40258)
Left: confirm that a site build of main with this commit logs the kg slice instead of "was not built".

## 2026-12-23 — live
Main run 51195706811 (a50fc9dc1a) built the kg slice (4576 nodes) and published; gh-pages has slices/search.html and assets/slices/kg.sqlite3.json. The upstream follow-up (name the clashing nodes) is with the thread "Catch unresolved value tokens in rendering", handed over by the coordinator.
