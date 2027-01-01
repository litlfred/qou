*Let $\mathrm{tr}$ be a Markov trace on a tower of algebras $H_0 \subseteq H_1 \subseteq \cdots$ with generators $\sigma_n \in H_{n+1}$: $\mathrm{tr}$ is linear, $\mathrm{tr}(ab) = \mathrm{tr}(ba)$, $\mathrm{tr}(1) = 1$, and $\mathrm{tr}(a\,\sigma_n) = z\,\mathrm{tr}(a)$, $\mathrm{tr}(a\,\sigma_n^{-1}) = \bar z\,\mathrm{tr}(a)$ for $a \in H_n$.*

*(1) Tree bonds. For every $x \in H_n$ and every $v \in H_n$ with an inverse $v^{-1} \in H_n$,*
$$\mathrm{tr}\big(x \cdot v^{-1}\sigma_n v\big) = z\,\mathrm{tr}(x), \qquad \mathrm{tr}\big(x \cdot v^{-1}\sigma_n^{-1} v\big) = \bar z\,\mathrm{tr}(x).$$
*So a bond that joins a fresh strand to the network multiplies the trace by the same factor whichever strand it joins, and in particular whatever the degree of the nucleon it lands on.*

*(2) A double bond. If moreover $\sigma_0^2 = (q - q^{-1})\sigma_0 + 1$, then on the path $\sigma_0\sigma_1$ the bond $\sigma_0$, which joins strands 1 and 2 a second time and so closes a cycle of length two, has*
$$\mathrm{tr}(\sigma_0\sigma_1\sigma_0) - z\,\mathrm{tr}(\sigma_0\sigma_1) = -z\,(z - q)(z + q^{-1}).$$
*Over a ring without zero divisors, at the corpus Markov parameter $(q^2+1)\,z = q^3$, this defect is nonzero whenever $z \neq 0$, $q \neq 0$ and $q^4 + q^2 + 1 \neq 0$.*

For real $q > 0$ both conditions hold, so there the defect in (2) is nonzero.

*(3) Cycles of every length. If $\sigma_m^2 = (q - q^{-1})\sigma_m + 1$ for every $m$, and the generators satisfy the braid relations $\sigma_{m+1}\sigma_m\sigma_{m+1} = \sigma_m\sigma_{m+1}\sigma_m$ and $\sigma_m\sigma_k = \sigma_k\sigma_m$ for $|m - k| \geq 2$, take on $t + 2$ strands the path $P = \sigma_0\sigma_1\cdots\sigma_t$ and the bond $C = v^{-1}\sigma_t v$, $v = \sigma_{t-1}\cdots\sigma_0$, from the first strand to the last, which closes a cycle of length $t + 2$. Then*
$$\mathrm{tr}(P\,C) - z\,\mathrm{tr}(P) = -\,\bar z^{\,t}\,(z - q)(z + q^{-1}).$$
*Relative to the tree value $z\,\mathrm{tr}(P) = z^{t+2}$, each extra edge multiplies the defect by $\bar z/z$, and at the corpus parameter $\bar z/z = q^{-4}$.*

So on the trace, the [bond-share conjecture](../../meqou-empirics/observations/bond-share-is-contact-count.md)'s degree independence holds on every bond network that is a forest and fails as soon as a bond closes a cycle, most strongly for the shortest cycles when $q > 1$.
