---
# qou-4r7y
$schema: bean/1.0.0
title: 'q-CLT: truncated cumulant sums converge to the log-mgf of exp(−βS_n)'
status: completed
type: task
priority: low
created_at: 2026-11-29T23:15:00Z
updated_at: 2026-12-14T23:46:29Z
parent: qou-dk7p
---

#10474 proves truncated cumulant sums are affine (kap_affine_sharp); the passage to the full log of the transfer-matrix sum is open.

Source: thread "Map the open problems behind the accuracy gap" (2026-11-29), map https://claude.ai/artifact/KZbKapybNbD2uVwDsFjwgx, notes /mnt/project-files/accuracy-gap-problems-2026-11-29/.

## Done when
Convergence proved or a counterexample given.


## 2026-12-03 — parent repaired (stability hygiene, session_0151ZZJy1AVkFZ7kVUxgipSw)

Parent `qou-qc3e` -> `qou-dk7p`. The old parent `qou-qc3e` is a task; walking up (`qou-e1uf`, task) reaches the epic `qou-dk7p`. Same rule as the owner-approved 2026-11-22 cleanup in `qou-w3yy` (nearest legal ancestor; orphans to a topical epic). No content change.

## 2026-12-03 — convergence proved (PR #10949, issue #10948, branch claude/dk7p-qclt-conventions-2026-12-03, commit ca8e02a79)
Lean, sorry-free (axioms: propext, Classical.choice, Quot.sound), under QOU/Transcendental/Observations/:
- QCltCumulantSeries.hasSum_cc_cgf: real |t| < 1/(2eDA) ⇒ Σ κ_r t^r/r! = cgf t. This reads the existing QCltEsseenCharFun.complexMGF_eq_exp_ser on the real axis. It is not new analysis.
- QCltFreeEnergyDensity.hasSum_kap_cgf_lawS: under hann/hpos at level n, for |t| < ρ = 1/(24eA), A = AB δ ε: Σ_r kap(mom T n) r t^r/r! = log ∫ e^{tx} d lawS_n. The radius is uniform in n.
- tendsto_density_series (no law needed): (1/n) Σ_r κ_r(S_n) t^r/r! → Σ_r c_r t^r/r!, with c_r the kap_affine slope. Proof: Tannery, with the tree-graph bound as the dominator.
- tendsto_cgf_div_lawS: with hann/hpos at every level, (1/n) log τ_n(e^{tS_n}) → the slope series. This is the free-energy density at t = −β.
Done-when is met on the disc |t| < 1/(24eA). Still open, NOT closed here: |t| ≥ ρ (the radius is not shown to be sharp); a closed form for the slope series (C1/(D) of qou-qc3e); wiring hann/hpos from QCltMarkovJonesFaithful (δ ≥ 2) into the density theorem. Status left for the owner to set after PR review.

## 2026-12-14 — reconciled (milestone drain batch E, thread "Work the strangler and mass-formula beans", session https://claude.ai/code/session_01Qmmkt5DCoqzswwWafzPcYV)
Done when (convergence proved) is met on the uniform disc |t| < 1/(24eA): PR #10949 merged 2026-12-03 (hasSum_kap_cgf_lawS, tendsto_cgf_div_lawS, sorry-free). The owner merged it, which settles the status the 2026-12-03 note left open. The residues (sharpness of the radius, a closed form for the slope series, wiring hann/hpos from QCltMarkovJonesFaithful) are qou-qc3e's C1/D items, not this bean.
