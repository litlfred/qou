---
# qou-sglq
$schema: bean/1.0.0
title: 'FIBRE-E: re-scope the corpus sites asserting Q_beta bar-oddness as established -- the supporting quantity is not computable'
status: todo
type: task
priority: normal
tags:
    - reorg-2026-10-04
    - compute-accuracy
created_at: 2026-08-19T14:21:19Z
updated_at: 2026-12-22T09:47:17Z
parent: qou-avtq
blocked_by:
    - qou-cds1
---

Four corpus sites state Q_beta bar-oddness as established fact. Per qou-e58e the supporting quantity tr_M(q0^-1) is not currently computable, so the honest status is fibre-level and CONDITIONAL. Note the classification: this is not an over-claimed "open" nor an over-claimed "refuted" -- it is ASSERTED, a third class the (a)/(b) scoping rule does not name. Cheap; prevents a later agent building on it. Depends on nothing, but its resolution changes if qou-e58e lands and the quantity turns out to check out. Doc: option E.


## 2026-10-10 — evidence re-check (verification sweep of `qou-avtq`)

**Verdict: OPEN.** Re-scoping is still needed, but on a different premise: tr_M(q₀⁻¹) does compute (qou-e58e), and the evidence now cuts against bar-oddness of Δ_L (qou-0e2p: bar-odd only under the zero trace). Enumerate the four sites before editing them.

Evidence: Premise stale: `qou-e58e` (2026-08-19) found that tr_M(q₀⁻¹) does compute, and that the bar-norm product is negative (deuteron −8.52e-4), so "not computable" is wrong. `qou-cds1` l.1167 repeats that correction. Separately, `qou-0e2p`/#7118 found Δ_L bar-odd only under the zero trace. The "four sites" are not listed in the bean or in `docs/audits/2026-08-19-frakv-fibre-workplan-options.md` §E.

Status: `todo` → `todo` (unchanged: edited today by another session, or held in-progress).
Checked against qou `main` at `77695711d2`. Probes were re-run only where cheap and decisive. A numeric result counts as evidence only where it reproduces and its precision exceeds the gap it decides; convention-C numbers are not evidence about convention-D claims.

## 2026-12-15 — reconciled (milestone drain round 2, qou-sfms, batch decay-mass-errors)
Checked against origin/main: not completed and not superseded. Where this bean's last progress came from a batch PR closed unmerged (2026-11-20 triage, #8531, or the 2026-11-29 reset), its Lean files and probes are not on main (checked by path). Stays todo. Grouped under drain theme T1-qbeta-ladder-stokes (theme cards in /mnt/project-files/milestone-drain-2026-12-15/batch-decay-mass-errors-cards/).

## Round-3 note 2026-12-15

Math: an alpha_EM / Stokes / Bring-period keystone item. Grouped on round-3 card R3-B (alpha_EM and Stokes keystone) for the owner (round-3 sweep, thread "Drain figure and chore backlogs").

## 2026-12-15 — received by the resurgence lane (hand-off from card R3-B)
The D re-check strengthens this bean: the D-frame Q_beta row has no bar-odd S at all. The prose correction is already option B on the decay-mass-errors card T1; card R4 leaves it there to avoid a duplicate.

## R3-B routing 2026-12-15
Re-checked on main; not answered. Routed (ranked) per /mnt/project-files/milestone-drain-2026-12-15/r3-slice-02-cards/keystone-handoff.md.

## 2026-12-22 — stays on the decay-mass-errors card T1, option B (owner card R4, option B).
