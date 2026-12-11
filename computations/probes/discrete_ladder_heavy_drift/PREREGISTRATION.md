# Preregistration: why the discrete contact-graph ladder loses weighted accuracy for heavy nuclei

Written before any number of M1..M4 below is computed (only the level cache `levels_probe.py` was started; it is input data, see M2). Scope (a): "this
construction, tried as stated, does or does not do X". Nothing is wired, nothing is Derived, AME2020 is the comparison boundary only, no empirical value
enters a derivation. mpmath + arb only (no float64), precision through `set_compute_dps`. Origin: the user's review of PR 12298 (discrete-graph ladder:
light 27.3 -> ~10 %, weighted 1.98 -> 2.58 %), thread "Explain heavy drift in discrete spectrum ladder".

## Literature first (done before writing this)
* `docs/audits/2026-12-06-review-of-pasted-binding-analysis.md` section 4 (the PR 12298 result and observation 1: the FCC level at filling 1/4 sits at mu ~ 10.7 against 15.2).
* `docs/audits/2026-12-03-coulomb-error-cartan-and-graph-circuit.md` H1 (lattice L = 12 I - Adj, continuum limit 2 b^2 k^2).
* Standard facts used, all comparison side and not held in the corpus: tight-binding band of the FCC lattice; Weyl law with surface term for a Dirichlet / Neumann
  box, N(k) = V k^3/(6 pi^2) -/+ S k^2/(16 pi) (Weyl 1911, Baltes-Hilf); DEC / cotangent Laplacian on a Voronoi complex has vertex mass = dual cell volume and edge weight
  = dual face area / edge length. The surface-symmetry-energy form a_vol/(1 + kappa A^(-1/3)) is also not held (review S7); nothing here imports it.
* Corpus search of `library/INDEX.md` and `docs/audits/` for Weyl law / Thomas-Fermi lattice density of states: nothing found (same as the review).

## The user's hypothesis, stated so it can fail
H-user: the unweighted graph Laplacian L = D - A measures coordination degree, not a metric kinetic operator, so its density of states misses the Weyl / Thomas-Fermi law.
Competing H-lat: in the bulk D = 12 is constant, so degree plays no role there; the drift is the dispersion of the FCC band at the model's own filling. Because the model puts one
nucleon per site and nucleons have 4 species, every species fills the fraction f = 1/4 of the band at every A, so the lattice is far from parabolic (k_F b ~ 2.75, the zone corner L at 3.85/b) at
every A and the mismatch does not disappear as A grows.

Constants (as PR 12298): s0 = (hbar c)^2 / (4 m_N b^2), b = (3/2) R0_FM, eps_F = (9 pi/8)^(2/3) (hbar c)^2 / (2 m_N r0^2), r0 the FCC Wigner-Seitz radius at nearest-neighbour distance b; levels hold 2 particles;
shift(N,Z) = E(N) + E(Z) - 4 S(A/4); E(2m) = 2 S(m), E(2m+1) = 2 S(m) + level m; S(m) = sum of the m lowest levels (linear in fractional m). Population: the 2542 rows of
`binding_error_budget/rows_cache.json`; base arm E (share-only, PR 12236) minus the shift is LE-type; the continuum LE arm must first reproduce 3.432 / 1.975 / light 27.32 or the probe stops.

## M1 bulk: infinite periodic FCC lattice (no boundary at all)
Band mu(k) = 12 - 4 (cx cy + cy cz + cx cz), cx = cos x, x = k_x a / 2 (nearest-neighbour hopping, same operator as GD / GN in the bulk). Uniform periodic grids M = 48 and 96 in (x, y, z) over [0, 2 pi)^3 (symmetry-reduced,
exact weights). Quantile mu(f), f = fraction of the band filled; S_bulk(f) = s0 A integral_0^f mu. Continuum comparison: mu_c(f) = 4 (3 pi^2 f)^(2/3) (the k -> 0 limit; at f = 1/4 this is 15.19, the value eps_F/s0).
Bulk asymmetry coefficient a_bulk(f = 1/4) = shift * A / (N - Z)^2 at (N - Z)/A = 0.02 and 0.04 (must agree), for lattice and for the continuum (the continuum one must return eps_F/3 = 11.67 MeV within 0.1 % or the code is wrong and the probe stops).
* P1. a_bulk(lattice) lies in [3.2, 4.4] MeV, i.e. rho = a_lat/a_cont in [0.27, 0.38]. (PR 12298's finite-graph band medians are 3.0 - 4.2.)
* P2. rho(f) -> 1 as f -> 0 (rho(0.002) in [0.97, 1.0]) and decreases monotonically in f; the filling at which rho = 0.9 is reported.
* P3. Grid convergence: |a_bulk(M=48) - a_bulk(M=96)| < 1 %.
* P7 (against H-user). |a_bulk(infinite lattice) - median a_lad(GD), A >= 151| / a_bulk < 15 %. A pass says the finite-graph drift is the bulk band, with no boundary and no degree term involved.

## M2 per-nucleus: how much of the drift is the amplitude
Levels of GD (12 I - Adj) and GN (D - Adj) on the first A production sites, A = 2..270, arb eigenvalues (as PR 12298; edge counts must equal cached n_e). Ratio r_G(N,Z) = shift_G / shift_LE for |N - Z| >= 2.
* P4. For A >= 60 the band medians of r_G (bands 60-100, 101-150, 151-270) are within 15 % of rho_bulk from M1, with IQR/median < 0.25.
* P5. Ratio to the lattice's own bulk shift, q(N,Z) = shift_GD / shift_bulk-lattice(N,Z): for A >= 150 the median lies in [0.9, 1.1]; for A <= 20 it lies outside [0.9, 1.1] (finite-size effect exists but sits at small A).
* P5b. If P5 holds, then the light-nucleus gain of GD is mostly the small bulk coefficient, not finite size: scoring "bulk lattice" ladder (shift_bulk-lattice used directly, no graph) gives a light mean error within 3 points of GD's 10.39 %.

## M3 operators that could be "more metric", all parameter free, declared now, nothing else scanned
* DEC. Rhombic-dodecahedron Voronoi cell of the FCC site: volume V_c = b^3/sqrt2, face area F = b^2 sqrt2/4, 12 equal faces, inradius b/2 (check 12 F (b/2)/3 = V_c exactly). Edge weight F/b, vertex mass V_c gives (F/b)/V_c = 1/(2 b^2), so DEC Laplacian = (1/(2 b^2))(D - Adj) = s0-scaled GN exactly, and with Dirichlet outer faces it is GD exactly. Claim: DEC is not a new arm; checked as exact algebra plus eigenvalue equality at A = 30 (to 1e-25). Prediction P8: equal.
* W1 / W2: Weyl counting with surface term from the same complex, N(E) = V k^3/(6 pi^2) -/+ S k^2/(16 pi), k = sqrt(2 m_N E)/(hbar c), V = A b^3/sqrt2, S = (12 A - 2 n_e) b^2 sqrt2/4 (exposed faces), level j at N(E_j) = j + 1/2, two particles per level. W1 Dirichlet (minus sign), W2 Neumann (plus sign). W0 = volume term only.
  * P9. W0 reproduces LE shifts to better than 3 % relative for A >= 60 (it is the same continuum law).
  * P10. Surface terms at fixed f = 1/4 are O(A^(-1/3)): W1 light mean error is worse than LE's 27.3 %, W2 is better than LE but stays above 20 %; heavy weighted of W1, W2 within 0.15 points of LE.

## M4 what the data would need, and hybrids (diagnostics, not derived)
* Needed-scale diagnostic. lambda_band = scale applied to the LE shift that minimises weighted |error| in the bands A <= 20, 21-40, 41-60, 61-100, 101-150, 151-270 (one number per band, a diagnostic of what the other terms ask for, scope (a), never an input). P6: lambda rises from below 0.6 at A <= 20 to between 0.9 and 1.1 at A >= 101, monotone within 0.05.
* H1 hybrid "lattice finite-size on a continuum bulk": shift = shift_LE * q(N,Z) with q from M2. P11: heavy weighted within 0.15 of LE's 1.98 % (q ~ 1 there); light mean above 20 % (P5b).
* H2 hybrid "Neumann Weyl on a continuum bulk": shift_W2 from M3 (already parameter free).
Pass bars (declared before running, same arm): "replaces the continuum ladder" = light A <= 20 mean < 20 % AND weighted all <= 2.30 % AND mean all <= 4.00 %; "dominates it" = mean < 3.43 %, weighted <= 1.98 %, light < 27.3 % together. Report whichever happens.

Checks the report must carry: `scripts/nonexact-compute-audit.py --check` on the tree merged with main (new probe must not appear), no float64 literal, files added by explicit path.
Honest scope: no Lean class is added; if nothing passes, no class is needed. A derived replacement of the bulk coefficient is a derivation task, not this probe.
