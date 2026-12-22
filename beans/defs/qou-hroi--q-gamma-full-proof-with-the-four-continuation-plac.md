---
# qou-hroi
$schema: bean/1.0.0
title: 'q-Gamma: full proof with the four continuation places strangled (T1/T2/T3)'
status: completed
type: task
tags:
    - github-issue
    - filed-2026-12-22
created_at: 2026-12-22T11:22:17Z
updated_at: 2026-12-22T23:50:00Z
parent: qou-rtxm
---

Mirrors GitHub issue https://github.com/litlfred/qou/issues/11976 (#11976). Filed 2026-12-22 when the owner chose "File all of them" for open research with no bean. Read the issue for its current state before working; if it is already done, close both with quoted evidence.

## Claimed 2026-12-22 (Bragg/FCC thread)

State per docs/audits/2026-12-05-q-gamma-one-statement-and-what-does-not-fold.md: place 1 done (PR #11992), place 4a folds, 4b is a no-go. Open: place 3 (Jackson sum = product, q-binomial tower in z) and T1 (q-Wielandt, q→1⁻). Working place 3 first.

## 2026-12-22: PR #17257 merged QOU/Core/QRothe.lean (Rothe finite q-binomial theorem, division-free). Open: the limit n→∞ (Euler series, T3) and T1 (q-Wielandt, q→1⁻). Released.


## Claimed 2026-12-22T18:16Z (backlog lane 3 thread): the limit n→∞ (Euler series), then T1

## 2026-12-22 (lane 3): all remaining places proved in Lean, waiting for the owner card on a PR
Euler series and Jackson sum (`MathlibExt.QEulerSeries`), q-Wielandt (`MathlibExt.QGamma.q_wielandt`), q→1⁻ for real x > 0 (`MathlibExt.QGammaClassicalLimit.tendsto_qGammaReal`), and the analytic Jacobi triple product. Local branch, patch at /mnt/project-files/backlog-lanes-2026-12-22-lane3/q-gamma-jtp.patch. Not done: the q→1⁻ limit for complex argument.

- 2026-12-22 (lane 3): in PR #17615 (q-Wielandt, the limit q to 1, Jackson sum, Jacobi triple product), approved by the owner, DR-2031. Close with #11976 after the merge.

## Done 2026-12-22

PR https://github.com/litlfred/qou/pull/17615 merged (head 07584270ca is in main at a50fc9dc1a); issue #11976 closed.
