# The exponential sectors of the figure-eight knot and the muon gap (written 2026-12-26, before the probe in this directory first ran)

Thread "Explain the muon–proton 211 ppb gap" (owner, 2026-12-26: *"one to attack the non-perturbative
figure-eight muon readout (+211.206 ppb) next"*). Diagnostic: nothing is fitted, wired, or chosen by its residual.
CODATA 2022 is on the comparison side only.

## Mechanisms, stated from the structure

V = Vol(4_1). The three flat connections of 4_1 are geometric (action V), trivial (action 0) and conjugate
(action -V). Garoufalidis-Gu-Marino-Wheeler (arXiv:2111.04763) give every Stokes constant: small integers times
powers of q~ = exp(-2 pi i/tau). So the non-perturbative content of 4_1 is this list and nothing else.

- **NP1, conjugate sector.** Andersen-Kashaev state integral Z(hbar), hbar = 2 pi b^2 real: relative weight exp(-2V/hbar).
- **NP2, trivial sector.** Kashaev-type invariant: s(Phi_1) + (hbar/2pi)^{3/2} s(Phi_0): relative weight
  3^{1/4} (hbar/2pi)^{3/2} exp(-V/hbar).
- **NP3, q really equal to q_0.** Then tau = i t/(2 pi), t = log q_0, the three sectors are phases of comparable size and only
  q~ = exp(-4 pi^2/t) is small. By (39) and (41a) of that paper the geometric sector alone is exactly
  W = tau^{-1/2} G0(q) - tau^{1/2} G1(q), up to q~. Readout: |d arg W/dt| against V/t^2.
- **NP4, q really equal to q_0, no sector isolated.** Readout |d log|G0|/dt| against V/t^2.
- **NP5, the words' own closures (muon T(2,4), electron Hopf).** Hikami (math-ph/0305039): Kashaev's invariant of T(2,4) is the
  Eichler integral of 2 eta^3. At real q it is F = 2 sum_k (-1)^k q^{-k(k+1)/2}, F -> 1; the Hopf factor is 1.
  Non-perturbative weight exp(-pi^2/(2t)). This is the flavour-dependent case. Multiplying the ratio by F has no derivation; it is
  tested because it is the only exact invariant of the two words with an exponential sector.

## Criterion

D = readout/(V/hbar^2) - 1. The proton value of q_0 needs D = -2.112e-7 +- 0.22e-7. A mechanism passes only if its whole D lies there.
A hit is reported with the number of mechanisms tried, never adopted.

## Disclosure

Rough sizes were estimated by hand before writing this (exp(-V/hbar_q) = 1.3e-9, exp(-2V/hbar_q) = 1.6e-18,
exp(-pi^2/(2t)) about 3e-21), and the state-integral value D = -4.10e-4 is known from the 2026-12-23 audit.

## Predictions

- P1. D(full state integral) minus D(Borel-Pade sum of the perturbative series) has size between 1e-19 and 1e-16.
- P2. The trivial sector moves D by 1e-12 to 1e-11 in size. An integer multiplier reaching the gap would have to exceed 10^4.
- P3. |D| of NP3 lies in [4e-4, 6e-4], with the wrong sign (positive), against V/t^2.
- P4. NP4 misses by more than 50 %.
- P5. F - 1 lies in [0.01, 0.04].
- P6. No mechanism passes.

Validation fixed now: perturbative coefficients read off Kashaev's invariant must reproduce 11/(72 sqrt3), 697/(2 (72 sqrt3)^2),
724351/(30 (72 sqrt3)^3) to 20 digits; W must agree with the perturbative series at t = 0.05 to the size of the
least term.
