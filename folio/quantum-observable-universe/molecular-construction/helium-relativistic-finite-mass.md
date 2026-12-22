The [Hylleraas ground state](#rem:helium-hylleraas-convergence) is the helium energy for a fixed nucleus and slow electrons. Two further pieces carry it to within the size of the radiative corrections.

**Finite nuclear mass.** A nucleus of mass $M$ recoils. With $\varepsilon = m_e/M$ the energy becomes $\bigl(E_\infty + \tfrac{\varepsilon}{1+\varepsilon}\langle p_1\cdot p_2\rangle\bigr)/(1 + \varepsilon)$, to first order in the mass polarisation. The first term is the reduced mass. The second, the mass polarisation, comes from the two electrons pushing the nucleus together; in the Hylleraas state $\langle p_1\cdot p_2\rangle = 0.159070$.

**Order $\alpha^2$.** Eliminating the small component of the Dirac equation in the Coulomb field of nucleus and partner electron gives, besides the Schrödinger terms, the mass-velocity term $-\tfrac18(p_1^4 + p_2^4)$ and the Darwin terms $\tfrac{\pi Z}{2}\sum_i \delta(r_i) - \pi\,\delta(r_{12})$, all times $\alpha^2$. The magnetic interaction of the two electrons adds, in the spin singlet, the contact term $+2\pi\,\delta(r_{12})$ and the orbit–orbit term. This is the Breit–Pauli Hamiltonian (Bethe and Salpeter, 1957). Its expectation values in the 95-term state, in units of $\alpha^2 E_h$:

| piece | value |
|---|---|
| mass-velocity and Darwin | $-2.480856$ |
| magnetic (contact and orbit–orbit) | $+0.529446$ |
| total | $-1.951410$ (converged literature value $-1.951755$, Fang et al., 2023) |

Every matrix element is an exact number of the form $a + b\ln 2 + c\,\pi^2$ with $a, b, c$ rational; the expectation values use a variational state computed to 50 digits.

**Comparison with experiment.** Against the measured ionisation energy of ${}^4$He, $198\,310.66637\ \mathrm{cm}^{-1}$ (Kandula et al., 2010), the prediction (with $\alpha$, $R_\infty$ and $m_e/m_\alpha$ from CODATA 2022, used only here) moves as follows:

| model | predicted − measured |
|---|---|
| fixed nucleus, nonrelativistic | $+33.89\ \mathrm{cm}^{-1}$ |
| with finite nuclear mass | $+1.92\ \mathrm{cm}^{-1}$ |
| with the mass-velocity and Darwin terms | $+7.54\ \mathrm{cm}^{-1}$ |
| with the magnetic terms (reading open) | $+1.35\ \mathrm{cm}^{-1}$ |

With the terms of the Dirac–Coulomb reduction the gap is $7.54\ \mathrm{cm}^{-1}$, a relative $3.8\times 10^{-5}$. The magnetic terms arise from the exchange of transverse photons between the electrons; how they are read in this framework, where exchanges are not carried by virtual photons, is open, so they are listed separately. With them the gap is $1.35\ \mathrm{cm}^{-1}$, which is the size of the radiative corrections of order $\alpha^3$ that are not included. Probe: `computations/probes/helium_breit_pauli/` (preregistered; findings, witness and comparison alongside).
