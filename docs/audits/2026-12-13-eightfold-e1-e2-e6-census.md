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

## Round 2 (Opus takeover, 2026-12-13): preregistration, written and committed before the probe exists

Literature read first. `library/0603022v2` (Bilson-Thompson, Markopoulou, Smolin, *Quantum gravity and the standard model*, pp. 7-8) is the prior art for the twist reading the corpus uses (`TwistChargeAnomalyReduction.lean`, `Q = T/3`): three-strand braids with single twists split as `V3 = V3^L ⊕ V3^R`, parity maps one to the other, and the rule "no mixed signs of twist" leaves 15 states per side, identified with the 15 left-handed Weyl fields of one generation, "with no place for a right-handed neutrino". Their SU(2)xU(1) action is put in by hand ("acting in the standard way"). Corpus markers used here: crossing reversal is the antiparticle and `T3` is a strand weight (two-marker ruling 2026-12-03, `WeakIsospinT3Grading.lean`); antiparticle is the CP image, dual weights plus mirror (ruling 2026-12-07).

E6 braid-side test. A *generation* is a set of left-handed (LH) Weyl fields; its *mirror* is the set of LH fields in the conjugate representations. Predictions:

- P-E6c (count): strand twists in {-1,0,1}^3 with no mixed signs give exactly 15 patterns per braid handedness; the multiset of `Q = T/3` over them equals the LH charge multiset of one SM generation.
- P-E6d (charge blindness): that multiset is invariant under `Q -> -Q`, and the LH charge multiset of the mirror generation equals the generation's. So electric charge (strand twist) cannot tell a generation from its mirror; they differ only in the `(T3, Y)` labels.
- P-E6e (room): each handedness has exactly one neutral pattern. So one level of 15 states cannot hold a generation plus its mirror (30 LH fields) or a generation plus a vector-like `5 + 5bar` (17 LH fields, two of them neutral). Exclusion at a level then holds exactly when the `T3` assignment on that level is the generation one, never the mirror one; the twist data does not fix which.
- P-E6f (module twist): the ribbon twist `theta_lambda = q^(<lambda, lambda + 2 rho>)` takes the same value on an sl3 weight and its dual (checked on the fundamental, adjoint, symmetric square and antisymmetric square), so the module twist cannot separate a state from its charge-conjugate either.

E1 restatement. In the type-A Hecke family at generic real `q > 1`:

- P-E1b: `dim_q Λ²V = [N][N-1]/[2]` equals `dim_q V* = [N]` iff `N = 3`; equivalently `Λ²V ≅ V*` (diquark = antiquark) holds only at `N = 3`. Prediction: true for all integer `N >= 2` checked symbolically, so E1 is equivalent to deriving "the antisymmetric two-quark channel is the antiquark" on the braid side. This restates E1; it does not close it.
