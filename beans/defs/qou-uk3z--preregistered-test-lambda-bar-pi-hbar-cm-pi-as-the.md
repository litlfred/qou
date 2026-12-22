---
# qou-uk3z
$schema: bean/1.0.0
title: 'Preregistered test: lambda-bar_pi = hbar c/m_pi as the EM charge-term length unit'
status: todo
type: task
created_at: 2026-12-03T13:01:58Z
updated_at: 2026-12-03T13:01:58Z
parent: qou-lcdm
---

CAL-3 length, so no new constant, but choosing it among candidate lengths is selection unless derived. Fix the formula in advance, compute n-p shift, report whatever it gives. Links: EM charge-term unit gap (docs/audits/2026-06-03-em-linking-invariant.md). Cook-Dallacasa sqrt2*lambda_pi = 1.9994 fm vs fitted 2.0 fm is numerology, not a result.
Report: /mnt/project-files/quantum-pressure/2026-12-03-gist-review.md

## 2026-12-22 preregistered out-of-sample run (Bohr thread, https://claude.ai/code/session_01Qmmkt4sgoMU66tAbhNUM3z)
Prereg commit b872dcd0887 before the run; result commit 41caad21dd0, branch claude/project-thread-fw5x6e, computations/probes/uk3z_mirror_out_of_sample/. 28 mirror pairs A=9..75 not in the original 8: mean split_AME/pred 1.040 (P1 pass), all in [0.786, 1.091] (P2 pass), slope vs A^(1/3) +0.096 (P3 fail, bar 0.05). lambda-bar_pi at coefficient 1 holds the magnitude to 10% for A>=17, but the A^(1/3) radius law is not flat. Same direction as qou-fcct. Stays open; needs a derived c(A), not a new coefficient.
