---
# qou-qmji
$schema: bean/1.0.0
title: Formalise jucys1974 in Lean (lem:piece-a-specht-character-trace, provedIn)
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
    - provedin-citation
created_at: 2026-12-11T14:40:00Z
updated_at: 2026-12-26T11:34:29Z
parent: qou-pcit
---

`lem:piece-a-specht-character-trace` (`folio/quantum-observable-universe/mass-theory/piece-a-specht-character-trace.ts`) is provedIn **jucys1974**: symmetric polynomials in Jucys–Murphy elements act on S^μ by content symmetric functions (giving Tr_{S^μ}(Σ L_i²) = dim S^μ · Σ_{□∈μ} c(□)²); regular-representation trace via Artin–Wedderburn in sagan2001, Ch. 1–2.

Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean" (rule landed in #13421).

## Lean today

- lean.ref: `qou:QOU.BraidKnot.PieceA.trace_centralC2_specht_module`
- Block caveat: **This route supplies the content side, not the whole of Piece A.** Both traces here are sorry-free in `lean/QOU/BraidKnot/PieceASpechtCharacter.lean`. The file's third declaration, `pieceA_hook_sq_eq_content_sq_add_n_sq`, states Piece A itself — but its Lean proof **delegates** to the combinatorial theorem `IdentityI.sumSqHooks_eq_sumSqContents_add_sq`. So the hook side is not obtained representation-theoretically anywhere in the corpus; closing that gap would need the class-function evaluation on transposition cycle type, which is not written.

## Done when

Lean proves the statement jucys1974 gives at the locator above, in the form the block uses, with no empirical values and no new axioms; lean.ref points at it; the block's caveat is updated. If part of the statement is out of reach, say which part and why in the block caveat.


## 2026-12-22, backlog lane 2 (evening)

Claimed; proved on local branch lane2-markov-weights at cac2fec56a, waiting for the owner card. The Lean reference on main proves two sums over tableaux and never mentions the module S^mu, so this was not met on main. New: `QOU.BraidKnot.PieceA.centralC2_trace_specht_and_regular` (field of characteristic 0): C_2 is central, with its trace on the Specht module and on k[S_n]. Axioms propext, Classical.choice, Quot.sound. Close when merged.


## 2026-12-22, backlog lane 2 (evening)

PR 17382 merged into main at 2026-12-22T18:32:48Z (54dfa23a97). On main, `lean.ref` of lem:piece-a-specht-character-trace is `QOU.BraidKnot.PieceA.centralC2_trace_specht_and_regular`, validation leanok: sorry-free, axioms propext, Classical.choice, Quot.sound. Closed.

## 2026-12-26 closed (stale-bean sweep, thread "Finish misc Lean and guard PRs")

The work is already on main: cac2fec56a: BraidKnotOctonion/PieceASpechtCharacter.lean, no sorry; the trace theorem is about the Specht modules themselves. (Re-check only: the bean was already closed on the current mount.)
