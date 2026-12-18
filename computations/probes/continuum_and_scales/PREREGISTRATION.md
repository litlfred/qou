# Preregistration: continuum limits (SM rows 2, 3, 5-10, 33) and scale origins (rows 31, 32, 35)

Date 2026-12-13. Beans `qou-0qdl`, `qou-50aa` (epic `qou-4iop`). Issue #14077. Committed alone, before any probe or Lean in this directory was written or run. Not blind: the author knows the textbook facts behind T1 and T2.

## Literature first (named from memory; arxiv and crossref are not reachable from this container, so no text was re-read)
- Lattice gauge theory: Wilson 1974 (plaquette action, naive classical expansion to tr F^2 with O(a^2) corrections). A continuum limit a -> 0 at fixed physics needs the bare coupling to approach a critical point (asymptotic freedom: g -> 0); at any fixed bare coupling the correlation length in lattice units is finite. The quantum 4D Yang-Mills continuum limit is open (Jaffe-Witten, Clay problem).
- Lattice fermions: Nielsen-Ninomiya 1981 no-go (local, translation-invariant, hermitian, chirally symmetric lattice actions have as many left- as right-handed species). Escapes: Wilson term (breaks chirality), Ginsparg-Wilson 1982 / Luscher 1998 (modified exact chiral symmetry), domain wall / overlap. Lattice chiral gauge theory: abelian case constructed (Luscher), non-abelian open in general.
- Regge calculus: Regge 1961 (held); Cheeger-Muller-Schrader 1984 (convergence of the Regge action to Einstein-Hilbert for fat triangulations with mesh -> 0).
- Pati-Salam SU(4) vector leptoquarks conserve B (they do not mediate proton decay); their classic bound is from K_L -> mu e (Valencia-Willenbrock 1994, order 10^3 TeV, mixing-dependent).
- Corpus: units survey (PR 13891: M1 = M3 = U-1, M5 scope-(b)), E0 U-1 Reading (PR 11269/11276), Kron/lattice Green function (PR 13813), mixed-degree Dirac binding test (2026-12-06, doublers seen in a binding probe), `ElectroweakSweedlerScaleAndRGThresholds.lean`, `heavy-quark-pendleton-ross-georgi-jarlskog-comparison.md` (k = 7 Sweedler step), `StandardModelCompletenessAndObstructions.lean` rows 31-35.

## Tests and predictions

- **T1 (rows 5-10, Lean).** The naive lattice Weyl symbol s_mu = (z_mu - z_mu^-1)/2 on the d-torus has zeros exactly at the 2^d corners z_mu in {+1, -1}; at each corner the chirality (sign of the Jacobian) is the product of the corner signs, and the sum over corners is 0 for every d >= 1. Prediction: holds (8 left, 8 right in d = 4). Consequence: a naive QOU lattice kinetic term cannot carry one SM Weyl field; a single chiral species needs a named premise that breaks one Nielsen-Ninomiya hypothesis.
- **T2 (rows 2, 3, 5-10, 33; Lean + probe).** Lattice Laplacian symbol identity 2 - z - z^-1 = -(z - 1)^2 z^-1 for z z^-1 = 1, ring-first. At z = q this is q + q^-1 - 2 = (q - 1)^2/q = |Q| (row 34 bulk pressure, and the m_e Compton length in step units of the units survey). Under the Reading R-xi "q is the transfer-matrix ratio e^(a/xi)", xi/a = 1/ln q0. Prediction: xi/a ~ 9.6, lattice artefact (a/xi)^2 ~ 1 %, and |Q| = (a/xi)^2 (1 + O((a/xi)^2)). Prediction (structural): with q0 fixed by CAL-2 the bare theory is one point, so there is no a -> 0 limit inside the model; rows 2, 3, 5-10, 33 reduce to a long-wavelength effective action with a cutoff whose MeV value is the M3 = U-1 datum.
- **T3 (row 33).** Regge -> Einstein-Hilbert convergence (Cheeger-Muller-Schrader) needs a sequence of fat triangulations with mesh -> 0. Prediction: same reduction as T2, plus a fatness premise.
- **T4 (row 31).** M_4C = M_Z (q0^2 - 1)^-k at k = 7. Prediction: k = 7 is selected against measured quark masses (k in [6, 8] chosen because it brackets m_b, m_c, m_s), so k is a free integer for the N table; M_Z is an input. The Super-K bound is the wrong comparison because row 31 carries Delta(3B) = 0; the right class is K_L -> mu e.
- **T5 (row 32).** Prediction: the 3N cumulant scale reduces to E0 (U-1) times an underived coefficient; record where.
- **T6 (row 35).** Prediction: the four closed forms are dimensionless or carry the step time; a dissipation rate needs the step time (M1 = U-1). No dimensionless observable in the corpus is located.

## Success / failure
A test that fails its prediction is reported as such. Nothing is wired. A result is Derived only with lean-direct (`-DautoImplicit=false -s 65536`) exit 0, no `sorry`, standard axioms only.

## Addendum, 2026-12-13 (before running): T7, exact dispersion and isotropy

Owner question: can the long-distance premise (rows 2, 3, 33) be made exact?
- T7a. The 1D kinetic symbol 2 - z - 1/z at z = e^{ika} equals 4 sin^2(ka/2)
  = sum_n (-1)^{n+1} 2 (ka)^{2n}/(2n)! exactly (sympy series vs closed form).
- T7b. For each nearest-neighbour lattice (hypercubic d=3, d=4; A3/FCC, 12
  vectors; D4 roots, 24 vectors) expand sum_v (1 - cos(k.v)) to order k^6 and
  test whether the k^4 and k^6 parts are functions of |k|^2 alone.
  Prediction: hypercubic and A3 anisotropic at k^4; D4 isotropic at k^4 and
  anisotropic at k^6. Any other outcome is reported as is.
