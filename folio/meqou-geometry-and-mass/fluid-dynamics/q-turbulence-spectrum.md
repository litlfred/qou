Consider the :refterm[brane]{#meqou-annexes:brane} fluid at [aether deformation parameter](#meqou-foundations:def:aether-parameter) $q > 1$, and a statistically steady turbulent vortex tangle that spans $N \ge 2$ grains, with [Planck--Reynolds number](#rem:planck-reynolds) $\mathrm{Re}(N) = 2N$.

**Conjecture.** In the inertial range, that is for the modes $k \ge 1$ with $q^k \le \mathrm{Re}(N)^{3/4}$, the time-averaged energy per unit wavenumber is
$$
  E_q(k) = C_q\, \varepsilon^{2/3}\, [k]_q^{-5/3}\, \frac{k}{[k]_q},
$$
where $\varepsilon$ is the mean rate at which energy passes through the inertial range and $C_q$ is a constant that depends on $q$ only. The factor $k/[k]_q$ accounts for the unequal spacing of the $q$-integers.

**What follows from the formula.** [The cascade proposition](#prop:critical-exponent) proves these consequences.

- At $q = 1$ the formula is the Kolmogorov law $E(k) = C_1\, \varepsilon^{2/3} k^{-5/3}$.
- The cascade has finite depth. Its number of modes is at most $\tfrac34 \ln(2N)/\ln q$, which has order $(q-1)^{-1}$ as $q \to 1$ for fixed $N$.
- The difference quotient $\bigl([k+1]_q^{2/3} - [k]_q^{2/3}\bigr)/\bigl([k+1]_q - [k]_q\bigr)$ is at most $[k+1]_q^{-1/3}$, so it falls exponentially at high modes. It is not the energy flux, which is $\varepsilon$ at every mode of the inertial range.
- The spectrum falls strictly from the first mode to the second, by a positive amount at every $q \ge 1$. This is a property of the spectrum and does not show that a laminar flow is stable.

**Historical note.** The classical law is also called the Kolmogorov–Obukhov spectrum: Obukhov worked out the energy spectrum independently in 1941 \cite{obukhov1941}.
