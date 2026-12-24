---
# qou-vkjx
$schema: bean/1.0.0
title: Riemann hypothesis for curves over finite fields from the point-count bound, and the Weil zeta instance (Lean)
status: completed
type: task
priority: normal
created_at: 2026-12-22T23:02:37Z
updated_at: 2026-12-24T00:50:26Z
parent: qou-pcit
blocking:
    - qou-8e6n
---

Work package 5 of qou-8e6n (plan: project folder weil-riemann-roch/PLAN.md). In Lean 4: from a lower bound N_{mr} ≥ q^{mr} − C q^{mr/2} on the point counts of a function field F over F_q, deduce |α_i| = √q; build the LocalQZetaFunction of a genus-4 F and its IsWeilZeta instance.

## Done when

The Riemann hypothesis for every F finite separable over F_q(x) is a sorry-free Lean theorem on the standard axioms with no bound as a hypothesis, and IsWeilZeta follows in genus 4. Going into qou, and repointing thm:hasse-weil-bound, wait for the owner's card.

## 2026-12-22 — claimed (session_01Qmmkt6Zw27qmx77N15X63w), branch claude/project-thread-dvvvf6

W1–W4 compile in the project folder. Only a lower bound is needed, one-sided, along the multiples of one m (curveRH_of_lower_bound). The bound is still a hypothesis: it comes from work package 4 (qou-lwb4). Next: base change of the one-field lower bound to all large extensions.

## 2026-12-22 — W1–W8 compile in the project folder (session_01Qmmkt6Zw27qmx77N15X63w)

Sorry-free on the standard axioms; see W-README.md there. curveRH_of_oneField: the Riemann hypothesis for every finite separable F over F_q(x), and isWeilZeta_of_oneField: IsWeilZeta in genus 4, both from one hypothesis, OneFieldLowerBound (W7), which is work package 4 (qou-lwb4). Remaining: prove that input and pass it in; owner's card; port. Not covered: that Bring's curve over F_q is a function field of genus 4.



## 2026-12-22 23:5xZ
OneFieldLowerBound is now proved from the lower-bound thread's lowerBound (G1-G11): W9 oneFieldLowerBound, curveRH (every function field over a finite field), isWeilZeta, IsBring.isWeilZeta. One hypothesis remains, PlacesDecidable (equality of places decidable), kept as a hypothesis by the local-classical rule. Axioms propext, Classical.choice, Quot.sound; no sorry. In the project folder only; port needs an owner card.

2026-12-24: closed after a reread of its conditions on main 6dec31ca1a8 (thread "Clear the stabilization platform chores"); no sorry, axiom or native_decide in the files named (text scan). CurveRH/Main.lean: oneFieldLowerBound, curveRH, isWeilZeta with no bound as a hypothesis; thm:hasse-weil-bound now refers to RiemannRoch.IsBring.hasse_weil_bound.
