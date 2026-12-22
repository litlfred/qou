---
# qou-5pw4
$schema: bean/1.0.0
title: Backfill KG nodes for Lean topic UGB (25 modules)
status: completed
type: task
created_at: 2026-11-28T20:58:31Z
updated_at: 2026-12-22T20:53:27Z
parent: qou-qm2d
---

Library modules in topic `UGB` with no block in the paper: 25 need a block, 16 already covered (measured 2026-11-28). List them with `python3 -I scripts/lean-kg-coverage.py --topic UGB`. Definition of done and conventions: parent epic qou-qm2d.

2026-12-19 (session_0151ZZJxXqwNyFCdQEmYHcSo, library thread): after the alias fix (PR 16034) UGB has 7 needs-block modules, all stating real results (none internal): GrobnerShirshov.CompositionLemma, DiamondLemma, NormalFormBasisProof, NormalForms, Quotient; UnitalGroebner.NormalFormsRing, s_polynomial_decomposition. The owner ruling of 2026-11-28 ("Restore to paper, move extras") keeps the UGB paper to Leitner–Pawloski's own items, so the extras go to QOU.
- Part A, PR 16035: the groebner-basis note now cites NormalFormsRing.isGroebnerBasis_iff_isCompl_of_unital (library sweep GREEN).
- Owner card pending: (1) whether to link theorem2_unital on Theorem 2; (2) whether to add QOU blocks for the extras.
- Plan for B, if approved: citation-style proposition blocks (provedIn bergman1978 / bokutchenli2011) with cross-package lean.refs:
  - diamond lemma -> UGB.GrobnerShirshov reductionUnique;
  - normal-form basis -> NFBasis.normalFormBasis_of_isGrobnerShirshovBasis, plus a definition for Quotient.NormalFormBasis;
  - confluence -> CompositionLemma.confluence;
  - q-Serre PBW normal forms -> NormalForms.pbw_monomials_are_normal_forms, in braids-and-knots sec:enveloping-algebras.
- The n=2 s_polynomial_decomposition is superseded by Prop7; it needs an owner call (retire to fsh-guts, or a note).

## 2026-12-19 part B (owner card 18:12Z, "A (no relink) + B in QOU")
- PR #16064: five QOU blocks in braids-and-knots (gs-diamond-lemma, gs-confluence, gs-normal-form-basis as provedIn Bergman 1978 / Bokut-Chen-Li 2011; remarks gs-composition-diamond-converse, qserre-naive-pbw-not-normal). Theorem 2 not relinked.
- lean-kg-coverage --topic UGB: DiamondLemma, CompositionLemma, NormalFormBasisProof, Quotient, NormalForms now covered. Left in needs-block: NormalFormsRing, and s_polynomial_decomposition (has a sorry, superseded by Prop. 7; owner call still open).
- Complete when #16064 merges, except the s_polynomial_decomposition question.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

2026-12-22 (session 01Qmmkt8g4fxNdSNvS5gDFek), re-measured on main: PR 16064 is merged; NormalFormsRing is now the lean.ref of leitner2005 division-theorem; the n = 2 s_polynomial_decomposition has a complete proof (no sorry), so it stays as a true special case and the owner call on retiring it falls away. Its docstring still says the proof is pending; fix that with the next edit of the file. Nothing else is left in scope.
