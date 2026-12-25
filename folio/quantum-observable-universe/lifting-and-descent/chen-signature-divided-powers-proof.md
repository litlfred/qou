*The Hurwitz lift.* Let $H$ be the ring of Hurwitz series over $R$, with $R$-basis $\gamma_0 = 1, \gamma_1, \gamma_2, \dots$ and product $\gamma_i\gamma_j = \binom{i+j}{i}\gamma_{i+j}$. It is commutative. Send a function $\widetilde{S}$ on words to the $H$-valued function $\widehat{S}(w) = \widetilde{S}(w)\,\gamma_{|w|}$. Every shuffle of $u$ and $v$ has length $|u| + |v|$, so
$$
  \langle \widehat{S}, u \mathbin{\sqcup\!\sqcup} v \rangle = \langle \widetilde{S}, u \mathbin{\sqcup\!\sqcup} v \rangle\,\gamma_{|u|+|v|}, \qquad \widehat{S}(u)\,\widehat{S}(v) = \binom{|u|+|v|}{|u|}\widetilde{S}(u)\widetilde{S}(v)\,\gamma_{|u|+|v|}.
$$
Comparing coefficients of $\gamma_{|u|+|v|}$, $\widetilde{S}$ is DP group-like exactly when $\widehat{S}$ is shuffle group-like over $H$. In the same way, $\gamma_k\gamma_{n-k} = \binom{n}{k}\gamma_n$ gives $\widehat{F} \star \widehat{G} = (F \star_{\mathrm{DP}} G)^{\wedge}$.

*Parts 1 to 3.* Part 1 is the binomial shuffle identity $\langle P_x, u \mathbin{\sqcup\!\sqcup} v \rangle = \binom{|u|+|v|}{|u|}P_x(u)P_x(v)$ of [the Chen signatures](#prop:chen-signature-group-like), part 2. For part 2, lift both factors to $H$, apply the closure of shuffle group-like functions under $\star$ over the commutative ring $H$ (part 3 there), and translate back. Part 3 follows from parts 1 and 2 by induction on the number of segments.
