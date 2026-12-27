---
# qou-geou
$schema: bean/1.0.0
title: 'Match ħ and q on the circle that Bring and the Podleś sphere share'
status: completed
type: task
priority: high
tags:
    - bring-geometry
created_at: 2026-12-27T04:32:00Z
updated_at: 2026-12-27T05:55:00Z
parent: qou-geoc
---

Follows the open question of qou-geob: Bring's surface can be quantized with all of S₅, but with a parameter ħ that nothing found so far ties to q.

Scope: compare Bring's ħ-quantization with the Podleś sphere on what they share, the circle and one five-fold axis.
1. The operators commuting with the five-fold rotation on each side, and their spectra.
2. The first-order brackets at a fixed point.
3. Whether the paper already normalises any leftover constant.
4. A proof or a recorded failure.

Not in scope: the loops route (qou-geot), the Reeb route and qou-geog.
Files: `/mnt/project-files/hbar-q-circle-2026-12-27/`. Being worked by the thread "Match ħ and q on the shared circle" (cmsg_01H9cBvdoT3vcjHkS7QAyTqg325736TteXvPFSz8GacnDT).

## Done when

ħ = f(q) is derived, or shown not to be forced, with the choices that remain named.

## Verdict, 2026-12-27

**Failed: the shared circle does not tie ħ to q.** For every number of states n and every q with 1 + q^(2n) invertible there are operators satisfying the Podleś relations. Matching both poles gives ħ = 0. Asking also for equal numbers of states would fix the Podleś parameter c, but that is a new postulate with no solution at c = 0 or c = ∞. Source: `/mnt/project-files/hbar-q-circle-2026-12-27/results.md` and `SharedCircle.lean`.

## Merged, 2026-12-27

[PR 20455](https://github.com/litlfred/qou/pull/20455) is on main: `docs/audits/2026-12-27-hbar-and-q-on-the-shared-circle.md` and `QOU/QuantumGroup/BringSharedCircle.lean`. Closed with the verdict above: the route fails.
