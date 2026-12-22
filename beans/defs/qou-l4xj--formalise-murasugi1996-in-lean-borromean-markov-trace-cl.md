---
# qou-l4xj
$schema: bean/1.0.0
title: 'Formalise murasugi1996 in Lean (prop:borromean-markov-trace-closed-form, provedIn)'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
    - provedin-citation
created_at: 2026-12-11T14:40:00Z
updated_at: 2026-12-21T22:40:00Z
parent: qou-pcit
---

`prop:borromean-markov-trace-closed-form` (`folio/quantum-observable-universe/mass-endomorphism/borromean-markov-trace-closed-form.ts`) is provedIn **murasugi1996**: Ch. 10 (Jones polynomial V(B_3, t) = −t⁻³ + 3t⁻² − 2t⁻¹ + 4 − 2t + 3t² − t³ of the Borromean rings; 3-component Markov-trace closure normalisation tr_M = V/[2]_q² in jones1987, §11).

Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean" (rule landed in #13421).

## Lean today

- lean.ref: `qou:QOU.BraidsAndKnots.borromean_markov_trace_closed_form`

## Done when

Lean proves the statement murasugi1996 gives at the locator above, in the form the block uses, with no empirical values and no new axioms; lean.ref points at it; the block's caveat is updated. If part of the statement is out of reach, say which part and why in the block caveat.

## 2026-12-21, backlog lane 2 (evening)

2026-12-22 (thread "Work the backlog, lane 2 of 3 (evening)"), measured on main 9676a20141: done. `prop:borromean-markov-trace-closed-form` no longer carries `provedIn`; its lean.ref `CitedBorromeanConnectedSumAndCoendRibbon.borromean_markov_trace_closed_form_complete` proves the closed form over any commutative ring, and the block notes say so (2026-12-16). Closing.
