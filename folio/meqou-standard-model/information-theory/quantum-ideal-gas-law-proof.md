The idea is the classical one: for knots that do not interact, the volume enters the partition function only through the number of places a knot can sit, so the free energy depends on $V_q$ only through a term $N\ln V_q$, and differentiating that term gives the ideal-gas law. The single-particle partition function in a single $S^3$ fibre is

$$
  z_q
  \;=\;
  \sum_{K \,\in\, \mathrm{Conf}_p}
  e^{-\beta_q \, \mathfrak{S}_q(K)}.
$$

For $N$ non-interacting knots across $|U|$ :refterm[brane]{#meqou-annexes:brane} points, the total partition function is

$$
  Z_q
  \;=\; \frac{1}{N!}
  \left( |U| \cdot z_q \right)^N.
$$

The factor of $1/N!$ accounts for isotopy indistinguishability under the :refterm[braid group]{#meqou-foundations:braid-group} action on $\mathrm{Conf}(U)$. The volume is $V_q = |U| \cdot \pi^2 [2]_q$, the number of sites times the $q$-deformed volume $\pi^2[2]_q$ of one $S^3$ fibre (which is $2\pi^2$ at $q = 1$). Only the proportionality $V_q \propto |U|$ is used, so the result does not depend on that fibre volume. Substituting $|U| = V_q/(\pi^2[2]_q)$, the free energy $F_q = -T_q \ln Z_q = -T_q\bigl(N \ln V_q + N\ln z_q - N\ln(\pi^2[2]_q) - \ln N!\bigr)$ depends on $V_q$ only through $N \ln V_q$, since $z_q$ is independent of $V_q$. Hence

$$
  P_q \, V_q
  \;=\; -V_q\,\frac{\partial F_q}{\partial V_q}\bigg|_{T_q}
  \;=\; N \, T_q
$$

$\square$

A shift of $\ln z_q$ independent of $V_q$ at fixed $T_q$ leaves $\partial F_q/\partial V_q$ unchanged, so the anomaly-corrected form of the statement needs a $V_q$-dependent boundary term whose volume derivative is $NT_q\hbar_q^2\langle\mathfrak{S}^{\mathrm{ex}}_q\rangle/([2]_qV_q)$.
