---
# qou-ga9g
$schema: bean/1.0.0
title: 'Conjecture lot (gauge-algebra worker): triage and P/R work on 9 b9cj conjectures'
status: in-progress
type: task
priority: normal
created_at: 2027-01-01T03:49:03Z
updated_at: 2027-01-01T03:49:03Z
parent: qou-cj90
---

Lot assigned by swarm manager #2 (session_01EucfRmMzrEARLFNgZfhwsQ). Worker session session_01EucfRnCCGWZUbCXotSxFup, branch claude/conj-gauge-algebra-2027-01-01.

Triage (verdict codes of the lot brief; beans on open conjectures stay open):

- conj:sm-hypercharge-invariant: R. I3 is free, so the statement only says that two gauge-inequivalent states share a writhe. To prove: on the conjugation groupoid of a group it holds iff the exponent sum is not injective, so it is true for three strands and false for two. It says nothing about the weak hypercharge.
- conj:sm-colour-stabilizer-action: B. Cases are proved; what is missing is the choice of the three-strand module, which the owner keeps open (2026-12-14, 2026-12-18).
- conj:gauge-hecke-realization: R + P + X. The groupoid is not fixed. On the conjugation groupoid the statement is equivalent to one embedding of B_n, true for n = 3. The canonical map for n >= 5 is an open problem of the literature.
- conj:ckm-three-plus-one-lines: S/B. Missing: why the coupling exponent has positive trace (qou-juqp).
- conj:ckm-hodge-dual-coupling: S/B. Missing: why the up coupling is J times the down one (qou-jyhx). Page is held by open PR 21487.
- conj:c-from-color-flavor-swap: B, with a P part. W is undefined (qou-abke). C-invariance of every entry of W is more than the generator needs.
- conj:hecke-anyonic-aether: S. The algebra is provable; "every particle" is an identification.
- conj:baryon-number-superselection: D + S. Algebra in PostLandingSmClassDischarges and Cluster2BC. Their binding ceiling (total binding at most one proton mass) fails for heavy nuclei, 238U for example, where B = 238 = 1 mod 3; a weaker floor is enough.
- conj:inter-nucleon-color-tube: R/S. It offers two different cell weights, so it is not one statement, and the Lean class is an equation that defines the strong energy.
