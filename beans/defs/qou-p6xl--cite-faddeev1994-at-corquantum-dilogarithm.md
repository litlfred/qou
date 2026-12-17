---
# qou-p6xl
$schema: bean/1.0.0
title: 'Cite [faddeev1994] at cor:quantum-dilogarithm'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T23:35:09Z
updated_at: 2026-11-24T09:20:52Z
parent: qou-1qhv
---

The pentagon-identity sites (predicted-spectra/cl2-pentagon-and-faddeev-partial.lean:30, braids-and-knots/pentagon-uv-commutation-woronowicz.lean) should cite the 1993 quantum-dilogarithm paper (key faddeev_kashaev1994, library/arxiv-hep-th-9310070v1/9310070v1.pdf, which states the pentagon identity as its main result) rather than, or in addition to, these lectures.

**From the source**
- p. ~10, eqns for S(w) — S(u)S(v) = S(u+v) for a Weyl pair uv = q^2 vu; the pentagon form of the same relation is the quantum/q-analogue of the classical dilogarithm pentagon.
  Use here: This is the statement the lifting-and-descent quantum-dilogarithm Lean file and the pentagon/associator files actually need; it is present here, so those Ref lines are substantively correct even though the DOIs attached to them are not.

Source: `faddeev1994` (bib key; PDF not committed to this repo)
Relevance: **core** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

## 2026-11-22 — done in draft PR #9116 (issue #9115)

Citation added on branch `claude/library-cites-2026-11-22`, locator read from the held PDF. Close when #9116 merges.

Closed via post-merge reconciliation: landed on origin/main in PR #9116 (3885f1e31ec).
