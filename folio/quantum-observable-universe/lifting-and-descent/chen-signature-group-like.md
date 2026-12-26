Let $\Sigma$ be an alphabet and let $R$ be a commutative ring. For a function $S$ from words in $\Sigma$ to $R$ and words $u, v$, write $\langle S, u \mathbin{\sqcup\!\sqcup} v \rangle = \sum_w S(w)$, the sum over the $\binom{|u|+|v|}{|u|}$ shuffles $w$ of $u$ and $v$ counted with multiplicity. Call $S$ *shuffle group-like* if $S(\varnothing) = 1$ and $\langle S, u \mathbin{\sqcup\!\sqcup} v \rangle = S(u)S(v)$ for all $u, v$. This is the condition $\Delta_{\sqcup\!\sqcup} S = S \otimes S$ in the shuffle Hopf algebra.
For $F, G$ functions on words, define the *Chen product* by deconcatenation,
$$
  (F \star G)(w) = \sum_{k=0}^{|w|} F(w_{<k})\,G(w_{\ge k}),
$$
where $w_{<k}$ is the prefix of length $k$ and $w_{\ge k}$ the rest. For $x \colon \Sigma \to R$ put $P_x(a_1 \cdots a_n) = x_{a_1} \cdots x_{a_n}$.

1. For all functions $F$, $G$ and words $u$, $v$,
$$
  \langle F \star G, u \mathbin{\sqcup\!\sqcup} v \rangle = \sum_{i=0}^{|u|} \sum_{j=0}^{|v|} \langle F, u_{<i} \mathbin{\sqcup\!\sqcup} v_{<j} \rangle\,\langle G, u_{\ge i} \mathbin{\sqcup\!\sqcup} v_{\ge j} \rangle .
$$
2. $\langle P_x, u \mathbin{\sqcup\!\sqcup} v \rangle = \binom{|u|+|v|}{|u|}\,P_x(u)\,P_x(v)$.
3. If $S$ and $T$ are shuffle group-like, so is $S \star T$.
4. Over a field of characteristic $0$, the signature $S_x(w) = P_x(w)/|w|!$ of the linear segment with increment $x$ is shuffle group-like. By part 3, so is the signature of every piecewise linear path, the Chen product of the signatures of its segments.

Part 1 says that deconcatenation and shuffle make the words a bialgebra. Part 4 needs division by $|w|!$; the [divided-power form](#prop:chen-signature-divided-powers) removes it.
