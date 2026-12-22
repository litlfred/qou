---
# qou-xhe4
$schema: bean/1.0.0
title: Formalise wenzl1988 in Lean (prop:macdonald-hook-telescope, provedIn)
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
    - provedin-citation
created_at: 2026-12-11T14:40:00Z
updated_at: 2026-12-22T11:34:51Z
parent: qou-pcit
---

`prop:macdonald-hook-telescope` (`folio/quantum-observable-universe/mass-theory/macdonald-hook-telescope.ts`) is provedIn **wenzl1988**: Thm. 3.4 and Cor. 3.5 (two-variable hook-content closed form for Ocneanu–Markov trace weights y_λ(q,z); Schur principal specialisation and Frobenius identity p_1^n = Σ f^μ s_μ in macdonald1995, Ch. I, §3, Ex. 1–3 and stanley1999, Ch. 7).

Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean" (rule landed in #13421).

## Lean today

- lean.ref: `qou:QOU.BraidsAndKnots.macdonald_hook_telescope`

## Done when

Lean proves the statement wenzl1988 gives at the locator above, in the form the block uses, with no empirical values and no new axioms; lean.ref points at it; the block's caveat is updated. If part of the statement is out of reach, say which part and why in the block caveat.

## 2026-12-21, backlog lane 2 (evening)

2026-12-22 (thread "Work the backlog, lane 2 of 3 (evening)"): duplicate of qou-vs34 (same block, same source): proved on local branch lane2-cited-results (`sum_dim_hookContent`), issue #17098; qou-vs34 carries the state.


## 2026-12-22, backlog lane 2 (evening)

Duplicate of qou-vs34 (same block). The two-variable telescope is proved on local branch lane2-cited-results; qou-vs34 carries the state.
