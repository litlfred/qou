*Let $n \ge 2$, $N = n(n-1)/2$, and let $F_1 \subset H_n(q)$ be spanned by $1$ and the sliding [photons](#def:photon)' terms $\sigma_i$ $(0 \le i \le n-2)$ and $\sigma_i\sigma_{i+1}^{-1}$ $(0 \le i \le n-3)$. Let $F_k$ be the span of products of at most $k$ elements of $F_1$. Let $C_m$ be the span of the Iwahori–Matsumoto basis elements $T_w$ with $\ell(w) \le m$, and assume the standard facts that $C_aC_b \subseteq C_{a+b}$, $1 \in C_0$, $\sigma_i = T_{s_i}$, and $T_{w_0} \notin C_{N-1}$ \cite{iwahori1964}. If $F_k$ contains $T_{w_0}$, in particular if $F_k = H_n(q)$, then*

$$
  k \;\ge\; \left\lceil \tfrac{N}{2} \right\rceil .
$$

*So the photon stopping depth $L(n)$, the least $k$ with $F_k = H_n(q)$, satisfies $L(n) \ge \lceil N/2 \rceil$.*

The depth $L(n)$ exists and $L(n) \le N$: for a reduced word $w = s_{i_1}\cdots s_{i_\ell}$ the basis element $T_w = \sigma_{i_1}\cdots\sigma_{i_\ell}$ is a product of $\ell(w) \le N$ elements of $F_1$, so $T_w \in F_N$, and the $T_w$ span $H_n(q)$ \cite{iwahori1964}. The sharper upper bound $L(n) \le \lfloor n^2/4 \rfloor$ is argued but not proved in [the upper-bound remark](#rem:photon-filtration-depth-upper-bound).

**Proof.** The filtration is monotone, since $C_m$ is spanned by a growing set of basis elements. Each $\sigma_i = T_{s_i}$ lies in $C_1$, and so does $\sigma_{i+1}^{-1} = \sigma_{i+1} - (q - q^{-1})$, because $1 \in C_0 \subseteq C_1$; by multiplicativity $\sigma_i\sigma_{i+1}^{-1} \in C_2$, so $F_1 \subseteq C_2$. As $1 \in F_1$, the span $F_k$ of products of at most $k$ elements is the $k$-th power $F_1^k$, and multiplicativity gives $F_k \subseteq C_{2k}$. If $T_{w_0} \in F_k$ and $2k < N$, then $C_{2k} \subseteq C_{N-1}$ would contain $T_{w_0}$, which is excluded. Hence $N \le 2k$, that is $k \ge \lceil N/2 \rceil$. In Lean, `photon_depth_lower_bound` (sibling `.lean`) proves this from the filtration facts, through `depth_lower_bound`. $\square$
