# Preregistration 16 — which doublet does the corpus H2 pair closure act on?

Committed before the probe runs. Refs #12121 (bean qou-r6r0). Scope (a), nothing wired.

## Literature / corpus (comparison only, nothing fitted)
- Jimbo 1986 q-Schur-Weyl: H_n(q) commutes with U_q(sl2) on (C^2)^n; Wigner SU(4) spin-isospin supermultiplet (Wigner 1937).
- Corpus: docs/audits/2026-12-03-edge-isospin-channels.md (strands are the ISOSPIN doublet; charge symmetry theorem), 2026-12-03-nuclear-operator-dictionary.md (Gamow-Teller needs U_q(gl4)), 2026-12-05-binding-literature-review.md.

## Trials (3, exact, zero-fit; q0 proton pin, z_D = q^3/(q^2+1))
- T1 Isospin assignment: like pair (I=1) -> y_(2); deuteron (I=0) -> y_(1,1). Predicted cell e*y_(1,1), e = 2.953 MeV ruled bond (PR 13741) vs AME 2.2246 MeV. Pass if within 1 %.
- T2 Spin assignment: deuteron (S=1) -> y_(2): e*y_(2) vs 2.2246. Like pair (S=0) -> y_(1,1).
- T3 Joint consistency: the pairing count test (PR 13730, like-pair 27 symmetric share 0.7606 vs y_(2)) needs like pair -> y_(2). A single assignment passes iff T1 and the count test both hold (isospin) or T2 and the count test both hold (spin). Pass iff exactly one assignment satisfies both.
Prediction: T3 fails (isospin fits count, spin fits deuteron; no single doublet fits both).
