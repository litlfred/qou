---
# qou-tuig
$schema: bean/1.0.0
title: 'Figure: affine causal light cone'
status: completed
type: task
priority: normal
tags:
    - figures
created_at: 2026-11-29T01:18:19Z
updated_at: 2026-12-15T01:40:00Z
parent: qou-ftm4
---

The affine causal light cone. Blocks: `folio/quantum-observable-universe/brings-surface/light-cone-affine.md`, `folio/quantum-observable-universe/appendix-surreals/cosmological-cone-visualization.md` (being redrafted on PR #10182 for the 2026-11-28 ruling: Big Bang at q → ∞, heat death at q → 1⁺), `folio/quantum-observable-universe/information-theory/speed-of-light-regimes-lieb-robinson.md`. Prior plan: `docs/workplans/2026-05-24-pr31-affine-light-cone-redo.md`. Follow the q-direction ruling in `docs/coordination/owner-rulings.md` (2026-11-28).

Owner rule (2026-11-29, thread "Visualize q-deformed triangle and tetrahedron"), verbatim: *"should be snapshots of live simukations"*. So each paper figure is a deterministic snapshot of a live simulator page: the simulator runs on the site, the paper carries a still taken from it at stated parameters, and the generator records the parameters and exact values in a witness. Any q is illustrative and labelled so; never the q0 pin. No machine float in the generator (exact rationals or mpmath).
Method: folio-assistant-sci skill `mathematical-illustration` (PR litlfred/folio-assistant-sci#247): placement criteria, exactness, Tufte design rules, Tufte CSS house style.
**Ask the owner before inserting any figure into the paper.** Owner chose "Not yet" on 2026-11-29 for inserting the q-triangle figures.

## Summary of Changes

2026-12-15: done in PR #14548 (merged): exact simulator, sympy mirror, snapshot with provenance; inserted after rem:speed-of-light-regimes-lieb-robinson (owner yes).
