Let $R$ be a nonzero commutative ring whose only idempotents are $0$ and $1$, for instance a domain or a local ring. Let $\mathbb{G}_m = \mathrm{Spec}\,R[q, q^{-1}]$ be the multiplicative group scheme with Hopf algebra $R[q, q^{-1}]$ and coproduct $\Delta q = q \otimes q$. An *endomorphism* of $\mathbb{G}_m$ is an $R$-algebra map $\varphi \colon R[q, q^{-1}] \to R[q, q^{-1}]$ with $\Delta\varphi = (\varphi \otimes \varphi)\Delta$.

1. The group-like elements of $R[q, q^{-1}]$, the elements $p \neq 0$ with $\Delta p = p \otimes p$, are exactly the powers $q^k$, $k \in \mathbb{Z}$.
2. Every endomorphism of $\mathbb{G}_m$ is $q \mapsto q^k$ for a unique $k \in \mathbb{Z}$, every $k$ occurs, and composition multiplies the integers. So $\mathrm{End}(\mathbb{G}_m) = \mathbb{Z}$.
3. An endomorphism is surjective exactly when it is $q \mapsto q$ or $q \mapsto q^{-1}$. Both are automorphisms, so $\mathrm{Aut}(\mathbb{G}_m) = \{\pm 1\}$.
4. The condition on $R$ is needed. If $e \in R$ is an idempotent other than $0$ and $1$, then $q \mapsto (1 - e) + e\,q$ is an endomorphism that is not $q \mapsto q^k$ for any $k$, and its value at $q$ is group-like.

The only non-trivial automorphism is the bar involution $q \mapsto q^{-1}$. A choice of orientation of $\mathbb{G}_m$ is therefore exactly one bit.
