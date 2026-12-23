---
# qou-mktr
$schema: bean/1.0.0
title: 'The Markov trace on the Temperley–Lieb tower from the spin chain over any commutative ring'
status: completed
type: task
parent: qou-pddf
priority: normal
created_at: 2026-12-23T12:12:00Z
updated_at: 2026-12-23T16:51:42Z
---

TLSpinChainMarkovTrace.lean and its users are over a field. Owner 2026-12-23: If a proof is over a field, reprove COMMRING r.

2026-12-23 12:50Z, lane R5-N7. Done in Lean on branch tmp-fibre (bundle round5/e-restricted/ring-forms.bundle), over any commutative ring: the spin-chain Markov trace and its users; the block Jones–Wenzl corner; faithfulness; every comodule map of tensor powers of quantum SL2 is a combination of Temperley–Lieb diagrams, any unit q (TLRectFibre.comodMaps_basis, prop:temperley-lieb-comodule-maps); the fusion rule without the Chebyshev hypotheses. Card up; the PR opens after 18279 and the Hecke simple modules PR.

Merged in PR 18401 (d6b81d92dc), 2026-12-23.
