# q-spiral step rule: held-out preregistration (issue 13793, PR 13794)

Committed BEFORE the NIST pages for HBr, HI, ICl, Li2, Na2, K2 are opened. Rule fixed by 2026-12-12-qspiral-step-findings.md: r_e = a0 (|Q|/alpha)(1 + (p̄-1)/r), r^2 = q+1+1/q, p̄ = mean period (H 1, Li 2, Na 3, K 4, Cl 3, Br 4, I 5). No change to c, no new map. Pass = 15% on r_e. Scope (a).

Predicted r_e (Angstrom): HBr 1.4733 (p̄ 2.5), HI 1.7010 (p̄ 3), ICl 2.1564 (p̄ 4), Li2 1.2456 (p̄ 2), Na2 1.7010 (p̄ 3), K2 2.1564 (p̄ 4).

Contamination: I recall from memory the textbook r_e of these (HBr about 1.41, HI about 1.61, ICl about 2.32, Li2 about 2.67, Na2 about 3.08, K2 about 3.92 A); they are not read from a source here. So the predictions below are made knowing the approximate answer.
P1: HBr, HI, ICl pass (within 15%): about +4%, +6%, -7%.
P2: Li2, Na2, K2 FAIL by more than 40% (the mean-period count ignores that an alkali dimer has one valence electron per atom in an s shell of large radius; the map predicts too small by a factor 2 to 1.8).
P3: therefore the rule passes 3 of 6 held-out, and the 10/10 in-sample result is a lead only for the halogen/p-block family.
