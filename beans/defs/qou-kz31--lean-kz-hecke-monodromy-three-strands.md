---
# qou-kz31
$schema: bean/1.0.0
title: 'Formalise in Lean the Hecke monodromy of the KZ connection on three points, pulled back along the colour cubic (prop:hecke-monodromy-step-two, provedIn Kohno)'
status: completed
type: task
priority: normal
parent: qou-pcit
tags:
    - result-completeness
    - lean-formalisation
created_at: 2027-01-02T10:45:00Z
updated_at: 2027-01-02T15:06:49Z
---

prop:hecke-monodromy-step-two is provedIn kohno1987, Thm 1.2.8 and Rem. 1.3.14, with the pull-back argued in the text. The two-strand monodromy and flatness for every number of points are in Lean (prop:kz-flat-every-n). Missing: the half-twist monodromy on three points with its braid relation, and that a simple loop around a discriminant point maps to a conjugate of sigma_1. Follows qou-d0qq. Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Filed with the 20 verdicts on the mass-archimedean-realisation chapter (owner card tap 2027-01-02 10:11:57Z, "Yes, apply all the verdicts").

## Done when

Lean proves the three items of the proposition.

## 2027-01-02T12:25Z
Branch claude/lean-for-cited-mass-props-2027-01-02, no pull request yet (the owner is asked on a card). QOU.Mass.RootHalfTurn.hecke_monodromy proves the three items: a homomorphism from the fundamental group to B_3 with the permutation of the roots, factorisation through H_3(q) for every coupling, a loop around a branch point is a conjugate of sigma_1 in B_3, and the exchange of the two roots at q = 1. Standard axioms. Close this bean when the branch is on main. Thread "Settle the Archimedean mass conjectures".

## 2027-01-02T15:06Z
litlfred/qou#22900 merged 2027-01-02 15:05Z (owner card tap 2027-01-02 14:29:12Z, "Yes, open one with everything"). QOU.Mass.RootHalfTurn.hecke_monodromy is on main. Thread "Settle the Archimedean mass conjectures".
