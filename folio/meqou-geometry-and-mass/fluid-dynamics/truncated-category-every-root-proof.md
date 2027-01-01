In [the modular case](#prop:observable-mtc-modular) a circle around a strand takes different values on different objects $\mathbf{V}_i$. At a root $q$ of odd order $N$ this fails: the circle has the same value on $\mathbf{V}_i$ and on $\mathbf{V}_{N-2-i}$. The proof below uses no circles. It counts morphisms, and the only tool is that a strand can be moved from one side of a morphism space to the other.

**What does not depend on the order of $q$.** Let $p_i$ be the Jones--Wenzl projection on $i$ strands. Its recursion divides only by $[1]_q, \ldots, [i]_q$, so it exists for $i \leq N - 1$. Since $p_i$ annihilates all cups and caps, $p_i x p_i$ is a multiple of $p_i$ for every $x$ in the Temperley--Lieb algebra. The closure of $p_i$ is $\pm [i+1]_q$. This is a unit for $i \leq N - 2$, so then $\mathbf{V}_i$ has exactly the scalars as endomorphisms. For $i = N - 1$ it is $0$, so $p_{N-1}$ is negligible and $\mathbf{V}_{N-1} = 0$. One more strand splits as
$$\mathbf{V}_i \otimes \mathbf{V}_1 \cong \mathbf{V}_{i+1} \oplus \mathbf{V}_{i-1} \qquad (1 \leq i \leq N - 2).$$
By induction every tensor power of $\mathbf{V}_1$ is a sum of the objects $\mathbf{V}_0, \ldots, \mathbf{V}_{N-2}$, and every object is a direct summand of such a power.

**Different objects.** Write $h(l, a) = \mathrm{Hom}(\mathbf{V}_l, \mathbf{V}_a)$. The strand $\mathbf{V}_1$ is its own dual, so
$$\mathrm{Hom}(\mathbf{V}_{l+1} \otimes \mathbf{V}_1, \mathbf{V}_a) \cong \mathrm{Hom}(\mathbf{V}_{l+1}, \mathbf{V}_a \otimes \mathbf{V}_1).$$
Splitting both sides gives
$$h(l+2, a) \oplus h(l, a) \cong h(l+1, a+1) \oplus h(l+1, a-1),$$
where the last term is absent for $a = 0$. One shows $h(l, a) = 0$ for $l \neq a$ by induction on $d = |l - a|$. If $d$ is odd, there are no morphisms, because a Temperley--Lieb diagram joins its end points in pairs. Let $d \geq 2$ be even.

- *Let $l > a$, and use induction on $a$.* Write the relation for $l - 2$ in place of $l$. The new term is $h(l, a)$. The terms $h(l - 2, a)$ and $h(l - 1, a + 1)$ have distance $d - 2$. They are both equal to the scalars if $d = 2$, and both $0$ if $d > 2$. The term $h(l - 1, a - 1)$ is $0$ by the induction on $a$, or absent. So $h(l, a)$ plus one or no copy of the scalars is isomorphic to the same number of copies of the scalars, and therefore $h(l, a) = 0$.
- *Let $l < a$, and use induction on $a$ downwards.* It starts with $a = N - 1$, where $\mathbf{V}_a = 0$. In the relation, $h(l + 2, a)$ and $h(l + 1, a - 1)$ have distance $d - 2$ and cancel as before, and $h(l + 1, a + 1)$ is $0$ by the induction.

The cancellation is allowed over every commutative ring $R$: if $M \oplus R \cong R$, then $M$ is a direct summand of $R$, hence projective, and its rank is $0$ at every prime ideal, so $M = 0$. If the circle around a strand is available, as in the modular case, it gives the same result at once.

**Fusion rules.** The same exchange determines $\mathrm{Hom}(\mathbf{V}_l, \mathbf{V}_i \otimes \mathbf{V}_j)$ by induction on $j$, as in [the modular case](#prop:observable-mtc-verlinde). It is free of rank one if $l$ satisfies the condition in item 3, and it is $0$ otherwise. The upper bound $2N - 4 - i - j$ comes from $\mathbf{V}_{N-1} = 0$.

**Direct sums.** Let $X$ be an object. Its identity is a finite sum of morphisms $X \to \mathbf{V}_l \to X$. By item 1 a composite $\mathbf{V}_l \to X \to \mathbf{V}_m$ is a scalar for $l = m$ and $0$ for $l \neq m$. So $\mathrm{Hom}(\mathbf{V}_l, X)$ is a direct summand of a free module of finite rank. If it is free, for example over a field or a local ring, choose a basis of it for each $l$. The basis elements and their coordinate functions exhibit $X$ as the direct sum of the $\mathbf{V}_l$, each as often as this rank. For $X = \mathbf{V}_i \otimes \mathbf{V}_j$ the modules are free over every ring by the previous step, which gives item 3.

**Duals.** The dual of $\mathbf{V}_i \otimes \mathbf{V}_1$ is $\mathbf{V}_1 \otimes \mathbf{V}_i^*$, and the braiding turns this into $\mathbf{V}_i^* \otimes \mathbf{V}_1$. If $\mathbf{V}_i$ and $\mathbf{V}_{i-1}$ are isomorphic to their duals, then $\mathbf{V}_{i+1} \oplus \mathbf{V}_{i-1} \cong \mathbf{V}_{i+1}^* \oplus \mathbf{V}_{i-1}$. There are no morphisms between $\mathbf{V}_{i+1}$ and $\mathbf{V}_{i-1}$, and hence none between their duals. So the isomorphism is diagonal, and $\mathbf{V}_{i+1} \cong \mathbf{V}_{i+1}^*$.

**The conditions.** From $(q - q^{-1})\,[j]_q\, q^j = q^{2j} - 1$ with $j = 1$ it follows that $q - q^{-1}$ is a unit if $q^2 - 1$ is one. Then $[j]_q$ is a unit whenever $q^{2j} - 1$ is one, and $[N]_q = 0$ if $q^{2N} = 1$. If $q^2 = 1$, then $q = q^{-1}$ and $[j]_q = q^{j-1} j$, which is a unit for $0 < j < N$ and $0$ for $j = N$ in a field of characteristic $N$. $\blacksquare$
