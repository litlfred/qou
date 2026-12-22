# Preregistration: the Nilsson ratio mu = D/C on the 7/7 magic chamber (N43 (d), N50)

Written 2026-12-13 before any Lean or probe for this question was run. Thread "Close mass-tower and
nuclear named choices", epic qou-4iop, beans qou-oqbt (N50) context, N43 (qou-gp0a).

## Question
The N50 audit (2026-12-12) left two items unchecked: the sign convention and the unit of D. In the
chamber convention of `RibbonTwistSpinOrbitShapeAndWindow.lean` (energy N*omega - C*(2 l.s) -
D*(l(l+1) - N(N+3)/2)), C is the Nilsson kappa and D is kappa*mu. The Thomas reduction N43 (d)
fixes mu = 1/2. Does the 7/7 zero-false-positive chamber `InZeroFPSevenMagicGapChamber` admit the
ray D = C/2 for any omega > 0?

## Claims, fixed before checking
- P1 (sign/unit): the Dirac-scale convention (C_dirac = -(q-1), D_dirac = -(q-1)/4) maps to the
  chamber convention as C = -C_dirac/2, D = -D_dirac, so both are positive there, in units of omega.
- P2: every point of the chamber has 1/4 < D/C < 17/41 (prediction: the bound comes from pairs of
  facets, provable by linarith over any strict ordered commutative ring).
- P3: hence the ray D = C/2 (mu = 1/2) meets the chamber nowhere, for every omega, every q and
  every common radial normalisation of C and D (raw, kinetic, or rho-dressed).
- P4: the N50 candidate value q^-2 (q-1)/4 sits in the chamber only paired with C = rho (q-1)/2,
  i.e. with mu = 1/(2 rho q^2), not with the Thomas mu = 1/2. So it is not the N43 (d) reading.

## Rules
Exact rational arithmetic (fractions) for the vertex check; Lean for P2 and P3; no measured value
enters any statement. q0 = 1.1099785827513808 only to illustrate P4. Scope (b) for P3 if P2 holds
(the invariant is the proved facet pair), scope (a) for the reading of N50.
