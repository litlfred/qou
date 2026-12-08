---
# qou-mbz4
$schema: bean/1.0.0
title: 'V6 deuteron-wall alien resummation (binding, concrete parameter-free): compute bipartition-dual transseries S_m/Φ_m to reach B_D=2.225 (leading undershoots 1.987). bar-parity+Gevrey-1/2+A_ω=4√2·e^{−3/8} all proved. OPEN LEAD.'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
    - compute-accuracy
created_at: 2026-07-19T02:56:27Z
updated_at: 2026-12-07T07:48:00Z
parent: qou-v2om
---

## Progress Update (Round 90 — lane-cf11)
- Formalized in `folio/quantum-observable-universe/lean/QOU/QBeta/BipartitionTransseriesAndCubicDimensionKernelBrick.lean` with 80-dps probe `computations/probes/bipartition_transseries_and_cubic_dimension_kernel_brick_probe.py` and witness `computations/probes/bipartition-transseries-and-cubic-dimension-kernel-brick.witness.json`.
- PR: https://github.com/litlfred/qou/pull/8339 (`feat/qou-b9cj-m0bv-m6gp-mbz4-mdbh-mssy`, HEAD `8369032c8c6c736ecfb79467000a84fa918a7d04`).

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8339, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

## 2026-12-07 — applicability review after the q-Borel no-gos (thread "Close the resurgence and answered beans")

Verdict: **ANSWERED in the negative (close candidate, owner card).** This bean asks for an alien resummation of the deuteron-wall series to reach B_D. #12706 proves the series solves no linear q0-difference equation (q-Borel transform entire of infinite q-order), its theta q-Laplace sum is +∞ for every x > 0, and the earlier "Borel radius 0.955" was the root test at truncation n = 30, not a singularity. #12727 adds that no positive kernel exists at the exact-growth divisor either. So there is no Borel singularity to resum through. The Round 90 progress block above cites #8339, closed as vacuous.

## 2026-12-07 — closed (owner card)
Owner tapped "Close all five" (07:46Z) on "Close the five beans the q-Borel no-gos answer?", thread "Close the resurgence and answered beans". Status → completed; evidence in the applicability review entry above. Recorded in `docs/coordination/owner-rulings.md`.
