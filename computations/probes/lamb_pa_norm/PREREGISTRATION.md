# Lamb-shift dipole vertex: normalisation by the central vertex channel (preregistration)

2026-12-14. Written before any code for this probe exists. Thread "Derive the three CAL
fundamental lengths". Builds on PR 13809 (Lamb-shift audit section 14, free choice (i):
p·A normalisation) and PR 10977 (the vertex sigma0 sigma1^-1 couples to the electron
purely through the centre of H_3(q), F2_V = 0 at every q).

## Hypothesis H

The Bethe self-energy uses the minimal coupling (e/m) p·A once at each of two vertices.
H: the QOU weight of one such vertex is the central vertex amplitude normalised by the
bare trace,

  kappa(q) = tr_D(e · sigma0 sigma1^-1) / tr_D(e),   e = sigma0 sigma1 sigma0 in H_3(q),

convention-D Markov trace, exact in Q(q), no measured input. The loop carries kappa^2.

## Predictions (fixed now)

P1 (classical limit). kappa(1) = 1. If kappa(1) is not 1, H as stated needs an extra
constant and is refuted in scope (a); no constant is introduced to repair it.
P2 (bar symmetry). kappa(q^-1) = kappa(q) up to a power of q that is stated exactly.
P3 (size of the q-correction). If P1 holds, |kappa(q0)^2 - 1| is of order hbar_q =
1 - 1/q0 = 0.099. The literature Bethe formula with A50, A60 matches C VI and O VIII to
0.2 to 0.4 percent (audit section 10), so a correction of that order would contradict
the data. Prediction: H fails P3 (kappa^2 differs from 1 by more than 1 percent at q0),
i.e. the central vertex amplitude cannot be the p·A weight without a further rule that
cancels its first order in hbar_q.

## Inputs and rules

q0 from the precision module (`set_compute_dps()`), convention D (z_D = q^3/(q^2+1)).
Symbolic part in sympy over Q(q). No fit, no tuned constant. A null on P1 or P3 is
reported as a scope-(a) negative and nothing is wired.
