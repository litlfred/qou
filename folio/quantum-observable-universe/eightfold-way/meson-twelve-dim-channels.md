*Let $K$ be a field and let $q \in K$ with $q \neq 0$, $q - q^{-1} \neq 0$ and $q + q^{-1} \neq 0$. For an $\mathfrak{sl}_3$ highest weight $(a, b)$ put*
$$
  \dim_q W_{(a,b)} = \frac{[a+1]_q\,[b+1]_q\,[a+b+2]_q}{[2]_q},
$$
*whose value at $q = 1$ is the classical dimension $(a+1)(b+1)(a+b+2)/2$. Let $n, a, b \in \mathbb N$ with $n\,(a+1)(b+1)(a+b+2) = 24$, so that $V_n \otimes W_{(a,b)}$ has classical dimension $12$.*

1. *Then $(n, a, b)$ is one of $(2, 2, 0)$, $(2, 0, 2)$, $(4, 1, 0)$, $(4, 0, 1)$, $(12, 0, 0)$* (`classical_dim_twelve_channels`).
2. *If moreover $(a, b) \neq (0, 0)$, then $[n]_q \dim_q W_{(a,b)} = [3]_q[4]_q$* (`twelve_channel_qdim`).
3. *For the colourless triple, $[12]_q \dim_q W_{(0,0)} = [12]_q$* (`colourless_channel_qdim`). *In $\mathbb Q$ at $q = 2$, $[12]_q \neq [3]_q[4]_q$* (`qInt12_ne_qInt34_at_two`).

Item 1 is one direction: the Lean does not state the converse, although each of the five triples does satisfy the equation. Items 2 and 3 also hold over any commutative ring in which $q - q^{-1}$ and $q + q^{-1}$ are units, with $q^{-1}$ read as the ring inverse (`twelve_channel_qdimR`, `colourless_channel_qdimR`). So once the classical integer $12$ and a nontrivial colour factor are given, the four coloured channels all have quantum dimension $[3]_q[4]_q$, and the choice among them does not change it. The channel $V_2 \otimes \operatorname{Sym}^2_q W_3^*$ of [the minimal-channel theorem](#thm:weinberg-rg-and-strange-meson-channel) is one of the four. [The quark–antiquark remark](#rem:meson-qqbar-channel-not-three-four) shows that no quark–antiquark isotype, octet or singlet with any spin factor, has quantum dimension $[3]_q[4]_q$.

> **Scope.** The classical dimension $12$ and the requirement $(a, b) \neq (0, 0)$ are hypotheses. Neither is derived here. The quantum dimension $\dim_q W_{(a,b)}$ is defined by the Weyl formula above, with the division by $[2]_q$ read as a ring inverse. The integer $12$ is the value of $[3]_q[4]_q$ at $q = 1$. The measured ratio $m_K^2/m_\pi^2$ is an empirical comparator and plays no part in the proposition. The proposition does not select a channel, and the $(3,4)$ kaon–pion core remains the named choice :refterm[N40]{#named-choice-n40}.
