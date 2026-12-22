---
# qou-r4a5
$schema: bean/1.0.0
title: Formalise schrijver1986theory in Lean (prop:confinement-nf-partial-proof, provedIn)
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

`prop:confinement-nf-partial-proof` (`folio/quantum-observable-universe/mass-theory/confinement-nf-partial-proof.ts`) is provedIn **schrijver1986theory**: Ch. 7, §7.2 (finite-dimensional LP strong duality, giving T_3), §7.4 (complementary slackness) and §7.9 (Goldman–Tucker strict complementarity, giving T_1).

Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean" (rule landed in #13421).

## Lean today

- lean.ref: `qou:QOU.BraidKnot.ConfinementNFPartial.theorem_3_strong_duality`

Beans the block already names: qou-d4kh (todo), qou-k7ra (todo); none of them is an open bean for this formalisation.

## Done when

Lean proves the statement schrijver1986theory gives at the locator above, in the form the block uses, with no empirical values and no new axioms; lean.ref points at it; the block's caveat is updated. If part of the statement is out of reach, say which part and why in the block caveat.

## 2026-12-21, backlog lane 2 (evening)

2026-12-22 (thread "Work the backlog, lane 2 of 3 (evening)"): Already met on main 2ac0bf9141 (read from the block, its authorNotes and the Lean source; not recompiled here). lean.ref `qou:QOU.BraidKnot.ConfinementNFPartial.confinement_nf_partial_proof`, block status 2026-12-14: "Proved (bean qou-wsyv). All three parts are machine-checked"; part 3 keeps Sub-lemma 2.1 as a hypothesis, as the statement does.


## 2026-12-22, backlog lane 2 (evening)

Met on main (read in the source, not recompiled): lean.ref `QOU.BraidKnot.ConfinementNFPartial.confinement_nf_partial_proof` states all three parts for the program indexed by the partitions of n, with b >= 0 the only hypothesis; part 3 keeps Sub-lemma 2.1 as a hypothesis, as the statement does. Block note 2026-12-14 (qou-wsyv): "All three parts are machine-checked"; provedIn was removed there.
