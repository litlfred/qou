# Preregistration: the third-order 1/Z term for one valence electron over 1s^2

Written before any lithium third-order number exists. The He-like engine
[`he_third_order.py`](he_third_order.py) has run, but only on the He-like
ground state, which is the validation gate below. No measured value enters
the model; NIST levels enter only at the comparison.

## What is computed

E = -B0 Z^2 + B1 Z + B2 + B3/Z + ... for 1s^2 nl, Z = 1 hydrogenic H0,
V = sum 1/r_ij. B3 is the Rayleigh-Schrodinger third-order energy, obtained
by Wigner's 2n+1 rule, E3 = <psi1|V - E1|psi1>, from the same first-order
function psi1 that gave the second-order term (PR 15783). The valence term is
DeltaE3(nl) = E3(1s^2 nl) - E3(1s^2). Integrals are exact rationals; sums in
ball arithmetic (python-flint arb, 400 bits) or mpmath at 80+ digits. No float64.

## Gate (must pass before any lithium number is reported)

- **G1.** He-like ground state: E3 within 2e-5 of 0.0086990 (Baker, Freund,
  Hill and Morgan, Phys. Rev. A 41, 1247 (1990), Table III). The digits are
  quoted from memory and are to be checked against the paper before the result
  is written; if the check cannot be made, the gate is stated against the
  engine's own N and L convergence only, and that is said.
- **G2.** The lithium engine with the valence electron removed reproduces the
  He-like E3 from G1 to 1e-8 (same basis), as the second-order engine did.

## Predictions (lithium sequence)

The measured Z x residual after second order (PR 15783, RESULT.md) is about
+0.04 hartree for 2s and +0.10 for 2p for Z = 4 to 8. Since the residual is
IP_obs - IP_model and the ionisation energy carries -DeltaE3/Z:

- **T1.** DeltaE3(2s) lies in [-0.06, -0.02] hartree.
- **T2.** DeltaE3(2p) lies in [-0.14, -0.06] hartree.
- **T3.** With the third-order term added, the 2s and 2p ionisation energies
  are within 0.1 % of NIST for every Z = 5 to 8.
- **T4.** Li I 2s improves from -8.1 % to within 3 %.

## Decision rule

T1 to T3 all hold: lithium-like 2s and 2p are recorded as third-order exact,
with the remainder at fourth order plus the relativistic onset. Any failure is
recorded as a scope-(a) negative for that level and order, with the numbers.
G1 failing stops the lithium step: no lithium third-order number is reported.

The sodium-like sequence (one valence electron over 1s^2 2s^2 2p^6) follows
the same rule set once its second-order run is scored (sodium_like_second_order).
