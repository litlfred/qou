# Schwinger's a_e = alpha/(2 pi) from the photon vertex? (preregistration)

2026-12-14. Written and pushed before any code for this probe exists. Thread "Derive
a_e = alpha/2pi from the photon vertex", sibling of "Derive the three CAL fundamental lengths"
(PR 14282, `lamb_two_vertex/RELATIVISTIC-CONSTANT.md`: the 3/8 in the Lamb constant
19/30 follows exactly from a_e = alpha/(2 pi), which the corpus does not derive).

## Literature first

- Schwinger, Phys. Rev. 73 (1948) 416: a_e = F2(0) = alpha/(2 pi) at one loop. In the
  Feynman-parameter form F2(0) = (alpha/pi) * Integral_0^1 dz (1 - z) z^0 ... = (alpha/pi)(1/2):
  the 1/pi is the loop-momentum measure (d^4k/(2 pi)^4 with e^2 = 4 pi alpha), the 1/2 is an
  integral over the continuum of photon momenta (Peskin-Schroeder section 6.3).
- Dispersive / sum-rule routes (Gerasimov-Drell-Hearn; Drell-Pagels 1965) also need the
  continuum photo-absorption spectrum.
- At tree level a Dirac particle has g = 2 exactly; a_e is purely a loop quantity.
- Corpus: PR 10977 (`lepton_charge_channel/FINDINGS.md`): with the centre split
  F1_X = tr(e E_Z X), F2_X = tr(e (X - E_Z X)), the vertex V = sigma0 sigma1^-1 has F2_V = 0 at
  every q on the electron e = sigma0 sigma1 sigma0 (tree level: no Pauli part, "g = 2").
  The single letters have a(q) = -1/(q^2(q^4+1)), a(1) = -1/2. PR 10951 (magnetic moments):
  negative. `lamb_continuum_plancherel`, `lamb_q_continuum`: neither the modular double nor a
  real-q q-Gamma carries the hydrogen continuum.
- Corpus near-miss to be checked, not used: `fine-structure-observation` calls
  H_q = [2]_q/(8 pi) the q-deformed "Schwinger coefficient 1/(4 pi)" inside the conjectured
  alpha fixed point. That is a coefficient of 1/alpha, not a_e.

## Hypothesis H (the algebraic one-loop vertex)

Dress the vertex V on both sides with the photon P = 1 + phi0 sigma0 + phi1 sigma1 +
phi01 sigma0 sigma1^-1 (the ruled photon, `qou-model-rulings`), in two forms fixed now:

  (A) Gamma_A = P V P,      (B) Gamma_B = P V P^dag,
  P^dag = 1 + phi0 sigma0^-1 + phi1 sigma1^-1 + phi01 sigma1 sigma0^-1 (word reversal + inverse).

Contract the photon line by <phi_a phi_b> = g delta_ab (g the loop measure, a symbol) and
take the order-g part. Centre split as in PR 10977, convention-D trace, H_3(q) exact in Q(q).
H: a_e / alpha = c(q) * g / alpha, c = F2^{(g)} / F1^{(0)}, with c computed by the probe.

## Predictions (fixed now)

P1 (rationality). c_A(q), c_B(q) lie in Q(q); c_A(1), c_B(1) are rational numbers.
  Consequence fixed now: alpha/(2 pi) is then reachable only if the measure g supplies
  alpha/pi, and the vertex algebra does not supply g. Then H does not derive a_e: the 1/2
  (Schwinger's continuum integral) and the 1/pi (loop measure) are both outside the vertex.
P2 (Pauli part at one loop). c_A(1) and c_B(1) are not both 0 (the single letters carry a
  Pauli part, PR 10977). If both are 0, the algebraic loop has no Pauli term at all.
P3 (no forcing). No combination of corpus pi-carrying constants (a_0 = 1/(4 pi),
  H_q = [2]_q/(8 pi), zero mode 2/(3 pi)) is selected by the vertex algebra; any equality with
  1/(2 pi) needs an integer chosen by hand and is recorded as numerology, not as a derivation.
P4 (near-miss check, labelled; measured value used only here, never in a proof).
  4 H_q0 alpha = [2]_q0 alpha/(2 pi) differs from the measured a_e by more than 0.1 %, in the
  wrong direction (measured a_e / (alpha/2pi) = 0.99848, higher loops), so the q-Schwinger
  reading is refuted as a value of a_e.

Overall prediction: negative. a_e = alpha/(2 pi) and hence the 3/8 stay literature inputs.

## Rules
Exact arithmetic in Q(q) (sympy), blocks and weights of `lepton_charge_channel_probe.py`.
No fitting, no measured value except in P4. Scope (a): one word, n = 3.
