**Location of a counter-example: the cohomological address.**
A counter-example to NS regularity is a quintuple:
$$
  (v_0, T^*, \Sigma, n^*, \kappa_{n^*})
$$
consisting of:
1. **Initial data** $v_0 \in C^\infty(\mathbb{R}^3)$, divergence-free, finite energy.
2. **Blowup time** $T^* < \infty$.
3. **Singular set** $\Sigma \subset \mathbb{R}^3$, the spatial locus where regularity fails.
4. **Obstruction level** $n^* \in \mathbb{N}$, the :refterm[brane]{#meqou-annexes:brane} tower level where lifting fails.
5. **Obstruction class** $\kappa_{n^*} \in H^2(\Sigma, \mathcal{B})$, the nonzero cohomology class preventing the lift.

Sobolev embedding relates the Hausdorff dimension $d_H(\Sigma)$ and the obstruction level $n^*$:

| $d_H(\Sigma)$ | Blowup geometry | $n^*$    | Singular $H^s$ |
| ------------- | --------------- | -------- | -------------- |
| $0$           | Point           | $\geq 3$ | $s^* < 3/2$    |
| $1$           | Filament        | $\geq 2$ | $s^* < 2$      |
| $2$           | Sheet           | $\geq 1$ | $s^* < 5/2$    |

**Equivariant cohomology collapse ($45 \to 2 \to 1$) and multi-block symmetry breaking.** On a $k$-sector product of quantum planes with $k(2k - 1)$ raw second-cohomology deformations, imposing permutation symmetry $S_k$ annihilates every skew-symmetric intra-type block ($2 A_{ij} = 0$) and collapses both the $k$ diagonal couplings and all $k(k - 1)$ cross-plane twists to just two invariant parameters for every $k \ge 2$ ($6 \to 2$ at $k = 2$, $15 \to 2$ at $k = 3$, $28 \to 2$ at $k = 4$, and $45 \to 2$ at $k = 5$). Adjoining plane-wise inversion inside the hyperoctahedral group $B_k = \mathbb{Z}_2^k \rtimes S_k$ (equivalently symmetric cross-braiding or tensor-factor locality) fixes the diagonal coupling while reversing the cross-plane twist, forcing $\lambda_{\mathrm{cross}} = 0$ and collapsing $\dim (HH^2)^{B_k} = 1$ for every $k \ge 1$ ($45 \to 2 \to 1$ at $k = 5$, eliminating all $44$ extra deformations in favor of one universal parameter $q$). Breaking $B_k$ into $m$ separate hyperoctahedral blocks $\prod B_{r_a}$ leaves exactly $m$ independent deformation parameters (two under $B_1 \times B_1$ or $B_3 \times B_2$, three under $B_2 \times B_2 \times B_1$), and restoring any single inter-block swap collapses them immediately back to one.
