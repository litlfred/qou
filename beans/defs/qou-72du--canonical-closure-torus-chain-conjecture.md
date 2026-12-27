---
# qou-72du
title: 'Close conj:canonical-closure-torus-chain: formalise the chain form and verify the birman1974 / milnor1950 locators'
status: in-progress
type: task
priority: normal
tags:
    - result-completeness
    - conjecture
    - mass-theory
    - knot-theory
created_at: 2026-12-11T21:00:00Z
updated_at: 2026-12-27T09:25:48Z
parent: qou-pcit
---

Result-completeness drain (other chapters, round two, worker oth4), 2026-12-11 (owner standing rule 2026-12-11, rules 1 and 4). prop:canonical-closure-torus-chain is now conj:canonical-closure-torus-chain; its Lean-proved part (unimodular Seifert form, continuant of T(2,2g+1)) is prop:torus-knot-seifert-alexander (Lean torus_knot_seifert_alexander). Open: (i) the chain form and exponent table of the resolved canonical word, argued block by block and checked for A <= 12 by probe, not formalised; (ii) the shared-strand connected-sum fact (prop:closed-braid-connected-sum, provedIn birman1974 'Ch. 2') and Milnor's total-curvature theorem for links (prop:milnor-total-curvature-bridge, provedIn milnor1950 '3-4, Thm 3.3 and Cor.'): neither locator could be checked against the source in two drain rounds, and Milnor 1950 treats knots, so the link version needs its own source; (iii) the expansion det(V - X V^T) = D_m identifying the continuant with the Alexander polynomial.

## Done when

Precise checked locators (or a replacement source) for the two topological inputs, including the link case of Milnor's theorem; a Lean statement of the chain form on a formal canonical word; then restore the proposition.



2026-12-11: the content block now cites this work item as its tracking work item (owner card "Apply all", worker R1).

2026-12-14 (issue #14291, owner card "Live Borromean word (Rec.)", thread "Prove the torus chain conjecture"): the chain form of item (i) holds only for the grouped intra ordering superseded on 2026-09-05; on the live word it is false. The block is restated on the live word as a connected sum of A three-bridge hyperbolic nucleon links (proton L9n10 / L9a21, neutron L11a252 / L11n202, by branch). Item (i) is now done in the restated form: mu = A+1 is proved in Lean (`QOU.MassTheory.CanonicalNuclearWordComponents`, prop:canonical-nuclear-word-components). Item (iii) no longer applies (no (2,odd) torus-knot component). Still open: (ii) the birman1974 locator; a checked source for bridge-number additivity of links (Schubert 1954 is for knots; candidate Doll, Math. Ann. 294 (1992)); Milnor's theorem for links; (iv) the SnapPy identifications of the nucleon links and their non-two-bridge status (`torus_chain_live_word_probe.py`). Follow-up: rem:torus-chain-pages-on-bring, rem:frenet-framing-is-not-an-invariant and rem:canonical-trace-factorises-over-chain still interpret the old torus-knot statement.



## 2026-12-27 09:30Z claimed
Claimed by 'Prove so(N) and sp(N) braid relations': formalise the chain form for every A, and the connected-sum fact.
