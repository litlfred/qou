# Preregistration: is the light-band regression of the ladder-plus-edge-share arm a shell effect?

Written before any statistic below is computed. Scope (a), mpmath only, nothing wired, nothing enters a proof; AME2020 is the comparison side only.
Follows PR 12275 / 12283 (arm LE = Pauli ladder on the uncapped edge share N3: all-nuclide 3.43 / 1.98 %, but light A <= 20 doubles, 14.31 to 27.32 % mean |error|).

## Literature first
- Shell closures at N, Z = 2 and 8 are the oscillator magic numbers (Mayer 1949; Haxel, Jensen, Suess 1949); in A <= 20 they show as jumps in two-nucleon separation energies (Bohr and Mottelson, Nuclear Structure I, ch. 2).
- A liquid-drop or Fermi-gas formula misses light nuclei through three distinct effects: (i) shell corrections (Strutinsky 1967; Myers and Swiatecki 1966); (ii) the Wigner energy, extra binding at N = Z (Wigner 1937; Myers and Swiatecki 1997; Satula, Dean, Gary, Mizutori, Nazarewicz 1997); (iii) smooth finite-size curvature (surface, curvature terms, ~A^(2/3), A^(1/3)).
- Casten's N_p N_n scheme (1985) counts valence pairs from the nearest closure; used below only as a label, not as a fit.
- Corpus side: `pauli_ladder_conditional.ladder` is a ladder of spin-paired, equally spaced levels, spacing d = 8 eps_F/(3A). It has a closure every 2 nucleons and no oscillator degeneracy, so it carries no 2/8/20 shell structure of its own; at A = 8 its spacing is about 11.7 MeV.

## Population and arms
The 95 AME2020 nuclides with A <= 20 in `binding_error_budget/rows_cache.json` (PR 12236 population; note 3He and 4He are absent from it). Arms as in `ladder_plus_edge_share` (no change): E (uncapped edge share N3), LE (E minus `ladder_shift`). Residual per nuclide r = B_arm - B_AME (MeV), per nucleon e = r / A.

## Tests (all parameter-free; definitions fixed now)
- **T0 power check (data side).** Second difference D2(B; n0) = 2 B(n0) - B(n0 - 2) - B(n0 + 2) along fixed-Z chains (neutrons, n0 = N) and fixed-N chains (protons, n0 = Z), wherever all three nuclides exist. Closure points: n0 in {2, 8}. Off-closure points: n0 in {4, 5, 6, 10, 11, 12} (n0 in {3, 7, 9} excluded: they straddle a closure). T0 holds if mean D2(B_AME) at closure points exceeds the off-closure mean by a factor >= 2. If T0 fails, T1 has no power and the verdict is "undecided".
- **T1 closure-gap miss.** G(arm) = mean over closure points of |D2(B_arm) - D2(B_AME)| divided by the same mean over off-closure points. Computed for E, LE and for the increment LE - E (= -ladder_shift; for it the numerator uses |D2(-ladder_shift)| directly against the AME gap miss of E: G_inc = mean_closure |D2(LE) - D2(AME)| - mean_closure |D2(E) - D2(AME)|, reported, and the ratio G(LE)).
- **T2 smooth band.** Spearman rank correlation rho(e_LE, A) over the 95 nuclides, and rho(e_LE - e_E, A) for the increment.
- **T3 Wigner check (competing reading).** For each even A with an N = Z nuclide and both |N - Z| = 2 isobars present: W(A) = e(N = Z) - mean e(|N - Z| = 2). Reported for E and LE.

## Predictions (stated now)
- P0 T0 holds (the data have closure gaps at 2 and 8 in this window).
- P1 G(LE) < 2: LE does not miss closure gaps more than off-closure gaps by a factor 2. The ladder has no shell structure, so its damage should not localise at 2 and 8.
- P2 |rho(e_LE - e_E, A)| >= 0.6: the increment is a smooth function of A (d = 8 eps_F/(3A) scales as 1/A), i.e. a finite-size effect.
- P3 W(A) under LE is negative on average (N = Z nuclides under-bound relative to their |N - Z| = 2 isobars), because the ladder reference E_even(A/4) treats the N = Z nuclide as the zero of the asymmetry and supplies no Wigner cusp.

## Verdict rule (fixed now)
- **Shell effect** iff P0 holds and G(LE) >= 2 and G(LE) > G(E).
- **Not a shell effect (smooth finite-size band)** iff P0 holds, G(LE) < 2, and |rho(e_LE - e_E, A)| >= 0.6.
- Otherwise **undecided**, reported with all numbers.
No other statistic is scored. Trial count: 4 tests, 2 arms plus the increment.
