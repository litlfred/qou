*Let $F$ be one of the two functions called the quantum dilogarithm ([disambiguation](#def:quantum-dilogarithm-disambiguation)), for real $q > 1$:*

- *the series $F(z) = -\mathrm{Li}_2^q(-z) = \sum_{n \ge 1} (-1)^{n+1} z^n / (n\,[n]_q)$, with either the symmetric $q$-integer $[n]_q$ or $[n]_q = (q^n-1)/(q-1)$;*
- *the product $F(z) = \Phi_q(z) = \prod_{k \ge 1} (1 - q^{-k} z)^{-1}$.*

*Then:*

1. *Let $f$ be any additive real-valued function of the cycle, for example a transient trace $\mathrm{tr}_{\mathrm{trans}}(\varrho, p_i)$ followed by a ring homomorphism from the ground ring to $\mathbb{R}$. For every cycle $\varrho$ and all coordinates $z, z' \in (0, 1]$, the equations $f(\varrho) = F(z)$ and $f(-\varrho) = F(z')$ do not both hold.*
2. *On a finite [jet level](#prop:topological-mass-jet-level), let $p_i$ and $p_j$ be two centres of the same rank with different coordinates $z_i \ne z_j$ in $(0, 1]$. For no cycle $\varrho$ do both $\mathrm{tr}_{\mathrm{trans}}(\varrho, p_i) = F(z_i)$ and $\mathrm{tr}_{\mathrm{trans}}(\varrho, p_j) = F(z_j)$ hold after such a homomorphism.*

So the transient trace at a blow-up centre is not a quantum dilogarithm of the coordinate of that centre. Item 1 uses only additivity in the cycle, so it also covers a regularised trace on an algebra of infinite rank. The coordinates may depend on the cycle. A single value can still agree by coincidence, for one cycle and one centre. If a dilogarithm enters the mass, it enters through a quantity that is not additive in the cycle.
