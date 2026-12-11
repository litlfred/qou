*The seven coefficients of the atomic mass formula are taken to be products of quantum integers $[n]_q$ times $m_e$:*
- *Volume: $\lambda_V = 2[2]_q[7]_q \cdot m_e$.*
- *Surface: $\lambda_S = 2[4]_q^2 \cdot m_e$.*
- *Coulomb: $\lambda_C = (q - q^{-1})[6]_q \cdot m_e$.*
- *Asymmetry: $a_\mathrm{asym} = 3[2]_q[7]_q \cdot m_e$.*
- *Pairing: $\delta_P = [3]_q[7]_q \cdot m_e$.*
- *Exchange Coulomb: $\lambda_\mathrm{ex} = \dfrac{[3]_q}{[2]_q} \cdot m_e$.*
- *Shell correction: $\delta_S = [2]_q^2[3]_q \cdot m_e$.*

*The conjecture is that these are the Bethe–Weizsäcker liquid-drop coefficients, together with an exchange-Coulomb and a shell-closure term, with $q = q_0$.*

For every $q$ and $m_e$ the $q$-integer form forces four relations among the coefficients, whatever the value of $q$:
$$
  2\,a_\mathrm{asym} = 3\,\lambda_V, \qquad
  2[2]_q\,\delta_P = [3]_q\,\lambda_V, \qquad
  \delta_S = [2]_q^3\,\lambda_\mathrm{ex}, \qquad
  \lambda_\mathrm{ex}\,(q - q^{-1})[6]_q[2]_q = \lambda_C\,[3]_q .
$$
The first two hold because asymmetry, volume and pairing share the factor $[7]_q$ and differ only in the remaining $q$-integers; the last two hold because $\lambda_\mathrm{ex}$ carries $[3]_q/[2]_q$, so multiplying back by the appropriate power of $[2]_q$ recovers $\delta_S$ and the Coulomb term. They are identities in any commutative ring in which $[2]_q$ is invertible, and Lean checks them with $q$ and $m_e$ as symbols.

These relations are what the conjecture predicts independently of any fit: for instance, the asymmetry coefficient must be exactly three halves of the volume coefficient. The volume, surface and Coulomb terms are read from the per-nucleon Wedderburn channel product; the pairing term reflects the Chebyshev sign alternation of iterated Hecke generators, not Pauli exclusion.

The values of the coefficients at $q_0$, and how they compare with the fitted liquid-drop coefficients and with measured binding energies, are in the [measured comparison for the $q$-integer mass formula](#rem:q-integer-mass-formula-measured-comparison).
