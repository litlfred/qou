---
# qou-t3cm
$schema: bean/1.0.0
title: Formalise the cited Kohno-Drinfeld theorem behind the colour-tube monodromy
status: todo
type: task
priority: normal
tags:
    - braid-pullback-t3
    - cited-result-formalisation
created_at: 2026-12-15T17:45:00Z
updated_at: 2026-12-19T03:40:00Z
parent: qou-pcit
---

prop:colour-tube-monodromy-quantum-weyl cites Toledano Laredo, Duke Math. J. 112 (2002), Theorem 7.1 (arXiv math/0009181): for sl_n, the monodromy of the Casimir connection, with h formal, is equivalent to the quantum Weyl group action of B_n, with ħ = 2πih.

Done when: (1) the Casimir connection on h_reg for sl_3 and its monodromy over C[[h]] exist in Lean, or a smaller verified step is recorded (for example, flatness via Kohno's lemma 2.1); (2) the cited statement is a Lean theorem, or the remaining gap is named; (3) conj:colour-tube-monodromy-braided records the open steps that are left (the strand compatibility of the intertwiner, the specialisation to numerical q, and the Lusztig identification).

Issue #14939; owner card tap 17:28:49Z 2026-12-15.
