# Review of the unprocessed qou-private PDFs, part 1 (items 1 to 33)

Issue: litlfred/qou#12180. Slice: rows with `third = 1` of
`docs/audits/2026-12-05-uploads-unprocessed-99.csv` (qou PR 12175). Sources are the PDFs in
litlfred/qou-private `uploads/`. Date 2026-12-05.

## Literature section (what was searched first)

Before reading, each file was checked against `folio/references/`, `library/`, `docs/audits/` and
`docs/external/`. Result: all 33 already have a bib entry, and 27 already have a `library/<key>/`
stub (`candidates.json`, licence, referenced.json, no full text). The Inventory flagged them as
"not byte-identical to an ingested document" because the library holds stubs, not these PDFs.
Prior intake documents already cover 14 of the 33:
`docs/external/2026-12-04-qehrhart-crystals-tetrahedra-intake.md` (Chapoton, Taylor-Woodward,
Costantino, Chen-Engel-Glotzer, Kuniba-Okado, Kuniba-Okado-Yamada, Bonzom et al., Dupuis et al.)
and `docs/audits/2026-12-04-bost-connes-and-rh-literature-intake.md` (Lewis-Zagier,
Bruggeman-Choie-Diamantis, Bettin-Conrey, Kaneko-Kurokawa-Wakayama, Wakayama-Yamasaki, Manin).
The other 19 (marked NEW below) had no prior review. Only `cook2011` carries an `ACCESS` line;
the other 32 bib notes lack one (follow-up, see the end).

## Depth of reading (honest)

Read in the extracted full text with targeted passages: Cook 2011, Cook 2013, Schunck-Dudek,
Tagami et al., Sandulescu et al., Lusztig (contents, weight function, dihedral and quasisplit
chapters), Taylor-Woodward, Chen et al., van Meel et al. Read at abstract, contents and keyword
depth only: the other 24. A "no gap" verdict on those is a scope-(a) statement ("I found nothing
in the text I read"), not a proof of absence.

## Review table

Gap names follow the open list in the brief. Verdicts: USED (already cited in a block),
BENCHMARK (comparison data, never an input), BACKGROUND (structure we may cite), NONE (no open
gap), TEST (a preregistered test below).

| # | File | Citation | Topic | Gap it could bear on | Verdict | Next step |
|---|---|---|---|---|---|---|
| 1 | 0006227v3 | Beliakova-Blanchet 2000 | modular categories of types B, C, D from Kauffman polynomial | none (Type B fold is already Lusztig/Hecke side) | NONE (NEW) | light ingest only |
| 2 | 009117905000000341 | Bramson-Liggett, Ann. Probab. 2005 | stationary measures of exclusion processes in Z^d | none; statics of hard-core gas is the Ursell route, dynamics unused | NONE (NEW) | none |
| 3 | 0101270v1 | Lewis-Zagier, Ann. Math. 2001 | period functions of Maass forms | adelic mass tower already answered no (PR 12083) | USED, BACKGROUND | none |
| 4 | 0105047v2 | Rudyak, PL structures on TOP manifolds | TOP/PL classification | none | NONE (NEW) | none |
| 5 | 0206171v2 | Kaneko-Kurokawa-Wakayama 2002 | q-Bernoulli route to zeta(-k) | RH map step 5 only | USED, BACKGROUND | none |
| 6 | 0207158v1 | Jaco-Rubinstein 2002 | 0-efficient triangulations | hyperbolic knots: tool for triangulating complements (SnapPy/Regina route) | BACKGROUND (NEW) | cite if a census derivation needs one-vertex triangulations |
| 7 | 0208154v2 | Lusztig, Hecke algebras with unequal parameters | weight function L(s), cells, J-ring | N30 weak braid parameter; two-parameter Hecke tower | TEST T4 (NEW to review, cited in type-b-folding) | T4 |
| 8 | 0305113v3 | Taylor-Woodward 2005 | 6j asymptotics, real q gives hyperbolic tetrahedra | hyperbolic knots / q-cell deficit | USED (q-cell-fcc-deficit-closed-form) | none; analytic part is Transcendental only |
| 9 | 0310033v1 | Schunck-Dudek 2003 | nuclear tetrahedral symmetry, magic N = 16, 20, 32, 40, 56, 70, 90, 112, 136 | shell gaps | TEST T2 (NEW) | T2 |
| 10 | 0503120v2 | Wakayama-Yamasaki 2005 | q-Hurwitz zeta integral representations | none beyond RH map | BACKGROUND | none |
| 11 | 0503226v3 | Rowell 2005 | unitary modular tensor categories from quantum groups | root-of-unity side only; our q0 is real | NONE (NEW) | none |
| 12 | 0509252v2 | Rouquier 2005 | q-Schur algebras, Hecke semisimplicity for reflection groups | none now; semisimplicity criterion might matter for N30 | BACKGROUND (NEW) | read with T4 |
| 13 | 0509530v2 | Ostrik 2005 | module categories over Rep SL_q(2), non-semisimple | none | NONE (NEW) | none |
| 14 | 0602199v1 | Ito-Terwilliger 2007 | q-tetrahedron algebra, irreps | q-tetrahedron bridge (cited 7 times) | USED | none |
| 15 | 0608694v1 | Ito-Terwilliger 2006 | distance-regular graphs and the q-tetrahedron algebra | graph spectra, spectral-duality thread | BACKGROUND (NEW) | pass to spectral-duality owner |
| 16 | 0611399v4 | Costantino 2007 | 6j volume conjecture | hyperbolic knots | USED (supporting) | none |
| 17 | 0806.0901v3 | Funk-Neubauer 2008 | tridiagonal pairs and the q-tetrahedron algebra | none | NONE (NEW) | none |
| 18 | 0809.1564v2 | Manin 2009 | cyclotomy, analytic geometry over F1 | group schemes (Habiro ring as F1 analytic functions) | BACKGROUND (covered in Bost-Connes intake) | none |
| 19 | 0809.1775v3 | van Meel et al. 2008 | 4d hard spheres, frustration of polytetrahedral order | tetrahedral packing vs FCC (4d crystal D4 is compatible, 3d tetrahedra are not) | BACKGROUND (NEW) | cite as prior art in the FCC-versus-tetrahedra remark |
| 20 | 10.2977-prims-1145475444 | Habiro 2004 | cyclotomic completions | N=1 phase, Habiro ring | USED (core) | none |
| 21 | 1001.0586v3 | Chen-Engel-Glotzer 2010 | tetrahedron packing density 4000/4671 | q-polygon packing | USED, BENCHMARK (numerical optimality only) | none |
| 22 | 1101.4251v1 | Cook 2011 | Wigner nuclear Hamiltonian is an FCC lattice | bond length d, c(A), shell structure | TEST T1 (NEW) | T1 |
| 23 | 1111.0931v2 | Bettin-Conrey 2013 | period functions and cotangent sums | none | NONE (covered) | none |
| 24 | 1201.6593v2 | Mueger 2012 | survey of modular categories | none | NONE (NEW) | none |
| 25 | 1203.0779v1 | Sandulescu et al. 2012 | alpha-like quartet condensation, isovector pairing in N=Z | pairing scale and its A shape | TEST T3 (NEW) | T3 |
| 26 | 1208.1586v4 | Kuniba-Okado 2012 | tetrahedron and 3D reflection equations | star-triangle duality | USED | none |
| 27 | 1301.1844v2 | Chapoton 2016 | q-Ehrhart polynomials | q-ILP | USED (core) | none |
| 28 | 1301.3278v1 | Tagami-Shimizu-Dudek 2013 | projection method, tetrahedral states in Zr-108, 110 | shell gaps (same family as 9) | BENCHMARK (NEW) | with T2 |
| 29 | 1302.6298v3 | Kuniba-Okado-Yamada 2013 | PBW transition matrix = 3D R | KLR filter | USED | none |
| 30 | 1310.3338v2 | Cook 2013 | Quantum nucleodynamics: per-bond regression on the FCC lattice | bond share, second-neighbour sign, d | TEST T1 (NEW) | T1 |
| 31 | 1402.2323v1 | Bonzom et al. 2014 | deformed phase space, real q and hyperbolic triangles | exposition only | USED (supporting) | none |
| 32 | 1403.7482v1 | Dupuis-Girelli-Livine 2014 | deformed spinor networks | none | NONE (tangential, already recorded) | none |
| 33 | 1404.6718v1 | Bruggeman-Choie-Diamantis 2018 | holomorphic automorphic forms and cohomology | RH map | USED | none |

Headline: **no paper in this slice closes a gap.** Four could supply a falsifiable comparison
(T1 to T4). The two Cook papers and the tetrahedral-nuclei pair are the only ones touching the
nuclear gaps directly, and both are phenomenological, so they enter as comparison data only.

## What the useful papers actually say

**Cook 2011 and 2013 (rows 22, 30).** The nuclear shell labels (n, j, m, s, i) are in bijection
with FCC sites by explicit coordinate formulas (eqs. 2 to 10); that is Wigner 1937. Cook 2013 then
states a nearest-neighbour spacing of 2.026 fm. That value follows from the empirical density
0.17 fm^-3: a = (4/0.17)^(1/3) = 2.8655 fm, d = a/sqrt(2) = 2.0262 fm (computed here, matches the
paper). The QOU ruled bond length is d = 3/2 lambda_pi = 2.1207 fm (lambda_pi = 1.41382 fm), 4.7 %
above; the data-free fold value d* = 1.4746 lambda_pi (PR 12063) is 2.0848 fm, 2.9 % above. Cook's
multiple regression over 273 stable nuclei returns 2.733 MeV per first-neighbour bond, minus 1.172
MeV per second-neighbour bond, plus 0.592 per third. Those are fits (R^2 = 0.99999 with up to 80
free coefficients in Table 7) and carry no derivational weight; they are useful only as a diagnostic
of sign and size. The sign pattern (attractive, repulsive, weakly attractive) is the part worth
testing: it is a statement about the FCC site-pair sum that PR 11819 already computes.

**Schunck-Dudek and Tagami et al. (rows 9, 28).** Mean-field and macroscopic-microscopic
calculations give extra shell gaps for Td-symmetric shapes at N, Z = 16, 20, 32, 40, 56, 70, 90,
112, 136 (Z last entry 126). They come from 4-fold degenerate Td orbitals. They contain no
N = 50, 82 gap, so they do not supply the missing spin-orbit shell gaps (qou-jn4w). They do
overlap the production fold closures {4, 16, 40, 80, 140} at 16 and 40.

**Sandulescu et al. (row 25).** For isovector pairing in N = Z nuclei, a condensate of alpha-like
quartets (2n + 2p, T = 0, J = 0) reproduces exact shell-model pairing correlation energies within
1 %. That says the natural pairing unit is the four-body cluster, which is also the QOU tetra/alpha
unit. It is a benchmark for the shape of the pairing energy against quartet number, not a source
of the scale.

**Lusztig (row 7).** The weight function L(s) with v_s = v^L(s) is exactly the two-parameter
setting the weak/colour parameter question needs (colour q = t^3). The book gives cells and the
J-ring for B_n with unequal weights and the dihedral case I_2(4), whose cell decomposition changes
at special weight ratios. I did not verify at which ratios.

## Preregistered tests (written before any computation)

All are scope-(a) probes against the production model. No empirical value enters a formal proof,
nothing is wired, and a Conditional row would need a compiled Lean class first.

**T1, Cook lattice constants versus the FCC site-pair sum.** Hypothesis: the corpus FCC site-pair
sum at d = 3/2 lambda_pi (PR 11819) reproduces the signs of Cook's neighbour couplings (first
attractive, second repulsive, third weak). Procedure: from the production per-pair interaction,
sum separately over first, second and third neighbour shells of the FCC lattice for 40Ca, 104Pd,
209Bi site sets; report sign and size. Pass: signs (+, -, weak +) for all three nuclei without
changing any parameter. Fail: any sign mismatch. Null: a pure contact model gives zero beyond first
neighbours, which would also fail the second-neighbour sign. Also report the sensitivity of the
result to d = 2.0262 versus 2.1207 versus 2.0848 fm (three values, no choosing among them).
Bears on: bond length d and c(A), edge/bond share. Cook's d is empirical and cannot be an input.

**T2, Td orbit closures.** Hypothesis: counting complete Td-orbit shells of FCC sites around the
tetrahedral hole reproduces some of {16, 20, 32, 40, 56, 70, 90, 112, 136}. Procedure: enumerate
Td orbits (sizes 1, 4, 6, 12, 24) of sites in taxicab order, list partial sums at orbit boundaries,
count matches to the nine targets per species. Pass: at least 5 of 9 targets matched with sums
that are multiples of 4. Null: chance coincidence among multiples of 4 up to 140 (35 values, 9
targets), compute the expected match count and the exact hypergeometric p-value first. A match to
16 and 40 alone is already known and does not count. Bears on: shell gaps. Expected to fail for
50 and 82; the paper does not claim them.

**T3, quartet versus pair shape of the pairing energy.** Hypothesis: a pairing term that is
quartet-based (energy per quartet, saturating) reproduces the A dependence of the required
pairing strength c(A) (bins 18, 34, 22 from PR 12132) better than a pair-based term. Procedure:
for the production pair level G = dim_q(27) eps / A, compute the exact degenerate-level isovector
(SO(5)) pairing energy at N = Z = 2 n_q for the occupation pattern of each A bin, and compare the
rank order low, high, low of the bin means against c(A). Pass: rank order and a mid-bin bump
reproduced with no new parameter. Null: any single-peaked function of filling matches that rank
order, so also run a generic one-humped control and require the quartet form to beat it. Bears on:
pairing scale b_pair:eps:E0 shape only. The scale stays the U-1 choice.

**T4, unequal-parameter Hecke check for N30.** Hypothesis: for the dihedral Hecke algebra of type
B_2 with weights L(s_1) = 1, L(s_2) = 3, the two mixed pair channels have equal Plancherel
weight, which is what makes the weak parameter t^3 degenerate with the colour channel. Procedure:
compute the Plancherel measure of H(I_2(4); 1, 3) and of H(I_2(4); 1, 1) from Lusztig's chapter 7
and compare the two mixed channels in each. Pass: equality at 1:3 and not at 1:1. Fail: equality in
both or neither. Bears on: N30 weak parameter, which stays unstated until the owner rules.

## Reporting

Immediate-report candidates: none close a gap. T1 and T4 are the two with a plausible chance of
changing a current statement (second-neighbour sign; weak parameter degeneracy).

## Follow-ups (not done here)

1. Add an `ACCESS` line to the 32 bib notes without one (licences unverified, container proxy
   blocks arxiv.org). Done in this PR only for the five nuclear and Hecke items (Cook 2013,
   Schunck, Tagami, Sandulescu, Lusztig); the rest need a bulk edit with a bib regeneration check.
2. Run T1 to T4 once the owner agrees; each is cheap (T4 an exact computation; T1 reuses the
   PR 11819 site-pair code).
3. Pass row 15 (distance-regular graph spectra) to the spectral-duality thread (PR 11988).

---

# Part 2 (follow-up): the four tests run, ACCESS lines, full-text pass

Probes: `computations/probes/uploads_review_part1/` (`t4_lusztig_b2.py`, `t2_td_orbits.py`, with
`.out.txt`). Exact arithmetic (sympy, Fraction); no float64 in a result. Nothing is wired.

## Correction to Part 1 before the results

Part 1's T1 said the neighbour-shell sum "reuses the PR 11819 site-pair code". That was wrong.
PR 11819 is the **Coulomb** site sum (`coulomb_lattice_strand_sum`), a point-charge-type pair sum
with no neighbour-shell strong interaction. The production binding is a contact count (edges,
faces, tetrahedra), not a per-neighbour-shell pair energy, so the sign test "first attractive,
second repulsive, third weak" has no production quantity to be compared with. **T1 as
preregistered is not runnable.** The part of T1 that is runnable (the spacing d) was run.

## Results

**T1 (spacing only). Cook's d lies inside the Coulomb-needed window.** Cook's nearest-neighbour
spacing 2.0262 fm is 1.4332 lambda_pi (lambda_pi = 1.41382 fm). The Coulomb site-sum audit
(`2026-12-05-coulomb-site-sum-heavy-drift.md`, PR 11819) finds the spacing the mirror pairs need is
1.37 to 1.45 lambda_pi with the smeared charge arm and 1.51 to 1.63 with point charges. The ruled
3/2 lambda_pi sits between the two windows (above the smeared one, just below the point-charge one); the fold value
d* = 1.4746 lambda_pi (PR 12063) lies in the smeared window's upper side. Cook's 1.4332 is inside
the smeared window. Reading: two independently empirical numbers (nuclear density 0.17 fm^-3, and
the Coulomb mirror displacements) agree on d near 1.43 lambda_pi, 4.5 % below the ruled 3/2. This
is comparison data only: both depend on measured quantities, so neither can fix d, and choosing
the arm that lands closer is selection. It does tell the Coulomb d* work (PR 12131/12152) that
the empirical bracket is [1.37, 1.63] lambda_pi from Coulomb alone and 1.43 from density alone.
Verdict for rows 22 and 30: unchanged (BENCHMARK), with this number recorded.

**T2 (Td orbit closures). Fails.** Orbits of Td on FCC sites around (1/2,1/2,1/2) have sizes 4, 12,
12, 12, 4, 24, ... Cumulative counts at orbit boundaries up to 140:
Euclidean order 4, 16, 28, 32, 44, 68, 80, 92, 104, 116, 140, hitting 2 of the 9 Td-magic numbers
(16, 32); taxicab order 4, 16, 28, 40, 44, 56, 80, 92, 104, 116, 140, hitting 3 (16, 40, 56). The
preregistered pass was at least 5 of 9. A random-orbit-order null gives a mean of 1.4 matches, so
3 is not distinguishable from chance given the 9-in-35 base rate. The Td-magic numbers are about
single-particle level degeneracy, not about site counting, so this was a weak test. Nothing about
N = 50, 82 changes. Verdict for rows 9, 28: BENCHMARK, no gap closed.

**T3 (quartet versus pair shape). Not evaluable as preregistered.** The pass criterion needs a map
from each A bin (PR 12132) to a shell occupancy, which the preregistration never defined. I did not
invent one. The exact degenerate-level isovector solution is not computed here. Status: open, and
a defect of my preregistration, not a result. Verdict for row 25 stays BENCHMARK; the useful
content is the 1 % quartet-condensate accuracy as a target a future pairing term must be compared to.

**T4 (unequal-parameter B2). Hypothesis as written fails, corrected reading holds by symmetry.**
Exact Plancherel weights for the Hecke algebra of I2(4) with v_1 = x, v_2 = x^r:
- r = 1: the two mixed one-dimensional channels have equal weight x^2 / (2 (x^2+1)^2).
- r = 3: weights x^10 / ((x^2+1)^2 (x^4+1)(x^4-x^2+1)) and x^2 / (same), ratio x^8, not equal.

My preregistered pass ("equal at 1:3, not at 1:1") was a misreading of the N30 note, which says the
mixed channels coincide **when the weak parameter equals the colour parameter**, i.e. r = 1. That
is what the computation gives, and it is forced by the s_1 <-> s_2 symmetry at r = 1, so it adds no
information beyond the symmetry. What it does add is the explicit weights, which show the channels
separate by the factor x^8 at 1:3. So if the weak braid parameter is the colour parameter, N30's
mixed channels are degenerate; if it is any unequal Lusztig weight, they are not. The choice is
the owner's, as before. Verdict for row 7: BACKGROUND with the explicit formula, no gap closed.

## ACCESS lines

Added to the remaining 27 bib notes (and the matching `references.bib` lines): licence unverified,
PDF held only in private qou-private `uploads/`, no full text in public qou, citation only. All 33
now carry the line. The bib check script could not run here (platform not installed).

## Full-text pass over the 24 abstract-only papers

Extracted full text of each was scanned for the gap vocabulary (nucleus, binding, pairing, shell,
magic, Coulomb, fine structure, quark/lepton/generation, icosahedron/Bring, figure-eight and
hyperbolic, group scheme, beta decay, Hopf), and the introduction and every hit with context were
read. This is a keyword-and-context read, not a line-by-line read of the 3.9 MB; a result needing a
specific lemma deep in a proof would be missed.

- **Zero hits on every nuclear term** (nucleus, binding, magic, Coulomb, beta decay, neutron,
  proton) in all pure-mathematics papers: rows 1, 2, 3, 4, 5, 6, 10, 11, 12, 13, 14, 15, 16, 17,
  18, 20, 23, 24, 26, 27, 29, 32, 33. The only "nucle" strings are "Nuclear Phys. B" in reference
  lists and "nucleation" in row 19.
- **Row 16 (Costantino) changes one thing.** Its introduction states that Kashaev's volume
  conjecture has been checked for the figure-eight knot and the Borromean link, and proves the 6j
  growth rate equals twice the volume of a hyperbolic truncated tetrahedron (Thm 1.2). That is
  prior art for why Vol(4_1) and Vol(Borromean) appear in the mass relations: volume is the
  large-colour growth rate of quantum invariants at roots of unity. QOU evaluates at real
  q0 = 1.11, so this supports the form, not the number; verdict stays USED/BACKGROUND, but cite it
  where the volume terms are introduced, and say the root-of-unity regime differs.
- **Row 18 (Manin).** "Group scheme" occurs in the text only through F1 geometry (121 hits are the
  string F1). It treats roots of unity as the analytic F1 functions; no group-scheme statement
  that bears on the generation or gauge-group gap.
- **Row 12 (Rouquier).** Contains an isomorphism-invariance statement under field automorphisms
  acting on Hecke parameters and a semisimplicity criterion for complex reflection groups. Possibly
  relevant to whether q -> q^-1 and Galois conjugates give isomorphic towers; not evaluated.
- **Row 19 (van Meel).** Confirms the 3d fact the FCC-versus-tetrahedra remark needs (tetrahedral
  order cannot tile 3d, and the 4d crystal is compatible with its densest Voronoi cell). Numerical
  simulation; prior art only.
- **Rows 2 and 4** (exclusion processes, TOP/PL): no connection to any open gap found.

No verdict in the Part 1 table is changed except the Costantino note and the T-results above.
