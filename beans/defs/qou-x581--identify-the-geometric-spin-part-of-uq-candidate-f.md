---
# qou-x581
$schema: bean/1.0.0
title: "Identify the geometric spin part of u(q₀): candidate = fibre meridian holonomy log q_b = i·ln q₀/2 (|q_b|=1 fibre branch, fibreQParam_fibreB); check u=boost+spin under Im \U0001D519₄₁=(√3/4)(Re²−Im²)"
status: todo
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-07-27T02:54:47Z
updated_at: 2026-12-15T16:20:00Z
parent: qou-avtq
blocked_by:
    - qou-cds1
---


## 2026-10-10 — evidence re-check (verification sweep of `qou-avtq`)

**Verdict: EVIDENCE-UNRELIABLE.** The refutation rests on S_proton<0, which the data does not establish (±1.262). Re-test only against a D-frame or sign-resolved S.

Evidence: Commit ea8a329a16 "refuted" the candidate u = ln q0 + i ln q0/2 because it gives Im𝔙 > 0 at both anchors, so it "cannot reach S(proton)<0". That uses the proton sign, which is unresolved (witness). The smoothness argument depends on the C-frame swing.

Status: `todo` → `todo` (unchanged: edited today by another session, or held in-progress).
Checked against qou `main` at `77695711d2`. Probes were re-run only where cheap and decisive. A numeric result counts as evidence only where it reproduces and its precision exceeds the gap it decides; convention-C numbers are not evidence about convention-D claims.

## Round-3 note 2026-12-15

Math: an alpha_EM / Stokes / Bring-period keystone item. Grouped on round-3 card R3-B (alpha_EM and Stokes keystone) for the owner (round-3 sweep, thread "Drain figure and chore backlogs").

## R3-B routing 2026-12-15
Re-checked on main; not answered. Routed (ranked) per /mnt/project-files/milestone-drain-2026-12-15/r3-slice-02-cards/keystone-handoff.md.


## Triage 2026-12-22 (thread "Build Riemann-surface and Bring Lean layer"): the Bring Lean layer is now on main or in review (#14893 commutant + hyperboloid, #14927 positivity, #17097 S₅-fixed Siegel points = τP in an integral symplectic basis). This bean is not answered by that layer: what remains is an α_EM identification or a q₀ numeric pin, which needs an owner content ruling (card in that thread) before any Lean or content work. Not claimed.


## Owner ruling 2026-12-22
Owner tapped "Keep as tracked conjectures" on the card "Decide what happens to the four α_EM-linked Bring beans" (thread "Build Riemann-surface and Bring Lean layer"): l1je, m117, jlto and x581 stay open conjecture beans for the α lane, with no Lean or content work until a derivation route is ruled in.
