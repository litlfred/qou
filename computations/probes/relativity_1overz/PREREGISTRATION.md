# Relativistic correction in the 1/Z expansion: preregistration

Written 2026-12-19 before any number in this probe was computed. Follow-on to
`../third_order_1overz/RESULT.md` (lithium-like) and
`../sodium_like_third_order/RESULT.md` (sodium-like), where the residual after
third order rises again at high Z in the direction of relativity.

## Literature first

The double expansion of the relativistic energy in powers of alpha^2 and 1/Z is
Layzer and Bahcall, Ann. Phys. 17, 177 (1962) (light ingest; not fetched,
access not verified here). Its leading term for a single valence electron over
a closed core is the hydrogenic Dirac correction of that electron (core terms
cancel in the ionisation energy at order alpha^2 Z^4). The next term, order
alpha^2 Z^3, is the first-order 1/Z correction to the Breit-Pauli expectation
value: 2 <psi0|H_BP|psi1> plus the two-body Breit-Pauli terms in psi0.
U. I. Safronova and coworkers tabulate such coefficients for the lithium
sequence; no value is copied from them.

## Model

IP_rel(Z) = IP_third(Z) + alpha^2 [ R0 Z^4 + R1 Z^3 ], with

- R0 the hydrogenic Dirac term for the (2J+1)-weighted centroid of the
  valence level nl: R0 = (1/(2 n^3)) (c_l - 3/(4n)), c_0 = 1, c_l = 1/(l+1/2)
  for l >= 1 (exact rational).
- R1 computed from the same Z = 1 hydrogenic engine as the third-order runs
  (one-body mass-velocity and Darwin with psi1; two-body Darwin and
  spin-other-orbit terms in psi0). Exact rational where the integrals allow.

alpha is an input. Which value (CODATA, labelled as measured, or the
framework's own) is the owner's choice on the open card; both runs use the same
R0 and R1, so the choice changes only the comparison column.

## Gates

- **G1.** R0 Z^4 alpha^2 equals the alpha^2 term of the Dirac energy of a
  hydrogen-like ion to all printed digits for n = 2, 3 and every l.
- **G2.** R1 for helium-like 1s^2 (core only) agrees with a published alpha^2 Z^3
  coefficient if one is found; otherwise G2 is reported as not checked.

## Predictions (stated before computing R1)

- **P1.** R0 alone overshoots: with only the alpha^2 Z^4 term, the Ca X 3s
  error changes sign. (Expected because the valence electron sees a screened
  charge, so R1 is negative.)
- **P2.** R1 < 0 for 2s, 2p, 3s and 3p.
- **P3.** With R0 + R1, Z^2 x residual for Na-like 3p is flat within +/- 0.5
  from Z = 14 to Z = 20, and the 3s column no longer rises from Z = 17.
- **P4.** With R0 + R1, the lithium-like 2s and 2p errors fall below 0.1 % for
  every Z from 6 to 10.

## Decision rule

If G1 and P2 to P4 hold, the relativistic terms are recorded and the remaining
residual is attributed to fourth order and above. Any failure is a scope-(a)
negative with its size.
