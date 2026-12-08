---
# qou-8yo1
$schema: bean/1.0.0
title: 'Level combination: derive premise A3 (P_k read as ''the walk is still symmetric at level k'')'
status: completed
type: task
parent: qou-mfx2
created_at: 2026-11-30T23:45:07Z
updated_at: 2026-11-30T23:45:07Z
---

Owner card answer on F10k (2026-11-30): 'Keep, record defect, fix (Recommended)'. Evidence: F10k PR #10550 (claude/mtower-f10k-levels-vacuum-2026-11-30 @ ab97c963e; f10k_probe.out.txt, f10k_levels_vacuum.lean). Acknowledged in def:mass-tower-colour-fidelity (PR #10538). Tail-sum identity (Lean tail_sum_finite, finite): Σ_k τ(P_k) g_k = E[Σ_{k≤N} g_k], N the initial symmetric run of the Markov-trace walk. Derived given A1 (per-level additivity, ruled), A2 (trace = path measure) and A3 (a reading of P_k, not a theorem). Also: formalise the infinite limit (τ(P_K) → 0, bounded g). Related: qou-2y6k.

2026-12-01 CLOSED: A3 is a theorem (run_law, run_exit, expected_run_cost) plus the already-ruled one-row colour-tower choice, so no new premise; the infinite limit is closed (tail_sum_limit). PR #10557, merged 169129f2e. Paper wording updated in def:mass-tower-colour-fidelity (PR #10562).
