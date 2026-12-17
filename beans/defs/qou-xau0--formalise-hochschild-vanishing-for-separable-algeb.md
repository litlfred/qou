---
# qou-xau0
$schema: bean/1.0.0
title: 'Formalise Hochschild vanishing for separable algebras and the limit page of the length spectral sequence in Lean (prop:spectral-sequence-collapse, provedIn weibel1994)'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
    - citation-lean
created_at: 2026-12-11T20:16:40Z
updated_at: 2026-12-14T23:38:47Z
parent: qou-rtxm
---

prop:spectral-sequence-collapse is case (c): provedIn weibel1994 §9.2 (HH^k(A,M) = 0 for k ≥ 1, A separable), §9.1 (HH^0(A,A) = Z(A)), §5.5 (bounded filtration spectral sequences converge). The block has no lean.ref; the sibling .lean holds an unrelated idempotent lemma. Mathlib has no Hochschild cohomology. Related: qou-liep (gb-spectral-sequence parts (1)-(2)).

Owner card 2026-12-11, verbatim option: "Cite + Lean bean (Recommended)" (docs/coordination/owner-rulings.md). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Block: folio/quantum-observable-universe/mass-endomorphism/spectral-sequence-collapse.

## Done when

A Lean statement and proof that HH^k(A, A) = 0 for k ≥ 1 for a separable algebra (at least a split semisimple matrix-product algebra), with HH^0 = centre; lean.ref of prop:spectral-sequence-collapse points at it.

## Log

- 2026-12-15: PR #14884 (issue #14883): MathlibExt/HochschildSeparableVanishing.lean, separable_hochschild (HH^{n+1}=0 via contracting homotopy + HH^0 ≃ Z(A)), non-vacuity end_isSeparabilityFamily; lean.ref wired. With merge steward.
- 2026-12-15: merged in #14884. Completed (the §5.5 convergence step and the separability of H_n(R,q) are not part of the Done-when).
