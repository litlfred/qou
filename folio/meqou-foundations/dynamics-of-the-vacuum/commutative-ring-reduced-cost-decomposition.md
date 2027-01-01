Let $K$ be any commutative ring, let $A \in \mathbb{Z}^{d \times m}$ be an integer conservation matrix, let $c \in K^m$ be a column cost vector, let $y \in K^d$ be a vector of dual shadow prices, and define the reduced cost vector $\bar{c}(A, c, y)_j = c_j - \sum_{i=1}^d A_{ij} y_i$. Then for every integer occupancy vector $z \in \mathbb{Z}^m$ \cite{buchberger2006,graver1975,dantzig-wolfe1960},

$$
  \mathrm{configCost}\bigl(\bar{c}(A, c, y),\, z\bigr)
  \;=\;
  \mathrm{configCost}(c, z) - \mathrm{dualObj}(A z,\, y).
$$

In particular, on any conservation fibre $A z = b$, the reduced-cost functional differs from the primal cost $\mathrm{configCost}(c, z)$ by the fibre constant $\mathrm{dualObj}(b, y)$, so kernel moves $z' - z \in \ker A \cap \mathbb{Z}^m$ change primal cost and reduced cost identically.
