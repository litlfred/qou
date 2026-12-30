Let $\mathbf{C}$ be the category of a :refterm[quantum observable universe]{#quantum-observable-universe} with [state bundle](#ex:c-quantum-universe) $\mathcal{S}$, let $V$ be the module of sections $\mathcal{S} \to \emptystrand_{\mathbf{C}}$ over a commutative ring $R$, and suppose the $q$-Laplacian $\Delta_q \colon V \to V$ of the [$q$-heat equation](#def:q-heat-equation) is $R$-linear. A formal solution is a divided-power series $u(t) = \sum_{n \geq 0} u_n\, t^{[n]}$ with $u_n \in V$, on which $\partial_t\, t^{[n+1]} = t^{[n]}$ and $\partial_t\, t^{[0]} = 0$. For every initial datum $u_0 \in V$ the series

$$
  u(t) \;=\; \sum_{n \geq 0} \bigl((-\Delta_q)^{n} u_0\bigr)\, t^{[n]}
$$

satisfies $u(0) = u_0$ and $\partial_t u = -\Delta_q u$, coefficient by coefficient in $t$. If every $n!$ is invertible in $R$, then $t^{[n]} = t^n/n!$, and the ordinary power series

$$
  u(t) \;=\; \sum_{n \geq 0} \frac{(-t)^n}{n!}\, \Delta_q^{\,n} u_0 \;\in\; V[[t]]
$$

satisfies $u(0) = u_0$ and $\partial_t u = -\Delta_q u$.
