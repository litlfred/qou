# Preregistration: second-order 1/Z term for one valence electron over 1s^2 2s^2 2p^6

Written 2026-12-19, before the sodium-sequence second-order run. The solver
is the one validated in `computations/probes/one_valence_second_order`
(Li 2s valence term -0.250494 against the published -0.250500). The
generalised core class was checked first: with a 1s^2 core it reproduces the
lithium 2s term to all 20 printed digits.

## Literature first

- The sodium sequence has relativistic many-body calculations (Johnson,
  Blundell and Sapirstein, many-body perturbation theory along the sodium
  isoelectronic sequence, OSTI 6764965). Those start from Hartree-Fock
  orbitals, not from the hydrogenic 1/Z expansion, so they give no tabulated
  second-order 1/Z coefficient to validate against.
- A short search found no published second-order 1/Z coefficient for 1s^2 2s^2
  2p^6 nl. Here the value is new to this corpus and is checked only internally
  (two basis sizes, and the lithium regression above).

## Observed first-order residual (from the first-order model; known before this file)

IP_obs - IP_first (hartree) is nearly constant along Na I to Ca X: 3s 2.98 to
2.84, 3p 3.72 to 3.52, 3d 4.76 to 4.42 (still drifting), 4s 2.06 to 1.96,
4p 2.39 to 2.29, 4d 2.80 to 2.68, 4f 3.08 to 3.06. That is the expected
second-order term plus a remainder falling as 1/Z.

## Predictions, before the run

- S1. DeltaE2(nl) is close to minus the large-Z end of that residual, within
  0.15 hartree: 3s -2.84, 3p -3.52, 4s -1.96, 4p -2.29, 4d -2.68, 4f -3.06.
  For 3d, whose residual still drifts, within 0.3 of -4.42.
- S2. For 4f, DeltaE2 lies within 0.1 of -N_core^2/(2n^2) = -100/32 = -3.125.
- S3. With second order, the relative error of the ionisation energy for 3s
  and 3p is below 5 % for Z >= 14 (Si IV onward) and below 2 % at Ca X.
- S4. Na I and Mg II remain off by more than 10 % for 3s: the 1/Z series for a
  ten-electron core is far from converged at the neutral end.

## Decision rule

If S1 and S3 hold, the second-order term is the main correction along the
sodium sequence too, and the remainder is recorded as third order. If S3
fails, the size of the failure is recorded; the neutral end is out of reach of
a two-term 1/Z series and that is a scope-(a) statement.
