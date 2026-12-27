---
# qou-3cgi
$schema: bean/1.0.0
title: 'GAP: C1↔SW geometric leg — finite content exhausted, residual is W1-W3 geometric-analysis program'
status: todo
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-01T01:10:50Z
updated_at: 2026-12-22T09:46:48Z
parent: qou-frzo
targets:
    - 'conj:qdifference-kernel-prolongation-symbol'
---


## Status (2026-08-01 survey)

The C1↔SW geometric leg (`conj:qdifference-kernel-prolongation-symbol`) has its
**finite/algebraic content exhausted** — both finite sub-claims the coordination
doc scoped are already PROVED sorry-free on main:

- **S1** (ramification monodromy = (−1)ⁿ character): `QOU/Brings/RamificationParityMonodromy.lean` (`classical_jet_not_door_v`, etc.).
- **"brick #7"** (Newton-polygon slope yes/no, C1 slope-½ vs GGM Stokes {−1,+1}): `QOU/Mass/ThetaSlopeArithmetic.lean` (`ggm_anisoclinic`, `pullback_cannot_reach_ggm`, `sinhcosh_reaches_ggm`).
- Supporting: `ColorSpectralCubicGeometry.lean` (discriminant = −branchSextic, palindromic), `ColorCubicPowerSums.lean` (power sums q-free), `sw-classical-jet-exactness.lean` (classical-jet residues = 0).

**Residual = irreducibly open geometry (W1–W3, per `docs/audits/2026-07-20-zgeometric-prolongation-symbol-scoping.md`):**
- W1: construct the q-difference prolongation `D_q` *from Σ* (no q-jet-bundle / q-D-module symbol calculus in Mathlib or corpus).

> 🛑 **Scope correction (2026-09-06, bean `qou-p6m1`).** The claim above bundles two objects. The **q-D-module symbol calculus is PRESENT** — `QOU.Machinery.QuantumTorusSymbol` (QDM-1/2, 19 decls, sorry-free, on `main` by 2026-07-24) and `QOU.Mathlib.RamifiedShiftCalculus` (the same calculus at the ramified pole `z = z_c + t²`, sorry-free, 2026-09-03, and it *imports* `RamificationParityMonodromy`, the file that declared it absent). Only the **q-jet bundle over `Σ`** is absent. **W1 (construct `D_q` from `Σ`) still stands** — this is a scoping split, not a downgrade.

- W2: extract its principal symbol at a ramified pole (Ramis–Sauloy–Zhang local classification — cited only for the obstruction).
- W3: anti-fit obligation — symbol must be computed from Σ without target-matching C1.

Verdict: multi-month geometric-analysis program; NOT closeable by a probe or short
Lean lemma. Not a finite sub-brick. Sibling `qCubicGradedSplit` (PR #4140, off-main)
is the same class of open geometry.

## Progress (PR #8191)
- [x] Formalized in `folio/quantum-observable-universe/lean/QOU/MassTheory/ResurgenceCasoratianAndBarSymmetrization.lean` (`0` `sorry`, `0` `axiom`, `0 CRITICAL, 0 advisory` across all 7 static vacuity/borrowed-name audits) and wired into `QOU.lean`.
- [x] Verified exact rational witness in `computations/probes/resurgence-casoratian-and-bar-symmetrization.witness.json` (`scriptHash: 2c8e09c0d6af`, `scriptCommitSha: e9de8818430aa7aa5b7c9bf66d2b0bab443b968f`, `allPassed: true`, `0` raw `float64` fields).
- [ ] Awaiting Merge Manager merge of PR #8191 (`8351218487c53d0f60e66b9d4c335ccaab315d98`).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-15 — reconciled (resurgence lane, swarm qou-sfms)

Checked against origin/main 129211883: not completed, not superseded; stays todo.
The progress notes citing PR #8191 refer to batch PRs closed unmerged; their Lean files and witnesses are not on main.
Convention-D re-check (qou-3qla, docs/audits/2026-12-15-resurgence-arc-convention-d-recheck.md, PR #14606): this bean's object is not the Q_beta c_k ladder, so its scope is unchanged.
Grouped under theme R1 (C1 q-difference operator); cards in /mnt/project-files/milestone-drain-2026-12-15/conjectures-cards/resurgence-lane/.

## 2026-12-22 — parked (owner card R1, option A)
Research-scale (local q-difference classification at the ramified pole) with no consumer waiting. Restart: when a result needs the C1-to-spectral-curve bridge, or when the x = q^-2 probe (qou-qbe9x) shows the third site changes the slope inventory.
