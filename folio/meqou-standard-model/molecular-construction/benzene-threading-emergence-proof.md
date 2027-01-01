The Markov trace removes one strand at a time. A bond on a new strand multiplies the trace by a fixed number close to $1$, while the ring loses four strands at the price of a factor $w = \mathrm{tr}(\sigma^{-1})$ each, and $w$ is less than $\tfrac12$. The four small factors are why the ring lies below.

**Powers of one crossing.** The inverse crossing has eigenvalues $q^{-1}$ and $-q$, and $w = \mathrm{tr}(\sigma^{-1}) = q^{-1}/(q^2+1)$. As for any operator with two eigenvalues, the trace of its powers is determined by $\mathrm{tr}(1) = 1$ and $w$:

$$
  t_n := \mathrm{tr}(\sigma^{-n}) = \frac{q^{-n}(q^4+q^2+1) + (-q)^n q^2}{(q^2+1)^2}.
$$

In particular $t_2 = (q^4+1)/(q^2(q^2+1))$. It is positive, and it is at most $1$ because $q^4 + 1 \le q^4 + q^2$.

**Moving pairs.** The trace satisfies $\mathrm{tr}(xy) = \mathrm{tr}(yx)$, so $\mathrm{tr}(g w g^{-1}) = \mathrm{tr}(w)$. Three disjoint pairs, drawn as arcs that do not cross, can be carried to the pairs at places $(1,2)$, $(3,4)$, $(5,6)$ by a braid, and this conjugates the word. The Kekulé arrangements pair neighbours around the ring, and the Dewar arrangements have one pair across it, so all of them have the same trace.

**Bonds.** Let $x$ be a word on the first $k$ strands. Then $\mathrm{tr}(x\,\sigma_k^{-1}) = w\,\mathrm{tr}(x)$. Since $\sigma_k^{-2} = 1 - (q - q^{-1})\sigma_k^{-1}$, this gives $\mathrm{tr}(x\,\sigma_k^{-2}) = t_2\,\mathrm{tr}(x)$. So a chain of $m$ bonds has trace $t_2^m$, and three separate pairs have trace $t_2^3$.

**The ring.** Write $s_i = \sigma_i^{-1}$. In $(s_1 \cdots s_5)^2$ the last strand is touched by the two letters $s_5$. The braid relation $s_4 s_5 s_4 = s_5 s_4 s_5$ brings them together into one, and removing the strand gives a factor $w$ and one more letter $s_4$ in what is left. The same step applies to the next strand, with the power of the last letter growing by one each time. After four strands are gone, two strands are left with the word $s_1^{6}$. So

$$
  \mathrm{tr}\bigl((s_1 \cdots s_5)^2\bigr) = w^4\, t_6 .
$$

**The comparison.** Since $0 < t_2 \le 1$, the powers $t_2^m$ decrease in $m$, and it is enough to show $w^4 t_6 < t_2^5$. Multiply both sides by $q^{10}(q^2+1)^6$. The left side becomes $q^{14} + q^4 + q^2 + 1$ and the right side becomes $(q^2+1)(q^4+1)^5$. The expansion of the right side contains $q^{22} + q^4 + q^2 + 1$ and otherwise only positive terms, and $q^{14} \le q^{22}$ for $q > 1$. So the inequality holds, and it is strict. The left side is positive, so all the logarithms are defined and keep the order.

**One crossing for each two neighbours.** The word $s_1 s_2 \cdots s_5$ has trace $w^5$. Here $w < t_6$: multiplied by $q^6(q^2+1)^2$, this is $q^7 + q^5 < q^{14} + q^4 + q^2 + 1$. It holds because $q^5 \le q^7$ and $2q^7 \le q^{14} + 1$. So $w^5 < w^4 t_6$, and this word lies below the ring. $\qquad\blacksquare$
