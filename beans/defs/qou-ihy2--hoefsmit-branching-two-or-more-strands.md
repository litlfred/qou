---
# qou-ihy2
$schema: bean/1.0.0
title: 'Formalise the Halverson–Ram branching rule for two or more strands (skew seminormal module + LR decomposition)'
status: todo
type: task
parent: qou-rtxm
priority: normal
tags:
    - result-completeness
    - lean-formalisation
created_at: 2026-12-22T18:20:00Z
updated_at: 2026-12-22T18:20:00Z
related: [qou-ihyq]
---

Split from qou-ihyq by owner card 2026-12-22 ("PR; one-strand case now"). Block: mass-endomorphism/hecke-branching-trace-decomposition. The one-strand case (m = 1) is proved (PR #17491). For m >= 2 the branched basis is still cited (Halverson–Ram Thm 2.4).

## Route
1. h1 for any m: group SYT λ by the shape μ of its first n entries (iterate the corner branching); H_n acts as ρ_μ ⊗ 1 on each block. Reachable from SeminormalBlockEquality by induction.
2. A skew seminormal module V_{λ/μ} for H_m (generators T_{n+1}..T_{n+m-1}, contents of the skew cells); h2 in the form 1 ⊗ ρ_{λ/μ}.
3. Its decomposition into ⊕_ν V_ν^{c^λ_{μν}} with LR multiplicities (needs the LR rule or a character argument).

## Done when
Lean instantiates h1, h2 for the Hoefsmit module at generic q for every m, with blocks (μ, ν, k), k ≤ c^λ_{μν}; the block's citation becomes a proof.
