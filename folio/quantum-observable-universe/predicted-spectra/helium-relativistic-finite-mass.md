The [Hylleraas ground state](#rem:helium-hylleraas-convergence) is the helium energy for a fixed nucleus and slow electrons. Two further pieces carry it to within the size of the radiative corrections.

**Finite nuclear mass.** A nucleus of mass $M$ recoils. To first order in $\varepsilon = m_e/M$ the energy becomes $E_\infty(1 - \varepsilon) + \varepsilon\,\langle p_1\cdot p_2\rangle$. The first term is the reduced mass. The second, the mass polarisation, comes from the two electrons pushing the nucleus together; in the Hylleraas state $\langle p_1\cdot p_2\rangle = 0.159070$.

**Order $\alpha^2$.** Eliminating the small component of the Dirac equation in the Coulomb field of nucleus and partner electron gives, besides the Schrödinger terms, the mass-velocity term $-\tfrac18(p_1^4 + p_2^4)$ and the Darwin terms $\tfrac{\pi Z}{2}\sum_i \delta(r_i) - \pi\,\delta(r_{12})$, all times $\alpha^2$. The magnetic interaction of the two electrons adds, in the spin singlet, the contact term $+2\pi\,\delta(r_{12})$ and the orbit–orbit term. Their expectation values in the 95-term state, in units of $\alpha^2 E_h$:

| piece | value |
|---|---|
| mass-velocity and Darwin | $-2.480856$ |
| magnetic (contact and orbit–orbit) | $+0.529446$ |
| total | $-1.951410$ |

Every matrix element is an exact number of the form $a + b\ln 2 + c\,\pi^2$ with $a, b, c$ rational.

**Comparison with experiment.** Against the measured ionisation energy of ${}^4$He, $198\,310.66637\ \mathrm{cm}^{-1}$, the prediction (with $\alpha$, $R_\infty$ and $m_e/m_\alpha$ from CODATA 2022, used only here) moves as follows:

| model | predicted − measured |
|---|---|
| fixed nucleus, nonrelativistic | $+33.89\ \mathrm{cm}^{-1}$ |
| with finite nuclear mass | $+1.92\ \mathrm{cm}^{-1}$ |
| with the mass-velocity and Darwin terms | $+7.54\ \mathrm{cm}^{-1}$ |
| with the magnetic terms | $+1.35\ \mathrm{cm}^{-1}$ |

The remaining $1.35\ \mathrm{cm}^{-1}$, a relative $6.8\times 10^{-6}$, has the sign and size of the radiative (Lamb) shift of the helium ground state at order $\alpha^3$, which is not included. The magnetic terms arise from the exchange of transverse photons between the electrons; how they are read in this framework, where exchanges are not carried by virtual photons, is open. Probe: `computations/probes/helium_breit_pauli/` (preregistered; findings, witness and comparison alongside).
