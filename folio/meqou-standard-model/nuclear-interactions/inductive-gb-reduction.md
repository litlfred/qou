Compute the nuclear normal form inductively by reducing intermediate words after each multiplication.

*Let the product lie in the Hecke algebra $H_n(q)$ over a commutative ring, with $n = 3A$ for the nuclear core $\mathcal{B}_K \in H_{3A}(q)$ and with standard basis $\{T_w\}_{w \in S_n}$. The strands come in $A$ blocks of three, and for $1 \leq j \leq A$ the normal form $\mathfrak{N}_j$ of the $j$-th nucleon is a combination of basis words on the strands of the $j$-th block. Start from $\mathcal{N}_{\le 1} = \mathfrak{N}_1$, and at each step set $\mathcal{N}_{\le k+1} = r(\mathcal{N}_{\le k} \cdot C_k \cdot \mathfrak{N}_{k+1}, G)$, where $C_k$ is a typed crossing, a combination of $1$ and the generator $\sigma_{3k}$ that joins the blocks $k$ and $k+1$, and $r(\cdot, G)$ is the Gröbner–Shirshov reduction to the standard basis. Then for $1 \leq k \leq A$ the coefficients of $\mathcal{N}_{\leq k}$ in the standard basis are unique, its basis words use the first $3k$ strands only, and their number $|\mathcal{N}_{\leq k}|$ satisfies*

$$
  |\mathcal{N}_{\le k}| \;\leq\; \min\bigl(6 \cdot 12^{\,k-1},\; n!\bigr),
  \qquad
  |\mathcal{N}_{\le k}| \;\leq\; \prod_{j=1}^{k} |\mathfrak{N}_j| \prod_{j=1}^{k-1} |C_j| .
$$

*The second bound is an equality when the ring has no zero divisors. For blocks of $b$ strands in place of three, the first bound is $\min\bigl(b!\,(2 \cdot b!)^{k-1},\, (bA)!\bigr)$.*

No assumption on the products is needed. The supports are separated at every step, so by [the separated-support count](#prop:separated-support-count) a product of basis words is a single basis word; see also [Separated supports do not split](#rem:inductive-gb-reduction-separation).
