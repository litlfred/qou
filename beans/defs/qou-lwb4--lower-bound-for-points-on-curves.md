---
# qou-lwb4
$schema: bean/1.0.0
title: Prove in Lean the lower bound for rational points on curves over finite fields (Weil plan, package 4)
status: in-progress
type: task
tags:
    - lean-formalisation
created_at: 2026-12-22T22:42:00Z
updated_at: 2026-12-22T22:42:00Z
parent: qou-8e6n
---

Package 4 of `/mnt/project-files/weil-riemann-roch/PLAN.md`: N ≥ Q + 1 − C·q₀ for a function field over F_Q. The route is the Galois closure E of F over k(x), the Frobenius-twisted Bombieri bound for each σ in Gal(E/k(x)), and summing over the group (Stichtenoth §5.2; Bombieri, Séminaire Bourbaki 1973).

## Done when

- A Lean theorem gives N(F) ≥ Q + 1 − C(g, [F : k(x)])·q₀ for every function field F over F_Q (Q a square, Q large) with full constant field, sorry-free and with only the standard axioms.
- Its only input from package 1 is the twisted upper bound, with the interface agreed with that thread.

Entry into qou waits for PR #17603 and for the owner's answer on a card.

## 2026-12-22T22:42Z — claimed (session_01Qmmkt9Hvw5479z7icGKYB6, thread "Prove the lower bound on curve point counts")
Files go to the project folder as B*.lean; R*, Z* and C* are not edited. The twisted upper bound interface has been proposed to the thread "Prove Weil's bound for curves in Lean". Independent parts first: Galois closure, decomposition groups and Frobenius, counting identities.
