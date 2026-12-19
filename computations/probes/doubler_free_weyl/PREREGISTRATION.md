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
