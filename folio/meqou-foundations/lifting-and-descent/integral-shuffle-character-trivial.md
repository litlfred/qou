Let $\Sigma$ be an alphabet and let $R$ be a commutative ring. For a function $S$ from words in $\Sigma$ to $R$ and words $u, v$, write $\langle S, u \mathbin{\sqcup\!\sqcup} v \rangle = \sum_w S(w)$, the sum over the $\binom{|u|+|v|}{|u|}$ shuffles $w$ of $u$ and $v$ counted with multiplicity. Call $S$ *shuffle group-like* if $S(\varnothing) = 1$ and $\langle S, u \mathbin{\sqcup\!\sqcup} v \rangle = S(u)S(v)$ for all $u, v$. This is the condition $\Delta_{\sqcup\!\sqcup} S = S \otimes S$ in the shuffle Hopf algebra.
1. Let $u = av$ be a nonempty word with first letter $a$. Define formal combinations of words by $u^{[0]} = \varnothing$ and $u^{[k+1]} = a\,(v \mathbin{\sqcup\!\sqcup} u^{[k]})$, where $a\,(\cdot)$ prefixes $a$ to every word. Then $u \mathbin{\sqcup\!\sqcup} u^{[k]} = (k+1)\,u^{[k+1]}$, so $u^{[k]}$ is the $k$-th divided shuffle power $u^{\sqcup\!\sqcup\, k}/k!$, with integer coefficients.
2. If $S$ is shuffle group-like, then $S(u)^k = k!\,\langle S, u^{[k]} \rangle$ for every $k$.
3. If $S$ is shuffle group-like with values in $\mathbb{Z}$, then $S(w) = 0$ for every nonempty word $w$.

So a group-like series with integer coefficients is $1$.
