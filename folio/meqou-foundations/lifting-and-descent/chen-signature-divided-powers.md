Let $\Sigma$ be an alphabet and let $R$ be a commutative ring. For a function $S$ from words in $\Sigma$ to $R$ and words $u, v$, write $\langle S, u \mathbin{\sqcup\!\sqcup} v \rangle = \sum_w S(w)$, the sum over the $\binom{|u|+|v|}{|u|}$ shuffles $w$ of $u$ and $v$ counted with multiplicity. Call $S$ *shuffle group-like* if $S(\varnothing) = 1$ and $\langle S, u \mathbin{\sqcup\!\sqcup} v \rangle = S(u)S(v)$ for all $u, v$. This is the condition $\Delta_{\sqcup\!\sqcup} S = S \otimes S$ in the shuffle Hopf algebra.
Carry a signature in divided-power normalisation $\widetilde{S}(w) = |w|!\,S(w)$. Call $\widetilde{S}$ *DP group-like* if $\widetilde{S}(\varnothing) = 1$ and
$$
  \langle \widetilde{S}, u \mathbin{\sqcup\!\sqcup} v \rangle = \binom{|u|+|v|}{|u|}\,\widetilde{S}(u)\,\widetilde{S}(v)
$$
for all $u, v$. Define the DP Chen product $(F \star_{\mathrm{DP}} G)(w) = \sum_{k} \binom{|w|}{k} F(w_{<k})\,G(w_{\ge k})$. Then, over any commutative ring $R$:

1. For every $x \colon \Sigma \to R$, the segment $P_x(a_1 \cdots a_n) = x_{a_1}\cdots x_{a_n}$ is DP group-like.
2. If $\widetilde{S}$ and $\widetilde{T}$ are DP group-like, so is $\widetilde{S} \star_{\mathrm{DP}} \widetilde{T}$.
3. Hence the divided-power signature of every piecewise linear path, defined as the DP Chen product of the segment signatures $P_{x_1}, \dots, P_{x_N}$, is DP group-like.

4. If $R$ is a $\mathbb{Q}$-algebra (for example a field of characteristic $0$), the divided-power signature of a piecewise linear path is $|w|!\,S(w)$, where $S$ is its signature in [the Chen signatures](#prop:chen-signature-group-like). So dividing by $|w|!$ recovers the Chen signature.

Parts 1 to 3 use no division.
