*Let $q > 1$ and $z$ be real, with $z \neq 0$ and $z < q$. For $K \geq 0$ put*

$$
  \Phi_q^{[\leq K]}(z) \;=\; \prod_{j=1}^{K} (1 - q^{-j}z)^{-1} .
$$

1. *The limit $\Phi_q(z) = \lim_{K \to \infty} \Phi_q^{[\leq K]}(z)$ exists, and $\Phi_q(z) \neq \Phi_q^{[\leq K]}(z)$ for every $K$.*
2. *Let $A$ be a real vector space, $\tau : A \to \mathbb{R}$ a linear map, and $x \in A$ with $\tau(x) \neq 0$. Then for every $K$*

$$
  \tau\bigl(\Phi_q(z)\, x\bigr) \;\neq\; \tau\bigl(\Phi_q^{[\leq K]}(z)\, x\bigr) .
$$

Take for $A$ the :refterm[Hecke algebra]{#meqou-annexes:hecke-algebra} at the number $q$, for $\tau$ the Markov trace and for $x$ a braid. As a function of $q$ the trace of a braid is [never zero](#meqou-geometry-and-mass:prop:braid-trace-never-zero), so $\tau(x) \neq 0$ except at the zeros of that function. So there is no depth, read from the braid, at which the product can be cut without changing the trace.

What does stop at a finite depth is the trace itself. It is the sum of [its parts over the partitions of each depth](#prop:cell-depth-truncation), and there are finitely many of them. The number $\Phi_q(z)$ multiplies every part.
