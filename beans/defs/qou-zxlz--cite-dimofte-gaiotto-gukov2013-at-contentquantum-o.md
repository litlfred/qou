---
# qou-zxlz
$schema: bean/1.0.0
title: Cite [dimofte-gaiotto-gukov2013] at folio/quantum-observable-universe/lean/QOU/QBeta/WindingGFT…
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
    - compute-accuracy
created_at: 2026-08-08T23:34:14Z
updated_at: 2026-11-28T14:45:01Z
parent: qou-mub3
---

Fix both Ref: lines in WindingGFTransform.lean — the identifier attached to this key (use the registered one) and the garoufalidis-gu-marino2021 / arXiv-2012.00062 mismatch (that arXiv id belongs to garoufalidis-gu-marino2023peacock).

Source: `library/arxiv-1112.5179v1/1112.5179v1.pdf` (`dimofte-gaiotto-gukov2013`)
Relevance: **core** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.


## Round 59 Update (PR #8305)
- **Status:** `in-progress` (PR `litlfred/qou#8305`, head `98e30d9440f58c58d66f2b657eecfe4c410e9ecd`, Commit 1 `9ff4dd7a1c80c9d8b789a5abcfa8c63a9bb600dc`).
- **Lean 4.24.0 Modules:** `folio/quantum-observable-universe/lean/QOU/QBeta/OneLoopEdgeLatticeAndWindingGFContinuation.lean` and `folio/quantum-observable-universe/lean/QOU/QBeta/MedianResummationEichlerAndHabiroPicardRegulator.lean` (`0` `sorry`, `0` `axiom`, `0` warnings, `0` advisories across all static vacuity/borrowed-name/sorry detectors).
- **80-dps Probe & Witness:** `computations/probes/round59_oneloop_edge_winding_gf_eichler_median_habiro_picard_probe.py` and `computations/probes/round59-oneloop-edge-winding-gf-eichler-median-habiro-picard.witness.json` (`allPassed: true`, `0` raw `float64`).

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8305, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

- **2026-11-28 (merge-steward)**: Landed PR `#10035` (`claude/drain-zynz-graded-volume-tower-and-zxlz-zwzd-20261128` @ `d2d7f11455a6`) onto `origin/main` at `4e02b32373c9dfd5dc96a0382c66d4a8627b43dc` (`MISSING: 0`, `0 sorry`, `0` `[Field]` markers). Marked `completed`.
