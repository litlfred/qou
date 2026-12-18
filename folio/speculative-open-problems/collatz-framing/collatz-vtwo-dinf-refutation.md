A natural algebraic candidate for proving convergence on $D_\infty$ is the [$[2]_q$-adic valuation](#quantum-observable-universe:def:two-q-adic-valuation) $v_{[2]}(P) = \mathrm{ord}_{q=-1}(P)$, which measures divisibility by the even-branch divisor $[2]_q = q + 1$. That candidate fails structurally on $D_\infty$ for two independent reasons:

1. **Zero-floor obstruction off the fundamental cycle.** Any $\mathbb{N}$-valued strict descent measure $\mu \colon D_\infty \to \mathbb{N}$ toward the fundamental attractor $\mathcal{A} = \{q^{-1}, 1 + q^{-1}\}$ must satisfy $\mu(P) \ge 1$ at every non-attractor point $P \in D_\infty \setminus \mathcal{A}$ (since $\mu(\mathcal{C}_q(P)) < \mu(P)$ is impossible when $\mu(P) = 0$). Yet every $q$-odd element $P \in D_\infty$ has $P(-1) = -1 \neq 0$ and hence $v_{[2]}(P) = 0$.
2. **Explicit $D_\infty$ valuation-jump witness.** Even along $q$-odd steps inside $D_\infty$, $v_{[2]}$ increases sharply rather than descending: the domain-stable Laurent polynomial
$$
  P(q) \;=\; q^{-1}\bigl(q^6 + 7q^5 + 20q^4 + 29q^3 + 21q^2 + 6q + 1\bigr), \qquad P(1) = 85 > 0, \quad P(-1) = -1,
$$
has $v_{[2]}(P) = 0$, whereas a single odd step yields $\mathcal{C}_q(P) = q^{-1}(q + 1)^7$ with $v_{[2]}(\mathcal{C}_q(P)) = 7$ (followed by seven even divisions reaching $q^{-1} \in \mathcal{A}$). Outside $D_\infty$, the polynomial $-q - 2$ jumps $v_{[2]} : 0 \to 2$ before escaping domain stability at step $4$, while on $\mathcal{A}$ itself the even step $1 + q^{-1} \mapsto q^{-1}$ drops $v_{[2]} : 1 \to 0$.

Consequently, $v_{[2]}$ is an output counter of consecutive post-odd divisions rather than an orbit Lyapunov function; any valid $\mathbb{N}$-valued descent measure on $D_\infty$ must incorporate global degree or coefficient height alongside $[2]_q$-divisibility.
