Let $A \ge 1$, and for every nonempty set $S$ of nucleons, $S \subseteq \{1, \dots, A\}$, let $\mathcal{B}_S$ be a pure braid on $3|S|$ strands. The main case is a pure braid $\mathcal{B}$ on $3A$ strands, each nucleon a block of three, with $\mathcal{B}_S$ obtained by deleting the strands of the nucleons outside $S$. The *trace cluster terms* are the cluster (Möbius) expansion of the [Markov traces](#thm:jones-markov-trace),

$$
W_n \;=\; \sum_{|S| = n} \; \sum_{\varnothing \neq T \subseteq S} (-1)^{|S| - |T|}\, \mathrm{tr}_M(\mathcal{B}_T), \qquad 1 \le n \le A .
$$

Suppose that every $\mathcal{B}_S$ has a word with at most $L$ crossings, and let $w$ be a pure braid word on $3A$ strands with at most $L$ crossings and image $T_w$ in $H_{3A}(q)$. Let $q \ge 1$ be a real number with

$$
2^{A + L + 1}\,(q - 1) \;<\; 1 .
$$

Then for every $1 \le n \le A$, except $n = A$ when $A$ is odd, and for every central idempotent $\varepsilon$ of $H_{3A}(q)$,

$$
W_n \;\neq\; \mathrm{tr}_M\bigl(T_w\,\varepsilon\bigr).
$$

In particular no such $W_n$ is the trace of $T_w$ on a level $\varepsilon_j$ of the [jet-level prefix](#def:jet-prefix-block-idempotent), because $\varepsilon_j$ is a central idempotent. For two or more nucleons this covers $W_1$, and it covers $W_2$. The equality therefore does not hold between rational functions of $q$ either: if it did, it would hold at all but finitely many real $q$, and so at some $q$ of the range above.

The strands of the $\mathcal{B}_S$ need not come from one braid, and their number plays no part in the proof. The same is true over every ordered commutative ring that contains $q^{-1}$ and the Markov parameter $q^3/(1 + q^2)$.
