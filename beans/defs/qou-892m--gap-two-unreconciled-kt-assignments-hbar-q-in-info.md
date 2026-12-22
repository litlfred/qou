---
# qou-892m
$schema: bean/1.0.0
title: 'GAP: two unreconciled kT assignments -- hbar_q in information-theory vs E_0 in the binding law'
status: todo
type: task
priority: normal
tags:
    - reorg-2026-10-04
    - compute-accuracy
created_at: 2026-08-19T17:31:15Z
updated_at: 2026-12-22T11:48:40Z
parent: qou-v2om
---

Found doing the literature check on the S-vs-H question (qou-y0mc, already closed).

Two blocks assign kT differently and nothing reconciles them:

  information-theory/boltzmann-constant.md
      k_B * T_phys = hbar_q = (q-1)/q   ~ 0.09908171604   (dimensionless)

  mass-endomorphism/markov-trace-gibbs-free-energy.md
      Delta F = kT ln(Z1/Z2)  with  kT = E_0 = 4.185981363 MeV

NOT a unit conversion. Measured: E_0/m_e = 8.191761172 against 1/hbar_q =
10.09267946; m_e*hbar_q = 0.0506 MeV; m_e/hbar_q^2 = 52.05 MeV. No simple
relation lands on E_0.

Grepped: the information-theory chapter is 177 blocks and NEVER mentions E_0.
So the two thermodynamic frames do not refer to each other anywhere.

This is orthogonal to which entropy functional is right (that is settled -- S,
by extensivity). It asks whether the framework has ONE temperature or two
unrelated ones wearing the same name.


## 2026-10-10 — pointer

Tracked under related carrier M13 of epic `qou-d8c7` "Mass endomorphism" (issue litlfred/qou#7547). Parent and status unchanged; the epic body lists what is still open for this item and where it sits in the attack-vector catalogue.


## Progress Update (PR #8219)
- [x] Pure Lean 4 formalization wired into `QOU.lean` (`ThermodynamicTemperatureAndRepinBound.lean`, `SiteVsBondVolumeFactorTwo.lean`, `TwoDimensionalInterfaceCollapseAndOrdering.lean`, `WritheSignOppositionEndpointSplit.lean`; 0 `sorry`, 0 vacuity advisories across all 6 static audits)
- [x] 50-dps `mpmath` probe (`computations/probes/kt_repin_octahedron_interface_writhe_probe.py`) and stamped witness (`computations/probes/kt-repin-octahedron-interface-writhe-probe.witness.json`, 0 raw `float64` fields)
- [ ] Awaiting adversarial review and Merge Manager merge of PR #8219 (`ready: 0004396c02a14ba756cc43c66855073b0a08f82d`)

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8219, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.


## 2026-12-15 — round 3 slice 01 triage (thread "Probe lattice stiffness and anisotropy")
Status unchanged. Math or content, not a chore. Physics/research group: card "Run preregistered probes on three production-relevant research gaps now?" posted in the thread (rec. A: dn2m, edt7, 48is probes; others get one-line scopes).


## 2026-12-15 — one-line scope (owner card "A. Probe 3 production gaps", thread "Probe lattice stiffness and anisotropy")
Scope: GAP: two unreconciled kT assignments -- hbar_q in information-theory vs E_0 in the binding law. Status todo; last recorded section before today: "2026-11-20 — claim released (W4 batch-PR triage, owner instruction)". Research or derivation, with no chore part; it stays open until a thread claims it.

_2026-12-22T11:39:47Z_ — Claimed by claude/project-thread-y44opg (drain round 4, lane D2-10v9-part1; https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg).

## 2026-12-22 — drain round 4 re-check (lane D2-10v9-part1; https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg)
**Open, released.** No work on main since its last recorded section; what remains is a derivation, a content re-scope or a new probe, which needs the owner's pick (ask-before-changing). Kept open on the owner's lane card (2026-12-22, "Fix the three defects, keep rest").
Checked against qou `main` at `6395eb2455`.
