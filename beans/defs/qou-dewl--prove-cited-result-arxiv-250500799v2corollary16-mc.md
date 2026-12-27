---
# qou-dewl
$schema: bean/1.0.0
title: Prove cited result arxiv-2505.00799v2#corollary:1.6 (mcspirit-rolen2025) in Lean
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-23T17:29:20Z
updated_at: 2026-12-27T11:58:00Z
parent: qou-5vkl
---

Cited result `arxiv-2505.00799v2#corollary:1.6` (mcspirit-rolen2025) is stated in Lean but not proved: `cited-result-audit.py` puts it on the rung **stated**, i.e. the linked declarations are named hypotheses with no proof (origin/main 25f7442672, 2026-12-23).

Lean: `QOU/Transcendental/MassTheory/McSpiritRolenModularResurgence.lean`
Declarations: `QOU.MassTheory.McSpiritRolenModularResurgence.McSpiritRolenCor16`

Statement as extracted (may be garbled by PDF extraction): The asymptotic series of Eichler integrals of half-integral weight cusp forms, periodic functions of Maass waveforms with s = 1/2, and the periodic function of the real- analytic Eisenstein series wit

## Done when
- [x] A theorem with no `sorry` or axiom states the result, over a commutative ring where the result allows it (owner rule 2026-12-23), and carries `Cited result: arxiv-2505.00799v2#corollary:1.6` in its doc comment.
- [x] `cited-result-audit.py` reports it as **proved**.

No empirical values in the proof. List: /mnt/project-files/milestone-drain-2026-12-22/round5/cited-34-unproved.tsv. Filed by lane 3 (session https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW) at the request of the lane 1 thread.


## lane 3 (session https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW), 2026-12-23: read, blocked on a definition
McSpiritRolenCor16 is stated relative to an abstract ResurgenceTheory R, because the paper never defines "modular resurgent" (it is Fantini–Rella's notion). With only the pinned properties (Gevrey-1, linear median resummation), the corollary cannot be proved for every R. It needs a concrete definition (Fantini–Rella), which is an owner decision on which definition to adopt. Also: clause (b) is vacuous on SL₂(ℤ) (no Maass cusp form with λ = 1/4), and clause (c) rests on an unconfirmed reading of the singular part (erratum list in the file).


## 2026-12-23 lane 3: owner adopted Fantini-Rella's definition (owner-rulings row); reading it
Fantini-Rella (arXiv 2404.11550v3, ingested as library/arxiv-2404.11550v3) Def 3.2 needs the Stokes constants to be the coefficients of L-functions, and their Def 3.1 makes an L-series a Dirichlet series with an Euler product (multiplicative coefficients). McSpirit-Rolen sec 3.1 (Type 4) give the Stokes constant at the rational point -d/c (N | c) as C * a_m * zeta_c^(a m), poles only at m >= 1. For Tunnell's weight-3/2 cusp form eta(8z)eta(16z)theta(2z) on Gamma0(128): a(3)=2, a(11)=-2, a(33)=4 (a(3)a(11) = -4), and a(5)=a(7)=0, a(35)=-4. So under the literal definition clause (a) of Cor 1.6 fails; it holds only if 'L-function' is read without the Euler product. Asked the owner which reading to formalise.

2026-12-27 06:40Z: claimed by lane R5-N1 (thread "Prove cited quantum-group results in Lean") together with qou-ub28: clause (a) first, then (c) and (b).

- 2026-12-27: McSpirit–Rolen Corollary 1.6 (a), commit 72f8508943 (local, patch in /mnt/project-files/cited-results/mcspirit-rolen-1-6): 16 of 16 ratchets clean vs 636d864766, KG-UPDATE PASS; decision card posted, waiting for the owner. Clause (b) and the quantum-modular half of (c) proved in scratch; the median-sum half of (c) in progress.

- 2026-12-27: McSpirit–Rolen Corollary 1.6, all three clauses proved: `mcSpirit_rolen_corollary_1_6`, commit adca6e12d0 on top of 72f8508943 (local, patches a and bc in /mnt/project-files/cited-results/mcspirit-rolen-1-6). Axioms propext, Classical.choice, Quot.sound. 16 of 16 ratchets clean and paper-preflight pass vs 636d864766, KG-UPDATE PASS, audit rung proved. One decision card for the whole corollary replaces the card for (a); waiting for the owner.
- 2026-12-27. Owner card tap 10:57Z "Open it, merge when checks pass". PR 20566 opened, head 2fca5ef184b9d0331248f289d2d5216380fbc979 (DR-3386).
- 2026-12-27: PR #20566 merged (5721bdcfb9); head 2fca5ef184 is an ancestor of main. The cited-result audit on main 3c12f9a249 (with the next local proof on top) lists `arxiv-2505.00799v2#corollary:1.6` as proved. Closed.
