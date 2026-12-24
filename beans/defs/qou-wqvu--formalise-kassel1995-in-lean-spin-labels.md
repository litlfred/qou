---
# qou-wqvu
$schema: bean/1.0.0
title: 'Formalise kassel1995 in Lean (prop:spin-labels, provedIn)'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
    - provedin-citation
created_at: 2026-12-11T14:40:00Z
updated_at: 2026-12-22T12:00:00Z
parent: qou-pcit
---

`prop:spin-labels` (`folio/quantum-observable-universe/quantum-observable-universes/spin-labels.ts`) is provedIn **kassel1995**: Ch. VI (simple U_q(sl(2))-modules, q not a root of unity); Ch. V for q = 1.

Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean" (rule landed in #13421).

## Lean today

- lean.ref: `qou:QOU.SpinLabels.spin_labels`
- Block caveat: (Resolved 2026-12-07: the ref now points at the theorem spin_labels; the classification stays cited.) The Lean declaration SpinDecomposition is a structure recording a spin labelling of simple objects as data, and the file proves the dimensions $1, 2, 3$ of $V_0, V_{1/2}, V_1$; the classification of the simple objects of $\mathbf{C} \simeq \mathrm{Rep}(\mathrm{SU}_q(2))$ by spin is not formalised.

## Done when

Lean proves the statement kassel1995 gives at the locator above, in the form the block uses, with no empirical values and no new axioms; lean.ref points at it; the block's caveat is updated. If part of the statement is out of reach, say which part and why in the block caveat.

## 2026-12-21, backlog lane 2 (evening)

2026-12-22 (thread "Work the backlog, lane 2 of 3 (evening)"): Already met on main 2ac0bf9141 (read from the block, its authorNotes and the Lean source; not recompiled here). lean.ref `qou:UqSl2Mod.spin_labels`, block note 2026-12-15: "proves the classification exactly as cited, in both settings, over a field".

## 2026-12-21, backlog lane 2 (evening)

2026-12-22 (thread "Work the backlog, lane 2 of 3 (evening)"): closed, met on main: lean.ref is `UqSl2Mod.spin_labels` (MathlibExt/SpinLabelsClassification.lean), which classifies the simple finite-dimensional modules over a field, at q = 1 in characteristic 0 (Kassel Ch. V) and for q not a root of unity (Ch. VI). Recompiled 2026-12-22, axioms propext, Classical.choice, Quot.sound. The caveat in the block is marked resolved. C = Rep(SU_q(2)) is a hypothesis of the statement.

2026-12-22 (moved here from the front-matter field updated_at, which it had broken; text as written): `UGB.UnitalGroebner.GeneratorChoice.generator_choice` (folio/unital-groebner-bases/lean/UGB/UnitalGroebner/GeneratorChoice.lean), any commutative ring R, any algebra with a well-ordered R-basis: a divisor h in I in one division step can be replaced by a generator. Axioms propext, Classical.choice, Quot.sound. lean.ref added, provedIn removed.
