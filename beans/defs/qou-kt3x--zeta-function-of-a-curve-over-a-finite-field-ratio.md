---
# qou-kt3x
$schema: bean/1.0.0
title: 'Zeta function of a curve over a finite field: rationality, functional equation, point counts (Lean)'
status: completed
type: task
priority: normal
created_at: 2026-12-22T22:31:07Z
updated_at: 2026-12-24T00:50:26Z
parent: qou-pcit
blocking:
    - qou-8e6n
---

Work package 2 of qou-8e6n (plan: project folder weil-riemann-roch/PLAN.md). In Lean 4, for a function field F over a finite field k = F_q, from the Riemann–Roch theorem of R1–R16: effective divisors of each degree are finite; a divisor class holds (q^l(D) − 1)/(q − 1) effective divisors; Z(t) = L(t)/((1 − t)(1 − qt)) with deg L = 2g; the functional equation; the Euler product; N_r = q^r + 1 − Σ α_i^r. Inputs from work package 3 (constant field extensions): a divisor of degree 1 (F. K. Schmidt) and place splitting, kept as explicit hypotheses until that package delivers them.

## Done when

Each statement above is a sorry-free Lean theorem on the standard axioms, in Z*.lean of the project folder, stated as generally as it holds. Going into qou waits for PR #17603 and the owner's card.

## 2026-12-22 — claimed (session_01Qmmkt6Zw27qmx77N15X63w, thread "Prove the curve zeta function's rationality"), branch claude/project-thread-dvvvf6

## 2026-12-22 — progress (session_01Qmmkt6Zw27qmx77N15X63w)
Z0–Z6 compile, sorry-free, in the project folder weil-riemann-roch/: Riemann–Roch without a hypothesis on constants (Z0), Euler product and X Z' = N Z (Z1), finiteness of places and effective divisors (Z2), the class count (Z3), rationality / functional equation / degree / L(1) arithmetic (Z4), its input from the class group (Z5), N_r and α ↦ q/α (Z6). Package 3 delivered place splitting (C1–C8), so F. K. Schmidt can be proved rather than assumed. Next: Schmidt, N_r as a count of rational places over F_{q^r}, final statements.

## 2026-12-22 — done in the project folder (session_01Qmmkt6Zw27qmx77N15X63w)
Z0–Z10 in weil-riemann-roch/ (statements: Z-README.md), sorry-free, axioms propext/Classical.choice/Quot.sound. Every statement listed above is proved for every finite separable F over k(x), k finite, with no hypothesis on the field of constants. F. K. Schmidt's theorem and N_r = number of rational places over F_{q^r} are proved, not assumed, from package 3 (C1–C8). Not in the repo: waits for #17603 and the owner's card for the math PR.

## 2026-12-22 — handed over
The classical tactic is removed from Z0–Z10 (DecidableEq hypotheses where needed, owner card 2026-12-05). Handed to the thread "Prove Weil's bound for curves in Lean" for the port into qou, on one owner card with R*, B*, RH* and C*. Close this item when that PR merges.

2026-12-24: closed after a reread of its conditions on main 6dec31ca1a8 (thread "Clear the stabilization platform chores"); no sorry, axiom or native_decide in the files named (text scan). QOU/MathlibExt/CurveZeta (13 files) is on main and is used by CurveRH/Main.lean; port done as its last note asked.
