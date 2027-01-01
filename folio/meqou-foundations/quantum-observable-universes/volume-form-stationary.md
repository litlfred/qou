Let $R$ be a commutative ring, $M$ a free $R$-module of finite rank, $k \ge 2$ and $\omega \in M^{\otimes k}$. For $m \le k$ let $P_m \subseteq M^{\otimes m}$ be the span of the mixed partials of $\omega$ of length $m$ taken from both ends: apply functionals on $M$ to some first factors of $\omega$ and to some last factors, $k - m$ factors in all. So $P_k$ is spanned by $\omega$, and the elements of $P_2$ are the *laws* of $\omega$. Under the condition of item 5 they are the partials of length two taken from the first factors only.

A *point* of $\omega$ in an $R$-algebra $B$ is a linear map $x \colon M \to B$. The value $t(x) \in B$ of $t \in M^{\otimes m}$ at $x$ is $t$, followed by $x$ on every factor and by the product of $B$. The *action* is $\omega(x)$. Call $t$ *stationary at $x$* if every partial of $t$ in its first factor, and every partial in its last factor, has the value $0$ at $x$. Go down in stages. At stage $0$, ask that $\omega(x) = 0$. At stage $i + 1$, ask in addition that every element of $P_{k-i}$ is stationary at $x$.

1. ***(One stage.)*** For $m < k$, all elements of $P_m$ have the value $0$ at $x$ if and only if all elements of $P_{m+1}$ are stationary at $x$.
2. ***(Stationary points.)*** A point $x$ passes stage $k - 2$ if and only if every law has the value $0$ at $x$. This holds if and only if $x$ extends to an algebra map $\mathsf{T}(M)/(P_2) \to B$, and the extension is unique.
3. ***(No scale, no chart.)*** Multiplying $\omega$ by a unit of $R$ changes no $P_m$. An isomorphism $g \colon M \to M'$ carries each $P_m$ of $\omega$ to that of $g^{\otimes k}(\omega)$.
4. ***(Noether identities.)*** Let $(e_a)$ be a free generating family of $M$. For every $t \in M^{\otimes (m+1)}$, with partials $\partial_a t$ in the first factor and $t \partial_a$ in the last,
$$
  \sum_a x(e_a)\, (\partial_a t)(x) = \sum_a (t \partial_a)(x)\, x(e_a) .
$$
5. ***(What exactness adds.)*** Let $\omega \ne 0$, and let $\partial_m\omega$ be the span of the mixed partials of length $m$ taken from the first factors only. Suppose that for $2 \le m \le k$ a tensor $t \in M^{\otimes (m+1)}$ lies in $\partial_{m+1}\omega$ exactly when $t \in M \otimes \partial_m\omega$ and $t \in \partial_2\omega \otimes M^{\otimes (m-1)}$, where $\partial_{k+1}\omega = 0$. Then:
   - $P_m = \partial_m\omega$ for $2 \le m \le k$;
   - every $\omega' \in M^{\otimes k}$ with the same laws as $\omega$ is $c\,\omega$ with $c \in R$ and $c \ne 0$, so over a field a unit multiple;
   - no nonzero $t \in M^{\otimes (k+1)}$ has $t \in M^{\otimes i} \otimes P_2 \otimes M^{\otimes (k-1-i)}$ for all $0 \le i \le k - 1$.
6. ***(It can fail without exactness.)*** On two letters $x, y$ over $\mathbb{Z}$, the forms $x \otimes x \otimes x + y \otimes y \otimes y$ and $x \otimes x \otimes x - y \otimes y \otimes y$ have the same laws, and neither is a multiple of the other.
7. ***(The exact chain gives the condition.)*** Let $R$ be a field, $\omega \ne 0$, let $B_t$ be the part of degree $t$ of $\mathsf{T}(M)/(\partial_2\omega)$, and consider the chain with the maps
$$
  B_t \otimes \partial_{m+1}\omega \to B_{t+1} \otimes \partial_m\omega , \qquad b \otimes t \mapsto \sum_a b\, e_a \otimes \partial_a t .
$$
If it is exact in every positive total degree, then the condition in item 5 holds.

For a [fundamental strand](#def:fundamental-object) $Y$ of degree $k$ with coform $\eta$, whose fibre $\tau(Y)$ is free of finite rank, take for $R$ a residue field $\kappa$ of the counting ring, $M = \tau(Y) \otimes \kappa$ and for $\omega$ the image of $\tau(\eta)$. Axiom N2 says that the chain in item 7 is exact, so the condition in item 5 holds. Items 1 to 4 hold for every form, and over each residue field N2 is what makes the laws determine the action.
