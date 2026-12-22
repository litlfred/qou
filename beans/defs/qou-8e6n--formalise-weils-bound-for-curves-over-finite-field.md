---
# qou-8e6n
$schema: bean/1.0.0
title: Formalise Weil's bound for curves over finite fields in Lean (thm:hasse-weil-bound, provedIn weil1948)
status: todo
type: task
tags:
    - result-completeness
    - lean-formalisation
created_at: 2026-12-22T15:18:38Z
updated_at: 2026-12-22T15:18:38Z
parent: qou-pcit
---

thm:hasse-weil-bound (folio/quantum-observable-universe/braids-and-knots/hasse-weil-bound.ts) cites weil1948 §VIII. Its lean.ref QOU.AlgebraicSubstrate.hasse_weil_bound is conditional on the hypothesis class IsWeilZeta, which carries the two Weil inputs (rationality and functional equation with the Riemann hypothesis), so the cited theorem itself is not proved (bean qou-hwax repaired the earlier False-proving axioms). Found 2026-12-22, round-5 lane cited-blocks-not-checked (log qou-sfms): no formalisation bean existed. Size: Mathlib has no zeta function of a curve over F_q and no Riemann hypothesis for curves; Bombieri–Stepanov is the shortest known route and still a large layer, or an owner ruling that the citation suffices.

## Done when

A Lean theorem proves the Hasse–Weil bound for the curves the block states, unconditionally, and lean.ref points at it, or the owner rules the citation sufficient and the block says so.

## 2026-12-22T17:33:31Z — owner ruling: formalise (long-running)
Owner card 2026-12-22 17:28Z, option "That, plus Borel and Weil". Queued after PR #17426 in thread Reconcile the compute and accuracy backlog.
