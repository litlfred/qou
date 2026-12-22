# Preregistration: O and C p2/p4 term ratios (bean qou-zf1c)

Committed 2026-12-19. Milestone qou-zfm0. **Not blind**: the bean text already quotes R(C) about 1.12 and R(O) about 1.13,
and rem:p-shell-term-ratio-comparison already reports a preregistered run of R. This file adds the scale-free
particle-hole test and rereads the targets from ASD with a committed script.

## Routes (the two of rem:p-shell-term-ratio-comparison; Q is reported, as there)

- One configuration (prop:p-shell-term-ratio part 1, Proved): R(C) = R(O) = 3/2, so R(C)/R(O) = 1.
- Route Z (first order in 1/Z on Fock orbitals; algebraic closed forms in that block):
  R_C = 3/2 + (5 sqrt(221876564389) - 10 sqrt(62733275266)) / (2 * 3^11),
  R_O = (1696168 - 5 sqrt(89111336179)) / 3^11.
- Route Q (q-6j at q0): 1.554399 for both, ratio 1. Reported, not promoted.

## Observables

- O1: R = (E(1S0) - E(1D2)) / (E(1D2) - E(3P)) for C I (2p2) and O I (2p4), E(3P) the (2J+1)-weighted centroid.
- O2: R(C)/R(O).
- O3 (sign bit, no route): 3P_J ordering normal (C) / inverted (O). No QOU route exists (blocked with zf2b's third Hund
  rule); recorded so that a future route is scored against a fixed observable.

## Comparison target

NIST ASD levels: https://physics.nist.gov/cgi-bin/ASD/energy1.pl?spectrum=C+I and ...?spectrum=O+I (cm-1). Cited.

## Pass tests (fixed now)

- O2: one configuration passes if |R(C)/R(O) - 1| <= 0.02; route Z the same bar.
- O1: per route, |relative residual| <= 5 %.
