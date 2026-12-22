---
# qou-tnz1
$schema: bean/1.0.0
title: 'Bridges sub-KG: one naming bridge per Mathlib function (exp, log, π, Γ, ζ, Li_s, θ, Φ_b)'
status: completed
type: task
priority: high
tags:
    - transcendental
    - strangler
created_at: 2026-12-04T20:40:00Z
updated_at: 2026-12-22T16:29:32Z
parent: qou-tnz0
---

Bridges/<Function>.lean: Mathlib function = value of an AdelicStep over ℚ (T2 rate proved over ℚ), via CutRealisation.tendsto_realise and Mathlib's series. One file per function. Imported only by bridges or the root (bridge-leak gate). Start with exp (Taylor tail over ℚ), then log, π (Machin or Leibniz with rate), Γ at rationals (Gauss product, T2 over real algebraics), ζ(n), Li_s, θ, Φ_b.

Rules: qou-lean-rules §7e. Gate: transcendental-per-theorem. Don't edit other threads' open PRs.



2026-12-19 14:45Z claimed by thread cmsg_011bkBLBMGfXd4kzKFRJBWKuACoWkvVhwjtxufipppXQnY (session_0151ZZJwa4s6zB6mhyDNYTBd). Measured on main 7de7dc9c45: bridges for exp, log, π, Γ, ζ, Li₂, θ already exist under QOU/Transcendental/Bridges/ (26 files). The only one missing is Φ_b. Scope of this claim: a Bridges/Periods/QuantumDilog.lean bridge naming the corpus Φ_q(z)=∏(1−q^{-k}z)^{-1} (PhiQConvergence) as the value of a located cut of partial products over ℚ, for rational q>1, |z|<q, with a geometric rate. Real-b Φ_b (integral form) stays out of scope.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 claimed (thread "Clear stalled milestone items, part 2", https://claude.ai/code/session_01Qmmkt8g4fxNdSNvS5gDFek)
The quantum-dilogarithm bridge is on main (Bridges/Periods/QuantumDilog). Re-checking the Lean before closing.

## 2026-12-22 completed (session_01Qmmkt8g4fxNdSNvS5gDFek)
Re-checked on main: `HasSumNegLogQPochhammer` and its cone compile; `hasSum_neg_log_qPochhammer` prints only propext, Classical.choice, Quot.sound. The named bridges (exp, log, π, Γ, ζ, Li_s, θ, Φ_b) are under QOU/Transcendental/Bridges. Real-b Φ_b stays out of scope, as noted above.
