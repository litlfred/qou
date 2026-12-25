# Follow-ups preregistration (2026-12-18, written before the computations below)

F1 tau/mu lifetime (lepton universality, ratio form). In the SM ratio form
  tau_tau = tau_mu * B(tau -> e nu nubar) * (m_mu/m_tau)^5 * [f(x_mu) r_mu / (f(x_tau) r_tau)],
qou changes only m_tau/m_mu (Koide-derived m_tau/m_e = 3477.442306, qou m_mu/m_e = CODATA * (1 + 2.112e-7)).
Prediction: the qou value shifts the predicted tau_tau by -5 * delta ln(m_tau/m_mu) ~ -300 ppm (vs CODATA m_tau),
which is about 0.1 sigma of the experimental and B_e-propagated error (~0.2-0.3 %). Pass if |shift| < 1 sigma.
Expected: pass, with low power (the test cannot discriminate below ~0.2 %). Comparison only; no measured value enters a proof.

F2 g = 2 as a spin lift. Statements to formalise (ring-first): (a) the gamma cancellation of Eq. 5-6 of
Hertzog-Hoferichter: omega_s - omega_c = -(g/2 - 1) qB/m for every gamma (pure ring identity);
(b) the double cover: for A in SL2 over a commutative ring with involution-free form, the vector built from a
spinor psi as psi psi^T J (or psi psi-bar) transforms by the adjoint action of A, i.e. the spin vector moves by
the image of the lift; with g = 2 the spin generator equals the lift of the momentum generator.
F2c q-version candidate: replace the double-cover weight ratio 2 = (vector weight)/(spinor weight) by the
U_q(sl2) Casimir/weight ratio [2]_q. Disclosure: before writing this file I computed in my head that this gives
a = ([2]_q - 2)/2 = w/2 ~ 5.4e-3 at q0, about 4.7x the measured a_mu ~ 1.166e-3. Prediction: FAIL (not O(alpha),
and lepton-universal, so it cannot split a_e from a_mu). Recorded as a negative whatever the decimals.
