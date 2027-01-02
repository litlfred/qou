Let $k$ be a commutative ring with $\delta \in k$, for instance the [vacuum ring](#cor:vacuum-ring) with its loop value, and let $k_q = k[x]/(x^2 - \delta x + 1)$ be the [aether ring](#def:aether-parameter), with root $q$ and bar involution $q \leftrightarrow q^{-1}$, written $x \mapsto \bar x$. Regard $k_q$ as a free $k$-module of rank two with basis $1, q$, and define

$$
  E \colon k_q \times k_q \to k, \qquad E(x, y) = \text{the coefficient of } q \text{ in } (1 + q)\,x\,\bar y .
$$

A form on $k^2$ with entries $a, b, c, d$ (rows first) *has loop value $-\delta$* when $D = ad - bc$ is a unit and $2ad - b^2 - c^2 = -\delta D$.

1. *The form.* $E$ is $k$-bilinear, with $E(1,1) = 1$, $E(1,q) = -1$, $E(q,1) = 1 + \delta$ and $E(q,q) = 1$. Its determinant is $\delta + 2$.
2. *The root acts on the strand.* If $u \bar u = 1$ then $E(ux, uy) = E(x, y)$; in particular this holds for $u = q$. Exchanging the two arguments is multiplication by $-q^{-1}$: $E(y, x) = -E(q^{-1}x, y)$.
3. *The standard form.* In $k_q$, $\;(q - q^{-1})\,E(x, y) = (1 + q)\,(x\,\bar y - q^{-1}\,\bar x\,y)$.
4. *The Hopf algebra.* If $\delta + 2$ is a unit of $k$, then $E$ has a dual element $\sum_i a_i \otimes b_i \in k_q \otimes_k k_q$ satisfying the [snake identities](#def:snake-identity), and $\sum_i E(a_i, b_i) = -\delta$. The universal bialgebra over $k$ that coacts on $k_q$ and preserves $E$ and its dual element is a Hopf algebra.
5. *One form up to scale.* Let $\delta + 2$ be a unit, and let $F$ be a form on $k^2$ with loop value $-\delta$ for which $a = F(e_1, e_1)$ is a unit. Then there is a basis $e_1, f$ of $k^2$ with $F(s e_1 + t f,\; s' e_1 + t' f) = a\,E(s + tq,\; s' + t'q)$ for all $s, t, s', t' \in k$.
6. *Existence.* A form on $k^2$ with loop value $-\delta$ exists if and only if $(\delta + 2)\,v$ is a square in $k$ for some unit $v$.
7. *The classical point.* If $\delta - 2$ is neither a unit nor a zero divisor, then no form on $k^2$ with loop value $-\delta$ is antisymmetric modulo $\delta - 2$: the three elements $a$, $d$ and $b + c$ are never all divisible by $\delta - 2$.
8. *The mirror.* Let $B$ be a ring containing elements $q, q^{-1}, e$, with $q^{-1}$ inverse to $q$, $qe = eq$ and $e^2 = (q + q^{-1})\,e$. If a ring homomorphism $\varphi \colon B \to B$ sends $q$ to $q^{-1}$ and fixes $e$, then $\varphi(q - e)$ is the inverse of $q - e$.

The quadratic extension therefore enters the theory twice: as the ring that holds $q$, and as the strand on which $q$ acts. Items 4 and 5 say which data need only $\delta$: the form that closes two strands, and the symmetry preserving it, are defined over $k$ with no root chosen. In degree two, a Hopf algebra of this kind is attached to any invertible form \cite{bichon2003}. Where $\delta^2 - 4$ is a unit, adjoining the root turns the one here into quantum $SL_2$, and [the same holds for quantum $SL_n$ in every degree](#prop:vacuum-ring-quantum-sl).

Two things need the root. The first is the crossing. The composite $e$ of closing and reopening two strands, with the sign that makes $e^2 = \delta e$, is defined over $k$, while the crossing $q - e$ is not, and by item 8 the bar involution exchanges it with its inverse. Choosing $q$ is choosing a crossing over its mirror image. The antistrand is a different operation: by item 2, $E$ identifies the strand with its dual over $k$ compatibly with the action of $q$, whereas the mirror exchanges $q$ and $q^{-1}$. The second is the classical limit. Over $k = \mathbb{Z}[\delta, (\delta + 2)^{-1}]$ the form $E$ has a dual element and item 7 applies, so no form over this ring with loop value $-\delta$ specialises at $\delta = 2$ to the area form of a plane. Over $k_q$ the obstruction disappears, because $\delta - 2 = q^{-1}(q - 1)^2$ and $x_0 y_1 - q^{-1} x_1 y_0$ is antisymmetric at $q = 1$.
