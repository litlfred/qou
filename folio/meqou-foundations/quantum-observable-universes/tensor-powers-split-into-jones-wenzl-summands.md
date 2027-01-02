Let $K$ be a commutative ring and $q \in K$ a unit. Let $\mathcal{O}$ be the coordinate algebra of quantum $\mathrm{SL}_2$ at $p = q^{-1}$, $V = K^2$ with basis $e_0, e_1$, and $\rho$ the map from planar diagrams to comodule maps, as in [the theorem on comodule maps](#prop:temperley-lieb-comodule-maps). Assume that every quantum integer $[k]_q = q^{k-1} + q^{k-3} + \dots + q^{1-k}$, $k \ge 1$, is a unit.

Let $p_N$ be the *Jones--Wenzl projector*: the idempotent combination of planar diagrams on $N$ strands in which the identity has coefficient $1$ and which gives $0$ when a cup or a cap is attached to two neighbouring strands. Let $V_N \subseteq V^{\otimes N}$ be the image of $\rho(p_N)$, and $V_0 = K$.

1. *$V_N$ is free of rank $N + 1$. A basis is given by the vectors*
$$
  v_k = \sum_{w} q^{z(w)}\,e_w , \qquad 0 \le k \le N ,
$$
*a sum over the words $w$ in $0$ and $1$ with $k$ letters $1$, where $z(w)$ is the sum of the positions $0, \dots, N - 1$ of the letters $0$.*
2. *Every comodule map $V_N \to V_N$ is a scalar, and every comodule map $V_M \to V_N$ with $M \ne N$ is $0$.*
3. *There is an isomorphism of comodules*
$$
  V^{\otimes N} \;\cong\; \bigoplus_{0 \le 2j \le N} V_{N - 2j}^{\;\oplus m_j} , \qquad m_j = \binom{N}{j} - \binom{N}{j - 1} .
$$
4. *Assume also that $p^n - 1$ is a unit for every $n \ge 1$. Then every comodule that is free of finite rank over $K$ is a direct summand of a finite direct sum of comodules $V_N$. If $K$ is a field, it is isomorphic to such a direct sum.*

So over a field, under the assumption of part 4, the finite-dimensional comodules are the sums of the $V_N$, and $V_N \otimes V \cong V_{N+1} \oplus V_{N-1}$ for $N \ge 1$, as for the ordinary group $\mathrm{SU}(2)$ with spins $N/2$. The case $N = 2$ of part 3 is also in [the fusion rule](#prop:fusion-rule-semisimple). The assumption in part 4 is used for the invariant functional; it is not necessary, as the classical case $q = 1$ over $\mathbb{Q}$ shows.

Over a ring that is not a field, the last sentence of part 4 can fail. Let $\epsilon \in K$ be an idempotent different from $0$ and $1$, and $C = \epsilon V_1 \oplus (1 - \epsilon)(V_0 \oplus V_0)$. Then $C$ is free of rank $2$ and a summand of $V_1 \oplus V_0 \oplus V_0$. But it is neither $V_1$ nor $V_0 \oplus V_0$, because over one of the two factors of $K$ it is the other one.

The quantum trace $\sum_w q^{N - 2k(w)}\,\rho(p_N)_{ww}$, with $k(w)$ the number of letters $1$, is $[N + 1]_q$.

Over $\mathbb{C}$ these results are classical; for the comodules see Woronowicz \cite{woronowicz1987-twisted-su2}. The projectors are due to Jones and Wenzl \cite{jones1983,wenzl1987-projections}; see \cite{kauffman-lins1994} and \cite[Ch. VII]{kassel1995}.

*Example.* For $N = 4$ the multiplicities are $1$, $3$, $2$ for $V_4$, $V_2$, $V_0$, and $5 + 3 \cdot 3 + 2 = 16$.
