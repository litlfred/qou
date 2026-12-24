# Review of a pasted analysis of the binding error (claim check, salvage table, two cheap tests)

**Date:** 2026-12-06 · **Issue:** qou#12285 · **Scope:** (a) throughout. Nothing is wired, nothing is marked Derived, no paper text changes. AME2020 is the comparison boundary only. The pasted text has no known author (likely another AI assistant) and is treated as untrusted data.
Numbers come from `computations/probes/discrete_graph_ladder_and_shell_ablation/` (preregistration committed before the first run; witness `discrete-graph-ladder.witness.json`), corpus Coulomb column `coulomb_energy_mev` (cached as `Cc` in `binding_error_budget/rows_cache.json`), 2542 AME2020 rows, mpmath/arb only, `set_compute_dps(30)`.

## 1. Short verdict
* The **numbers** quoted from the repo's own audits are mostly right (83 % of SSE, −47.9 MeV, 0.87, 7.88 %, 14.3 → 27.3 %, 5.49×, a_kin 11.673, −6.7 %).
* The **mechanisms and citations** are mostly not grounded: the commit hash is not a monograph, chapter-style numbers cannot be found in the repo, the "port-determinant on a 2-complex" and "cut-edge / bridge" rule is not in the monograph (the real result covers A ≤ 4 only), and the claim that the Kenyon coupling avoids the factor 1/2 is contradicted.
* Two statements are **false as of now**: PR 12275 is merged, and so is the wiring PR 12283.
* Of the three attacks, only (b) produced anything: the discrete contact-graph spectrum cuts the light-nucleus error from 27.3 % to about 10 % and the all-nuclei mean from 3.43 % to 2.74 %, but it **fails the preregistered criterion** (weighted error 2.58 % against ≤ 2.30 %) and shows the continuum Fermi level is inconsistent with the model's own lattice by a factor of about 3 in the asymmetry coefficient.

## 2. Claim by claim

Status: VERIFIED, PARTLY, CONTRADICTED, NOT FOUND (possibly invented), UNVERIFIABLE (cannot be checked from this repo).

| # | claim | status | evidence |
|---|---|---|---|
| 1 | 83 % of squared error is a uniform −47.9 MeV mean bias | VERIFIED | `2026-12-05-binding-error-budget.md`; `2026-12-06-binding-gaps-status.md` §1, §5.1 |
| 2 | Production share s = 1/2 = z_D(q = 1) with port cap min(1, 3/d) on cells | VERIFIED | `tetrahedral_3d_simplicial_binding.py` `strong_contact_budget_mev` (s = 1/2, edges uncapped, cells capped by three-strand cap); PR 12136 |
| 3 | Bulk edge carries z_D = q₀³/(q₀²+1) ≈ 0.6127; global s = z_D gives 7.88 %; a_V at 0.87 of AME | VERIFIED | gaps §5.2, budget doc; 0.6127 is the bulk limit of the best share to 0.2 % (PR 12151) |
| 4 | "Twelve prior per-edge attempts failed" | PARTLY | gaps §4.1 has 12 table rows, but they are not 12 failed per-edge rules: 12136 is a derivation of the lone-edge value, 12238 is the best (underived) exponent, 12159 and 12140 are title-only. The repo's own summaries say six (§1) and seven (§6.1) |
| 5 | s is "really the split of holonomy weight between edges and cells", which no per-edge rule can see | PARTLY | the repo says the same in words (gaps §4.1 lesson); no proof, a Reading |
| 6 | PR 12275 "not yet merged, should not be merged with the continuum ladder" | CONTRADICTED | `gh`: 12275 merged; wiring PR 12283 ("Pauli ladder on uncapped edge share, light nuclei regress") also merged, with the light regression stated in its title |
| 7 | Light A ≤ 20 14.3 % → 27.3 %; weighted 1.98 % | VERIFIED, reproduced | arms E and LE of my probe: light 14.31 → 27.32, all-weighted 1.975, mean 3.432 |
| 8 | Ladder spacing d_A = 8ε_F/(3A) "built on R = λ̄_π A^{1/3}", a_kin = 11.673 MeV | PARTLY | a_kin = ε_F/3 = 35.0196/3 = 11.673 ✓; but the ladder uses the FCC radius r₀ with bond length b = (3/2)λ̄_π (module docstring of `pauli_ladder_conditional.py`: "was λ̄_π"), not R = λ̄_π A^{1/3} |
| 9 | Wigner cusp 5.49× AME | VERIFIED | `2026-12-05-asymmetry-shortfall-ladder-and-shape.md` P4 |
| 10 | The cusp arises because the ladder "double-counts the \|N−Z\| kink" on top of quartet packing | CONTRADICTED | same audit, P4: the ladder is a T_z² term and does not touch the cusp; the model cusp comes from the cells (−21.5 of −25.6 MeV in c₂A) |
| 11 | Replace T_z² by T(T+1) (SU(4) Casimir, "Prop 13.3.2 / 13.22.9") | UNVERIFIABLE | numbers are not in the repo; for ground states T = \|T_z\| so T(T+1) = T_z² + \|T_z\|, the linear piece is the standard Wigner term. The size would be a new coefficient: derivation missing |
| 12 | Symmetry energy has a surface part a_sym(A) = a_vol/(1 + κA^{−1/3}); model coefficient falls with A while AME rises | PARTLY | the model's c₂A falls (−44.2 → −16.1) and AME's rises (−75.2 → −102.7), gaps §6.2, PR 12273 P3 failed monotonicity; the literature form (Myers–Świątecki / Danielewicz) is not held: no match for Strutinsky, liquid drop or surface symmetry in `library/INDEX.md`, nothing in `folio/references/` |
| 13 | ShellTerm adds +6.7 % to SSE outside A = 16..20 | VERIFIED (direction), refined | budget doc: switching the shell off lowers SSE by 6.7 %, mean 6.11 → 5.95 %. On the best arm see test (c): effect is small and base dependent |
| 14 | "Commit 2e189c8e9 of the December 5 monograph" | CONTRADICTED | the hash exists but is `Merge #11518: Strangler merge-queue block ruling + skills (docs only)` (AGENTS.md, owner-rulings, two skills). It contains no monograph content |
| 15 | Theorem 7.4.6, Props 7.4.4 cl. 5, 14.3.15, 14.3.17, 14.4.4, Conj. 14.3.16, 17.6.1, 13.3.2, 13.22.9 by number | UNVERIFIABLE | chapter-style numbers are generated by the build; a repo-wide search for the strings finds only library papers. Content exists under labels, see rows 16 to 22 |
| 16 | K₃ has F/β₁ = 1, K₄ = ∂Δ³ ≅ S² has F/β₁ = 4/3 | VERIFIED | `2026-12-01-k4-colour-tower-and-yekutieli-hinge-fold.md` (`k3_vs_k4_facet_cycle_dichotomy`); β₁ = E + 1 − V = 3 for K₄ |
| 17 | F/β₁ = 4/3 "explains" the ⁸Be over-binding and ⁴He under-binding | NOT FOUND | that audit uses 4/3 for a two-terminal conductance in a different (Kron) model; no document links it to 8Be |
| 18 | Kirchhoff–Tellegen port determinant, open chain P₃ sub-additive, closed K₃/K₄ super-additive | VERIFIED, scope A ≤ 4 only | `QOU/Nuclear/KirchhoffTellegenLightBinding.lean` (header, sorry-free, §3–4): det(I + G_{P₃}) = 1 + g₁₂² + g₂₃² (no cross term), b₃(P₃) ≈ −0.0887 MeV; K₃ at k² = 2; K₄ = 1 + Σg² + Pfaffian². Conditional on class `KirchhoffTellegenPortReductionHypothesis`, whose non-vacuity witness is a ℚ model |
| 19 | The determinant "automatically interpolates s from 1 at small A to z_D in the bulk" and works as a state sum on the FCC complex | NOT FOUND | no state sum over a general complex, no `[2]_q^{χ_local}` face-gluing weight, no ln det statement in the block or the Lean; the A ≤ 4 model uses its own scale (35.89 MeV), not the production bond scale. Turaev–Viro appears in the corpus only as a hinge coupling η_TV and in a negative octahedral weight probe (`2026-12-05-octahedral-turaev-viro-weight.md`) |
| 20 | 2H −3.29 %, 3H +6.93 % from the port determinant | VERIFIED, with caveat | in the md block. These are the A ≤ 4 Conditional model with the quadrature k = √2 picked among k = 1 (−38.5 %), √2, 2 (+85 %); production gives 2H −48.8 %, 3H −29.8 % |
| 21 | A bridge edge (in no tetrahedron) is a cut edge with zero cyclic circulation, so it carries no Pfaffian boost | CONTRADICTED | measured on the production contact graphs (first A sites, radial order): A = 8: 18 edges, 7 in no tetrahedron, **0 in no triangle, 0 graph cut edges**; same at A = 12 (11), 16 (12), 20 (8), 24 (5), 28 (0). Every "bridge" edge lies in a triangle, so even the A ≤ 4 rule would give it a K₃ cross term |
| 22 | Bridge edges give an "unphysical +4.4 MeV attraction" | PARTLY | Δ₂ = B(⁸Be) − 2B(⁴He) = +4.39 vs −0.092 MeV is verified (PR 12225); that bridge edges carry it is PR 12229/12280's finding, not a derivation |
| 23 | FCC honeycomb "already contains" closures 2, 8, 20, 28, 50, 82, 126 via m_ℓ = 2(ℓ+1) and N(N+1) > 6 | PARTLY | `belt_major_shell_cap` encodes capacity 2, 6, 12, 8, 22, 32, … (cumulative 2, 8, 20, 28, 50, 82, 126) with that threshold and enters `belt_roof_bonuses`; but the contact graph itself closes at 4, 16, 28, 44, 68, 80 (radial) or 4, 16, 40, 80, 140 (layers), and N = 50, 82 gaps are not reproduced (bean qou-jn4w). The belt is a count, not the graph |
| 24 | Kenyon C_K = ρ(q₀−1)/2 lies in the (41/676, 4/53) Mayer–Jensen window "without an ad-hoc 1/2" | CONTRADICTED on the last clause | window (41/676 < C/ω < 4/53) and C_K inside it: VERIFIED (`FramingSpinOrbitBeltScaleBridge.lean`, `framing-spin-orbit-belt-scale.md`). But C_K = ρ·C_D with C_D = (q−1)/2: the half is inside it. PR 12145 found κ = q − 1 for the corpus operator, so (q₀−1)/2 is half of it and the factor 2 is an underived reading choice |
| 25 | Coulomb: fitted a_C = 0.447 MeV absorbs the strong deficit | VERIFIED | gaps §4.5 (6.11 → 4.23 %) |
| 26 | Pairing 0.06 % of SSE; keep scored on staggering | VERIFIED | budget doc, gaps §4.6, §6.6 |
| 27 | ²H, ³H are not a twist problem (issue 12117) | VERIFIED | gaps §4.7 |
| 28 | Beans qou-h1e0, brng, o16c, jn4w, mbfv, r6r0 | VERIFIED as ids | each occurs in 19 to 132 repo files in the matching role (state not read: beans not mounted) |
| 29 | Light-nucleus error caused by "applying a continuum Fermi gas to small clusters" | PARTLY, see test (b) | the discrete spectrum does repair the light class, so the diagnosis has support, but the repair is not through surface compliance as claimed |

## 3. Literature first
`docs/audits/2026-12-05-literature-and-gaps-table.md`, `2026-12-05-binding-literature-review.md` and `library/INDEX.md` hold nothing on Strutinsky shell corrections, surface symmetry energy or discrete-graph Fermi filling. The statements about "real nuclei" in the pasted text (surface symmetry form, Strutinsky definition) therefore rest on literature the corpus does not hold; they are comparison-side, never proof inputs. The one internal source used for test (b) is the corpus's own FCC Laplacian L = 12I − Adj, with continuum limit 2b²k² (`2026-12-03-coulomb-error-cartan-and-graph-circuit.md`, H1).

## 4. Test (b): discrete contact-graph ladder (preregistered)
Setup as in `PREREGISTRATION.md`: levels s₀·eig(M) on the contact graph of the first A production sites; s₀ = (ħc)²/(4 m_N b²) = 2.3050 MeV with b = (3/2)λ̄_π = 2.1207 fm (bulk scale shared with ε_F = 35.0196 MeV); GD: M = 12I − Adj (surface sites confined), GN: M = D − Adj; two particles per level. Checks passed first: graph edge counts equal the cached n_e for every A; arb eigenvalues (rigorous enclosure to A = 140, approximate beyond) agree at A = 130 to 4.9e-31; the LE arm reproduces PR 12275 (3.432 / 1.975 / light 27.32); my near-magic set has 974 rows, as in PR 12236.

| arm | all mean / weighted | light A ≤ 20 | medium | heavy A ≥ 60 (mean / weighted) | median signed, all |
|---|---|---|---|---|---|
| P (production) | 6.107 / 4.554 | 15.79 | 11.36 | 4.869 / 4.231 | −5.34 |
| E (share only) | 3.917 / 3.903 | 14.31 | 4.588 | 3.349 / 3.875 | +2.77 |
| LE (continuum ladder, PR 12275) | 3.432 / 1.975 | 27.32 | 5.949 | 1.977 / 1.781 | −1.46 |
| **GD** (Dirichlet graph spectrum) | **2.735** / 2.584 | **10.39** | 4.181 | 2.171 / 2.509 | +1.49 |
| **GN** (free-boundary graph spectrum) | **2.770** / 2.655 | **10.01** | 4.213 | 2.225 / 2.581 | +1.45 |

Preregistered predictions: **Q-b1 FAILED** (heavy weighted 1.781 → 2.509 / 2.581, not within 0.5). **Q-b2 FAILED** (I predicted only GN would help light; GD does as well). **Q-b3 FAILED** (a_lad band medians, 16–40 / 41–90 / 91–150 / 151+: GD 4.19, 3.01, 3.83, 3.79; GN 3.96, 3.39, 4.16, 3.67; not monotone; the continuum ladder is flat at 12.15, 11.87, 11.73, 11.69). **Pass criterion for "replaces the continuum ladder" FAILED** (light < 20 ✓, mean ≤ 4.00 ✓, but weighted 2.584 / 2.655 > 2.30).

What was learned, as observations (scope (a)):
1. The lattice dispersion at the actual filling is far from parabolic. On the FCC graph the (A/4)-th level sits at μ ≈ 10.7 (GD, A = 100 and 200) against 15.2 expected from ε_F/s₀, because the FCC band is skewed and flat near the top. That gives a smaller kinetic asymmetry coefficient, ≈ 3.8 MeV against ε_F/3 = 11.7 MeV. My prediction Q-b1 assumed the bulk limit of the spectrum is the Fermi gas; that is only the k → 0 limit.
2. So the continuum ladder's size is not what the model's own lattice gives. Using the lattice makes the ladder subtract about a third as much in the bulk, which moves heavy nuclei from −1.0 % to +1.8 % median (over-binding) and removes the light-nucleus regression (the light class is helped by the small ladder, not by a surface effect).
3. The mean error 2.735 % is the lowest of all arms. It is not evidence for wiring: the size has no free parameter, but which operator (GD or GN) and which degeneracy (two per level) is a choice, not derived, and the weighted error is worse than LE. Both stay diagnostics.

## 5. Test (c): shell ablation for A > 20 (preregistered)
Mean / weighted |error| % on all nuclei, with the shell kept, off for A > 20, off everywhere:

| base | shell kept | off for A > 20 | off everywhere | A > 20 class (kept → off) |
|---|---|---|---|---|
| P | 6.107 / 4.554 | 5.909 / 4.393 | 5.947 / 4.397 | 5.731 → 5.526 (mean) |
| E | 3.917 / 3.903 | 4.034 / 4.063 | 4.051 / 4.065 | 3.514 → 3.635 |
| **LE** | 3.432 / 1.975 | **3.336 / 1.948** | 3.331 / 1.948 | 2.505 → 2.405 |
| GD | 2.735 / 2.584 | 2.800 / 2.715 | not run | 2.438 → 2.505 |
| GN | 2.770 / 2.655 | 2.835 / 2.783 | not run | 2.489 → 2.557 |

* The P rows repeat PR 12236's experiment (not new). The LE row is new: ablation lowers both mean and weighted error on A > 20, so by the preregistered criterion it "helps", by 0.10 and 0.03 points. Q-c1 (|change| < 0.3) held, though the sign was not what the rationale in the preregistration expected.
* Q-c2 (near-magic worse without the shell): mixed. LE near-magic mean 5.414 → 5.372 (better), weighted 2.329 → 2.363 (worse).
* The sign depends on the base. On E, GD and GN the shell term helps and removal hurts. So "the shell term is harmful outside A = 16..20" is a property of the P and LE bases, where it compensates over-binding differently, and is not a robust finding. This is consistent with the double-counting question (qou-jn4w D13) staying open and gives no support for deleting the term.

## 6. Salvage table
| # | idea | source claim | exists in repo | duplicates a tried PR? | preregistered test and pass / fail | status |
|---|---|---|---|---|---|---|
| S1 | levels from the real contact-graph spectrum instead of ε_F | claim 29 / Attack 2 | probe in this PR; FCC L in `2026-12-03-coulomb-error-cartan-and-graph-circuit.md` | No (12110, 12273, 12275 all use the continuum ladder) | done: fails weighted criterion; **next preregistration**: add the ν = 4 spin-isospin degeneracy variant and score weighted error; pass = weighted ≤ 2.0 % with light < 20 % | tested, not wireable, no Lean class |
| S2 | 2-complex state sum / port determinant to replace the per-edge share | claim 19 / Attack 1 | A ≤ 4 determinants only | Partly (12242 cell exponent, 12251/12264 Tait words, 12267/12272 networks, octahedral TV weight) | needs a derived formula first; handed to the asymmetry thread, which asked for this check | missing derivation, stop |
| S3 | cut-edge rule for ⁸Be | claim 21 | counts in §2 row 21 | related to 12280 | falsified as stated: 0 cut edges at A = 8..28. Surviving fact: open chain has no cross term, a cycle has | dropped |
| S4 | shell ablation A > 20 | claim 13 / Attack 3 | PR 12236, budget doc, 12110 | Yes for P; LE row new | done, small and base dependent | closed, no change advised |
| S5 | Kenyon spin-orbit without a 1/2 | claim 24 | belt-scale block, PR 12145 | Yes (12145, 12192, 12210…) | none; the half sits in C_D | dropped |
| S6 | T(T+1) in place of T_z² for the cusp | claim 11 | P4 of the asymmetry audit | No | needs a derived coefficient for the \|T_z\| term; any fit is forbidden | missing derivation, stop |
| S7 | surface-symmetry A-shape a_vol/(1 + κA^{−1/3}) | claim 12 | none derived | No | κ must be derived from the corpus surface term; the literature form is not held | missing derivation, stop |
| S8 | graph-based Strutinsky residual instead of an imported folded-Yukawa | claim 13, Attack 3 | graph levels from S1 are now available | No | smooth part needs a definition that is not a fit; open | idea only |

## 7. Checks run
`scripts/nonexact-compute-audit.py --check` on the tree merged with main (8f02565f6): exit 1, but because of 39 NEW entries in other probe files already on main (a3_swave_spread, binding_error_budget, and others, none mine); **no entry names the new probe** (grep for `discrete_graph` is empty). No float64 and no four-digit float literal in the probe; precision set through `set_compute_dps`; files added by explicit path. Not run: `scripts/precision-gates.sh` (not needed for a probe that writes no production witness; the witness here is a diagnostic).
