Under the stated hypotheses everything follows from two facts: a matrix moves across the pairing as its transpose, $\langle d x, y\rangle = \langle x, d^{\mathsf T} y\rangle$, which is the discrete Stokes theorem, and $d_1 d_0 = 0$.

*Hodge orthogonality.* Moving $d_1^{\mathsf T}$ across the pairing gives $\langle d_0 a, d_1^{\mathsf T} w\rangle = \langle d_1 d_0 a, w\rangle = 0$. In the same way $\langle v, d_0 p\rangle = \langle d_0^{\mathsf T} v, p\rangle$, which vanishes when $v$ is incompressible.

*Energy equality.* Pair the equation of motion with $v$. The advection term vanishes by hypothesis and the pressure term by the first part, so only $-\nu\langle v, \Delta_1 v\rangle$ is left. The Laplacian is built so that its quadratic form is a sum of squares:
$$
  \langle v, \Delta_1 v\rangle = \langle d_0^{\mathsf T} v, d_0^{\mathsf T} v\rangle + \langle d_1 v, d_1 v\rangle .
$$
The first square measures compression and is zero here. The second is $\langle\omega, \omega\rangle$, so all dissipation happens where there is vorticity. Over an ordered ring $\langle\omega, \omega\rangle$ is a sum of squares, hence non-negative, and $\langle v, \dot v\rangle \le 0$ when $\nu \ge 0$.

*Harmonic circulation.* Pair the equation of motion with $h$ instead. The pressure term vanishes because $d_0^{\mathsf T} h = 0$. For the viscous term, $\Delta_1$ is symmetric, so $\langle h, \Delta_1 v\rangle = \langle \Delta_1 h, v\rangle$, and $\Delta_1 h = d_0(d_0^{\mathsf T} h) + d_1^{\mathsf T}(d_1 h) = 0$. Only the advection term survives. A harmonic flow is thus invisible to friction.

*Total circulation.* Let $\mathbf 1 \in C^2$ be the constant cochain $1$. That the faces sum to a cycle means $d_1^{\mathsf T} \mathbf 1 = 0$: each edge is met once in each direction. Then $\sum_f \omega_f = \langle \mathbf 1, d_1 v\rangle = \langle d_1^{\mathsf T} \mathbf 1, v\rangle = 0$.
