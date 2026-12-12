# Preregistration: splicing charge, flavour, chirality into the pair matrix
Written before probe_splice.py ran. Scope (a), all channels Conditional.
Why the first matrix was blind: it is the Hecke double braid on H_{m+k}. The Hecke algebra
forgets weight labels (Jimbo-Schur-Weyl: traces on T3=mu and -mu agree for every word; PR 12-03
chiral holonomy E1). Labels live in (i) Cartan q^{4mu} (abelian), (ii) hypercharge Y, so Q=T3+Y/2
(HyperchargeInputs, no instance), (iii) colour rank-3 W (N34), (iv) chirality flag (weak vertex only L).
Splice rule (hypothesis H): total pair scalar = Hecke(sl2 weak) x q^{a Q1Q2} (U(1)) x q^{C(lambda)-C(mu)-C(nu)} (colour Casimir).
Normalisation a is NOT fixed here; only sign pattern and which pairs are non-trivial are tested.
Expectations (E):
E1 EM-like (diagonal, long range): non-trivial iff Q1*Q2 != 0; sign: like repels, unlike attracts.
E2 weak-like (exchange, h): non-trivial iff same doublet, different T3, both left-handed.
E3 strong-like: non-trivial iff both coloured; qqbar singlet exponent differs from octet; q q in 3bar differs from 6.
E4 neutrino-electron pair is EM-trivial but weak; nu-nu is trivial in all three (null).
E5 right-handed pairs have no weak channel.
Negative to report if found: any quantity here depends on a normalisation or hypothesis not derived.
