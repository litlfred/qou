---
# qou-ca4f
$schema: bean/1.0.0
title: Compute Accelerator 4 — Exact h_A^m / (q-1)^{N+1} Folded-Walk Integer DP Engine & Certified [l_N, u_N] Rational Interval Pruner (QOU/PreTranscription/FoldedWalkJetCutoff.lean + computations/hecke/folded_walk_jet_engine.py, benchmarked against _exact_trace_engine.py & _habiro_coefficient_extract.py, citing ram2006, schwer2006, kapovich-leeb-millson2008)
status: completed
type: task
priority: high
created_at: 2026-12-08T22:56:14Z
updated_at: 2026-12-09T00:22:19Z
parent: qou-spz0
---

Owner-approved Compute Accelerator 4 under `qou-spz0`: formalize `QOU/PreTranscription/FoldedWalkJetCutoff.lean` and implement the exact $h_A^m / (q-1)^{N+1}$ Folded-Walk Integer DP Engine & certified $[l_N, u_N]$ rational interval pruner in `computations/hecke/folded_walk_jet_engine.py`, benchmarked against `computations/_exact_trace_engine.py` and `computations/_habiro_coefficient_extract.py`, citing `ram2006`, `schwer2006`, and `kapovich-leeb-millson2008`.

Scrubbed mathematical & algorithmic guardrails (2026-12-08):
- (a) **Asymmetric fold creation on $(w \in S_n, m \le N)$:** $\sigma_i$ folds $+h_A$ *only* on descents; $\sigma_i^{-1}$ folds $-h_A$ *only* on ascents; implement via sparse `(perm_u64, m)` hash DP;
- (b) **Sound ordered-ring Cauchy remainder:** $q_0^L \sum_{m > N} \binom{L_{\mathrm{fold}}}{m} (1 - q_0^{-2})^m$ using $|\mathrm{tr}_M(T_u)| \le q_0^{\min(L - m, \binom{n}{2})}$ (**explicitly forbid** the false bound $C_{\mathrm{tr}} = 1$, which fails at $n \ge 10$);
- (c) **Dynamic $\mathbb{Z}[h_A]$ square-root-free meet-in-the-middle:** enable for $n \le 7$ and sparse half-word supports.

- 2026-12-09T00:22Z (merge-steward): Completed (Stage-T2 QOU/PreTranscription/FoldedWalkJetCutoff.lean + computations/hecke/folded_walk_jet_engine.py + braids-and-knots One-Voice blocks & Complements + CrossRef references ram2006/schwer2006/kapovich-leeb-millson2008: 1,808x / 1,085x / 599x speedup on 12-strand A=4 braid at N=2,3,4 folds; 99.05% CandidateKite pruning in 119 ms; < 1e-84 85-dps trace agreement; Section 8.2/8.4 folded_walk_damping_ratio & folded_walk_term_refactor + S_12/S_18 refutation of C_tr=1; 12/12 strangler ratchets clean) and landed on origin/main via PR #13271 (30dc620a90a424c64cffb1ab693e6e525fda75b5 -> 0e515ce3aee7b05c6db0607f680d5d8a113e53ee).
