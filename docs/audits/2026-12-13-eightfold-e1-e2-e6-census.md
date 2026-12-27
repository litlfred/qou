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

## Round 2 results (exact, run 2026-12-13 after the preregistration commit)

Probe `computations/probes/eightfold_e1_e2_e6/e6_twist_mirror_e1_diquark_probe.py`, output beside it. All five predictions held.

| prediction | result |
|---|---|
| P-E6c | 15 no-mixed-sign twist patterns per handedness; their `Q = T/3` multiset equals the LH charge multiset of one SM generation exactly |
| P-E6d | both multisets are invariant under `Q -> -Q`; the mirror generation's LH charges equal the generation's |
| P-E6e | one neutral pattern per handedness; generation + mirror needs 2, generation + vector-like `5 + 5bar` needs 3 |
| P-E6f | `<lambda, lambda + 2 rho>` equal on dual pairs: 3/3bar 8/3, 6/6bar 20/3, adjoint 6 |
| P-E1b | among `N = 2..12`, `[N][N-1]/[2] = [N]` only at `N = 3`, symbolically and at `q = 11/10` |

### What E6 now is (scope stated per the refuted/open discipline)

- **Charge cannot do it.** Electric charge, read as strand twist, is blind to the difference between a generation and its mirror (P-E6d), and so is the module twist (P-E6f). This is a structural fact about the SM charge content, not about the braid model: QED is vector-like, so the LH charge multiset is symmetric.
- **Counting excludes sharing a level, scope (b) with a named invariant.** Under the twist reading with the no-mixed-sign rule, a crossing level holds exactly 15 LH states with exactly one neutral pattern (P-E6c, P-E6e). So no level can hold a generation together with its mirror, or a generation together with a vector-like `5 + 5bar`. The invariant is the count of neutral patterns, 1. This is conditional on the twist reading and the no-mixed-sign rule, both premises of `TwistChargeAnomalyReduction.lean` and of Bilson-Thompson et al., not derived.
- **What counting does not exclude, scope (a).** A whole mirror generation, or vector-like matter, on a level of its own, above the three generation levels. Whether a level carries generation or mirror labels is fixed only by the `T3` strand weight, which the two-marker ruling imports as a module datum. So E6 reduces to one premise: the `T3` assignment is the same on every crossing level, and no level beyond the third hosts fermions. Neither is derived. E6 stays open, now narrowed to that premise.

### What E1 now is

`Λ²V ≅ V*` (the antisymmetric two-quark channel is the antiquark) forces `N = 3`: an isomorphism equates quantum dimensions, `[N][N-1]/[2] = [N]` gives `[N-1] = [2]`, and `[n]_q` is strictly increasing in `n` for `q > 1` (`[n+1] = q[n] + q^(-n) > [n]`). Conversely at `N = 3` the isomorphism holds up to the determinant twist (`Λ^(N-1)V ≅ V* ⊗ det` in Rep `U_q(gl_N)`; Kazhdan-Wenzl, not held in `library/`, cited by name only). This replaces "why N = 3" with "why is the diquark channel the antiquark", which the braid side might reach through the crossing-reversal antiparticle and the `-q^{-1}` Fermi channel of the bond word (`BondWordFermiChannel`). It is a restatement, not a derivation; the minimal-`N` reading ("smallest `N` whose fundamental is not self-dual", with PR 12550's self-duality forcing `N = 2` for the weak doublet) would be a selection rule and is not adopted. No Lean was written for this round; the one inequality used is elementary and the probe checks it exactly.

Next steps (judgement): (1) test on the braid side whether the 2-strand `-q^{-1}` channel of a quark strand matches the mirrored single strand under the corpus trace (a falsifiable `Λ²V ≅ V*` check), preregistered first; (2) formalise P-E1b in Lean over an ordered field; (3) E8 and E9 from the census, not started.

## Round 3 (2026-12-27): braid-side test of Λ²V ≅ V*, preregistration (committed before the probe exists)

Context: P-E1b is now Lean (`QOU.EightfoldWay.DiquarkAntiquarkQDimForcesThree`, PR #20654): equal quantum dimensions of `Λ²V` and `V*` force `N = 3`. Equal dimensions are necessary, not sufficient. This round tests the isomorphism itself on the braid side, through invariants a dimension count cannot see.

Set-up (exact, `Fraction`, no measured input). Jimbo's `Ř` on `C^N ⊗ C^N` with eigenvalues `q, −q⁻¹` (the corpus Hecke normalisation, `σ` = positive crossing). `p₋ = (Ř − q)/(−q⁻¹ − q)` projects onto the `−q⁻¹` (diquark) channel `W = Λ²V`. The cable of `σ₁` with colour `W` on both strands is `σ₂σ₁σ₃σ₂` on four strands. Quantum trace `qtr` with the diagonal weight `K` that makes `qtr₂(Ř)/[N]` the curl (the probe asserts that `K` is the Markov one by checking `J_V(unknot) = 1` from both `σ₁` and `σ₁⁻¹`). Unframed coloured invariant of the closure of `σ₁ⁿ`:

    J_W(T(2,n)) = θ_W^{−n} · qtr(Ř_{WW}ⁿ (p₋⊗p₋)) / dim_q W,   θ_W = qtr(Ř_{WW}(p₋⊗p₋)) / dim_q W,

and the same with `V` on two strands. If `Λ²V ≅ V*` as braided objects up to an invertible scalar twist (`Λ^{N−1}V ≅ V* ⊗ det`, and `det` only shifts framing), then `J_{Λ²V}(K) = J_{V*}(K) = J_V(K reversed) = J_V(K)`, the last because torus knots are invertible.

Predictions, at `q = 11/10` and `q = 7/5`, knots `T(2,3)` and `T(2,5)`:

- P-E1c (consistency): `J_V(unknot) = 1` from `σ₁` and from `σ₁⁻¹` for `N = 2, 3, 4`; `J_{Λ²V}(unknot) = 1` likewise.
- P-E1d (the test): `J_{Λ²V}(T(2,n)) = J_V(T(2,n))` holds at `N = 3` and fails at `N = 2` (where `Λ²V` is one-dimensional and `J = 1`) and at `N = 4`.
- P-E1e (orientation, not crossing reversal): at `N = 3`, `J_{Λ²V}(T(2,3))(q) ≠ J_V(T(2,3))(q⁻¹)`. So the antiquark colouring is the orientation reversal of the quark colouring and not its mirror. If this held with equality the "antiparticle = crossing reversal" marker would be enough on its own; the prediction is that it is not, and the dual weights of the 2026-12-07 ruling are needed.

What a pass shows (scope stated in advance): the diquark channel of the braid R-matrix behaves as the antiquark exactly at `N = 3` on these invariants. It does not derive `N = 3`: the test takes `N` as input. A failure of P-E1d at `N = 3` would be a scope-(a) negative for this reading of E1.

## Round 3 results (exact, run 2026-12-27 after the preregistration commit 5713aba0aa5)

Probe `computations/probes/eightfold_e1_e2_e6/e1_diquark_antiquark_braid_probe.py`, output beside it. All three predictions held. The Markov weight was selected by the curl test, not assumed: `K = diag(q^{N−1−2i})`.

| prediction | result |
|---|---|
| P-E1c | `J_V(unknot) = J_{Λ²V}(unknot) = 1` from `σ₁` and `σ₁⁻¹`, all `N`, both `q` |
| P-E1d | `J_{Λ²V} = J_V` on `T(2,3)` and `T(2,5)` at `N = 3` (e.g. `q = 11/10`, trefoil: both `2607688810000/3138428376721`); at `N = 2` `J_{Λ²V} = 1 ≠ J_V`; at `N = 4` they differ |
| P-E1e | at `N = 3`, `J_{Λ²V}(T(2,3))(q) ≠ J_V(T(2,3))(q⁻¹)` (`q = 7/5`: `4296750625/13841287201` against `−9300395951/244140625`) |

### What this means (scope)

- On these invariants the diquark channel of the corpus R-matrix behaves as the antiquark at `N = 3` and only there among `N = 2, 3, 4`. So the restatement of E1 ("why is `Λ²V` the antiquark") is consistent on the braid side, not only in dimension count.
- The antiquark colouring is the **orientation reversal** of the quark colouring, not its mirror (P-E1e). Crossing reversal alone does not produce the antiquark; the dual weights of the 2026-12-07 antiparticle ruling are needed. This agrees with that ruling and adds a computed check of it.
- E1 is **not** closed. The test takes `N` as input; it confirms that `N = 3` is where `Λ²V ≅ V*` holds, but does not derive from the braid axioms why the diquark channel must be the antiquark. Two knots and two values of `q` are evidence, not a proof of the isomorphism; the isomorphism itself at `N = 3` is the classical `Λ²V ≅ V* ⊗ det` (cited by name in Round 2).
