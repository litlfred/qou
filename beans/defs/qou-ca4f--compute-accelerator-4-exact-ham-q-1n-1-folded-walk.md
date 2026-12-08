---
$schema: bean/1.0.0
id: qou-ca4f
title: "Compute Accelerator 4 \u2014 Exact h_A^m / (q-1)^{N+1} Folded-Walk Integer DP Engine & Certified [l_N, u_N] Rational Interval Pruner (QOU/PreTranscription/FoldedWalkJetCutoff.lean + computations/hecke/folded_walk_jet_engine.py, benchmarked against _exact_trace_engine.py & _habiro_coefficient_extract.py, citing ram2006, schwer2006, kapovich-leeb-millson2008)"
status: todo
type: task
priority: high
parent: qou-spz0
created_at: 2026-12-08T22:56:14Z
updated_at: 2026-12-08T23:08:55Z
---

Owner-approved Compute Accelerator 4 under `qou-spz0`: formalize `QOU/PreTranscription/FoldedWalkJetCutoff.lean` and implement the exact $h_A^m / (q-1)^{N+1}$ Folded-Walk Integer DP Engine & certified $[l_N, u_N]$ rational interval pruner in `computations/hecke/folded_walk_jet_engine.py`, benchmarked against `computations/_exact_trace_engine.py` and `computations/_habiro_coefficient_extract.py`, citing `ram2006`, `schwer2006`, and `kapovich-leeb-millson2008`.

Scrubbed mathematical & algorithmic guardrails (2026-12-08):
- (a) **Asymmetric fold creation on $(w \in S_n, m \le N)$:** $\sigma_i$ folds $+h_A$ *only* on descents; $\sigma_i^{-1}$ folds $-h_A$ *only* on ascents; implement via sparse `(perm_u64, m)` hash DP;
- (b) **Sound ordered-ring Cauchy remainder:** $q_0^L \sum_{m > N} \binom{L_{\mathrm{fold}}}{m} (1 - q_0^{-2})^m$ using $|\mathrm{tr}_M(T_u)| \le q_0^{\min(L - m, \binom{n}{2})}$ (**explicitly forbid** the false bound $C_{\mathrm{tr}} = 1$, which fails at $n \ge 10$);
- (c) **Dynamic $\mathbb{Z}[h_A]$ square-root-free meet-in-the-middle:** enable for $n \le 7$ and sparse half-word supports.
