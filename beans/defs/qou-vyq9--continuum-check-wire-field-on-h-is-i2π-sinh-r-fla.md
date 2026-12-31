---
# qou-vyq9
$schema: bean/1.0.0
title: 'Continuum check: wire field on H² is I/(2π sinh r), flat limit I/(2π r)'
status: completed
type: task
created_at: 2026-11-29T17:29:32Z
updated_at: 2026-12-31T15:44:25Z
parent: qou-tpzf
---

Exact statement on the hyperbolic plane (Bring's universal cover): by rotational symmetry and Ampère, the circulation around a geodesic circle of radius r is I and its length is 2π sinh r, so |B| = I/(2π sinh r); the Green function is −(1/2π) log tanh(r/2). The flat 1/(2πr) is the r ≪ 1 limit and is not an exact statement on Bring. DeTurck–Gluck (deturck-gluck-electrodynamics2008, in library/0510388v1) give the 3-dim Biot–Savart on S³ and H³; cite, do not re-derive. μ₀ enters only as the SI unit conversion between current and field, like G in the gravity thread.
## Done when
A remark (owner-approved) or a cited-result node stating the H² wire field, with the flat limit marked as a limit.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: Bring graph theory (card G1).

## 2026-12-15 — round 3 re-check (milestone drain, slice 00; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Re-measured on main 13a638a0c2: still todo, no merged PR since round 2 names it. Its remaining work is mathematics or content, so it is grouped on the owner's slice-00 card in thread "Derive the binding slope across the α step" rather than done as a chore.

## 2026-12-31 — b9cj closure sweep (qou-sw31, https://claude.ai/code/session_01EucfRpmx5vQ5s5BZrP4uTV)

COMPLETED, verified on origin/main 8238b4b1a4: PR #19457 (merge commit 816514f908, 2026-12-25) landed the H² wire-field remark and its Lean. File: folio/meqou-geometry-and-mass/brings-surface/h2-wire-field-remark.{ts,md} (rem:h2-wire-field). That meets this bean's done-when: a remark stating |B| = I/(2π sinh r), with the flat law I/(2π r) marked as a limit.
