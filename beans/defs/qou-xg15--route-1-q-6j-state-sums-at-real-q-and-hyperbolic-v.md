---
# qou-xg15
$schema: bean/1.0.0
title: 'Route 1: q-6j state sums at real q and hyperbolic volume (generalise Turaev-Virelizier)'
status: in-progress
type: task
priority: normal
created_at: 2026-11-25T16:27:59Z
updated_at: 2027-01-01T14:10:00Z
parent: qou-geoc
targets:
    - 'rem:tv-rt-string-net-root-of-unity-only'
---

Statement: at real q > 1 the asymptotics of q-6j symbols relate to hyperbolic tetrahedron volumes (Taylor-Woodward; Costantino, 6j symbols, hyperbolic structures and the volume conjecture). Test whether a q-6j state sum at q0 DERIVES a volume the corpus assigns (e.g. Vol(4_1) = 2 Cl2(pi/3)). Do not match. Source: turaev-virelizier2010 appendix on 6j-symbols, pp. 69-70 (pre-fusion layer); Costantino and Taylor-Woodward NOT yet ingested. Derived vs cited: the pre-fusion pentagon identity is cited; any volume link must be derived. Scope: TV itself needs fusion (rem:tv-rt-string-net-root-of-unity-only). Corpus-grep the volume-conjecture material first (library 0803219 etc.).
Process (owner 2026-11-25): (1) Lean the PAPER's statement faithfully, in its own setting, with its proof as the template; (2) round-trip check of statement and result (hypotheses, quantifiers, arity): equivalent / stronger / weaker / different; (3) the GENERAL real-q0 / QOU statement as a separate declaration, proving general -> paper where possible; (4) stages: conjectured -> attempted (keep the log) -> proved / refuted (a)/(b), with carriers and no sorry-laundering; (5) provenance in the .md and in -- Ref: keys. Done when: a sorry-free Lean declaration or an honest §3b conjecture carrier, plus a content block (.ts/.md/.lean, with .jsonld regenerated) that validates. Library PDFs go to qou-private.

2026-11-25 handover: created, not started. Stage: conjectured. Literature to ingest first is named in the body (PDFs go to qou-private).

2026-12-31 22:35Z: CLAIMED by the 6j / q-Askey lane, https://claude.ai/code/session_01EucfRpt9tZKHoAX6iuAxzo (swarm item qou-sw31). First step: corpus grep and literature check (Taylor-Woodward is now ingested as arxiv-math-0305113v3; Costantino to check), before any Lean.

## 2026-12-31 22:50Z: corpus grep (six paths; corpus_search MCP not available, greps only). The body above is stale.

Corrections to the body:
- Both papers ARE in the bibliography (taylor-woodward2005, costantino2007) and in library/ as a light ingest (library/arxiv-math-0305113v3, library/arxiv-math-0611399v4; candidates and outline, no sections; PDFs in qou-private).
- The pentagon is no longer only cited: prop:quantum-six-j-identities (MathlibExt.QuantumSixJ.quantum_sixJ_identities), and the target remark already uses it.
- Process steps (1) and (2) are closed for both papers, beyond what was asked:
  - Taylor-Woodward Thm 9.0.6 (hyperbolic tetrahedra), corrected statement, PROVED: QOU/Transcendental/TaylorWoodward/HyperbolicAsymptotics.lean, hyperbolic_asymptotics. Bean qou-q0qn completed.
  - Costantino Thm 1.2, PROVED: QOU/Transcendental/HyperbolicVolume/TruncatedTetrahedron/Theorem.lean, sixJVolume. Bean qou-4q59 completed.
  - No sorry in either tree.

Still open:
- No content block (.ts) points at either theorem. The target remark (folio/meqou-geometry-and-mass/fluid-dynamics/tv-rt-string-net-root-of-unity-only) says nothing about volumes or 6j asymptotics.
- Step (3), the general statement: a STATE SUM (not one 6j symbol) at fixed real q0 deriving a volume the corpus assigns. Nothing claims, proves or refutes it. Regime caveat: Taylor-Woodward is a large-label limit with q = exp(pi/level) -> 1, and Costantino is at a root of unity, so neither is the "at fixed q0" statement. The remark itself says the infinite-label state sum's convergence is not established.
- Nearest prior probe: computations/probes/tv_log_bridge (bean qou-k0za): log|TV| at spin-1 labels does not derive the cell weights. Vol(4_1) is proved in the corpus as a double Jackson sum (cone-sum-figure-eight-volume), not as a 6j state sum.

Next step needs an owner decision (content change); question sent to the coordinator 2026-12-31. No Lean and no probe started.

## 2027-01-01 03:30Z: owner ruling B carried out

Owner cards (relayed, ledger row in docs/coordination/owner-rulings.md, 2026-12-31): "B Show, and test q0"; then "A Approve, standard sum (Recommended)".

1. The page: PR https://github.com/litlfred/qou/pull/22317, READY at 8e004536ea050316c3c12f3e67be411bdbba4b77. Two remarks, rem:six-j-hyperbolic-asymptotics-real-q (Taylor-Woodward 9.0.6 corrected) and rem:six-j-volume-root-of-unity (Costantino 1.2), each with its regime, linked from rem:tv-rt-string-net-root-of-unity-only. Text approved by the owner as sent.
2. The test: PR https://github.com/litlfred/qou/pull/22374 (draft until the strangler diff is back), head 575c092a99e063aaaf518f864190067c2ac2cdf4, branch claude/xg15-tv-figure-eight-convergence. Register computations/probes/sixj/tv_figure_eight_register.md.
   - RESULT: the Turaev-Viro-type state sum on the two-tetrahedron figure-eight complement DIVERGES at q0. Summand T(a,b) = [a+1][b+1]{a a b; a b b}^2 >= 0 (a, b even by admissibility); its leading exponent is -4(n-m)^2 for a = 2m, b = 2n, zero on the diagonal; lim T(2m,2m) = L(q) = ((p;p)_inf K(p))^2, p = q^-2, K(p) = sum_j (-1)^j p^{j(3j+1)/2}/(p;p)_j^3. At q0 = 1.10997858...: K = -116.2100844830..., certified tail <= 1.2e-53, L = 0.0588942281...; T from the definition agrees to 35 digits at m = 400.
   - DISCLOSED: the first registered check C1 (|T/L - 1| < p^{m/2}, m = 10..30) FAILED at q = 3/2 for m = 10 (0.0207 against 0.0173). Amendment 1 registered before any per-m value was seen; its check C1' passes (errors fall at rate p^m). The verdict rests on the amended check.
   - Not formalised in Lean. No volume computed or compared. K has a zero between q = 3/2 and q = 2; at a zero the argument says nothing.
   - Run needs mpmath and python-flint (qou_substrate.constants.q_at needs both).

Open after this: whether the paper should state the divergence (a result block would need a proof of the limit, at least narrative, ideally Lean), and whether any regularised or differently weighted sum is wanted. Both are owner decisions; nothing started.

## 2027-01-01 05:10Z

- PR 22317 (the page): main merged in, ledger conflict resolved keeping both sides; head 4f49cbceeb8d44458cdcf19ea3d24e2240a930fa; KG PASS, paper-preflight pass. Waiting to land.
- PR 22374 (the probe): READY at 815863fcffa14462b13a85445ec15e1a2f8a7c05. Rewritten in exact rational intervals (amendment 2; the nonexact-compute ratchet counts a set mpmath precision as non-exact). Same verdict and values; the failed first check C1 is still on record. Added: certified sign table of K, eight sign changes on p = k/64 (zeros near q = 1.53, 1.20, 1.13, 1.094, 1.075, 1.056, 1.028, 1.02); q0 lies strictly between the ones near 1.13 and 1.094.
- PR https://github.com/litlfred/qou/pull/22400 (DRAFT, as the coordinator asked), head e57fca176abcb82999813e83e28c761a2fad8da6, branch claude/xg15-tv-divergence-proof: docs/audits/2027-01-01-tv-figure-eight-divergence-proof.md (exact Pochhammer identity for T(2m,2m), dominating series p^{j(3j+1)/2}/(p;p)_inf^7, Tannery, limit ((p;p)_inf K(p))^2) and QOU/Transcendental/StateSum/NotSummableOfSubsequence.lean (abstract step, compiles on v4.35.0, axioms propext, Classical.choice, Quot.sound). The identity, the limit and the bound on K(p0) are NOT formalised.
- Proposed replacement sentence for rem:tv-rt-string-net-root-of-unity-only is in PR 22400's description; it needs the owner's card and a home for the claim (a proposition block, or only "need not converge" with a pointer). Nothing applied.
- Environment note: this container needed pip install mpmath python-flint (qou_substrate.constants.q_at needs both) and snappy only to read the gluing once (the probe hard-codes the gluing and recomputes the edge classes).

## 2027-01-01 14:10Z
- PR 22317 (the page, two 6j remarks) MERGED 2027-01-01 ~13:17Z.
- PR 22374 (probe) ready, merged up with main: head 3df2fa69d63c0fc90dd9df8dbf07858e224d94c1, KG PASS.
- PR 22400 (proof, draft): head 6133e3f0a1eb2dea58735ff948f17ed530ecc019, KG PASS, strangler clean (16 ratchets). The Lean file was reduced to one analytic statement (not_summable_of_subseq_tendsto) because the per-theorem ratchet of the transcendental zone allows one per module.
- Waiting on the owner card for the replacement sentence (three options sent 2027-01-01).
