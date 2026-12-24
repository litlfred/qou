# Preregistration 4: representation-theoretic scaling factor (qou-r6r0, owner hints 2026-12-05 20:15Z)

Committed before the probe runs. Disclosure: a hand estimate of dim_q(27) at q0 (about 29.5) was made while reading the
owner's hint "eight weights ... scaling factors, representations and characters", before this file; so the 27 was
suggested, not found blind. The motivation is literature-standard, not chosen by the number: in flavour SU(3) the NN
spin-singlet (1S0) channel lies in the 27 of 8x8, the spin-triplet (deuteron) channel in the 10-bar.

## Candidates (exactly 3, fixed now)
Quantum dimension via the Weyl formula with [n] = (q^n - q^-n)/(q - q^-1), q = q0 (Hecke convention, sigma eigenvalues q, -1/q).
 K1: dim_q(27) = [3]^2 [6]/[2].
 K2: the same with [n] taken at q^2 (the other common convention).
 K3: symmetric output channels of 8x8 (1 + 8 + 27), q-dimension sum.
Reported alongside (not trials): all q-dimensions of 8x8 = 1+8+8+10+10bar+27 and the check dim_q(8)^2 = their sum.
Target: c = Delta3/[eps*Omega_F/(2A)] = 29.66 / 30.25 / 29.38 in the three wide bands (probe 1); finer bins (S1) are reported.
Hit window [28.5, 31.0] as in PREREGISTRATION_STRUCTURE.md. Control: of the 5 distinct q-dimensions of 8x8 (+K2,K3) report how many land in the window.
## Predictions
* P1: K1 lies in the window (hand estimate 29.5); K2 and K3 do not.
* P2: c is NOT flat in finer bins (S1 spread > 8 %): the measured c(A) rises then falls, so a single constant cannot be the whole structure.
* Label if P1 holds: Reading with a role (pair closure summed over the states of the 27 channel), scope-(a)-open; no Conditional row without a compiled Lean class (dimension identity only), and the empirical c(A) shape is not explained.
