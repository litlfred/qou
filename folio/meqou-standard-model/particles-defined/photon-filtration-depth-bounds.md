*Let $n \ge 2$, $N = n(n-1)/2$, let $R$ be a nontrivial commutative ring and $q \in R$ a unit. In the Iwahori–Hecke algebra $H_n(q)$ over $R$, let $F_1$ be the $R$-span of $1$, the generators $\sigma_i$ $(0 \le i \le n-2)$ and the vertices $\sigma_i\sigma_{i+1}^{-1}$ $(0 \le i \le n-3)$, the terms of the sliding [photons](#def:photon). Let $F_1^k$ be the span of products of $k$ elements of $F_1$, and let $T_{w_0}$ be the canonical Coxeter element of the reversal $w_0$. If $F_1^k$ contains $T_{w_0}$, in particular if $F_1^k = H_n(q)$, then*

$$
  k \;\ge\; \left\lceil \tfrac{N}{2} \right\rceil .
$$

*So the photon stopping depth $L(n)$, the least $k$ with $F_1^k = H_n(q)$, satisfies $L(n) \ge \lceil N/2 \rceil$.*

The depth $L(n)$ exists and $L(n) \le N$: for a reduced word $w = s_{i_1}\cdots s_{i_\ell}$ the Coxeter element $T_w = \sigma_{i_1}\cdots\sigma_{i_\ell}$ is a product of $\ell(w) \le N$ elements of $F_1$, and the $T_w$ span $H_n(q)$ \cite{iwahori1964}. A sharper upper bound is [the staircase upper bound](#prop:photon-stopping-depth-upper-bound), and [the exact value](#prop:photon-stopping-depth) is larger than $\lceil N/2\rceil$ for every $n \ge 4$.

**Proof.** The $T_w$, $w \in S_n$, freely generate $H_n(q)$ over $R$. In the normalisation $\sigma_i^2 = (q-q^{-1})\sigma_i + 1$ they multiply by the rule

$$
  T_w\,\sigma_i \;=\; \begin{cases} T_{ws_i} & \text{if } \ell(ws_i) > \ell(w), \\ (q-q^{-1})\,T_w + T_{ws_i} & \text{if } \ell(ws_i) < \ell(w). \end{cases}
$$

Let $C_m$ be the span of the $T_w$ with $\ell(w) \le m$. The rule shows that $T_w\sigma_i$ involves only $T_w$ and $T_{ws_i}$, and $\ell(ws_i) \le \ell(w) + 1$, so $C_m\sigma_i \subseteq C_{m+1}$. Since $\sigma_{i+1}^{-1} = \sigma_{i+1} - (q-q^{-1})$, a vertex raises the length by at most two: $C_m\,\sigma_i\sigma_{i+1}^{-1} \subseteq C_{m+2}$. Hence $C_m F_1 \subseteq C_{m+2}$, and from $1 = T_1 \in C_0$ it follows by induction that $F_1^k \subseteq C_{2k}$. The reversal has $\ell(w_0) = N$ inversions, one for each pair of positions. If $T_{w_0} \in F_1^k \subseteq C_{2k}$, then linear independence of the $T_w$ gives $N \le 2k$, that is $k \ge \lceil N/2\rceil$. $\square$
