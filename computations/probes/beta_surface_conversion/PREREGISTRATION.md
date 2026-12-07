# Preregistration: does the converting nucleon sit at the surface? (written before any number)

Issue #12862. Follows `docs/audits/2026-12-07-beta-analog-isospin-split.md` Part 3. Scope (a), comparison only: nothing fitted or wired; AME2020 is the comparison target only.

## Question

On the correlated ground-state placement of PR #12901 the per-conversion strong step overshoots the need by about 2.4 MeV (63.3 % median), while the uncorrelated S_A average fits it (24.5 %). Hypothesis H: the nucleon that converts is one at the surface, whose local arrangement is less correlated than the core, so its flip costs or gains less than a re-optimised whole-nucleus step.

## Arms (no re-optimisation, no parameter)

Parent placement s = PR #12901's ground state for (Z, N). For each neutron site i, ΔS_i = S(s with i flipped to proton) − S(s), the classical strong count of PR #12901's base (TF shares). Coordination n_i = number of edges at site i in the A-site complex.

- **K1 surface:** mean of ΔS_i over neutron sites with the smallest coordination present among neutron sites.
- **K2 interior:** mean over neutron sites with the largest coordination present.
- **K3 all:** mean over all neutron sites.
- **K4 best single flip:** max_i ΔS_i (the single conversion that gains most).

Each step + the Pauli-ladder step, with the same need, Coulomb and Q_n as PR #12867 (1,009 transitions).

## Pass criteria (fixed now)

- **H1:** K1's median |ΔQ|/Q is lower than K2's and K3's.
- **H2:** K1's median is at or below 30 %.
- A pass supports H as a lead only; the choice of "smallest coordination" as the surface is a Reading.

Energies in the flip sums are float64 (PR #12901's `energy`), a comparison tool; no number is reported as exact.
