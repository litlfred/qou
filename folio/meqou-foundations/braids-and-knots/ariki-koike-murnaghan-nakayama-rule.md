Let $H = H_n(q, f)$ with $f = \prod_{p=1}^{r} (X - u_p)$ be the Ariki–Koike algebra over a commutative ring, with the units assumed on [the page on its simple modules](#prop:ariki-koike-simple-modules). The module $V_\lambda$, the elements $x_k$ and the content of a box are as on that page. We give the character of $V_\lambda$ on products of Coxeter elements with powers of the $x_k$.

Let $n = d_1 + \dots + d_m$ with $d_j \ge 1$, and let $e_1, \dots, e_m \ge 0$. Block $j$ consists of $d_j$ consecutive strands, the first of which is $k_j = 1 + d_1 + \dots + d_{j-1}$. The *standard element* is
$$
  T = \prod_{j=1}^{m} x_{k_j}^{e_j}\, g_{k_j}\, g_{k_j+1} \cdots g_{k_j + d_j - 2} ,
$$
in the order $j = 1, \dots, m$ from left to right. For $d_j = 1$ the product of the $g$ is empty.

A skew shape $\theta = \mu/\nu$ is the set of boxes of an $r$-partition $\mu$ with at most $n$ boxes that are not in an $r$-partition $\nu \subseteq \mu$. Then the contents of two boxes of $\mu$ that are not on one diagonal of one diagram differ by a unit, so the fractions below are defined. For $\theta$ with $d \ge 1$ boxes and $e \ge 0$ let
$$
  \Delta_e(\theta) = \sum_{(b_1, \dots, b_d)} c_{b_1}^{\,e} \prod_{i=1}^{d-1} \frac{(q - q^{-1})\,c_{b_{i+1}}}{c_{b_{i+1}} - c_{b_i}} ,
$$
where the sum is over the orders in which the boxes can be added to $\nu$, and $c_b$ is the content of $b$.

1. *The trace of $T$ on $V_\lambda$ is*
$$
  \sum_{\varnothing = \lambda^0 \subset \lambda^1 \subset \dots \subset \lambda^m = \lambda}\ \prod_{j=1}^{m} \Delta_{e_j}(\lambda^j/\lambda^{j-1}) ,
$$
*where the sum is over the chains of $r$-partitions in which $\lambda^j/\lambda^{j-1}$ has $d_j$ boxes.*
2. *If $\theta$ contains a $2 \times 2$ block of boxes, then $\Delta_e(\theta) = 0$.*
3. *Otherwise the connected components $K$ of $\theta$ are border strips, where two boxes are neighbours if they share an edge. Let $\kappa$ be their number, and let $K$ have $\mathrm{col}(K)$ columns and $\mathrm{row}(K)$ rows. Then*
$$
  \Delta_0(\theta) = (q - q^{-1})^{\kappa - 1} \prod_K q^{\,\mathrm{col}(K) - 1}\,(-q^{-1})^{\mathrm{row}(K) - 1} .
$$
4. *In the case of part 3 let $S$ be the set of boxes of $\theta$ with no box of $\theta$ above and none to the left, and $D$ the set of those with a box of $\theta$ above and one to the left. For $e \ge 1$*
$$
  \Delta_e(\theta) = (-1)^{\kappa - 1}\,\Delta_0(\theta)\;\frac{\prod_{b \in S} c_b}{\prod_{b \in D} c_b}\;\sum_{i \ge 0} (-1)^i\,\varepsilon_i(D)\,\eta_{e - \kappa - i}(S) ,
$$
*where $\varepsilon_i(D)$ and $\eta_i(S)$ are the elementary and the complete symmetric polynomials in the contents of the boxes of $D$ and $S$, and $\eta_i = 0$ for $i < 0$.*

So a character of a module of large rank is a sum over chains of shapes, and no matrix is needed. The denominators of the definition have disappeared in parts 3 and 4.

*Examples.* For a single box $\Delta_e = c_b^{\,e}$. For $r = 1$ and $T = g_1 \cdots g_{n-1}$ the character is zero unless $\lambda$ is a hook, and for a hook with $k$ rows it is $q^{n-k}(-q^{-1})^{k-1}$. In general, for $r = 1$ and all $e_j = 0$ this is the rule for the characters of the Hecke algebra of the symmetric group \cite{ram1991}. The value $q = 1$ is excluded by our assumptions, but if we put $q = 1$ in the formulas of parts 2 and 3 we get the classical rule: only one border strip can be removed at a time, with the sign $(-1)^{\mathrm{row} - 1}$.

Parts 1 to 4 are theorems of Halverson and Ram \cite[Thm. 2.15, 2.17]{halverson_ram_1998}, over the field of rational functions and for exponents smaller than $r$. The proof is the same for all exponents. They follow an idea of Greene for the symmetric group, to sum the diagonal entries of the seminormal matrices.
