---
# qou-kt3x
$schema: bean/1.0.0
title: 'Zeta function of a curve over a finite field: rationality, functional equation, point counts (Lean)'
status: in-progress
type: task
created_at: 2026-12-22T22:31:07Z
updated_at: 2026-12-22T22:31:07Z
---

Work package 2 of qou-8e6n (plan: project folder weil-riemann-roch/PLAN.md). In Lean 4, for a function field F over a finite field k = F_q, from the Riemann–Roch theorem of R1–R16: effective divisors of each degree are finite; a divisor class holds (q^l(D) − 1)/(q − 1) effective divisors; Z(t) = L(t)/((1 − t)(1 − qt)) with deg L = 2g; the functional equation; the Euler product; N_r = q^r + 1 − Σ α_i^r. Inputs from work package 3 (constant field extensions): a divisor of degree 1 (F. K. Schmidt) and place splitting, kept as explicit hypotheses until that package delivers them.

## Done when

Each statement above is a sorry-free Lean theorem on the standard axioms, in Z*.lean of the project folder, stated as generally as it holds. Going into qou waits for PR #17603 and the owner's card.

## 2026-12-22 — claimed (session_01Qmmkt6Zw27qmx77N15X63w, thread "Prove the curve zeta function's rationality"), branch claude/project-thread-dvvvf6
