---
# qou-sbn9
$schema: bean/1.0.0
title: Formalize H_4(q) Wedderburn Weights, Killed 3- and 4-Row GPMT Modified Quantum Dimensions d_D(S^{(2,1,1)}) & d_D(S^{(1^4)}), and Per-Partition A=4 Cumulant Weighting
status: completed
type: task
priority: high
created_at: 2026-11-18T22:15:53Z
updated_at: 2026-11-24T09:20:37Z
parent: qou-rgj8
---

Formalize QOU/MassTheory/H4GPMTModifiedDimensionCumulants.lean (0 sorry, 0 axiom): (1) The 5 Ocneanu/Wedderburn weights w_{(4)}, w_{(3,1)}, w_{(2,2)}, w_{(2,1,1)}, w_{(1^4)} on H_4(q) as functions of (q,z), proving their normalization sum w_{(4)} + 3 w_{(3,1)} + 2 w_{(2,2)} + 3 w_{(2,1,1)} + w_{(1^4)} = 1; (2) Convention-D specialization at z_D = q^3/(q^2+1), proving that both >=3-row weights vanish identically (w_{(2,1,1)}(z_D) = 0, w_{(1^4)}(z_D) = 0) while the <=2-row weights survive and sum with multiplicities to 1; (3) First-order GPMT modified quantum dimensions d_D(S^{(2,1,1)}) = dw_{(2,1,1)}/dz|_{z_D} and d_D(S^{(1^4)}) = dw_{(1^4)}/dz|_{z_D} (and second-order residue where applicable), proving their signs and evaluating the per-partition GPMT-weighted A=4 cumulant mu_4^{GPMT,H_4} and ratio |mu_4 / mu_3|.

Final |mu4/mu3| ratio (H4GPMTCumulantRatio.lean + 80-dps probe) staged in PR #9241 (b11dd7654d5).

Closed via post-merge reconciliation: landed on origin/main in PR #9241 (a053f8c64bb).
