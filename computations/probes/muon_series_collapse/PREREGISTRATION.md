# Do the higher terms of the muon series cancel? (written 2026-12-23, before the probe in this directory first ran)

Thread "Explain the muon and proton q0 gap". Diagnostic: nothing is fitted, chosen by its residual, or wired.

## Symbolic claim (to be proved in Lean, no measured value)
Write -log Z = V/t + kappa*log t + c + s_1 t + s_2 t^2 + ... (kappa and s_k with the signs of the object used).
1. A chart u = t + O(t^2) with -d(log Z)/du = V/u^2 exactly, to all orders, forces kappa = 0.
2. If kappa = 0 (and V is a unit) such a chart exists, and it is unique up to the constant c: V/u = V/t + c + s_1 t + ...
3. That chart is hbar_q = 1 - q^{-1} (t = log q), or any Moebius chart in q, only if s_k = V*B_{k+1}/(k+1)! for all k;
   so s_1 = V/12 and s_2 = 0.
For 4_1 (literature: Zagier 2010, Garoufalidis-Kashaev; corpus Ohtsuki rungs) s_2 = +-1/54 and Kashaev's invariant has
kappa of size 3/2. Expected conclusion: the terms do not cancel.

## Numerical question (a cancellation at the single value q0 is not excluded by 1-3)
Full function, not the series: the 4_1 state integral Z(b) = int_{R+i0} Phi_b(x)^2 exp(-pi i x^2) dx, hbar = 2 pi b^2.
Evaluate the relative deviation D = hbar^2/V * |d log|Z| / d hbar| - 1 at
(a) hbar = hbar_q(q0), compared with V/hbar_q^2; (b) hbar = log q0, compared with V/(log q0)^2; and
(b') hbar = log q0 compared with V/hbar_q^2, with the derivative taken in hbar_q (chain rule).
Also D for Kashaev's normalisation at (a): add (3/2) hbar/V to the growing branch.

Validation, fixed now: Z(b=1) = (e^{V/2pi} - e^{-V/2pi})/sqrt(3) (Garoufalidis-Kashaev) to 20 digits; and two
quadrature grids agree to 15 digits.
Predictions: N1 |D(a)| lies in [3.5e-4, 5.0e-4] and is negative, so it is over 1000 times the needed -2.112e-7.
N2: D from the three known loop terms agrees with the full function to 1 % (no large non-perturbative part).
N3: in (b') |D| > 1e-4. A value within 10 % of -2.112e-7 in any case would be reported, not adopted.
