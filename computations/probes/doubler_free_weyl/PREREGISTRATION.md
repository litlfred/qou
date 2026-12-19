# Preregistration: a doubler-free Weyl kinetic operator (SM-36 rows 5-10)

Date 2026-12-19. Follows PR 14091 (`QOU/Units/NaiveLatticeContinuum.lean`: the naive lattice Weyl
symbol has 2^d zeros, signed chirality sum 0, 16 species in d = 4) and the ledger refresh on
PR 15714 (`docs/audits/2026-12-19-sm-ledger-refresh.md`, rows 5-10: "no Weyl kinetic operator").
Committed alone, before any Lean or probe in this directory was written or run. Not blind: the
results below are textbook facts for the free field; the test is whether they can be stated
ring-first in this corpus and what premise they cost.

## Literature first

Read this session:
- Verbaarschot and Wettig, *Random matrix theory and chiral symmetry in QCD*, held as
  `library/arxiv-hep-ph-0003017v2`, sec. 5.2.1, pp. 32-33, eq. (99): the Nielsen-Ninomiya
  no-go; the Ginsparg-Wilson relation D g5 + g5 D = 2a D g5 R D as the way around it ("possible
  to get rid of the doublers even at finite lattice spacing without violating the
  Nielsen-Ninomiya theorem"); solutions by overlap, domain wall and perfect actions; GW
  eigenvalues lie on a circle.
- arXiv metadata checked (export.arxiv.org reachable today): Neuberger, *Exactly massless quarks
  on the lattice*, hep-lat/9707022 (the overlap operator); Kaplan, *A method for simulating
  chiral fermions on the lattice*, hep-lat/9206013 (domain wall).

Named from memory, not re-read: Nielsen-Ninomiya, Nucl. Phys. B185 (1981) 20 and B193 (1981)
173; Ginsparg-Wilson, Phys. Rev. D25 (1982) 2649; Luscher, Phys. Lett. B428 (1998) 342 (exact
chiral symmetry, chiral projectors with g5-hat = g5(1 - aD)); Hernandez-Jansen-Luscher, Nucl.
Phys. B552 (1999) 363 (overlap is exponentially local, not ultralocal, for 0 < m < 2r on smooth
gauge fields); Luscher, Nucl. Phys. B549 (1999) 295 and B568 (2000) 162 (abelian lattice chiral
gauge theory; the non-abelian measure is open in general).

Which hypothesis is broken: the overlap keeps locality (exponential), translation invariance
and hermiticity (g5-hermiticity) and replaces {D, g5} = 0 by the GW relation. A single Weyl
field is then the chiral projection of the doubler-free overlap Dirac field.

## Tests and predictions (Lean, `[Ring]` / `[CommRing]` first, ordered field only for signs)

- **W1 (Wilson symbol, doublers lifted).** The Wilson mass symbol sum_mu (2 - z_mu - z_mu^-1)
  (the existing `laplacianSymbol`) is 2n at a Brillouin corner with n coordinates equal to -1.
  Prediction: over a ring of characteristic 0 with r != 0, the Wilson-Dirac symbol is zero at
  exactly one of the 2^d corners (the origin). This is doubler-free but not chiral (the Wilson
  term couples L and R), so it does not by itself give a Weyl operator.
- **W2 (zeros only at corners).** With Euclidean Clifford generators g_mu g_nu + g_nu g_mu =
  2 delta, the hopping part A = sum g_mu s_mu squares to (sum s_mu^2) 1. Prediction: over an
  ordered field with a faithful algebra, A = 0 iff every s_mu = 0, i.e. only corners can carry
  a zero of any kinetic operator whose zero needs A = 0.
- **W3 (Ginsparg-Wilson, ring identity).** In any ring with g5^2 = 1 and eps^2 = 1, the overlap
  D = 1 + g5 eps satisfies g5 D + D g5 = D g5 D (a = 1, R = 1/2, cleared). Prediction: holds.
- **W4 (chiral projectors, Weyl action).** With g5hat = g5 (1 - D): g5hat^2 = 1,
  g5 D = - D g5hat, and (1 + g5) D = D (1 - g5hat) (cleared P_+ D = D Phat_-). Prediction: holds;
  so psibar P_+ D Phat_- psi is a Weyl kinetic term built from the doubler-free D.
- **W5 (overlap zeros need A = 0).** Write the Wilson kernel X = A + B with g5 A = -A g5,
  g5 B = B g5, and H = g5 X. If eps commutes with H and D = 1 + g5 eps = 0, then A = 0 provided
  2 is not a zero divisor. Prediction: holds.
- **W6 (exactly one species).** At a corner with n minus signs, H = g5 (2nr - m) and
  eps = g5 sgn(2nr - m), so D = 1 + sgn(2nr - m). Prediction: for 0 < m < 2r, D = 0 at exactly
  one of the 2^d corners (n = 0) and D = 2 at the other 2^d - 1. With W2 and W5: one Dirac
  species, hence after W4 one Weyl species, in every d. The window 0 < m < 2r is open: no value
  of m or r is selected against any data.
- **P1 (exact probe).** In d = 4 with explicit Euclidean 4x4 gamma matrices (sympy, exact
  rationals plus symbolic square roots, no float): H^2 is the scalar (sum s^2 + B^2) 1 at
  rational points of the momentum torus; the overlap built from it satisfies GW exactly; on a
  grid of rational momenta, D vanishes only at the origin. Prediction: all hold.

## What this does not claim (stated before running)
- The overlap is a premise (a named choice), not derived from the Hecke/Bring algebra. No
  algebra-derived Wilson weight r or mass m is offered; any (r, m) in the window gives W6.
- Locality of the overlap (exponential decay) is cited, not proved here.
- A lattice chiral GAUGE theory for the SM (gauge-invariant fermion measure, anomaly
  cancellation on the lattice) is not built; non-abelian case open in the literature.
- No continuum limit: per PR 14091 the model is a long-wavelength effective action at finite
  cutoff; the operator is the kinetic term of that effective action.

## Success / failure
A prediction that fails is reported as such. Nothing is wired. Derived only with lean-direct
(`-DautoImplicit=false -s 65536`) exit 0, no `sorry`, standard axioms only.

## Addendum 2026-12-19 (before writing or running H1-H4): narrowing the premise

Coordinator question: does the Hecke/Bring structure supply the involutions g5 and eps, so that
Ginsparg-Wilson follows rather than being assumed?

Corpus grep done first (it should have been done before W1-W6; see the audit doc). Already held:
N66 in `intro-named-choices.md` (domain wall from the root-weighted hopping, one zero mode
`q^{-2m}`; "what remains chosen is that the hopping runs along an extra direction with a
boundary"); `QOU/StandardModel/ReebDomainWallGinspargWilsonChiralN66N32.lean` (GW for any two
involutions in any ring, Luscher projectors, corner zero / doubler gap, Reeb domain wall with
`m_0 = 1 - q^{-1}`); `BringA4StarFiniteSlabOverlapAndForceKnotT35N64N66N12.lean` (finite-slab GW
defect, A4* species lift); the channel sign `eps = (2 sigma - h)/[2]_q` with `eps^2 = 1`
(`ElectroweakCarrierBarParts.lean`, `transfer-element-identities.lean`). Literature: the GW
relation holds for D = 1 + g5 eps whenever g5^2 = eps^2 = 1 (Neuberger), so "GW follows" reduces to
"the structure supplies two involutions"; doubler-freeness needs eps to be the sign of the Wilson
kernel. No paper linking Hecke algebras to GW operators was found (arXiv search rate-limited).

Tests (hand computation done before writing, so not blind):
- **H1.** In any commutative ring with `sigma^2 = h sigma + 1`, `q qi = 1`, `h = q - qi`,
  `c = q + qi`, `E = 2 sigma - h`: the Wilson symbol on sigma is `2 - sigma - sigma^{-1} = 2 - E`,
  and `(W - m)(-E) = (c + m - 2)(sigma + qi) + (c - m + 2)(q - sigma)`, with `(sigma + qi)` and
  `(q - sigma)` equal to `c` times the two eigenprojections. Prediction: holds. Reading: for
  `0 <= m < 2 + c` (both coefficients positive when `q > 1`), the Hecke channel sign `-E/c` IS the
  sign of the Wilson kernel `W - m` on sigma. The corpus wall mass `m_0 = 1 - qi` is inside.
- **H2.** Hecke overlap on one generator (scalar chirality): `D = c - E = 2(q - sigma)`;
  `D (sigma + qi) = 0` and `(q - sigma)^2 = c (q - sigma)`, so `D^2 = 2c D`. Prediction: holds;
  D kills the `q` branch and sits at the cutoff `2c` (normalised `2`) on the `-qi` branch.
- **H3.** Two-generator pairing in H_3(q): `g5 = E_2/c`, `eps = E_1/c`. Prediction (from
  `tr(E_2 E_1) = -4 - 2h^2` on the (2,1) block): the overlap has no zero for finite q; on the
  (2,1) block `D^dagger D` has eigenvalue `4/c^2` (twice), on the trivial and sign blocks `D = 2`.
  So this pairing gives a massive GW operator, not a Weyl kinetic operator (scope-(a) negative).
- **H4 (reading, not a theorem).** The sigma eigenvalues `q` and `-qi` are real: they sit at
  imaginary momentum, the pair `z -> -z^{-1}` preserving `z - z^{-1} = h`. So H1-H2 locate the
  overlap sign on the transfer (extra) direction, which is where N66's domain wall already puts it;
  they do not supply the hopping part `sum g_mu s_mu` or a spacetime g5.

## Addendum 2 (2026-12-19, before any work on it): does the corpus supply γ5?

Coordinator chip: check whether the corpus Clifford/quaternion structure supplies γ5;
if not, state the narrowing as a gap. Corpus read first: `BringCone.lean`
(`chiralGamma = L_i ∘ M_i`, an involution, coordinates `diag(−1,−1,1,1)`),
`QuaternionConjugationOrientation.lean` (conjugation swaps sides, the orientation bit),
`QuaternionSidedSymmetry.lean`, `BringConeSplitChirality.lean`, `CliffordTraces.lean`
(Cl(1,3) adopted as a premise, γ⁵ its volume element), `DiscreteLichnerowicz.lean`
(states that no spinor Dirac operator or Clifford action is built).

Tests, stated before they are run:

- **G1 (one cone, negative expected).** On a single quaternion `ℍ ≅ K⁴` (K an ordered
  field) graded by the cone chirality `Γ = diag(±1,±1,∓1,∓1)`, there are NOT three
  pairwise anticommuting involutions that each anticommute with `Γ`. Invariant to cite if
  it holds: two anticommuting complex structures cannot act on `K²` over an ordered field.
  So one cone cannot carry the hopping of even three lattice directions with `Γ` as γ5.
- **G2 (two cones, positive expected).** On `ℍ ⊕ ℍ`, `γ(e) = [[0, e],[ē, 0]]` (quaternion
  multiplication) and `γ5 = diag(1, −1)` give `γ5² = 1`, `γ5 γ(e) = −γ(e) γ5` and
  `γ(e)² = |e|²`, over any commutative ring.
- **G3 (gap, expected).** The corpus does not establish (i) that the fermion field is a
  pair of cones `ℍ ⊕ ℍ`, or (ii) a map from the lattice hopping directions (four axes, or
  the five A₄* vectors) into `ℍ`. If both are absent, the narrowing is written as a gap.

Fit nothing; no measured value enters.
