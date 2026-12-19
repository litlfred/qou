Let $R$ be a nontrivial commutative ring and $\delta \in R$ a loop value. Put $S = R[X]/(X^2 + \delta X + 1)$ and let $q$ be the class of $X$. Then:

1. $S$ is free of rank $2$ over $R$ with basis $1, q$; $q$ is a unit with $q^{-1} = -q - \delta$, so $\delta = -(q + q^{-1})$;
2. the map $q \mapsto q^{-1}$ extends to an $R$-algebra involution $\bar{\ }$ of $S$ (the mirror);
3. $h = 2q + \delta = q - q^{-1}$ satisfies $h^2 = \delta^2 - 4$ and $\bar h = -h$;
4. $q$ lies in the $R$-span of $1$ and $h$ if and only if $2$ is a unit in $R$;
5. with $\hbar_q = 1 - q^{-1}$ one has $h = (q + 1)\hbar_q$ and $\bar\hbar_q = -q\,\hbar_q$;
6. if $r \in R$ satisfies $r^2 = \delta^2 - 4$ and $2r$ is a unit, then $e = (r + h)/(2r)$ is an idempotent with $\bar e = 1 - e$, so the mirror exchanges the complementary idempotents $e$ and $1 - e$;
7. adjoining $A$ with $A^2 = -q$ gives $A^{-1} = -A q^{-1}$ and $-A^2 - A^{-2} = -\delta$: the Kauffman bracket variable of \cite{kauffman1987} (loop value $-A^2 - A^{-2}$) sits one quadratic step above $S$: $S[A]/(A^2+q)$ is free of rank $2$ over $S$ with basis $1, A$.

So the [aether deformation parameter](#def:aether-parameter) is not an extra datum over the loop value: it is the generic root of the loop quadratic, and the two roots $q$, $q^{-1}$ are exchanged by the mirror. Item 6 gives a pair of complementary idempotents exchanged by the mirror wherever $\delta^2 - 4$ has a square root $r$ with $2r$ invertible, which is the étale locus of [the loop-parameter lift](#prop:loop-parameter-lift).

The mirror $q \mapsto q^{-1}$ is not the map that swaps the two Hecke eigenvalues $q$ and $-q^{-1}$. That map is the transpose $\sigma \mapsto (q - q^{-1}) - \sigma = -\sigma^{-1}$, an automorphism of $H_n(q)$ itself (\cite{jones1987}, Note 4.6, in another normalisation); it is formalised as `QOU.Core.HeckeTranspose.transpose_isHecke`.
