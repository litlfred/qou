# Preregistration: saturation budget redistributed variationally (light-nuclei cluster term)

Date 2026-12-13, committed before any number of this rule is computed. Thread "Derive light-nuclei
cluster binding term". Follows PR #14202 (bean `qou-6ldx`), Addendum F (hybrid port cap), negative.

## Literature first

- Saturation of nuclear forces: each nucleon binds with a fixed capacity, so a nucleon with few
  neighbours concentrates its capacity on them (Heisenberg 1932, Wigner 1933 exchange forces;
  Wefelmeier 1937 and Hafstad and Teller 1938 alpha-cluster model, constant energy per alpha-alpha
  contact; named from memory, not ingested).
- Wigner SU(4) and the alpha quartet: in an N = Z quartet all six pairs are spatially symmetric, so
  every pair bond is fully occupied (Wigner 1937). Myers and Swiatecki (1997) congruence energy,
  about -10 exp(-4.2|I|) MeV, is the phenomenological trace of this; comparison context only, it is
  empirical and enters nothing here.
- Corpus, read before writing: `docs/audits/2026-12-05-port-cap-is-the-valence-budget.md` (the
  contact budget's edge term equals the valence maximum 6 in the bulk, "W6"),
  `docs/audits/2026-12-13-strong-deficit-cluster-term-and-first-cycles.md` (cluster coefficients of
  the bond network: wrong sign, too small), `docs/audits/2026-12-06-alpha-multiple-excess-16o-20ne.md`,
  PR #14202 Addendum F (edge-local hybrids F1, F2: negative).

## Rule S6 (primary)

Production (contact budget, class `BondShareIsContactCount`) gives every contact the share 1/2. In
the FCC bulk a nucleon has 12 contacts, so its load is 12 x 1/2 = 6 bond units (the W6 budget).

S6 keeps that per-nucleon budget and lets the occupancy be chosen variationally:

    maximise  sum_e w_e x_e   subject to  0 <= x_e <= 1,  sum_{e at v} x_e <= 6  for every nucleon v,

on the production complex and the production placement (mirror placement, `p_pref` / `n_pref`),
with production weights w_e (a = `b_pair_mev` for unlike pairs, b = a x `w_like_ratio` for like
pairs). The pair term s sum w_e (s = 1/2) is replaced by the LP optimum; cells, Coulomb and shell are
production's, exactly as in Addendum F. The budget 6 is production's own bulk load, not a parameter.

Why this is not a local neighbour-count rule: the occupancy of an edge depends on the whole graph
through the LP (a surface edge can only grow if both its ends have room).

Arithmetic: HiGHS proposes the optimum; the primal is snapped to halves (fractional b-matching
vertices are half-integral) and certified exactly in mpmath by a dual of the same snapped form, as
in `classical_arms_probe.certify_lp` with cap 6. An uncertified row is reported as uncertified.

## Nuclides

Primary set (identical to Addendum F, for comparability): He4, C12, O16, Ca40, Fe56, Sn120, Pb208,
U238, C13, N13. Shape set (reported, not in the criterion): Li6, Li7, Be9, B10, B11, N14, Ne20,
Mg24, Si28, S32, Ar36, Ca48, Ni58, Zr90.

## Criterion (same as Addendum F)

Pass only if, on the primary set with shell, mean |error| is lower than production for both A <= 16
and A >= 40, and no nuclide is worse than production by more than 2 points. Otherwise scope-(a)
negative. Comparison values are AME2020 (comparison only; nothing measured enters the rule).

## Forecast (written now)

He4 has degree 3 everywhere, so S6 sets every edge to 1 and reproduces F1 there (-28.7 % to -6.3 %).
I expect the other light nuclei to gain too. For heavy nuclei I expect a surface gain that overbinds
Pb208 and U238 by a few points, and so a fail on the "no row worse by 2 points" clause. If it fails,
nothing is wired. If it passes, it is a Conditional candidate only, needing a Lean class and an owner
card before any wiring.
