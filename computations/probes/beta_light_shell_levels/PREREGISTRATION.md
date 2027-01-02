# Light shell bands from the model's own levels, scored on composite β⁻ Q (2026-12-26)

Written before any run. Probe only; nothing is wired. Issue #19860, PR #19861.

## Diagnosis that motivates it (measured before this note, production arm_4)

Neutron-rich oxygen is underbound and fluorine overbound. B_pred − B_AME at N = 13–17:
O −3.0, −4.7, −7.2, −7.4, −7.4 MeV; F +1.9, −0.1, −1.2, −1.4, −1.0 MeV. The O → F step
B(Z+1, N−1) − B(Z, N) exceeds AME by 4.0–7.1 MeV at N = 12–18. The model's step is made of
symmetry (+12 to +24 MeV, coefficient in line with light-nucleus literature values), deformation
(F +2.1, O ≈ 0), pairing (−3.2 at even N) and Coulomb (−3.3).

The proton shell bonus at Z = 8 is 0.30 MeV in the hand table (`build_shell_table`, flat amplitude
E_TD below closure 28). The model's own levels at (1, C_K, D_Thomas), Strutinsky-smoothed (width
1.2 ħω, order 6), give S(8) = 0.295 ħω and S(20) = 0.363 ħω
(`computations/probes/shell_term_from_levels`, L1), about 4 MeV at A ≈ 24. The hand table is ten
times smaller than its own levels at 8 and 20, and larger at 28.

Corpus check: the full-table swap to L1 was scored in `shell_term_from_levels` (beans `qou-jn4w`,
`qou-dn2m`): Q_β 11.9 → 14.6 %, worse. A swap restricted to the light bands has not been scored.

## Reading under test

**L.** For particle number M ≤ 28 of either species, replace the hand table entry by
S_L1(M) · ħω(A), with ħω(A) = the producer's `hw_bm_pref` · A^(−1/3). For M > 28 keep the hand
table. S_L1 is computed inside the producer from its own subshell centroids, in mpmath, with the
closed-form Gaussian–Laguerre integrals (width 1.2, order 6, the choices of the earlier L1).

The cut at 28 is where the hand table changes from the flat placeholder amplitude to its
c(c+1)/2 law. It is a choice, and it is a look-elsewhere hazard: it was made after seeing that the
residual sits at light closures. The two values are discontinuous at M = 28/29, so the main score
excludes every transition and nuclide with Z or N in {28, 29}; the unexcluded score is reported
beside it.

## Scores

Q_β two-mass median % and rms over the 1009 transitions (main: excluding 28/29); mean residual
O → F over N = 12–18; proton-magic mean |residual|; binding median % over 2548 (main: excluding
28/29).

**Pass:** Q median lower AND proton-magic mean |residual| lower AND binding median not worse.

## Predictions

- P1. The O → F mean residual drops by at least 2 MeV.
- P2. Q median lower.
- P3. Binding median worse (the full swap improved it slightly, but a 4 MeV bonus at Z or N = 8
  and 20 should overbind the light doubly-magic region).

So I predict a fail on the pass test, through P3. A failed prediction is reported; scope (a).
