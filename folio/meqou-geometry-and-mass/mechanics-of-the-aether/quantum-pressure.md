Let $(\mathbf{C}, A, \tau)$ be an [archimedean](#meqou-foundations:ex:c-quantum-universe) [model of a quantum universe](#meqou-foundations:def:quantum-universe-model) with :refterm[quantum temperature]{#quantum-temperature} $T_q = \hbar_q$, and let $\mathrm{tr}_M$ be the [Jones–Markov trace](#meqou-foundations:thm:jones-markov-trace) on the Hecke tower $H_\infty(q)$. Let $S$ be a finite set of one-fibre knot states, and give each $s \in S$ a Boltzmann element $b_s \in H_\infty(q)$, the element $e^{-\beta_q \mathfrak{S}_q(s)}$ of the :refterm[categorical action]{#meqou-foundations:categorical-action} written in divided powers as $\sum_n \gamma_n(-\beta_q \mathfrak{S}_q(s))$, with $\beta_q = 1/\hbar_q = t_P(q)$. Let the region $U \subset M$ of the :refterm[brane]{#meqou-annexes:brane} consist of $|U|$ sites, so that its [quantum volume](#def:quantum-volume) is $V_q = |U|$ in site units.

The configuration space $\mathrm{Conf}_N(U)$ of $N$ knot states in $U$ consists of the assignments of a site and a state to each of $N$ knots, $(U \times S)^N$, taken up to permutation of the knots. The traced fugacity is $z = \mathrm{tr}_M\bigl(\sum_{s \in S} b_s\bigr) = \sum_s \mathrm{tr}_M(b_s)$, and the partition function on $\mathrm{Conf}_N(U)$ is the divided power
$$
  Z_q(U) = \gamma_N\bigl(|U|\, z\bigr), \qquad N!\; Z_q(U) = \sum_{c \,\in\, (U \times S)^N} \;\prod_{i=1}^{N} \mathrm{tr}_M\bigl(b_{c_i}\bigr).
$$
The **:defterm[quantum pressure]{#quantum-pressure}** on $\partial U$ is
$$
  P_q(U) = -\,\frac{\partial F_q}{\partial V_q}\bigg|_{T_q},
$$
where $F_q = -T_q \ln Z_q$ is the quantum free energy and $\partial/\partial V_q$ is the derivative in the site count of the real extension $x \mapsto -T_q\bigl(N \ln x + \ln \gamma_N(z)\bigr)$, which agrees with $F_q$ at every positive site count. At the ring level the volume step is the division-free identity $|U|^N\, Z_q(U') = |U'|^N\, Z_q(U)$.
