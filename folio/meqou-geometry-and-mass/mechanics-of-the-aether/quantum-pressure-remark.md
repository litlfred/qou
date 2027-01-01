The following split of the :refterm[quantum pressure]{#quantum-pressure} into bulk and boundary components is an ansatz; it is not derived from $Z_q$:
$$
  P_q = P_q^{(\mathrm{bulk})} + P_q^{(\mathrm{boundary})}.
$$
The bulk term is the volume derivative of $\ln Z_q$ at fixed boundary conditions. The proposed boundary term is attributed to the $q$-anomaly ($d_q^2 \neq 0$) at $\partial U$:
$$
  P_q^{(\mathrm{boundary})} = \frac{\hbar_q^2}{V_q} \,\mathrm{tr}_M \!\oint_{\partial U} \langle d_q K \,,\, d_q K \rangle_A,
$$
where $\langle\,\cdot\,,\,\cdot\,\rangle_A$ is the :refterm[Frobenius pairing]{#meqou-foundations:frobenius-pairing}. On a finite network the pairing is constructed in [the boundary pairing proposition](#prop:quantum-pressure-boundary-pairing): it is the Dirichlet pairing of the network whose horizontal conductances are scaled by $q^{-2}$, and for $K$ harmonic inside $U$ it is the Dirichlet-to-Neumann form of the values of $K$ on $\partial U$. No term of $Z_q$ as defined produces it: for $N$ free knots, $\ln Z_q$ depends on the volume only through $N \ln V_q$, so $P_q V_q = N T_q$ exactly and the boundary term is zero (the quantum ideal gas law). A nonzero boundary term needs a volume-dependent boundary contribution to $Z_q$, which is not constructed; by [the site-count power law](#meqou-standard-model:prop:site-count-power-law), a contribution that counts boundary sites changes the law by a factor that depends on the volume, unless the correction is an integer.

The pressure $P_q$ is a thermodynamic pressure, the volume derivative of a free energy. The term $Q_q = -\tfrac{\hbar_q^2}{2}\Delta_q\sqrt{\rho}/\sqrt{\rho}$ of the [Madelung fluid](#rem:madelung-fluid), also called quantum pressure in the hydrodynamic literature, is a different object: a scalar potential in the Euler equation, not a derivative of $F_q$. The two share one Dirichlet form: by part (e) of [the boundary pairing proposition](#prop:quantum-pressure-boundary-pairing), the $\rho$-weighted Madelung pressure at the boundary of a harmonic $\sqrt\rho$ is its Dirichlet pairing.

**Archimedean specialisation.** The pressure sits on the archimedean side of the algebraic→archimedean wall and invokes real- or complex-analytic constructs. Any categorical identities remain valid over an abstract coefficient ring; only their archimedean realisation is specialised here.
