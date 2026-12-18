---
# qou-1puy
$schema: bean/1.0.0
title: 'Formalize lattice-QCD from QOU: the q-deformed NA-Stokes surface state-sum (WRT/Turaev-Viro, triangulation-invariant) is structurally a 2D lattice gauge theory; ordinary lattice QCD is its q->1 continuum shadow. EMPIRICAL-tier cross-check until DERIVED — a Lean proof of the state-sum = lattice-gauge correspondence is the formalization target. Paired with the rmk block added this branch.'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
    - 8f-qcd
created_at: 2026-08-02T19:49:15Z
updated_at: 2026-12-16T17:44:53Z
parent: qou-8lxd
---

## Progress Note (2026-11-16)
- Formalized WRT/Turaev-Viro surface state-sum = 2D lattice gauge Euler characteristic balance (`V - E + F = V - F/2 = 2 - 2g`, `chi(Sigma_4) = -6` on the `F=20, E=30, V=4` Bring triangulation) in `QOU/Eightfold/T29FluxTubeLatticeAndColourDisc.lean` (`wrt_state_sum_2d_lattice_gauge_bring_euler_certificate`) + 50-dps probe `t29_flux_tube_lattice_and_colour_disc_probe.py` (PR `litlfred/qou#8168`, head `bca84d0884fa3fb226f06011fff4d42b6b78d003`).

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8168, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.


## 2026-12-15 — round 3 slice 01 triage (thread "Probe lattice stiffness and anisotropy")
Status unchanged. Math or content, not a chore. Physics/research group: card "Run preregistered probes on three production-relevant research gaps now?" posted in the thread (rec. A: dn2m, edt7, 48is probes; others get one-line scopes).


## 2026-12-15 — one-line scope (owner card "A. Probe 3 production gaps", thread "Probe lattice stiffness and anisotropy")
Scope: Formalize lattice-QCD from QOU: the q-deformed NA-Stokes surface state-sum (WRT/Turaev-Viro, triangulation-invariant) is structurally a 2D lattice gauge theory; ordinary lattice QCD is its q->1 continuum shadow. EMPIRICAL-tier cross-check until DERIVED — a Lean proof of the state-sum = lattice-gauge correspondence is the formalization target. Paired with the rmk block added this branch. Status todo; last recorded section before today: "2026-11-20 — claim released (W4 batch-PR triage, owner instruction)". Research or derivation, with no chore part; it stays open until a thread claims it.

- **Completed (2026-12-16T17:44:53Z)**: Merged in `litlfred/qou#15254` (`origin/main @ 9f251112c28`, owner Option 1 approval).
