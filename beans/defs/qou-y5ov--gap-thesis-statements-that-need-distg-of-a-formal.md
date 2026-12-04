---
# qou-y5ov
title: 'GAP: thesis statements that need Dist(G) of a formal group in Lean'
status: todo
type: task
created_at: 2026-12-04T07:07:21Z
updated_at: 2026-12-04T07:07:21Z
---

From the 2026-12-04 Lean backfill of the leitner2005 folio (issue #11200 thread). No Lean object Dist(G) (distribution algebra of a formal group) exists yet, so these 13 blocks have no honest Lean statement: lem:product-lemma (6.2.11), lem:commutator-lemma (6.2.6), prop:change-of-coordinates (6.3.1), prop:commutative-model (6.2.2), prop:morphism-to-skew-poisson (6.3.3), prop:skew-poisson-from-group (6.2.5), prop:spl1-to-fg1 (6.3.2), prop:weak-deformation-family (6.2.9), prop:change-of-basis (5.1.3), prop:ug-first-order (3.2.3), thm:main-equivalence (1.0.1), plus the field-case Gröbner results prop:field-normal-forms (3.1.5) and prop:field-gs-criterion (3.1.6), which need the general-A Def 5.1 theory. Next honest step: define Dist(G) for QOU.FormalGroups.FormalGroupLaw (dual of the coordinate ring, Dieudonné II.2), prove the basis {delta^I} (Prop 5.1.3), then state the rest. Do not add trivial-true placeholders.
