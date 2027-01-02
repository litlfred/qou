Let $(\mathbf{C}, A, \tau)$ be an [archimedean](#meqou-foundations:ex:c-quantum-universe) [model of a quantum universe](#meqou-foundations:def:quantum-universe-model) with :refterm[quantum temperature]{#quantum-temperature} $T_q = \hbar_q$, and let $Z_q(U) = \gamma_N(|U|\, z)$ be the partition function of $N$ knot states in a region $U$ of $|U|$ sites, as in the [quantum pressure](#def:quantum-pressure), with traced fugacity $z = \sum_{s} \mathrm{tr}_M(b_s)$. The Boltzmann elements $b_s = e^{-\mathfrak{S}_q(s)/T}$ depend on the temperature, so $z = z(T)$ does too. With the quantum free energy $F_q = -T \ln Z_q$, the **:defterm[quantum entropy]{#quantum-entropy}** of $U$ is
$$
  S_q(U) = -\,\frac{\partial F_q}{\partial T}\bigg|_{V_q}, \qquad \text{at } T = T_q,
$$
where $\partial/\partial T$ is the derivative of the real extension $T \mapsto -T \ln \gamma_N\bigl(|U|\, z(T)\bigr)$ at fixed site count $V_q = |U|$. For the free knot gas,
$$
  S_q = \ln Z_q + N\, T_q\, \frac{z'(T_q)}{z(T_q)}, \qquad T_q S_q = E_q - F_q, \qquad E_q = T_q^2\, \frac{\partial \ln Z_q}{\partial T} = N\, T_q^2\, \frac{z'(T_q)}{z(T_q)}.
$$
