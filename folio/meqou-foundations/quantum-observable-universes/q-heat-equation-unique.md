Let $V$ be a module over a commutative ring $R$ and $\Delta_q \colon V \to V$ an $R$-linear operator, and read solutions as in [existence of a formal solution of the $q$-heat equation](#prop:q-heat-equation-exists): divided-power series $u(t) = \sum_{n \geq 0} u_n\, t^{[n]}$ with $\partial_t u = -\Delta_q u$.

1. For every $u_0 \in V$ there is exactly one solution with $u(0) = u_0$, namely $u_n = (-\Delta_q)^n u_0$. If every $n!$ is invertible in $R$, there is likewise exactly one solution $\sum_n c_n t^n \in V[[t]]$ with $c_0 = u_0$.
2. Suppose $V = \bigoplus_j V_j$ with $\Delta_q(V_j) \subseteq V_j$ for every $j$, and write $\pi_j \colon V \to V_j$ for the projections. (For the coordinate algebra $A$ of a [quantum universe](#def:quantum-universe) decomposed into invariant Peter–Weyl summands, the $V_j$ are the isotypic components and $\Delta_q$ is the $q$-Laplacian.) Then each $\pi_j$ commutes with $\Delta_q$, and the component $\pi_j u$ of the solution is the solution in $V_j$ with initial datum $\pi_j u_0$:

$$
  \pi_j u(t) \;=\; \sum_{n \geq 0} \bigl((-\Delta_q|_{V_j})^{n}\, \pi_j u_0\bigr)\, t^{[n]} \qquad \text{for all } j .
$$
