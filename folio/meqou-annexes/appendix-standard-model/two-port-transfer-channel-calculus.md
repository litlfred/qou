Let $R$ be a commutative ring. Write a two-port step as $M = \bigl(\begin{smallmatrix} a & b \\ c & d \end{smallmatrix}\bigr)$ over $R$, with gyrator (skew) channel $G_{\mathrm{skew}}(M) := b - c$ ([transfer-matrix identities](#meqou-foundations:prop:hecke-transfer-matrix-identities)), and call $M$ *reciprocal* when $b = c$.

1. *Commutator gyrator of reciprocal steps.* For reciprocal steps $M_i = \bigl(\begin{smallmatrix} a_i & c_i \\ c_i & d_i \end{smallmatrix}\bigr)$, $i = 1, 2$, the product has skew $G_{\mathrm{skew}}(M_1 M_2) = (a_1 - d_1) c_2 - c_1 (a_2 - d_2)$, and the commutator is the pure gyrator
$$
  M_1 M_2 - M_2 M_1 \;=\; \begin{pmatrix} 0 & s \\ -s & 0 \end{pmatrix}, \qquad s = G_{\mathrm{skew}}(M_1 M_2).
$$
Hence $M_1$ and $M_2$ commute if and only if $(a_1 - d_1) c_2 = c_1 (a_2 - d_2)$, that is, if and only if their product is again reciprocal.

2. *Kirchhoff-preserving Kron elimination.* Let a three-node network with ports $1, 2$ and internal node $3$ have reciprocal couplings $a_{11}, a_{12}, a_{22}$ between ports, $u_1, u_2$ to the internal node and pivot $p$, with every row summing to zero: $a_{11} + a_{12} + u_1 = 0$, $a_{12} + a_{22} + u_2 = 0$, $u_1 + u_2 + p = 0$. The cleared [Kron reduction](#meqou-foundations:prop:kron-reduction) $K := p \bigl(\begin{smallmatrix} a_{11} & a_{12} \\ a_{12} & a_{22} \end{smallmatrix}\bigr) - u\,u^{\mathsf T}$ is reciprocal, each of its rows sums to zero, and its port coupling is $p\,a_{12} - u_1 u_2$: eliminating the internal node creates the contact coupling $-u_1 u_2$ even between ports that were not coupled ($a_{12} = 0$).

3. *Star--mesh elimination on $K_4$.* Join a centre to three outer nodes by $g_1, g_2, g_3 \in R$, with no other edges, and set $S := g_1 + g_2 + g_3$. The cleared reduced network $L := S\,\mathrm{diag}(g_1, g_2, g_3) - g\,g^{\mathsf T}$ has off-diagonal entries $L_{ij} = -g_i g_j$ ($i \neq j$, the mesh conductances $g_i g_j / S$ after clearing $S$), diagonal entries $L_{ii} = g_i (g_j + g_k)$ for $\{i, j, k\} = \{1, 2, 3\}$, and every row sums to zero.

4. *Non-reciprocal elimination.* For any step $M$, pivot $p$, outgoing couplings $(u_1, u_2)$ and incoming couplings $(v_1, v_2)$, the cleared elimination $p M - u\,v^{\mathsf T}$ satisfies
$$
  G_{\mathrm{skew}}\bigl(p M - u\,v^{\mathsf T}\bigr) \;=\; p\,G_{\mathrm{skew}}(M) + (u_2 v_1 - u_1 v_2).
$$
In particular a reciprocal two-port stays reciprocal under reciprocal elimination ($v = u$), and elimination through a directed internal node adds the non-reciprocal term $u_2 v_1 - u_1 v_2$.
