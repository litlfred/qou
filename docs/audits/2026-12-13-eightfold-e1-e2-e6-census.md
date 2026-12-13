# Eightfold gaps E1, E2, E6: preregistration, first results, exhaustion ledger (2026-12-13)

Source census: `/mnt/project-files/eightfold-gaps/2026-12-12-eightfold-gap-census.md` (read, not re-verified). Probes: `computations/probes/eightfold_e1_e2_e6/`.

## Literature first
Held in `library/`: Drinfeld 1991 (`drinfeld1991-quasitriangular`). Searched `library/` names for Bichon, Etingof-Ostrik, Jimbo, Gell-Mann, Okubo, Ne'eman: not held under those names; a full-text `sections/` and `ocr/` grep is still to run before any claim of novelty. Prior art relied on by name only (not checked here): Jimbo 1986 (Hecke R-matrix on C^N), Gell-Mann/Ne'eman/Okubo (octet and GMO), Geng-Marshak 1989 (hypercharge from anomalies).

## Preregistration (written before running)
- P-E6a: the anomaly polynomial of conj(R) is minus that of R, so a vector-like pair R+conj(R) and a whole mirror generation change no gauge or gravitational anomaly coefficient. Prediction: anomaly cancellation cannot exclude them (scope-(b) for the anomaly route only).
- P-E6b: one chiral generation fixes hypercharges up to the overall scale of Y_Q and a u/d relabelling.
- P-E1a: Jimbo R on C^N x C^N is Hecke with eigenvalues q, -1/q and braids for N=2,3 at a generic rational q; the H_3 commutant has dimension 20 (N=2), 165 (N=3).
- P-E2: with Rf x 1_c on Wf x Wc, colour is a spectator, so a flavour/colour split exists exactly when a rank-3 Wf exists (E2 reduces to E1). Not a derivation of dim 3.

## Results (exact, sympy, run 2026-12-13)
- P-E6a held: all five coefficients (SU3^3, SU3^2Y, SU2^2Y, Y^3, grav) are 0 for R+Rbar, and the mirror generation's coefficients equal minus the generation's. Doublet counts stay even.
- P-E6b held: solutions are (Y_L,Y_d,Y_e,Y_u) = (-3,-4,6,2)Y_Q and (-3,2,6,-4)Y_Q, the same up to u<->d.
- P-E1a held: Hecke and braid zero for N=2,3; commutant dims 20 and 165 (sum of squared Schur-Weyl dimensions 16+4 and 100+64+1).
- P-E2 is by construction, not a finding; it adds no new object.

## What this means
- E6: exclusion must come from the braid side (framing/twist or chirality grading), not from anomalies. Not attempted here; the chirality-markers note says mirror = antiparticle in the current ruling, so a mirror generation may be identified with antiparticles rather than excluded. Open.
- E1/E2: nothing here supplies dim V = 3; the probes only confirm the arithmetic the corpus already states.

## Exhaustion ledger (the "number of terms" request)
Exhaustion cannot be shown by counting beans. What is countable, measured 2026-12-13 on the beans mount: 138 beans tagged `8f-*` (41 completed, 2 in-progress, 1 scrapped, 94 todo; colour 16, flavour 17, generations 8). Routes to a 3-dimensional fibre in `qou-8p1x`: 7 listed; 2 excluded scope-(b); 2 live (multi-fibre groupoid, Bruhat gated on `qou-8p1j`); 1 live-but-imported (G2 stabiliser); 1 unearned import. A claim of exhaustion needs a classification statement with a cited invariant (for example: every rank-3 fusion datum compatible with Hecke at generic q has a stated form). None is proved. Recommended next probe: classify unitary or Hecke-type fusion categories of rank 3 with a simple generating object of dimension [2]_q-type, against the Ostrik rank-3 classification (to be fetched; arxiv.org was blocked in earlier sessions).

## Update 2026-12-13 (later): literature grep and the rank-3 reading
Correction: the "number of terms" request means the number of Standard Model Lagrangian terms and operators, owned by another thread (27 renormalisable, 1 at dimension 5, 59 at dimension 6 for one generation, per the coordinator). The route-count ledger above is not that and should be read only as a bean tally.

Full-text grep of `library/*/sections` and `*/ocr` (2026-12-13): held and relevant are `arxiv-2311.15631v3` (connected etale algebras in pre-modular fusion categories up to rank three), `arxiv-0904.1556v2` (Baez-Huerta, algebra of grand unified theories, relevant to E6 and generation content), `arxiv-math-0502018v2` (Bichon, De Rijdt, Vaes; ergodic coactions and monoidal equivalence), `9305356` (left-right symmetric models, vector-like content), Ostrik in 34 documents, Etingof in 53. Wenzl and Tuba-Wenzl were not located by name; not held as far as this grep shows.

Rank-3 fusion reading (scope-(a), argument only, no probe run): finite-rank fusion categories need q a root of unity, while q_0 is real and above 1, so the Ostrik-style rank-3 classification does not apply to the framework's fibre. At generic q the Hecke quotient with a 2-dimensional End(V x V) is, per PR 12550, parameterised by a free N (z_N = q^N/[N]_q), so "dim V = 3" is exactly one free parameter and E1 is the question of why N = 3. This repeats the corpus reduction and does not close E1. A classification with a cited invariant would need the Tuba-Wenzl or Wenzl result fetched first.

E6 braid side: not yet attempted. Next step is a preregistered test of whether the twist or chirality grading separates a generation from its mirror, using the existing chirality-markers ruling.
