---
# qou-8e6n
$schema: bean/1.0.0
title: Formalise Weil's bound for curves over finite fields in Lean (thm:hasse-weil-bound, provedIn weil1948)
status: in-progress
type: task
tags:
    - result-completeness
    - lean-formalisation
created_at: 2026-12-22T15:18:38Z
updated_at: 2026-12-22T18:10:00Z
parent: qou-pcit
---

thm:hasse-weil-bound (folio/quantum-observable-universe/braids-and-knots/hasse-weil-bound.ts) cites weil1948 §VIII. Its lean.ref QOU.AlgebraicSubstrate.hasse_weil_bound is conditional on the hypothesis class IsWeilZeta, which carries the two Weil inputs (rationality and functional equation with the Riemann hypothesis), so the cited theorem itself is not proved (bean qou-hwax repaired the earlier False-proving axioms). Found 2026-12-22, round-5 lane cited-blocks-not-checked (log qou-sfms): no formalisation bean existed. Size: Mathlib has no zeta function of a curve over F_q and no Riemann hypothesis for curves; Bombieri–Stepanov is the shortest known route and still a large layer, or an owner ruling that the citation suffices.

## Done when

A Lean theorem proves the Hasse–Weil bound for the curves the block states, unconditionally, and lean.ref points at it, or the owner rules the citation sufficient and the block says so.

## 2026-12-22T17:33:31Z — owner ruling: formalise (long-running)
Owner card 2026-12-22 17:28Z, option "That, plus Borel and Weil". Queued after PR #17426 in thread Reconcile the compute and accuracy backlog.

## 2026-12-22T17:39:03Z — scoping (session_01Qmmkt5ZMWZazqDu6gwQaua)
Pinned Mathlib has Weierstrass curves and the elliptic-curve group law, finite fields and Chevalley–Warning, but no zeta function of a curve, no Riemann–Roch for curves, and no Hasse bound. The block's Lean carries the two Weil inputs as the class IsWeilZeta.
Milestones in order of reach:
- M1: Hasse's bound |#E(F_q) - q - 1| <= 2 sqrt q for elliptic curves, by Manin's elementary proof or by positivity of the degree form on End(E) (needs the Frobenius isogeny and its degree; the latter part is the bulk).
- M2: Stepanov's method for y^m = f(x) (Schmidt's book, ch. I–II): elementary, several thousand lines, gives |N - q| <= C sqrt q with an explicit C.
- M3: Bombieri–Stepanov for a general curve needs Riemann–Roch on curves. Only then can IsWeilZeta be discharged as stated.
The bound in the block's own form (eigenvalues of the local q-zeta) follows from M3; M1 and M2 are the special cases on the way.

## 2026-12-22T18:10:00Z — claimed (session_01Qmmkt7yHEwrQ5audL7azvr, thread "Prove Weil's bound for curves in Lean")
Branch claude/project-thread-q0e601. Starting with M1. Route: Manin's elementary proof, run over the function field F_q(E) with the b-invariant form of the x-coordinate addition law, so that it covers every elliptic curve in every characteristic. Heights are degrees of coprime pairs in F_q[x]; no isogeny theory needed. The owner is asked on a card before any math PR.
