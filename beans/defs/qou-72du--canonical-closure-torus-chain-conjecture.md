---
# qou-72du
$schema: bean/1.0.0
title: 'Close conj:canonical-closure-torus-chain: formalise the chain form and verify the birman1974 / milnor1950 locators'
status: todo
type: task
priority: normal
tags:
    - result-completeness
    - conjecture
    - mass-theory
    - knot-theory
created_at: 2026-12-11T21:00:00Z
updated_at: 2026-12-11T20:49:37Z
---

Result-completeness drain (other chapters, round two, worker oth4), 2026-12-11 (owner standing rule 2026-12-11, rules 1 and 4). prop:canonical-closure-torus-chain is now conj:canonical-closure-torus-chain; its Lean-proved part (unimodular Seifert form, continuant of T(2,2g+1)) is prop:torus-knot-seifert-alexander (Lean torus_knot_seifert_alexander). Open: (i) the chain form and exponent table of the resolved canonical word, argued block by block and checked for A <= 12 by probe, not formalised; (ii) the shared-strand connected-sum fact (prop:closed-braid-connected-sum, provedIn birman1974 'Ch. 2') and Milnor's total-curvature theorem for links (prop:milnor-total-curvature-bridge, provedIn milnor1950 '3-4, Thm 3.3 and Cor.'): neither locator could be checked against the source in two drain rounds, and Milnor 1950 treats knots, so the link version needs its own source; (iii) the expansion det(V - X V^T) = D_m identifying the continuant with the Alexander polynomial.

## Done when

Precise checked locators (or a replacement source) for the two topological inputs, including the link case of Milnor's theorem; a Lean statement of the chain form on a formal canonical word; then restore the proposition.



2026-12-11: the content block now cites this work item as its tracking work item (owner card "Apply all", worker R1).
