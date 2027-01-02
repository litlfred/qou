---
# qou-ivc4
$schema: bean/1.0.0
title: 'Prove or refute conj:vorticity-lower-bound (anti-parallel pair: sqrt separation decay, 1/(T*-t) vorticity)'
status: todo
type: task
tags:
    - conjecture
    - fluid-dynamics
created_at: 2026-12-07T23:48:19Z
updated_at: 2026-12-15T12:40:00Z
parent: b9cj
targets:
    - 'conj:vorticity-lower-bound'
    - 'conj:q-aubin-lions'
---

Tracking bean for conj:vorticity-lower-bound (fluid-dynamics/vorticity-lower-bound.ts), conditional on conj:q-aubin-lions. Open: the bounds c1 sqrt(T*-t) <= d(t) <= c2 sqrt(T*-t), ||omega*||_inf >= c1/(T*-t) and the BKM divergence for the q->1 weak limit of anti-parallel vortex-pair data. Created by thread Drain fluid-dynamics and quantum-networks proofs (https://claude.ai/code/session_01Qmmkt6usaV2qRSarLvW9rh).

## Done when
The conjecture is proved (narrative + agreeing Lean) or refuted, with the block updated.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: q-fluid conjectures (card G2).

## 2026-12-15 — round 3 re-check (milestone drain, slice 00; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Re-measured on main 13a638a0c2: still todo, no merged PR since round 2 names it. Its remaining work is mathematics or content, so it is grouped on the owner's slice-00 card in thread "Derive the binding slope across the α step" rather than done as a chore.

## 2027-01-02: PR 22819

Not settled. prop:straight-vortex-pair: an exactly straight anti-parallel pair keeps its distance, so the conjecture now asks for a disturbance along the vortices. (c) follows from (b).
