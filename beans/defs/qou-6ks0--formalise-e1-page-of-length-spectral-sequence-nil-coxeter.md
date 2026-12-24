---
# qou-6ks0
$schema: bean/1.0.0
title: Formalise E_1 of the length spectral sequence as Hochschild cohomology of the nil-Coxeter algebra (rem:gb-spectral-sequence-first-page)
status: completed
type: task
priority: low
tags:
    - result-completeness
    - lean-formalisation
    - spectral-sequence
    - nil-coxeter
created_at: 2026-12-11T21:00:00Z
updated_at: 2026-12-20T20:39:39Z
parent: qou-rtxm
---

Owner card 2026-12-11 "Formalise part 1, cite Weibel" for prop:gb-spectral-sequence. The former part (2) of that proposition (E_1^{p,k} is the weight-p part of HH^k(gr_L H_n, gr_L H_n), gr_L H_n the nil-Coxeter algebra) is neither formalised nor proved by the Weibel citation (Weibel gives E_1 = H(gr C); identifying gr C with the Hochschild complex of the nil-Coxeter algebra is Hecke-specific). Under the owner standing rule of 2026-12-11 (rule 3, unproved trailing claim -> remark) it moved to rem:gb-spectral-sequence-first-page with its argument. No proved block depends on it.

## Done when

A Lean theorem: for an algebra with a basis split filtration whose top-weight multiplication is a graded algebra B, gr^p of the Hochschild cochain complex is the weight-p Hochschild cochain complex of B, with d_0 its coboundary; instantiated for H_n(R, q) and the nil-Coxeter algebra; then the remark is promoted back into the proposition.



2026-12-20: claimed (drum/spectral lane, session_01Qmmkt5LeXbk4ouGh7HoCAR). Working the generic Lean theorem on branch claude/qou-6ks0-hochschild-gr.



2026-12-20: branch claude/qou-6ks0-hochschild-gr (5209925051c): QOU/BraidsAndKnots/GBSpectralSequenceFirstPage.lean proves proj_coordDiff (d_0 = d_B on weight p, any comm ring, finite basis with length-filtered structure constants) and the H_3/NC_3 instance. Remaining: H_n basis multiplication in Lean for general n; E_1 = H(E_0) stays cited (Weibel). Owner card pending on opening the PR.



2026-12-20: PR #16244 head cd4d7e650a0: general Coxeter step proved (IsHeckeTable.isLengthFiltered, topPart_eq_nilCoxeter, proj_coordDiff; coxeter_hecke_first_page). Remaining: Hecke structure constants for S_n (n>=4) and S_n as CoxeterLengthData / Mathlib CoxeterSystem; then promote the remark.



2026-12-20: #16244 merged (first page, H_3). Follow-up PR #16310: every H_{n+1} (permLengthData, permHeckeC, perm_hecke_first_page_all; Hecke constants exist and are unique). E_1 = H(E_0) stays cited. Owner card posted on promoting the remark.



2026-12-20: E1 = H(E0) (#16359), d^2 = 0 and unconditional E1 = HH(NC) for every H_n (#16394), promotion into prop:gb-spectral-sequence part (2) (#16480). Close when #16480 merges.

Done 2026-12-20: PR 16480 merged. prop:gb-spectral-sequence part (2) now states the first page for every H_n, fully formalised (E1 = H(E0) per Weibel 5.4, d squared = 0, unconditional; PRs 16310, 16359, 16394, 16480).
