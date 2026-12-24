# Preregistration: binding from the Jones/Markov trace of the nucleus link (route A)

Written 2026-12-14 ~11:25Z, committed before any code in this directory runs.
Thread "Derive weak-mixing running period (Opus)"; issue 14237, PR 14238.

## Owner decisions this rests on
- 2026-12-13 19:14Z: a physical quantity must not depend on which word represents a particle;
  compute from a class or link invariant.
- 2026-12-14 11:08Z card: route A, binding from the braid-word trace, light nuclei.
- 2026-12-14 11:12Z card: the nucleus link is defined by averaging over bond placements.
- 2026-12-14 11:12Z (N26 thread, verbatim): "Keep the others as backup options and maybe the correct one.
  The averages just a start. If you look at the week vertex there was a non-symmetric averaging because
  friend.of braiding". So a one-sided (braiding-oriented) weighting is also scored, and every arm is reported.

## Objects (fixed, nothing searched)
- q = q0, proton pin, exact rational Rational(Q_50_DIGIT_STR); h = q - 1/q; convention D.
- Trace: Markov trace at z_D = q^3/(q^2+1), tr(1) = 1, tr = sum over two-row shapes (n-k,k) of
  y = [n-2k+1]_q / [2]_q^n times the character (all shapes with >= 3 rows have weight 0). Computed
  exactly (python-flint fmpq) in two-row seminormal representations.
- Nucleon block: the 11-letter block of build_atom_nf, verbatim from
  gamma_gamma_bond_is_pair_independent_probe.py, nucleon k on strands 3k..3k+2.
- Bond between consecutive nucleons k, k+1: the gamma-gamma word G^3 = (s_{3k+2} s_{3k+3}^-1)^3
  (owner ruling 2026-09-08); its inner letter s_{3k+3} lies inside nucleon k+1 ("the entered nucleon").
- Nucleus with Z protons, N neutrons, A = Z + N: a linear chain of A blocks with A-1 bonds.
  A placement is a sequence in {p,n}^A with Z p's (all distinct multiset permutations).
  W_free(P) = product of blocks; W_atom(P) = W_free(P) times all bonds (bonds appended in chain order).
- Binding: B = -E0 * ln( sum_P w_P tr W_atom(P) / sum_P w_P tr W_free(P) ), E0 = m_e/(q0(q0-1))
  (corpus channel_binding.E0; the U-1 Reading). Trace-averaging is primary because the average of
  links is the stated object; the log-average variant -E0 * sum_P w_P ln(tr atom/tr free) is reported
  as secondary.

## Arms (all reported, none selected)
- P0: plain mean, w_P = 1.
- P1a: one-sided weak-vertex weights, per bond a factor q/[2]_q if the entered nucleon is a proton,
  q^-1/[2]_q if a neutron ((1+o)/2 and (1-o)/2, o = tanh ln q); w_P = product over bonds.
- P1b: the same with the two factors swapped.
  Neither orientation is derived; both are reported and the spread is the result.
- Backups named, not run here: symmetric bond word (to be derived), N26 nucleon classes.

## Scope
- Nuclides: 2H, 3H, 3He, 4He (A <= 4, up to 12 strands, two-row dims <= 132). A = 5, 6 (15, 18 strands,
  dims up to 4862) only if the exact computation finishes in reasonable time; if not, stated as not done.
- Compared against AME2020 binding (computations/data/ame2020.json); comparison only, no input.

## Controls (must pass, else the run is void)
- C1: tr(1) = 1 and tr(s_i) = z_D at n = 2..12.
- C2: Hecke relation s^2 = h s + 1 and braid relations hold in every representation used.
- C3: pn (single placement, A = 2) reproduces the corpus witness mu_pn = 1.00061119140688077961351843904
  and tr_free(pn) = 0.299015017184640076702160426771 to the quoted digits.
- C4: conjugation invariance: tr of a cyclic rotation of each word equals the original.
- C5: Delta-conjugation (s_i -> s_{n-i}) of W_atom(P) gives the same trace (relabelling invariance of a
  single link). This is expected to hold; the pn vs np difference is a different link, not a failure.

## Reported
- Per nuclide and arm: B (MeV), B/AME, per-placement traces, and the pn vs np spread.
- Expectation stated before running, not a pass criterion: from the corpus witness all pair factors are
  slightly above 1, so P0 deuteron binding is expected negative and tiny (about -0.003 MeV); if so, the
  chain construction with G^3 bonds is a scope-(a) negative for binding.
