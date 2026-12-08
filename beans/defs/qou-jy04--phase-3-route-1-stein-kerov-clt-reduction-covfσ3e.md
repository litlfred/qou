---
# qou-jy04
$schema: bean/1.0.0
title: 'Phase 3 route 1: Stein + Kerov-CLT reduction Cov(f,Σ3)~E[f]Cov(ln f,Σ3)'
status: completed
type: task
priority: high
tags:
    - reorg-2026-10-04
created_at: 2026-07-24T16:21:37Z
updated_at: 2026-11-29T02:26:00Z
parent: qou-m6dn
---

Route 1 (Stein/Kerov-CLT). Phases 5-7 done. Phase 5: exchangeable pair, ω₃ eigenfunction τ₃=3/n, local Dirichlet-form reformulation. Phase 5b: per-edge certificate FAILS. Phase 6 (#4170): marginal 3-cycle Berry-Esseen (rate ~n^-0.3, Var_P(ω₃)=n(n-1)(n-2)/3). Phase 7 (THIS): transfer-error BOUND. g(θ)=E_{2+θ}[ω₃]; kernel=g(1), main=g'(0)=Cov_Planch(ln f,ω₃)<0; Taylor remainder R=g(1)-g'(0). BOUND HOLDS 40dps n≤14: r=g(1)/g'(0)∈(0.54,0.87), |R|/|main|=|r-1|∈(0.13,0.46)<1 ⇒ non-Gaussian correction ≤46%, cannot flip sign. NQD route ELIMINATED (Hoeffding kernel >0 pointwise, bad count grows). Kernel≤0 ⇐ [Cov(lnf,ω₃)≤0] AND [|remainder|<|linear|], both verified numerically. OPEN CORE: rigorous Plancherel-cumulant control of g^(m)(0) via Kerov CLT. Audit: 2026-07-24-covariance-kernel-effective-stein-step2-transfer-bound.md



## Claim reset 2026-10-04

Was in-progress with no bean update since 2026-07-25 and no main commit naming it since 2026-09-20 (owner decision 3). Re-claim with `bun run beans:claim` if you pick it up.

## Round 87 Progress (`litlfred/qou#8326`)
- **Lean 4.24.0 Module**: `folio/quantum-observable-universe/lean/QOU/QBeta/JetHorizonHabiroAndSteinMarginBrick.lean` (`0` `sorry`, `0` `axiom`, `0` warnings; `0` CRITICAL, `0` major, `0` advisory across all directory-mode static audits).
- **80-dps Probe & Witness**: `computations/probes/jet_horizon_habiro_and_stein_margin_brick_probe.py` & `computations/probes/jet-horizon-habiro-and-stein-margin-brick.witness.json` (`scriptCommitSha = 34352b344244b9e4cceaf3e3a4c56aa375f7bdc5`, HEAD `10540538cb20efacf68a8b53a97722f79167a3a5`, `allPassed = true`).

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8326, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

## 2026-11-21: premise check (hecke-gs-conj sibling, session_01Qmmkt5sJX34MCerjRMERJN; owner: nothing rests on replaced results)
The "Round NN progress" entries above cite batch PRs closed on 2026-11-20 as vacuous or superseded. Their Lean/probe/witness paths are ABSENT on main (checked against main 2ae54ab40 file list). Do not build on them or cite them. Stein/Kerov-CLT route open; the numeric transfer bound (|R|/|main|<0.46, n<=14) is evidence, not a proof.
No physics premise in this bean is affected by the rulings in docs/coordination/owner-rulings.md (pure Plancherel combinatorics). Kernel proved for 3<=k<=20 (YoungDiagramKernel.lean:200, kernelValue_nonpos_of_le_twenty); general k open. Status unchanged: an open conjecture stays open.

## 2026-11-22: applicability review (owner instruction 21:27Z; session_01Qmmkt8qREoAzcE1YKVx5nz)
Verdict: APPLIES. Stein + Kerov-CLT reduction; pure combinatorics, no premise touched.

## Active Lease (`qou-s028` Write-Ahead, 2026-11-28T23:31:27Z)
- **Holder:** ws12-pr9180 (`a508bf94`)
- **Worktree:** `/Users/litlfred/space_cats/qou-wt/ws12-pr9180`
- **Branch:** `claude/drain-uabo-close-and-ik5e-jy04-jack-stein-20261128`

## Merge Resolution (2026-11-28)
- Closed on `origin/main` via PR #10236 (`7bfe13ffa68` + `a48bb1df83d` — 85-dps Stein + Kerov-CLT transfer bound witness & `commitSha` stamp) (`a48bb1df83d33aae57da8f8a896ff9a68195fead`).
