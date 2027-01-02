---
# qou-9hrk
$schema: bean/1.0.0
title: Define network response without coordinates; resistance and conductance as its readings
status: in-progress
type: task
priority: high
tags:
    - coordinate-free
created_at: 2026-12-28T20:57:57Z
updated_at: 2027-01-02T16:42:03Z
parent: qou-x2v3
---

`def:electrical-network` defines resistance by grounding a vertex and inverting a matrix. Define the response as a submodule of pairs (boundary potentials, boundary currents), define resistance from it, and move grounding and the matrix formulas to a chart theorem. Lean already has `Response` (`LocalMoves.lean`) and `Net.behaviour` (`ElectricalResponse.lean`).

Done when the page states the relation, the reading and the chart theorem, each linked to Lean. Owner card first.

Evidence: `docs/audits/2026-12-28-coordinate-free-networks-analysis.md`.


2026-12-28: owner tap "Define it, matrix as theorem". Page, prop:network-response-elimination and Lean are in draft PR #21410, which waits for the Lean 4.35 port (#20482). Close when it merges.

2027-01-02: PR #21410 no longer waits for the Lean port; head aee0eee809 compiles on 4.35. Close when it merges.
