---
# qou-xufp
$schema: bean/1.0.0
title: 'GAP W2: extract principal symbol of D_q at ramified pole (Ramis-Sauloy-Zhang local q-difference classification)'
status: todo
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-01T01:47:27Z
updated_at: 2026-12-22T09:46:51Z
parent: qou-frzo
---


## The wall (W2 / G2 of the C1↔SW leg)

Parent: `qou-3cgi`; downstream of `qou-d8de` (W1, construct `D_q`). **Conditional on
W1** — cannot start until a q-difference prolongation `D_q` exists.

Given `D_q : Jⁿ E → Jⁿ⁺¹ E` on Σ, extract its **principal symbol at a ramification
point**. At a simple branch `z = z_c + t²` (local coord `t`) the jets acquire poles
(`X⁽¹⁾ = (dX/dt)/(2t)`, order rising by 2 per jet), so the symbol is the leading
Laurent coefficient / connection-matrix datum on the `t`-punctured disk.

**RSZ IS in the corpus (correction, per Copilot review #4449).** The Ramis–Sauloy–Zhang
local classification (Newton polygon, slopes, `q`-Gevrey/Stokes structure) has been
applied **by hand** in [`docs/audits/2026-07-20-qlift-routeA-rsz-invariants.md`](../docs/audits/2026-07-20-qlift-routeA-rsz-invariants.md):
C1 written as `L1 = (q²x−1)σ² − (q−1)σ − (q−1)` in `x=q^m`; its Newton polygon at
`x=∞` gives slope **½, mult 2** (pure isoclinic), vs GGM's `{−1,+1}`. That slope
comparison is even formalized on main (`ThetaSlopeArithmetic.lean`). RSZ Astérisque 355
is read directly (`library/arxiv-0903.0853v3/0903.0853v3.pdf`).

**What is genuinely missing** is therefore NOT "RSZ in the corpus" but:
(i) reusable **Lean/Python RSZ infra** (the Newton polygon is by-hand, not a checker);
and — the real gap — (ii) the slopes computed so far are those of the **C1 recurrence
operator itself**, NOT of a prolongation `D_q` built from Σ. Reading C1's own Newton
polygon and calling it "the SW symbol" is **circular** — exactly what the W3 anti-fit
gate (`qou-ailp`) forbids. W2 needs the symbol of an *independent* Σ-derived `D_q`
(from W1 `qou-d8de`), then compares THAT to C1's `{½,½}`.

**Next step:** import the q-difference local-classification framework (Sauloy,
*Systèmes aux q-différences singuliers réguliers*; Ramis–Sauloy–Zhang, *Local
analytic classification of q-difference equations*) before attempting extraction.

## Progress Note (2026-11-16, PR #8201)
- Formalized in `folio/quantum-observable-universe/lean/QOU/MassTheory/C1ConnectionThetaAndKSWallCrossing.lean` (wired into `QOU.lean`, `0` `sorry`, `0` `axiom`, `0 CRITICAL / 0 advisory` across all 7 Lean static vacuity/borrowed-name audits).
- Verified by 80-dps `mpmath` / exact rational probe `computations/probes/c1_connection_theta_and_ks_wall_crossing_probe.py` and witness `computations/probes/c1-connection-theta-and-ks-wall-crossing.witness.json` (`scriptCommitSha: 6a7d9973a198adec786d4227a4bfc12f4785934e`, `scriptHash: c4713523ced0`, `allPassed: true`, `0` raw `float64` fields).
- PR: https://github.com/litlfred/qou/pull/8201 (`671820c7c233d2a9562f6f72f68cfb5b01b9b764`).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-15 — reconciled (resurgence lane, swarm qou-sfms)

Checked against origin/main 129211883: not completed, not superseded; stays todo.
The progress notes citing PR #8201 refer to batch PRs closed unmerged; their Lean files and witnesses are not on main.
Convention-D re-check (qou-3qla, docs/audits/2026-12-15-resurgence-arc-convention-d-recheck.md, PR #14606): this bean's object is not the Q_beta c_k ladder, so its scope is unchanged.
Grouped under theme R1 (C1 q-difference operator); cards in /mnt/project-files/milestone-drain-2026-12-15/conjectures-cards/resurgence-lane/.

## 2026-12-15 — round 3 re-check (milestone drain, slice 00; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Re-measured on main 13a638a0c2: still todo, no merged PR since round 2 names it. Its remaining work is mathematics or content, so it is grouped on the owner's slice-00 card in thread "Derive the binding slope across the α step" rather than done as a chore.

## 2026-12-22 — parked (owner card R1, option A)
Research-scale (local q-difference classification at the ramified pole) with no consumer waiting. Restart: when a result needs the C1-to-spectral-curve bridge, or when the x = q^-2 probe (qou-qbe9x) shows the third site changes the slope inventory.
