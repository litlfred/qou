Let $R$ be a commutative ring and $q \in R$, and write $[n]_q = 1 + q + \cdots + q^{n-1}$ and $[n]_q! = [1]_q [2]_q \cdots [n]_q$. Let the Jackson derivative act on formal power series by $D_q\, x^n = [n]_q\, x^{n-1}$; when $q - 1$ is invertible this is the quotient $(q^n - 1)/(q - 1)$. Assume every $[n]_q$ with $n \geq 1$ is invertible in $R$. Then the formal power series
$$
  \exp_q(x) = \sum_{n \ge 0} \frac{x^n}{[n]_q!} \in R[\![x]\!]
$$
satisfies the flow equation $D_q \exp_q = \exp_q$ with $\exp_q(0) = 1$ of the [$q$-exponential](#meqou-foundations:def:q-exponential), and it is the only formal power series that does. Hence any realisation of the grouplike $\exp_q \in G(\mathcal{H}_q)$ in $R[\![x]\!]$ that intertwines $D_q$ and evaluation at $0$ sends it to this series.

**Archimedean specialisation.** For real $q > 1$ the series converges at every real $x$.

This part sits on the archimedean side of the algebraic→archimedean wall. It invokes real- or complex-analytic constructs—real-valued physical observables, bounds, transcendental constants, or numerical evaluation at $q_0$. Categorical identities remain valid over an abstract coefficient ring; only their archimedean realisation is strictly specialised here.
