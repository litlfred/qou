*Item 1.* A $(0, 3)$-web has $3$ ports and a $(3, 3)$-web has $6 = 2 \times 3$ ports, with $(3 - 0) \equiv 0 \pmod 3$ and $(3 - 3) \equiv 0 \pmod 3$. Partitioning $\sum_{i,j} W_{ij}$ into strict lower triangle ($j < i$), zero diagonal ($j = i$), and strict upper triangle ($i < j$) and using $W_{ji} = W_{ij}$ gives $\sum_{i,j} W_{ij} = 2\sum_{i < j} W_{ij}$. Summing $\sum_j W_{ij} \le 6$ over $1 \le i \le m$ yields $2\sum_{i < j} W_{ij} \le 6m$, hence $\sum_{i < j} W_{ij} \le 3m$. Under $\mathrm{cap}(d) = \min(1, 3/d)$ for $d \ge 0$, one has $d\,\mathrm{cap}(d) \le 3$ for all $d \ge 0$, so symmetry and zero diagonal of $A_{\mathrm{adj}}$ yield
$$
  \sum_{1 \le i < j \le m} W^{\mathrm{eff}}_{ij}
  \;\le\;
  \frac{1}{2} \sum_{i=1}^m d_i\,\mathrm{cap}(d_i)
  \;\le\;
  \frac{3m}{2} \;\le\; 3m.
$$
On $K_m$, $2(4 - 1) = 6$ at $m = 4$ and $2(5 - 1) = 8 > 6$ at $m = 5$.

*Item 2.* Expanding $(q + q^{-1})^2 - (q^2 + 1 + q^{-2}) = 2q\,q^{-1} - 1 = 1$ gives $[2]_q^2 - [3]_q = 1$. Off-diagonal matrix units have zero diagonal entries so $\mathrm{tr}_q(E_{ij}) = 0$, while $\mathrm{tr}_q(I_3) = q^2 + 1 + q^{-2} = [3]_q$. Direct multiplication gives $U_{\mathrm{mer}}^2 = [2]_q U_{\mathrm{mer}}$ and $E_{\mathrm{mer}}^2 = [3]_q E_{\mathrm{mer}}$, and double-cap contraction evaluates $I_{\parallel} + E_{\mathrm{mer}}$ to $[3]_q + [3]_q^2 = [3]_q(1 + [3]_q) = [2]_q^2[3]_q$. Simultaneous row-and-column permutation by $\sigma \in S_m$ preserves $\sum_{i \neq j} w(x_i, x_j)$ and $\det(I_m + M)$.

*Item 3.* Induction on $N \in \mathbb{N}$ establishes the polynomial identity: $N = 0$ gives $0 = 0$, and adding $(1 - p)^3(N + 1)^2 p^{N+1}$ to the right-hand side simplifies directly to the $(N + 1)$ formula in $R$. Taking $N \to \infty$ coefficientwise in $\mathbb{Q}[[X]]$ gives $(1 - X)^3 \sum_{n \ge 1} n^2 X^n = X(1 + X)$ together with $(1 - X)^{-3} = \sum_{k \ge 0} \frac{(k+1)(k+2)}{2} X^k$, and substituting $p = q^{-1}$ over $K$ yields $q \cdot q^{-1}(1 + q^{-1})/(1 - q^{-1})^3 = (1 + q^{-1})/\hbar_q^3$. $\square$
