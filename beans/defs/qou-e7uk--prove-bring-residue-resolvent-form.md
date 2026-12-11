---
# qou-e7uk
$schema: bean/1.0.0
title: Prove or refute that the Bring residue integral yields the resolvent 1/(1 - h_q q^n) (conj:bring-residue-resolvent)
status: todo
type: task
priority: normal
tags:
    - result-completeness
    - tracking
created_at: 2026-12-11T14:19:42Z
updated_at: 2026-12-11T22:31:31Z
---

Demoted from prop:bring-residue-resolvent by the result-completeness drain 2026-12-11 (owner standing rule, verbatim "Yes, standing rule (Recommended)", rule 1). The Lean bring-residue-resolvent.lean defines canonicalResolvent n q := (1 - h_q q^n)^{-1} and proves (1 - h_q q^n) * canonicalResolvent = 1 from a class field asserting the denominator is nonzero; the residue or Schwarz integral on Bring surface is not defined or evaluated. The statement also speaks of a simple pole of order n, which needs fixing (a simple pole has order 1). suslin1991 and thurston1978 are cited but do not prove this evaluation.

## Done when

A definition of the residue/Schwarz integral on Bring surface at the pole attached to alpha_shift(p,k) = n, and a Lean proof that it equals (1 - h_q q^n)^{-1}; or retirement to fsh-guts with the owner consent.



2026-12-11: the content block now cites this work item as its tracking work item (owner card "Apply all", worker R1).

## Fill-lean 2026-12-11 (qou PR #13689, branch claude/fill-lean-B2-2026-12-11)

Wording fixed to 'pole of order n'. RESEARCH: the integrand and contour of the residue/Schwarz integral on Bring's surface are not defined anywhere; needs an owner definition. If the (h_q)-adic Cauchy-Clark inverse limit is accepted as the definition, the proof is short.
