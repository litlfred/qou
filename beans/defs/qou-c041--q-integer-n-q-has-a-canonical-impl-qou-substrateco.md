---
# qou-c041
$schema: bean/1.0.0
title: q-integer [n]_q has a canonical impl (qou_substrate.constants.q_int) used by 21 files while 192 define their own — no single place to fix a limit, precision or convention
status: completed
type: task
priority: normal
created_at: 2026-09-07T13:41:17Z
updated_at: 2026-09-13T06:01:26Z
---

RESOLVED AS A DIFFERENT PROBLEM 2026-09-07 (audit sec 21). It is NOT gratuitous duplication — it is a CONVENTION SPLIT. Symbolic AST audit (computations/audits/q_integer_duplication_audit.py, compares in a sympy symbol q, never at q0): 366 definitions in 363 files; 179 q0-pinned (1 arg), 187 q-parametric; 158 symbolically comparable, 208 not. FOUR distinct forms: 126 SYMMETRIC (q^n-q^-n)/(q-q^-1); 30 CLASSICAL/Gaussian (q^n-1)/(q-1); 1 sqrt-normalised; 1 symmetric-in-q^2. Bridge identity, verified n=2,3,5,7 and Lean-proved at n=2,3: [n]_symm(q) = q^(1-n) [n]_clas(q^2). ROOT CAUSE: the canonical q_int(n) in qou_substrate/constants.py takes n ONLY, with Q/Q_INV/HA as module globals, so it is q0-pinned and cannot serve any q-parametric caller — which is why 366 local copies exist. Lean: QOU/Substrate/QIntegerConventions.lean, 8 theorems, lean-direct exit 0, 0 sorry, axioms {propext, Classical.choice, Quot.sound}.

CLOSING 2026-09-07. The question this bean asks — is there a single place to fix a limit, precision or convention — is now ANSWERED, and the answer is that the premise was wrong twice over.

(1) It is not duplication, it is a CONVENTION SPLIT: 126 symmetric against 30 classical under the same names q_int/qint/qb, measured symbolically rather than at q0.
(2) The root cause is not neglect, it is the canonical function's SIGNATURE — q_int(n) reads Q/Q_INV/HA as module globals, so no q-parametric caller could ever have imported it.

Both are settled, and the fix for (2) landed as qou-4u10 (commit 872db2009, q_int_at / q_int_classical_at). So a single place to fix now exists, which is what this bean wanted.

The RESIDUAL is deliberately not held here — it is three separate questions, each with its own bean, because they need different work:
  qou-gl58  29 remaining classical-convention files; a PER-FILE basis determination (T_w/Iwahori takes classical, normalised/quantum-dimension takes symmetric), NOT a sweep. term7_chi5_basis was identifiable only because its docstring names the quantity AND the notation register publishes a figure to test against; neither handle exists for most of the rest.
  qou-b8vx  208 of 366 definitions symbolically unmeasured (q0-pinned, or need module globals).
  qou-9nn0  the two outlier brackets (sqrt-q-normalised; symmetric-in-q^2).

No open conjecture in this bean's own scope — it is a measurement question and it has been measured — so AGENTS.md 13a does not gate closing it. One confirmed defect was found and fixed on the way out (qou-263a, term7_chi5_basis).

CORRECTION 2026-09-13 (qou-9nn0): the 'FOUR distinct forms' recorded above is wrong -- there are TWO conventions, 128 symmetric / 30 classical / ZERO outliers. The '1 sqrt-normalised' and '1 symmetric-in-q^2' entries were the symmetric bracket spelled in a square-root variable; verified symbolically at n=2,3,5,7. The CONVENTION SPLIT this bean records is unaffected -- symmetric vs classical is real and is the point. Only the outlier count was wrong, because the audit compared representations without substituting each variable's definition (detector-blindness rows 17-21). Full account in qou-9nn0 and audit sec 25.
