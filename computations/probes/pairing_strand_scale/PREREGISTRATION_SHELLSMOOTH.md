# Preregistration 5: does the A-shape of c(A) come from the step in the valence shell capacity? (qou-r6r0, issue 12121)

Committed before running. Thread "Identify structure behind pairing scale" (coordinator note 2026-12-05 20:28Z).
Known (structure.witness.json): c(A) = Delta3_AME / [eps*Omega_F(A)/(2A)], eps = 0.449 MeV, runs 18/23/28/34/32/22 over six bins
(spread 61 %). Omega_F is a STEP function of A (oscillator shell capacity (k+1)(k+2)/2), so inside one shell the model falls as 1/A while
a pair field that mixes neighbouring shells would not. Hypothesis (structural, no new constant): the pair closure is shared over the
shells around the Fermi level, so the capacity entering the gap is a smooth interpolant of the shell capacities, not the step.

## Candidates (all parameter-free; the cumulative capacity C(k) = (k+1)(k+2)(k+3)/3 per species is the corpus oscillator count)
V0 baseline: step Omega_F (as in structure_probe.py).
V1 real-k: solve C(k) = A/2 for real k, Omega_s = (k+1)(k+2)/2.
V2 piecewise-linear in A between shell-midpoints (Omega_F value assigned to the A at the middle of its shell).

## Measures (same six bins 17-30, 31-56, 57-100, 101-150, 151-220, 221-400; N and Z chains; AME2020 odd-centre Delta3)
M1 bin-median spread = (max-min)/mean over the 12 numbers. M2 mean level of c. M3 log-log slope of Delta3 against the model form.

## Predictions
P1 V1 and V2 lower the M1 spread below 40 % (baseline 61 %). P2 neither removes the rise-and-fall: M1 stays above 15 %
(the peak at A = 100-150 is wider than a shell step). P3 the level M2 stays within 15 % of 29.7 (smoothing changes shape, not scale).
A shape improvement with an unchanged level is a partial structure: it explains shape, leaves the factor ~30 open.
Trial count: 3 (V0, V1, V2); no others scored. Nothing wired.
