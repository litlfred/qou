---
# qou-ep6t
$schema: bean/1.0.0
title: Six-decay skein rows compare ⁶⁰Co and ¹³⁷Cs to excited-state endpoints, not ground-state Q
status: todo
type: bug
priority: normal
tags:
    - compute-accuracy
    - needs-owner
created_at: 2026-12-11T20:08:00Z
updated_at: 2026-12-15T11:57:52Z
parent: qou-10v9
---

Found 2026-12-11 (thread "Fix old skein readout in β-decay scripts").

computations/spectral_decomposition_qvalue_d.py (NUCLEI) and the ACCURACY rows it feeds
(qbeta_60Co_MeV, qbeta_137Cs_MeV) score Q_bare against the β endpoint to an excited daughter
state: ⁶⁰Co 0.31817 MeV (to ⁶⁰Ni 2.506 MeV level), ¹³⁷Cs 0.51400 MeV (to ¹³⁷Ba 0.662 MeV level).
A mass-difference model with no excited states predicts the ground-state Q: AME2020
⁶⁰Co 2.8228 MeV, ¹³⁷Cs 1.1756 MeV (the production binding arm uses these; see
computations/nuclear/lipkin-nogami-shared-core-qbeta-qalpha.witness.json,
benchmarks_6_beta_ground_to_ground, branch claude/qbeta-six-benchmarks-production-2026-12-11).
The other four benchmarks (³H, ¹⁴C, ⁹⁰Sr, ²¹⁰Bi) are ground-to-ground already.

To do: decide (owner card) whether the skein rows are meant as g.s. Q or as endpoint Q; if g.s.,
switch the two targets to the AME2020 single source and re-score. No fitting either way.
Related: qou-sq2r.

## 2026-12-15 — reconciled (milestone drain round 2, qou-sfms, batch decay-mass-errors)
Checked against origin/main: not completed and not superseded. Where this bean's last progress came from a batch PR closed unmerged (2026-11-20 triage, #8531, or the 2026-11-29 reset), its Lean files and probes are not on main (checked by path). Stays todo. Grouped under drain theme T3-binding-decay-residuals (theme cards in /mnt/project-files/milestone-drain-2026-12-15/batch-decay-mass-errors-cards/).


## 2026-12-15 — round 3 slice 01 triage (thread "Probe lattice stiffness and anisotropy")
Status unchanged. Math or content, not a chore. Precision/witness-hygiene group: card "Drain the mechanical precision beans now as non-math PRs?" posted in the thread (rec. A; ep6t, fiiz, cd2y stay owner-gated).
