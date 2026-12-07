The :refterm[quantum pressure]{#quantum-pressure} decomposes into bulk and boundary components:
$$
  P_q = P_q^{(\mathrm{bulk})} + P_q^{(\mathrm{boundary})}.
$$
The bulk term represents the volume derivative of $\ln Z_q$ at fixed boundary conditions. The boundary term arises directly from the $q$-anomaly ($d_q^2 \neq 0$) at $\partial U$:
$$
  P_q^{(\mathrm{boundary})} = \frac{\hbar_q^2}{V_q} \,\mathrm{tr}_M \!\oint_{\partial U} \langle d_q K \,,\, d_q K \rangle_A,
$$
where $\langle\,\cdot\,,\,\cdot\,\rangle_A$ is the :refterm[Frobenius pairing]{#frobenius-pairing}. On a finite network the pairing is constructed in [the boundary pairing proposition](#prop:quantum-pressure-boundary-pairing): it is the Dirichlet pairing of the network whose horizontal conductances are scaled by $q^{-2}$, and for $K$ harmonic inside $U$ it is the Dirichlet-to-Neumann form of the values of $K$ on $\partial U$.

**Archimedean specialisation.** The pressure sits on the archimedean side of the algebraic→archimedean wall and invokes real- or complex-analytic constructs. Any categorical identities remain valid over an abstract coefficient ring; only their archimedean realisation is specialised here.
