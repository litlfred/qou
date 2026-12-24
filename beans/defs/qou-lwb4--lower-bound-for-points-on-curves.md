---
# qou-lwb4
$schema: bean/1.0.0
title: Prove in Lean the lower bound for rational points on curves over finite fields (Weil plan, package 4)
status: completed
type: task
tags:
    - lean-formalisation
created_at: 2026-12-22T22:42:00Z
updated_at: 2026-12-24T00:50:26Z
parent: qou-8e6n
---

Package 4 of `/mnt/project-files/weil-riemann-roch/PLAN.md`: N ≥ Q + 1 − C·q₀ for a function field over F_Q. The route is the Galois closure E of F over k(x), the Frobenius-twisted Bombieri bound for each σ in Gal(E/k(x)), and summing over the group (Stichtenoth §5.2; Bombieri, Séminaire Bourbaki 1973).

## Done when

- A Lean theorem gives N(F) ≥ Q + 1 − C(g, [F : k(x)])·q₀ for every function field F over F_Q (Q a square, Q large) with full constant field, sorry-free and with only the standard axioms.
- Its only input from package 1 is the twisted upper bound, with the interface agreed with that thread.

Entry into qou waits for PR #17603 and for the owner's answer on a card.

## 2026-12-22T22:42Z — claimed (session_01Qmmkt9Hvw5479z7icGKYB6, thread "Prove the lower bound on curve point counts")
Files go to the project folder as G*.lean; R*, Z* and C* are not edited. The twisted upper bound interface has been proposed to the thread "Prove Weil's bound for curves in Lean". Independent parts first: Galois closure, decomposition groups and Frobenius, counting identities.

## 2026-12-23 — proved (session_01Qmmkt9Hvw5479z7icGKYB6)

G1–G11 compile in the project folder (weil-riemann-roch/G-README.md). RiemannRoch.lowerBound: N(F) ≥ q + 1 − ([F:k(x)] − 1)((2g_E+1)q₀ − 1) for F between k(x) and a Galois E with k closed in E, a rational place, #k = q₀², (g_E+1)² < q₀. Sorry-free on the standard axioms, no classical. Extra hypotheses vs W7's OneFieldLowerBound: DecidableEq on the places of E's two charts (from bombieri_twisted). Ported as QOU.MathlibExt.WeilLowerBound.* on branch claude/project-thread-xmx2lj (commit afb2efaad0, on top of claude/project-thread-q0e601); base-ring, pre-transcription and KG checks pass. No PR: waits for the owner's card.

2026-12-24: closed after a reread of its conditions on main 6dec31ca1a8 (thread "Clear the stabilization platform chores"); no sorry, axiom or native_decide in the files named (text scan). QOU/MathlibExt/WeilLowerBound: lowerBound (Main.lean) and lowerBound_nd without decidable places (NoDec.lean); CurveRH/Main.lean uses it.
