---
# qou-hvfr
$schema: bean/1.0.0
title: Prove the Frobenius formula (2.6) for the algebra H^r_{m,n}(q), and Halverson 1995 Theorems 3.5 and 1.4
status: completed
type: task
priority: normal
created_at: 2026-12-23T10:21:00Z
updated_at: 2026-12-24T08:23:27Z
parent: qou-pcit
---

Library entry 1-s2-0-0097316595900136-main (Halverson 1995), issue litlfred/qou#18238.

Owner direction, 2026-12-22 22:52Z, verbatim: "There have been several PRS that were approved with temporary results. They really need to be fully lien proved and not cited. No stories".

## Done
On branch claude/broken-rim-hooks-2026-12-23: Theorem 3.3 (ramPoly_mul_schur) and Corollary 3.4 (corollary_3_4) over every commutative ring; the product of the p_k is the sum over broken rim hook tableaux (prod_power_eq_sum); linear independence of the rational Schur functions; eq_sum_tableaux gives Theorem 3.5 from the formula (2.6).

## Missing
1. The algebra H^r_{m,n}(q) of Kosuda with its representation on the mixed tensor space V^m tensor (V*)^n, and its irreducible modules for r >= m + n.
2. The formula (2.6): prod p_k(x; q) = sum over gamma of chi_gamma(zeta) s_gamma(x).
3. Theorem 1.4: a character is determined by its values on the standard elements.

The source takes 1 to 3 from its references [Kos] and [Ha].

## Done when
Theorems 1.4 and 3.5 are Lean theorems with no hypothesis for (2.6), stated as generally as they hold.



## 2026-12-24 01:05Z claimed
Claimed by 'Prove Saito's PBW crystal theorem' (also in ALLOCATION.md). Lean only, new files only: the Frobenius formula (2.6) for H^r_{m,n}(q), then Halverson 1995 Theorems 3.5 and 1.4.



## 2026-12-24 08:23Z closed
litlfred/qou#18687 merged at 07:33Z, and issue 18238 is closed.
