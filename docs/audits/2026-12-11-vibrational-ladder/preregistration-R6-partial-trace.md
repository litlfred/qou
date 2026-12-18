# Preregistration R6: mass from trace + bond profile from partial traces (written 2026-12-11 ~19:45Z, before computing)

Carl 19:35Z: "work it.... we know mass from trace? can do partial filter traces?"
Disclosure: I already know the measured values below (they were in my earlier comparison tables).

## Observable that is free of both mass and length
Morse exactly: omega_e x_e = hbar^2 a^2/(2 mu) and B_e = hbar^2/(2 mu r_e^2), so
  omega_e x_e / B_e = (a r_e)^2,
which has no mass and no length scale. It needs only the SHAPE of the bond profile in its own units.
Targets (Huber-Herzberg, comparison only): H2, OH, also D2 and HD (must come out equal to H2: BO check).

## Route R6 (fixed now)
- Mass from trace: m = (crossing count) x E_cross (electron trefoil = 3 crossings), so the kinetic term carries 1/mu
  in crossing units. That fixes the isotope scaling omega ∝ mu^-1/2, omega x ∝ mu^-1, B ∝ mu^-1 automatically;
  it cancels in omega_e x_e / B_e.
- Bond profile from partial (conditional-expectation) traces: Phi_1(s) = min over orderings of the molecular braid with
  the two protons s strands apart, s = 0, 1, 2 (h2-lp-dual-binding; equilibrium claimed at s = 1, r_e = 1 strand).
- Morse through the three points with minimum at s = 1:
  (Phi(0) - Phi(1)) / (Phi(2) - Phi(1)) = e^(2a)  =>  a = (1/2) ln of that ratio (strand units), prediction (a r_e)^2 = a^2.
  This is Carl's q-asymmetry, read off the compress/stretch asymmetry of the profile.
- Pass: miss < 10 % on omega_e x_e/B_e for H2.
Status: Selected (Morse interpolation, r_e = 1 strand). Blocker found before computing: the H2 page leaves z, a_i, b_i of the
traced volumes unspecified, so Phi_1(s) per ordering must first be defined from the transfer matrices T(c,d) of the H2 table.
Any reading chosen for that is preregistered here before evaluation, and every reading tried is reported.

## Addendum R6.1 (before evaluation): reading of Phi_1 per ordering
Phi_1(ordering) = compute_Phi1 of computations/h2-molecular-binding.py (repo main, the production H2 binding probe).
s = number of strands strictly between the two protons in the ordering (0, 1, 2).
- R6a: Phi(s) = min over orderings with that s (LP ground state per separation).
- R6b: Phi(s) = mean over orderings with that s.
Both reported. If the profile has no minimum at s = 1 (Phi(1) not below both neighbours), the Morse reading does not apply and the route FAILS as stated.

## Result (after evaluation)
Phi_1 per ordering takes three values only: -2.749818 (8 orderings), -2.621345 (8), -2.240833 (8).
- R6a (min per s): Phi(0) = Phi(1) = Phi(2) = -2.749818. Flat: no minimum at s = 1. FAIL.
- R6b (mean per s): Phi(0) = -2.3891, Phi(1) = Phi(2) = -2.6856. No restoring force on the stretch side. FAIL.
Reason: Phi_1 = sum of ln|V_i| over ADJACENT pairs, so it sees which strand types touch, never how far apart the
protons are. The production H2 profile has no length dependence, so no curvature or asymmetry can be read from it.
