---
# qou-9hrk
title: Define network response without coordinates; resistance and conductance as its readings
status: todo
type: task
priority: high
tags:
    - coordinate-free
created_at: 2026-12-28T20:57:57Z
updated_at: 2026-12-28T20:57:57Z
parent: qou-x2v3
---

`def:electrical-network` defines resistance by grounding a vertex and inverting a matrix. Define the response as a submodule of pairs (boundary potentials, boundary currents), define resistance from it, and move grounding and the matrix formulas to a chart theorem. Lean already has `Response` (`LocalMoves.lean`) and `Net.behaviour` (`ElectricalResponse.lean`).

Done when the page states the relation, the reading and the chart theorem, each linked to Lean. Owner card first.

Evidence: `docs/audits/2026-12-28-coordinate-free-networks-analysis.md`.
